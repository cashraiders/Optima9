import { execFileSync, spawnSync } from 'node:child_process'
import { existsSync, readFileSync, renameSync, writeFileSync } from 'node:fs'
import { fileURLToPath } from 'node:url'
import { randomBytes } from 'node:crypto'

const project = fileURLToPath(new URL('../', import.meta.url))
const endpoint = fileURLToPath(new URL('../../TaxiLife/RadioEndpoint.plist', import.meta.url))
const cli = ['--yes', 'netlify-cli@^27.17.0']
const opts = { cwd: project, encoding: 'utf8', stdio: 'inherit' }
function command(args, options = opts) {
  return execFileSync('npx', [...cli, ...args], options)
}
function ensureProject() {
  const localLink = new URL('../.netlify/state.json', import.meta.url)
  if (existsSync(localLink) && JSON.parse(readFileSync(localLink, 'utf8')).siteId) return []
  if (process.env.NETLIFY_SITE_ID) return ['--site', process.env.NETLIFY_SITE_ID]
  const name = 'redline-cab-' + randomBytes(5).toString('hex')
  const team = process.env.NETLIFY_TEAM_SLUG
  command(['sites:create', '--name', name, '--manual', ...(team ? ['--account-slug', team] : [])])
  return []
}
function verifyRadio(url) {
  return new Promise((resolve, reject) => {
    const socket = new WebSocket(url)
    const timeout = setTimeout(() => {
      socket.close()
      reject(new Error('The deployment did not return a radio bulletin within 20 seconds.'))
    }, 20_000)
    socket.addEventListener('message', event => {
      try {
        const report = JSON.parse(event.data)
        if (report.version !== 1 || report.districtID !== 'downtown' || !report.id) throw new Error('Unexpected radio protocol.')
        resolve()
      } catch (error) {
        reject(error)
      } finally {
        clearTimeout(timeout)
        socket.close()
      }
    }, { once: true })
    socket.addEventListener('error', () => {
      clearTimeout(timeout)
      reject(new Error('The deployed WebSocket did not connect.'))
    }, { once: true })
  })
}
function stableAddress(result) {
  const site = result.url ?? result.site_url
  if (!site || !site.startsWith('https://')) throw new Error('The Netlify CLI did not return a production HTTPS site URL.')
  const url = new URL('/radio/v1', site)
  url.protocol = 'wss:'
  return url
}
function saveEndpoint(url) {
  if (!existsSync(endpoint)) {
    console.log('Set DispatchURL in the release build to ' + url.href)
    return
  }
  const contents = '<?xml version="1.0" encoding="UTF-8"?>\n<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">\n<plist version="1.0"><dict><key>DispatchURL</key><string>' + url.href + '</string></dict></plist>\n'
  const temporary = endpoint + '.next'
  writeFileSync(temporary, contents)
  renameSync(temporary, endpoint)
  console.log('RadioEndpoint.plist now points to ' + url.href + '. Build the iPhone app in Xcode.')
}
try {
  execFileSync('npm', ['ci', '--omit=dev', '--no-audit', '--no-fund'], opts)
  if (!process.env.NETLIFY_AUTH_TOKEN) {
    const session = spawnSync('npx', [...cli, 'api', 'getCurrentUser'], { cwd: project, stdio: 'ignore' })
    if (session.status !== 0) command(['login'])
  }
  const result = command(['deploy', '--prod', '--json', ...ensureProject()], {
    cwd: project, encoding: 'utf8', stdio: ['inherit', 'pipe', 'inherit'], maxBuffer: 8_000_000
  })
  const address = stableAddress(JSON.parse(result))
  await verifyRadio(address)
  saveEndpoint(address)
} catch (error) {
  console.error(error.message)
  process.exitCode = 1
}
