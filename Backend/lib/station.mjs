import http from 'node:http'
import { WebSocket, WebSocketServer } from 'ws'
import { bulletinFor, radioPath, readSelection } from './dispatch.mjs'

export function createStation({ clock = Date.now, interval = 3_000 } = {}) {
  const radio = new WebSocketServer({ noServer: true, maxPayload: 512, perMessageDeflate: false })
  const subscriptions = new Map()
  const server = http.createServer((request, response) => {
    const path = request.url?.split('?')[0]
    const health = path === '/health' || path === '/'
    response.writeHead(health ? 200 : path === radioPath ? 426 : 404, {
      'content-type': 'application/json; charset=utf-8',
      'cache-control': 'no-store'
    })
    response.end(JSON.stringify(health ? { station: 'Port Mercer Dispatch', protocol: 1 } : { error: path === radioPath ? 'WebSocket required' : 'Unknown route' }))
  })

  function sendReport(socket, state, force) {
    const report = bulletinFor(state.district, clock())
    if (socket.readyState !== WebSocket.OPEN || (!force && state.last === report.id)) return
    socket.send(JSON.stringify(report))
    state.last = report.id
  }

  server.on('upgrade', (request, socket, head) => {
    if (request.url?.split('?')[0] !== radioPath) {
      socket.end('HTTP/1.1 404 Not Found\r\nConnection: close\r\n\r\n')
      return
    }
    radio.handleUpgrade(request, socket, head, client => radio.emit('connection', client))
  })

  radio.on('connection', socket => {
    const state = { district: 'downtown', last: undefined }
    subscriptions.set(socket, state)
    socket.on('error', () => socket.terminate())
    socket.on('close', () => subscriptions.delete(socket))
    socket.on('message', (message, isBinary) => {
      const district = !isBinary && readSelection(message.toString('utf8'))
      if (!district) {
        socket.close(1008, 'Expected a version 1 district subscription')
        return
      }
      state.district = district
      sendReport(socket, state, true)
    })
    sendReport(socket, state, true)
  })

  const timer = setInterval(() => {
    for (const [socket, state] of subscriptions) sendReport(socket, state, false)
  }, interval)
  timer.unref()

  function close() {
    clearInterval(timer)
    for (const socket of radio.clients) socket.terminate()
    radio.close()
    return new Promise((resolve, reject) => server.close(error => error ? reject(error) : resolve()))
  }

  return { server, close }
}
