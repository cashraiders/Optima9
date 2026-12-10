import Foundation
import Network
import Observation

struct MercerBulletin: Codable, Equatable, Sendable {
    let version: Int
    let id: String
    let districtID: String
    let district: String
    let headline: String
    let detail: String
    let traffic: String
    let delayMinutes: Int
    let fareBonus: Int

    func isValid(for districtID: String) -> Bool {
        version == 1 && self.districtID == districtID && !id.isEmpty && id.count < 90
            && !headline.isEmpty && headline.count <= 100 && detail.count <= 360
            && (0...10).contains(delayMinutes) && (0...20).contains(fareBonus)
    }
}

private struct MercerTransmission: Codable {
    let version: Int
    let type: String
    let district: String

    init(district: String) {
        self.version = 1
        self.type = "tune"
        self.district = district
    }
}

private struct MercerTrafficCopy: Decodable {
    let headline: String
    let detail: String
    let delayMinutes: Int
    let fareBonus: Int
}

private struct MercerDistrictDesk: Decodable {
    let name: String
    let reports: [MercerTrafficCopy]
}

private enum MercerAirwaves {
    static let directory: [String: MercerDistrictDesk] = {
        guard let url = Bundle.main.url(forResource: "RadioTraffic", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let entries = try? JSONDecoder().decode([String: MercerDistrictDesk].self, from: data) else { return [:] }
        return entries
    }()

    static func districtID(_ text: String) -> String? {
        let cleaned = text.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if directory[cleaned] != nil { return cleaned }
        return directory.first { $0.value.name.lowercased() == cleaned }?.key
    }

    static func localBulletin(_ id: String, at date: Date = Date()) -> MercerBulletin {
        let slot = max(Int(date.timeIntervalSince1970 / 90), 0)
        let desk = directory[id]
        let sequence = desk?.reports ?? []
        let offset = id.utf8.reduce(0) { $0 + Int($1) }
        let report = sequence.isEmpty
            ? MercerTrafficCopy(headline: "City streets open", detail: "Dispatch is standing by for your next fare.", delayMinutes: 0, fareBonus: 0)
            : sequence[(slot + offset) % sequence.count]
        let traffic = report.delayMinutes == 0 ? "Clear" : (report.delayMinutes < 3 ? "Moving" : "Heavy")
        return MercerBulletin(version: 1, id: "\(id)-\(slot)", districtID: id, district: desk?.name ?? "Downtown",
                              headline: report.headline, detail: report.detail, traffic: traffic,
                              delayMinutes: report.delayMinutes, fareBonus: report.fareBonus)
    }

    static func publishedAddress() -> URL? {
        guard let file = Bundle.main.url(forResource: "RadioEndpoint", withExtension: "plist"),
              let data = try? Data(contentsOf: file),
              let values = try? PropertyListDecoder().decode([String: String].self, from: data),
              let value = values["DispatchURL"], let remote = URL(string: value),
              remote.scheme == "wss", remote.host != nil else { return nil }
        return remote
    }
}

@MainActor
private final class MercerLoopStation {
    private var listener: NWListener?
    private var client: NWConnection?
    private var channel = "downtown"
    private var lastID = ""

    func open(onReady: @escaping @MainActor (URL) -> Void) throws {
        close()
        let parameters = NWParameters.tcp
        parameters.requiredLocalEndpoint = .hostPort(host: .ipv4(.loopback), port: .any)
        let options = NWProtocolWebSocket.Options()
        options.autoReplyPing = true
        options.maximumMessageSize = 1024
        parameters.defaultProtocolStack.applicationProtocols.insert(options, at: 0)
        let incoming = try NWListener(using: parameters)
        listener = incoming
        incoming.newConnectionHandler = { [weak self, weak incoming] connection in
            Task { @MainActor [weak self, weak incoming] in
                guard let self, let incoming, self.listener === incoming else { connection.cancel(); return }
                self.accept(connection)
            }
        }
        incoming.stateUpdateHandler = { [weak self, weak incoming] state in
            Task { @MainActor [weak self, weak incoming] in
                guard let self, let incoming, self.listener === incoming else { return }
                switch state {
                case .ready:
                    if let port = incoming.port?.rawValue,
                       let address = URL(string: "ws://127.0.0.1:\(port)/radio/v1") { onReady(address) }
                case .failed:
                    self.close()
                default: break
                }
            }
        }
        incoming.start(queue: .main)
    }

