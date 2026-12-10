import Foundation

struct MeterDistrict: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let detail: String
    let price: Int
    let requiredTrips: Int
}

struct MeterCar: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let detail: String
    let year: Int
    let price: Int
    let efficiency: Int
    let comfort: Int
    let requiredTrips: Int
}

enum MeterPreference: String, Codable, CaseIterable {
    case prompt = "In a hurry"
    case calm = "Quiet ride"
    case social = "Conversation"
    case scenic = "Scenic route"
    case thrifty = "No tolls"
    case smooth = "Smooth ride"
    case traffic = "Avoid traffic"

    func favoredCorridors() -> [MeterRoadKind] {
        switch self {
        case .prompt: [.express]
        case .traffic: []
        case .calm, .smooth: [.local]
        case .social, .scenic: [.scenic]
        case .thrifty: [.local, .scenic]
        }
    }

    func bestRoute(_ kind: MeterRoadKind) -> Bool {
        favoredCorridors().contains(kind)
    }
}

struct MeterPlace: Hashable {
    let name: String
    let entrance: String
    let zone: String
}

struct MeterBooking {
    let id: String
    let passenger: String
    let pickupIndex: Int
    let dropIndex: Int
    let need: MeterPreference
    let quote: String
    let miles: Double
    let amount: Int
    let vip: Bool
}

struct MeterFare: Identifiable, Codable, Hashable {
    let id: String
    let passenger: String
    let pickup: String
    let destination: String
    let districtID: String
    let need: MeterPreference
    let quote: String
    let miles: Double
    let minutes: Int
    let amount: Int
    let vip: Bool
    let pickupNote: String
    let dropNote: String
    let dropZone: String

    var preference: String { need.rawValue }
}

enum MeterRoadKind: String, Codable, CaseIterable {
    case express, local, scenic

    func rank() -> Int {
        switch self {
        case .express: 0
        case .local: 1
        case .scenic: 2
        }
    }
}

struct MeterCorridor {
    let name: String
    let detail: String
    let kind: MeterRoadKind
    let distanceFactor: Double
    let timeFactor: Double
    let toll: Int
}

struct MeterRoute: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let detail: String
    let kind: MeterRoadKind
    let minutes: Int
    let miles: Double
    let toll: Int
    let fuel: Int
    var reportedDelay: Int?
    var trafficDelay: Int { reportedDelay ?? 0 }
}

struct MeterAnswer: Codable, Hashable {
    let label: String
    let feedback: String
    let quality: Int
    let minutes: Int
}

struct MeterEvent: Identifiable, Codable, Hashable {
    let id: String
    let title: String
    let detail: String
    let answers: [MeterAnswer]
    var choices: [String] { answers.map(\.label) }
}

enum MeterStage: String, Codable { case route, encounter, arrival }

struct MeterRide: Identifiable, Codable, Hashable {
    let id: UUID
    let fare: MeterFare
    let routes: [MeterRoute]
    var route: MeterRoute?
    var event: MeterEvent?
    var response: Int?
    var stage: MeterStage = .route
    func suitsPassenger(_ option: MeterRoute) -> Bool {
        if fare.need == .traffic {
            return option.trafficDelay == routes.map(\.trafficDelay).min()
        }
        if fare.need == .prompt {
            return option.minutes == routes.map(\.minutes).min()
        }
        return fare.need.bestRoute(option.kind)
    }

    var outcome: String { answer?.feedback ?? "" }
    var answer: MeterAnswer? {
        guard let response, let event, event.answers.indices.contains(response) else { return nil }
        return event.answers[response]
    }
}

struct MeterReceipt: Identifiable, Codable, Hashable {
    let id: UUID
    let fare: MeterFare
    let base: Int
    let tip: Int
    let toll: Int
    let bonus: Int
    let total: Int
    let stars: Int
    let routeName: String
    let feedback: String
    let shift: Int
    let miles: Double
    let minutes: Int
}

enum MeterMetric: String, Codable {
    case trips, earned, miles, vip, excellent, tips, districts, cars, shifts, drivers
    case smooth, thrifty, prompt, social, calm, scenic, traffic, expressRoad, localRoad, scenicRoad, distinctRiders
}

struct MeterBadge: Identifiable, Hashable {
    let id: String
    let name: String
    let detail: String
    let metric: MeterMetric
    let target: Int
}

struct MeterContract: Identifiable, Hashable {
    let id: String
    let name: String
    let detail: String
    let metric: MeterMetric
    let target: Int
    let reward: Int
}

struct MeterVehicleRecord: Codable {
    var fuel: Int
    var condition: Int

    static func factory() -> Self {
        Self(fuel: 100, condition: 100)
    }

    static func starter() -> Self {
        Self(fuel: 86, condition: 92)
    }
}

struct MeterCounters: Codable {
    var values: [String: Int] = [:]
    var miles: Double = 0
    var riders: Set<String> = []

    func value(_ metric: MeterMetric) -> Int {
        switch metric {
        case .miles: Int(miles.rounded(.down))
        case .distinctRiders: riders.count
        default: values[metric.rawValue, default: 0]
        }
    }

    mutating func add(_ quantity: Int, to metric: MeterMetric) {
        values[metric.rawValue, default: 0] += quantity
    }

    mutating func log(_ receipt: MeterReceipt, road: MeterRoadKind) {
        miles += receipt.miles
        riders.insert(receipt.fare.passenger)
        add(1, to: .trips)
        add(receipt.total, to: .earned)
        add(receipt.tip, to: .tips)
        if receipt.stars == 5 { add(1, to: .excellent) }
        if receipt.fare.vip { add(1, to: .vip) }
        add(1, to: receipt.fare.preferenceMetric())
        switch road {
        case .express: add(1, to: .expressRoad)
        case .local: add(1, to: .localRoad)
        case .scenic: add(1, to: .scenicRoad)
        }
    }
}

extension MeterFare {
    func preferenceMetric() -> MeterMetric {
        switch need {
        case .prompt: .prompt
        case .calm: .calm
        case .social: .social
        case .scenic: .scenic
        case .thrifty: .thrifty
        case .smooth: .smooth
        case .traffic: .traffic
        }
    }
}

struct MeterLedger: Codable {
    var cash = 240
    var ratingPoints = 24
    var ratingVotes = 5
    var shift = 1
    var market = 0
    var carID = "courier"
    var districtID = "downtown"
    var vehicles = ["courier": MeterVehicleRecord.starter()]
    var districts = ["downtown"]
    var drivers = 0
    var pendingFleetPay: Int?
    var activeRide: MeterRide?
    var lastReceipt: MeterReceipt?
    var receipts: [MeterReceipt] = []
    var life = MeterCounters()
    var today = MeterCounters()
    var contractID = "first-board"
    var contractPaid = false
}

struct MeterTraffic: Equatable {
    let id: String
    let districtID: String
    let fareBonus: Int
    let headline: String
    let delayMinutes: Int

    static func morning() -> Self {
        Self(id: "", districtID: "", fareBonus: 0, headline: "", delayMinutes: 0)
    }
}
