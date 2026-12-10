import Foundation
import Observation

@MainActor
@Observable
final class MeterStore {
    let districts = MeterAtlas.allDistricts()
    let cars = MeterAtlas.allCars()
    let badges = MeterAtlas.allBadges()
    private let contracts = MeterAtlas.allContracts()
    private let defaults: UserDefaults
    private let saveKey = "redline.mercer.ledger.v1"
    private var book: MeterLedger
    private var traffic = MeterTraffic.morning()
    private(set) var lastMessage = ""

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        if let data = defaults.data(forKey: saveKey),
           let ledger = try? JSONDecoder().decode(MeterLedger.self, from: data) {
            book = ledger
        } else {
            book = MeterLedger()
        }
    }

    var cash: Int { book.cash }
    var rating: Double { Double(book.ratingPoints) / Double(max(1, book.ratingVotes)) }
    var fuel: Int { vehicle.fuel }
    var condition: Int { vehicle.condition }
    var shift: Int { book.shift }
    var trips: Int { book.life.value(.trips) }
    var totalEarned: Int { book.life.value(.earned) }
    var activeRide: MeterRide? { book.activeRide }
    var lastReceipt: MeterReceipt? { book.lastReceipt }
    var offers: [MeterFare] { availableFares() }
    var currentCar: MeterCar { cars.first { $0.id == book.carID } ?? cars[0] }
    var currentDistrict: MeterDistrict { districts.first { $0.id == book.districtID } ?? districts[0] }
    var history: [MeterReceipt] { book.receipts }
    var ownedCars: [String] { cars.map(\.id).filter { book.vehicles[$0] != nil } }
    var openDistricts: [String] { book.districts }
    var drivers: Int { book.drivers }
    var refuelPrice: Int { min(cash, (100 - fuel + 2) / 3) }
    var servicePrice: Int { min(cash, (100 - condition + 1) / 2) }
    var driverPrice: Int { 90 + drivers * 55 }
    var shiftTrips: Int { book.today.value(.trips) }
    var shiftEarned: Int { book.today.value(.earned) }
    var shiftMiles: Double { book.today.miles }
    var totalMiles: Double { book.life.miles }
    var fleetIncome: Int { book.pendingFleetPay ?? 0 }
    let vipTripRequirement = 4
    let vipRatingRequirement = 4.3
    var vipEligible: Bool { trips >= vipTripRequirement && rating >= vipRatingRequirement }
    var shiftGoal: MeterContract { contracts.first { $0.id == book.contractID } ?? contracts[0] }
    var goalProgress: Int { min(shiftGoal.target, book.today.value(shiftGoal.metric)) }
    var earnedBadges: [MeterBadge] { badges.filter { progress(for: $0) >= $0.target } }
    private var vehicle: MeterVehicleRecord { book.vehicles[book.carID] ?? .starter() }

    func progress(for badge: MeterBadge) -> Int {
        let value: Int
        switch badge.metric {
        case .districts: value = openDistricts.count
        case .cars: value = ownedCars.count
        case .drivers: value = drivers
        case .shifts: value = shift
        default: value = book.life.value(badge.metric)
        }
        return min(badge.target, value)
    }

    func applyBulletin(_ id: String, districtID: String, fareBonus: Int, headline: String, delayMinutes: Int = 0) {
        guard districtID == currentDistrict.id, !id.isEmpty,
              (0...20).contains(fareBonus), (0...10).contains(delayMinutes) else { return }
        let update = MeterTraffic(id: id, districtID: districtID, fareBonus: fareBonus,
                                  headline: headline, delayMinutes: delayMinutes)
        if update != traffic { traffic = update }
    }

    private func roundTenths(_ miles: Double) -> Double {
        (miles * 10).rounded() / 10
    }

    private func eligibleBookings(in district: String) -> [MeterBooking] {
        MeterAtlas.bookings(in: district).filter { !$0.vip }
    }

    private func bookingTrio() -> [MeterBooking] {
        let district = currentDistrict.id
        let regulars = eligibleBookings(in: district)
        guard regulars.count >= 3 else { return regulars }
        let offset = (book.market % regulars.count) * 3
        var bookings = (0..<3).map { regulars[(offset + $0) % regulars.count] }
        if vipEligible, book.market.isMultiple(of: 3),
           let special = MeterAtlas.bookings(in: district).first(where: { $0.vip }) {
            bookings[2] = special
        }
        return bookings
    }

    private func meterFare(_ request: MeterBooking, places: [MeterPlace], district: String) -> MeterFare {
        let start = places[request.pickupIndex]
        let end = places[request.dropIndex]
        let delay = traffic.districtID == district ? traffic.delayMinutes : 0
        let premium = traffic.districtID == district ? traffic.fareBonus : 0
        return MeterFare(id: "\(district)-\(book.market)-\(request.id)", passenger: request.passenger,
                         pickup: start.name, destination: end.name, districtID: district, need: request.need,
                         quote: request.quote, miles: request.miles, minutes: Int((request.miles * 2.4).rounded()) + 2 + delay,
                         amount: request.amount + premium, vip: request.vip, pickupNote: start.entrance,
                         dropNote: end.entrance, dropZone: end.zone)
    }

    private func availableFares() -> [MeterFare] {
        let district = currentDistrict.id
        let places = MeterAtlas.places(in: district)
        return bookingTrio().map { meterFare($0, places: places, district: district) }
    }

    private func fuelRequired(for miles: Double, kind: MeterRoadKind, delay: Int) -> Int {
        let trafficFactor = kind == .express ? 0.9 : 1
        let consumption = (1.45 - Double(currentCar.efficiency) * 0.12) * trafficFactor
        let wear = condition < 35 ? 1.15 : 1
        let idling = Double(delay) * 0.12
        return max(2, Int((miles * consumption * wear + idling).rounded(.up)))
    }

    private func roadDelay(for kind: MeterRoadKind, in district: String) -> Int {
        let delay = traffic.districtID == district ? traffic.delayMinutes : 0
        guard delay > 0 else { return 0 }
        let congested = (traffic.id + traffic.headline).utf8.reduce(0) { ($0 + Int($1)) % 3 }
        switch (kind.rank() - congested + 3) % 3 {
        case 0: return delay + 1
        case 1: return (delay + 1) / 2
        default: return 0
        }
    }

    private func roadTicket(_ road: MeterCorridor, fare: MeterFare) -> MeterRoute {
        let miles = roundTenths(fare.miles * road.distanceFactor)
        let districtDelay = traffic.districtID == fare.districtID ? traffic.delayMinutes : 0
        let delay = roadDelay(for: road.kind, in: fare.districtID)
        let movingMinutes = Double(fare.minutes - districtDelay) * road.timeFactor
        return MeterRoute(id: road.name, name: road.name, detail: road.detail, kind: road.kind,
                          minutes: max(2, Int(movingMinutes.rounded()) + delay),
                          miles: miles, toll: road.toll, fuel: fuelRequired(for: miles, kind: road.kind, delay: delay), reportedDelay: delay)
    }

    private func routeOptions(for fare: MeterFare) -> [MeterRoute] {
        let roads = MeterAtlas.corridors(in: fare.districtID)
        return MeterRoadKind.allCases.compactMap { kind in
            let matching = roads.filter { $0.kind == kind }
            guard !matching.isEmpty else { return nil }
            let selected = (trips + book.market + kind.rank()) % matching.count
            return roadTicket(matching[selected], fare: fare)
        }
    }

    private func encounter(for ride: MeterRide, on route: MeterRoute) -> MeterEvent {
        if ride.fare.need == .social, let exchange = MeterAtlas.conversation(with: ride.fare.passenger) {
            return orderedAnswers(in: exchange, index: book.market + route.kind.rank())
        }
        let events = MeterAtlas.events(in: ride.fare.districtID)
        let index = (book.market + trips * 3 + route.kind.rank()) % events.count
        return orderedAnswers(in: events[index], index: index)
    }

    private func orderedAnswers(in event: MeterEvent, index: Int) -> MeterEvent {
        if (trips + index).isMultiple(of: 2) { return event }
        return MeterEvent(id: event.id, title: event.title, detail: event.detail, answers: event.answers.reversed())
    }

    @discardableResult
    func accept(_ fare: MeterFare) -> Bool {
        guard requireParked(), let offer = offers.first(where: { $0.id == fare.id }) else {
            return fail(activeRide == nil ? "This ticket has left the board. Choose a current fare." : lastMessage)
        }
        guard condition >= 10 else { return fail("Visit the garage for repairs before taking another passenger.") }
        let routes = routeOptions(for: offer)
        guard routes.contains(where: { $0.fuel <= fuel }) else { return fail("Refuel in the garage before taking this trip.") }
        book.lastReceipt = nil
        book.activeRide = MeterRide(id: UUID(), fare: offer, routes: routes)
        return commit("Fare accepted. Choose your route.")
    }

    @discardableResult
    func chooseRoute(_ route: MeterRoute) -> Bool {
        guard var ride = activeRide, ride.stage == .route,
              let option = ride.routes.first(where: { $0.id == route.id }) else {
            return fail("Choose an available route on an accepted ticket.")
        }
        guard option.fuel <= fuel else { return fail("Choose a shorter route or return this ticket and refuel.") }
        ride.route = option
        ride.event = encounter(for: ride, on: option)
        ride.stage = .encounter
        book.activeRide = ride
        consume(fuel: option.fuel, wear: max(1, Int((option.miles / 3).rounded())))
        return commit("Passenger aboard.")
    }

    @discardableResult
    func respond(_ index: Int) -> Bool {
        guard var ride = activeRide, ride.stage == .encounter, let event = ride.event,
              event.answers.indices.contains(index) else { return fail("Select a response to the current street event.") }
        ride.response = index
        ride.stage = .arrival
        book.activeRide = ride
        return commit(event.answers[index].feedback)
    }

    private func reviewStars(fare: MeterFare, matched: Bool, answer: MeterAnswer) -> Int {
        let goodChoice = fare.need == .prompt ? answer.minutes == 0 : answer.quality >= 2
        let comfort = currentCar.comfort >= 4 && (fare.need == .smooth || fare.need == .calm)
        var stars = 3 + (matched ? 1 : 0) + (goodChoice ? 1 : 0)
        if comfort && condition > 60 { stars += 1 }
        if condition < 20 { stars -= 1 }
        return min(5, max(2, stars))
    }

    private func gratuity(fare: MeterFare, stars: Int) -> Int {
        let rates = [0.0, 0.0, 0.02, 0.08, 0.17, 0.26]
        return Int((Double(fare.amount) * rates[stars]).rounded()) + max(0, currentCar.comfort - 2)
    }

    private func riderReview(_ fare: MeterFare, stars: Int, matched: Bool) -> String {
        let review = MeterAtlas.passengerReview(for: fare)
        if stars == 5 { return review.delighted }
        if stars >= 4 { return "Thanks for getting me to \(fare.destination). I would call this cab again." }
        if !matched { return review.missed }
        return "We made it. I would have appreciated a little more care along the way."
    }

    private func contractBonus(for projected: MeterCounters) -> Int {
        guard !book.contractPaid, projected.value(shiftGoal.metric) >= shiftGoal.target else { return 0 }
        return shiftGoal.reward
    }

    private func tripReceipt(_ ride: MeterRide, route: MeterRoute, answer: MeterAnswer) -> MeterReceipt {
        let fare = ride.fare
        let matched = ride.suitsPassenger(route)
        let stars = reviewStars(fare: fare, matched: matched, answer: answer)
        let tip = gratuity(fare: fare, stars: stars)
        let fareNet = fare.amount + tip - route.toll
        let feedback = riderReview(fare, stars: stars, matched: matched)
        let minutes = route.minutes + answer.minutes
        func receipt(with bonus: Int) -> MeterReceipt {
            MeterReceipt(id: ride.id, fare: fare, base: fare.amount, tip: tip, toll: route.toll,
                         bonus: bonus, total: fareNet + bonus, stars: stars, routeName: route.name,
                         feedback: feedback, shift: shift, miles: route.miles, minutes: minutes)
        }
        let initial = receipt(with: 0)
        var projected = book.today
        projected.log(initial, road: route.kind)
        let bonus = contractBonus(for: projected)
        return bonus == 0 ? initial : receipt(with: bonus)
    }

    @discardableResult
    func finishRide() -> Bool {
        guard let ride = activeRide, ride.stage == .arrival, let route = ride.route, let answer = ride.answer else {
            return fail("Complete the passenger encounter before closing the meter.")
        }
        let receipt = tripReceipt(ride, route: route, answer: answer)
        book.cash += receipt.total
        book.ratingPoints += receipt.stars
        book.ratingVotes += 1
        book.pendingFleetPay = fleetIncome + drivers * (4 + openDistricts.count)
        book.life.log(receipt, road: route.kind)
        book.today.log(receipt, road: route.kind)
        if receipt.bonus > 0 { book.contractPaid = true }
        book.receipts.insert(receipt, at: 0)
        if book.receipts.count > 240 { book.receipts.removeLast() }
        book.activeRide = nil
        book.lastReceipt = receipt
        rotateBoard()
        return commit("Fare paid. Your receipt is ready.")
    }

    @discardableResult
    func cancelRide() -> Bool {
        guard let ride = activeRide else { return fail("There is no active fare.") }
        if ride.stage != .route {
            book.ratingPoints += 2
            book.ratingVotes += 1
        }
        book.activeRide = nil
        rotateBoard()
        return commit("Ticket returned to dispatch.")
    }

    @discardableResult
    func refreshOffers() -> Bool {
        guard requireParked() else { return false }
        rotateBoard()
        return commit("Three fresh tickets are on the board.")
    }

    @discardableResult
    func clearReceipt() -> Bool {
        book.lastReceipt = nil
        return commit("")
    }

    private func consume(fuel used: Int, wear: Int) {
        var record = vehicle
        record.fuel = max(0, record.fuel - used)
        record.condition = max(0, record.condition - wear)
        book.vehicles[book.carID] = record
    }

    @discardableResult
    func refuel() -> Bool {
        guard requireParked() else { return false }
        guard fuel < 100 else { return fail("The tank is already full.") }
        let cost = refuelPrice
        var record = vehicle
        record.fuel = min(100, max(25, fuel + max(1, cost) * 3))
        guard cost > 0 || fuel < 25 else { return fail("The reserve tank has enough fuel for another fare.") }
        book.cash -= cost
        book.vehicles[book.carID] = record
        return commit("Fuel level is now \(record.fuel)%.")
    }

    @discardableResult
    func service() -> Bool {
        guard requireParked() else { return false }
        guard condition < 100 else { return fail("Your cab is already in top condition.") }
        let cost = servicePrice
        var record = vehicle
        record.condition = min(100, max(25, condition + max(1, cost) * 2))
        guard cost > 0 || condition < 25 else { return fail("Your cab is roadworthy. Complete a fare to fund further repairs.") }
        book.cash -= cost
        book.vehicles[book.carID] = record
        return commit("Vehicle condition is now \(record.condition)%.")
    }

    private func authorizePurchase(_ cost: Int, trips required: Int) -> Bool {
        guard trips >= required else { return fail("Complete \(required) trips to qualify. Your total is \(trips).") }
        guard cash >= cost else { return fail("You need another $\(cost - cash) for this purchase.") }
        return true
    }

    @discardableResult
    func buyCar(_ car: MeterCar) -> Bool {
        guard requireParked(), let model = cars.first(where: { $0.id == car.id }) else { return false }
        guard !ownedCars.contains(model.id) else { return fail("This car is already in your fleet.") }
        guard authorizePurchase(model.price, trips: model.requiredTrips) else { return false }
        book.cash -= model.price
        book.vehicles[model.id] = .factory()
        book.carID = model.id
        return commit("\(model.name) is now your assigned cab.")
    }

    @discardableResult
    func selectCar(_ car: MeterCar) -> Bool {
        guard requireParked() else { return false }
        guard ownedCars.contains(car.id) else { return fail("Buy this cab before assigning it.") }
        book.carID = car.id
        return commit("\(currentCar.name) is ready.")
    }

    @discardableResult
    func unlock(_ district: MeterDistrict) -> Bool {
        guard requireParked(), let permit = districts.first(where: { $0.id == district.id }) else { return false }
        guard !openDistricts.contains(permit.id) else { return fail("You already hold this district permit.") }
        guard authorizePurchase(permit.price, trips: permit.requiredTrips) else { return false }
        book.cash -= permit.price
        book.districts.append(permit.id)
        moveDesk(to: permit.id)
        return commit("Permit issued. You are working \(permit.name).")
    }

    @discardableResult
    func selectDistrict(_ district: MeterDistrict) -> Bool {
        guard requireParked() else { return false }
        guard openDistricts.contains(district.id) else { return fail("This district needs a permit.") }
        moveDesk(to: district.id)
        return commit("Now taking \(currentDistrict.name) fares.")
    }

    private func moveDesk(to id: String) {
        book.districtID = id
        traffic = .morning()
        rotateBoard()
    }

    @discardableResult
    func hireDriver() -> Bool {
        guard requireParked() else { return false }
        guard drivers < ownedCars.count - 1 else { return fail("Buy a spare cab so your new driver has a vehicle.") }
        guard authorizePurchase(driverPrice, trips: 0) else { return false }
        book.cash -= driverPrice
        book.drivers += 1
        return commit("Driver hired. Fleet earnings are paid when you close a shift.")
    }

    @discardableResult
    func endShift() -> Bool {
        guard requireParked() else { return false }
        guard shiftTrips > 0 else { return fail("Complete a fare before closing this shift.") }
        let payout = fleetIncome
        book.cash += payout
        book.pendingFleetPay = 0
        book.shift += 1
        book.today = MeterCounters()
        book.contractPaid = false
        let options = MeterAtlas.contracts(in: currentDistrict.id)
        book.contractID = options[(shift - 1) % options.count].id
        book.lastReceipt = nil
        rotateBoard()
        return commit("Shift closed. Fleet income: $\(payout).")
    }

    private func rotateBoard() {
        book.market = book.market >= 1_000_000_000 ? 0 : book.market + 1
    }

    private func requireParked() -> Bool {
        activeRide == nil || fail("Close or return the active ticket before visiting the desk.")
    }

    private func fail(_ message: String) -> Bool {
        lastMessage = message
        return false
    }

    private func commit(_ message: String) -> Bool {
        lastMessage = message
        if let data = try? JSONEncoder().encode(book) {
            defaults.set(data, forKey: saveKey)
        }
        return true
    }
}