    private func accept(_ connection: NWConnection) {
        client?.cancel()
        client = connection
        lastID = ""
        channel = "downtown"
        connection.stateUpdateHandler = { [weak self, weak connection] state in
            Task { @MainActor [weak self, weak connection] in
                guard let self, let connection, self.client === connection else { return }
                switch state {
                case .ready:
                    self.broadcast(force: true)
                    self.listen(on: connection)
                case .failed, .cancelled:
                    self.client = nil
                default: break
                }
            }
        }
        connection.start(queue: .main)
    }

    private func listen(on connection: NWConnection) {
        connection.receiveMessage { [weak self, weak connection] data, context, _, failure in
            Task { @MainActor [weak self, weak connection] in
                guard let self, let connection, self.client === connection else { return }
                let opcode = (context?.protocolMetadata(definition: NWProtocolWebSocket.definition) as? NWProtocolWebSocket.Metadata)?.opcode
                guard failure == nil, opcode != .close else { connection.cancel(); return }
                if opcode == .text {
                    guard let data, let subscription = try? JSONDecoder().decode(MercerTransmission.self, from: data),
                          subscription.version == 1, subscription.type == "tune",
                          let id = MercerAirwaves.districtID(subscription.district) else { connection.cancel(); return }
                    self.channel = id
                    self.broadcast(force: true)
                }
                self.listen(on: connection)
            }
        }
    }

    func broadcast(force: Bool = false) {
        guard let client, client.state == .ready else { return }
        let bulletin = MercerAirwaves.localBulletin(channel)
        guard force || bulletin.id != lastID, let data = try? JSONEncoder().encode(bulletin) else { return }
        lastID = bulletin.id
        let metadata = NWProtocolWebSocket.Metadata(opcode: .text)
        let context = NWConnection.ContentContext(identifier: "district-bulletin", metadata: [metadata])
        client.send(content: data, contentContext: context, isComplete: true, completion: .contentProcessed { [weak client] error in
            if error != nil { client?.cancel() }
        })
    }

    func close() {
        listener?.cancel()
        listener = nil
        client?.cancel()
        client = nil
    }
}

@MainActor @Observable
final class MercerRadio {
    private(set) var bulletin = MercerAirwaves.localBulletin("downtown")
    private(set) var connectionLabel = "Tuning radio"
    private(set) var isRemote = false

    @ObservationIgnored private let hostedAddress: URL?
    @ObservationIgnored private let localStation = MercerLoopStation()
    @ObservationIgnored private var session: URLSession?
    @ObservationIgnored private var local: URLSessionWebSocketTask?
    @ObservationIgnored private var remote: URLSessionWebSocketTask?
    @ObservationIgnored private var clock: Task<Void, Never>?
    @ObservationIgnored private var districtID = "downtown"
    @ObservationIgnored private var localHeard = false
    @ObservationIgnored private var localAttempt = Date.distantPast
    @ObservationIgnored private var remoteHeardAt = Date.distantPast
    @ObservationIgnored private var remoteAttempt = Date.distantPast
    @ObservationIgnored private var retrySeconds = 4.0
    @ObservationIgnored private var remoteRetryAt = Date.distantPast
    @ObservationIgnored private var generation = 0

    init() {
        hostedAddress = MercerAirwaves.publishedAddress()
    }

    init(hostedAddress: URL?) {
        self.hostedAddress = hostedAddress
    }

    func start() {
        guard session == nil else { return }
        generation += 1
        let config = URLSessionConfiguration.ephemeral
        config.waitsForConnectivity = false
        config.timeoutIntervalForRequest = 125
        config.urlCache = nil
        session = URLSession(configuration: config)
        localAttempt = .distantPast
        remoteRetryAt = .distantPast
        retrySeconds = 4
        tick()
        clock = Task { [weak self] in
            while !Task.isCancelled {
                do { try await Task.sleep(for: .seconds(3)) } catch { return }
                self?.tick()
            }
        }
    }

    func stop() {
        generation += 1
        clock?.cancel()
        clock = nil
        local?.cancel(with: .goingAway, reason: nil)
        remote?.cancel(with: .goingAway, reason: nil)
        local = nil
        remote = nil
        session?.invalidateAndCancel()
        session = nil
        localStation.close()
        isRemote = false
        localHeard = false
        connectionLabel = "Radio paused"
    }

