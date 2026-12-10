import districts from './traffic.json' with { type: 'json' }
export const periodMilliseconds = 90_000
export const radioPath = '/radio/v1'

export function districtKey(value) {
  if (typeof value !== 'string') return undefined
  const key = value.trim().toLowerCase()
  if (Object.hasOwn(districts, key)) return key
  return Object.keys(districts).find(id => districts[id].name.toLowerCase() === key)
}

export function bulletinFor(districtID, now = Date.now()) {
  const district = districts[districtID]
  const slot = Math.floor(now / periodMilliseconds)
  const offset = [...districtID].reduce((sum, char) => sum + char.charCodeAt(0), 0)
  const report = district.reports[(slot + offset) % district.reports.length]
  return {
    version: 1,
    id: districtID + '-' + slot,
    districtID,
    district: district.name,
    traffic: report.delayMinutes === 0 ? 'Clear' : report.delayMinutes < 3 ? 'Moving' : 'Heavy',
    ...report
  }
}

export function readSelection(input) {
  let packet
  try {
    packet = JSON.parse(input)
  } catch {
    return undefined
  }
  if (packet?.version !== 1 || packet.type !== 'tune') return undefined
  return districtKey(packet.district)
}