    func tune(district: String) {
        guard let id = MercerAirwaves.districtID(district), id != districtID else { return }
        districtID = id
        bulletin = MercerAirwaves.localBulletin(id)
        requestUpdate()
    }

    func requestUpdate() {
        if let local { subscribe(local) }
        if let remote { subscribe(remote) }
        if !isRemote && !localHeard { bulletin = MercerAirwaves.localBulletin(districtID) }
    }

    private func tick() {
        guard session != nil else { return }
        let now = Date()
        if let remote {
            let since = now.timeIntervalSince(isRemote ? remoteHeardAt : remoteAttempt)
            if since > (isRemote ? 112 : 18) { disconnect(remote, hosted: true) }
        }
        if let hostedAddress, remote == nil, now >= remoteRetryAt {
            remoteAttempt = now
            connect(hostedAddress, hosted: true)
        }
        if !isRemote {
            if let local, !localHeard && now.timeIntervalSince(localAttempt) > 18 { disconnect(local, hosted: false) }
            if local == nil && now.timeIntervalSince(localAttempt) >= 8 { openLocal() }
            if !localHeard {
                let report = MercerAirwaves.localBulletin(districtID, at: now)
                if bulletin != report { bulletin = report }
                connectionLabel = "On-device radio"
            }
        }
        localStation.broadcast()
    }

    private func openLocal() {
        localAttempt = Date()
        let current = generation
        try? localStation.open { [weak self] url in
            guard let self, self.generation == current, self.session != nil, !self.isRemote, self.local == nil else { return }
            self.connect(url, hosted: false)
        }
    }

    private func connect(_ url: URL, hosted: Bool) {
        guard let session else { return }
        let task = session.webSocketTask(with: url)
        task.maximumMessageSize = 4096
        if hosted { remote = task } else { local = task }
        task.resume()
        subscribe(task)
        Task { [weak self] in
            while !Task.isCancelled {
                do {
                    let message = try await task.receive()
                    guard let self, self.isCurrent(task, hosted: hosted) else { return }
                    try self.deliver(message, hosted: hosted)
                } catch {
                    self?.disconnect(task, hosted: hosted)
                    return
                }
            }
        }
    }

    private func subscribe(_ task: URLSessionWebSocketTask) {
        let selection = MercerTransmission(district: districtID)
        guard let data = try? JSONEncoder().encode(selection), let text = String(data: data, encoding: .utf8) else { return }
        let hosted = task === remote
        Task { [weak self] in
            do { try await task.send(.string(text)) }
            catch { self?.disconnect(task, hosted: hosted) }
        }
    }

    private func deliver(_ message: URLSessionWebSocketTask.Message, hosted: Bool) throws {
        let bytes: Data
        switch message {
        case .string(let text): bytes = Data(text.utf8)
        case .data(let data): bytes = data
        @unknown default: throw URLError(.cannotDecodeContentData)
        }
        let report = try JSONDecoder().decode(MercerBulletin.self, from: bytes)
        guard report.isValid(for: report.districtID) else { throw URLError(.cannotParseResponse) }
        guard report.districtID == districtID else { return }
        if hosted {
            isRemote = true
            remoteHeardAt = Date()
            retrySeconds = 4
            if let local { disconnect(local, hosted: false) }
            localStation.close()
        } else {
            guard !isRemote else { return }
            localHeard = true
        }
        connectionLabel = hosted ? "Citywide WebSocket" : "Local WebSocket"
        if bulletin != report { bulletin = report }
    }

    private func isCurrent(_ task: URLSessionWebSocketTask, hosted: Bool) -> Bool {
        task === (hosted ? remote : local)
    }

    private func disconnect(_ task: URLSessionWebSocketTask, hosted: Bool) {
        guard isCurrent(task, hosted: hosted) else { return }
        task.cancel(with: .goingAway, reason: nil)
        if hosted {
            remote = nil
            isRemote = false
            remoteRetryAt = Date().addingTimeInterval(retrySeconds)
            retrySeconds = min(90, retrySeconds * 2)
            if !localHeard {
                connectionLabel = "On-device radio"
                if local == nil { openLocal() }
            }
        } else {
            local = nil
            localHeard = false
            localAttempt = Date()
            localStation.close()
            if !isRemote { connectionLabel = "On-device radio" }
        }
    }
}
