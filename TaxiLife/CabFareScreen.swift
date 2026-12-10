import SwiftUI

struct CabFareScreen: View {
    @Environment(MeterStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    var fareID: String
    @State private var selectedRouteID: String?
    @State private var cancellation = false
    @State private var notice: CabAlertNote?

    var body: some View {
        VStack(spacing: 0) {
            CabSheetBar(title: "Dispatch office / " + currentForm)
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    if let trip = store.activeRide, trip.fare.id == fareID {
                        tripPage(trip)
                    } else if let receipt = store.lastReceipt, receipt.fare.id == fareID {
                        CabReceiptPrint(receipt: receipt)
                        MeterPrimaryButton(title: "Back to dispatch", systemImage: "arrow.right", action: closeReceipt)
                    } else if let fare = store.offers.first(where: { $0.id == fareID }) {
                        briefing(fare)
                    } else {
                        CabPageHeading(label: "Dispatch", title: "Call cleared")
                        Text("The board has changed. Check dispatch for the next available passenger.")
                            .font(MeterType.body(17))
                        MeterPrimaryButton(title: "Return to dispatch", systemImage: "arrow.right", action: { dismiss() })
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(20)
            }
            .scrollIndicators(.hidden)
            .id(currentForm)
        }
        .background(MeterInk.paper.ignoresSafeArea())
        .foregroundStyle(MeterInk.black)
        .preferredColorScheme(.light)
        .alert(item: $notice) { notice in
            Alert(title: Text(notice.title), message: Text(notice.message))
        }
        .confirmationDialog("Cancel this fare?", isPresented: $cancellation, titleVisibility: .visible) {
            Button("Cancel fare", role: .destructive, action: confirmCancellation)
            Button("Keep driving", role: .cancel) {}
        } message: {
            Text(cancellationMessage())
        }
    }

    private var currentForm: String {
        if let ride = store.activeRide, ride.fare.id == fareID {
            switch ride.stage {
            case .route: return "Route sheet"
            case .encounter: return "On the road"
            case .arrival: return "Drop-off"
            }
        }
        if store.lastReceipt?.fare.id == fareID { return "Trip receipt" }
        return "Fare request"
    }

    @ViewBuilder
    private func briefing(_ fare: MeterFare) -> some View {
        CabPageHeading(label: fare.vip ? "VIP passenger" : "Passenger request", title: fare.passenger)
        fareIdentification(fare)
        passengerNote(fare)
        CabEndpointPair(origin: fare.pickup, destination: fare.destination)
        if !fare.pickupNote.isEmpty {
            Label(fare.pickupNote, systemImage: "mappin.circle")
                .font(MeterType.body(14))
                .foregroundStyle(MeterInk.muted)
        }
        HStack(spacing: 12) {
            CabFact(title: "Fare", value: CabPrintFormat.dollars(fare.amount))
            CabFact(title: "Distance", value: CabPrintFormat.distance(fare.miles))
            CabFact(title: "Estimate", value: "\(fare.minutes) min")
        }
        MeterPrimaryButton(title: "Accept fare", systemImage: "arrow.right", action: { accept(fare) })
    }

    private func fareIdentification(_ fare: MeterFare) -> some View {
        ZStack(alignment: .bottomLeading) {
            MeterRouteMap(fare: fare)
            Text((fare.dropZone.isEmpty ? "Port Mercer" : fare.dropZone).uppercased())
                .font(MeterType.mono(10))
                .foregroundStyle(MeterInk.paper)
                .padding(.horizontal, 7)
                .padding(.vertical, 4)
                .background(MeterInk.black)
                .padding(8)
        }
        .frame(height: 126)
        .overlay { Rectangle().strokeBorder(MeterInk.line) }
        .accessibilityHidden(true)
    }

    private func passengerNote(_ fare: MeterFare) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            CabKicker(text: fare.preference, ink: MeterInk.red)
            Text("“\(fare.quote)”")
                .font(MeterType.body(19))
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.leading, 12)
        .overlay(alignment: .leading) { Rectangle().fill(MeterInk.red).frame(width: 3) }
    }

    @ViewBuilder
    private func tripPage(_ ride: MeterRide) -> some View {
        switch ride.stage {
        case .route: routePage(ride)
        case .encounter: encounterPage(ride)
        case .arrival: arrivalPage(ride)
        }
        cancelControl()
    }

    @ViewBuilder
    private func routePage(_ ride: MeterRide) -> some View {
        CabPageHeading(label: "01 / 03   •   " + ride.fare.passenger, title: "Pick a route")
        passengerNote(ride.fare)
        if let chosen = resolvedRoute(ride) {
            CabTripMap(ride: ride, route: chosen, progress: 0)
            VStack(spacing: 8) {
                ForEach(Array(ride.routes.enumerated()), id: \.element.id) { index, route in
                    CabChoiceTile(index: index, title: route.name, detail: route.detail,
                                  footnote: routeDetail(route), selected: route.id == chosen.id) {
                        previewRoute(route)
                    }
                    .accessibilityIdentifier("ride.route.\(index)")
                }
            }
            MeterPrimaryButton(title: "Start trip", systemImage: "steeringwheel", action: { start(chosen) })
        }
    }

    @ViewBuilder
    private func encounterPage(_ ride: MeterRide) -> some View {
        if let event = ride.event {
            CabPageHeading(label: "02 / 03   •   " + ride.fare.passenger, title: "On the road")
            CabTripMap(ride: ride, route: ride.route, progress: 0.57)
            VStack(alignment: .leading, spacing: 7) {
                Text(event.title.uppercased())
                    .font(MeterType.display(30))
                    .accessibilityAddTraits(.isHeader)
                Text(event.detail).font(MeterType.body(17))
            }
            VStack(alignment: .leading, spacing: 7) {
                CabKicker(text: "Your call", ink: MeterInk.red)
                ForEach(Array(event.choices.enumerated()), id: \.offset) { index, choice in
                    Button { respond(index) } label: {
                        HStack(alignment: .firstTextBaseline, spacing: 12) {
                            Text(String(format: "%02d", index + 1))
                                .font(MeterType.mono(12)).foregroundStyle(MeterInk.red)
                            Text(choice).font(MeterType.body(16))
                            Spacer(minLength: 4)
                            Image(systemName: "arrow.up.right").font(.system(size: 12, weight: .semibold))
                        }
                        .multilineTextAlignment(.leading)
                        .padding(14)
                        .frame(maxWidth: .infinity, minHeight: 47, alignment: .leading)
                        .overlay { Rectangle().strokeBorder(MeterInk.black) }
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("ride.choice.\(index)")
                }
            }
        }
    }

    @ViewBuilder
    private func arrivalPage(_ ride: MeterRide) -> some View {
        CabPageHeading(label: "03 / 03   •   " + ride.fare.passenger, title: "Arriving now")
        CabTripMap(ride: ride, route: ride.route, progress: 1)
        if !ride.outcome.isEmpty {
            VStack(alignment: .leading, spacing: 6) {
                CabKicker(text: "Passenger response", ink: MeterInk.red)
                Text(ride.outcome).font(MeterType.body(18))
            }
        }
        CabEndpointPair(origin: ride.fare.pickup, destination: ride.fare.destination)
        if !ride.fare.dropNote.isEmpty {
            Label(ride.fare.dropNote, systemImage: "mappin.circle")
                .font(MeterType.body(14)).foregroundStyle(MeterInk.muted)
        }
        MeterPrimaryButton(title: "Drop off passenger", systemImage: "flag.checkered", action: finish)
    }

    private func cancelControl() -> some View {
        Button(action: { cancellation = true }) {
            Text("Cancel fare").font(MeterType.mono(12))
                .foregroundStyle(MeterInk.muted)
                .frame(maxWidth: .infinity, minHeight: 40)
        }
        .buttonStyle(.plain)
    }

    private func resolvedRoute(_ ride: MeterRide) -> MeterRoute? {
        ride.routes.first(where: { $0.id == selectedRouteID }) ?? ride.routes.first
    }

    private func routeDetail(_ route: MeterRoute) -> String {
        let toll = route.toll == 0 ? "No toll" : CabPrintFormat.dollars(route.toll) + " toll"
        let road = route.trafficDelay == 0 ? "Clear roads" : "+\(route.trafficDelay) min traffic"
        return "\(route.minutes) min · " + CabPrintFormat.distance(route.miles) + " · \(route.fuel)% fuel\n" + toll + " · " + road
    }

    private func previewRoute(_ route: MeterRoute) {
        CabFeedback.tick()
        selectedRouteID = route.id
    }

    private func accept(_ fare: MeterFare) {
        apply(store.accept(fare), failureTitle: "Unable to take fare")
    }

    private func start(_ route: MeterRoute) {
        apply(store.chooseRoute(route), failureTitle: "Route unavailable")
    }

    private func respond(_ index: Int) {
        apply(store.respond(index), failureTitle: "Dispatch update")
    }

    private func finish() {
        if store.finishRide() { CabFeedback.earned() }
        else { notice = CabAlertNote(title: "Trip update", message: store.lastMessage) }
    }

    private func apply(_ success: Bool, failureTitle: String) {
        if success { CabFeedback.tick() }
        else { notice = CabAlertNote(title: failureTitle, message: store.lastMessage) }
    }

    private func cancellationMessage() -> String {
        if store.activeRide?.stage == .route {
            return "Return the ticket to dispatch before pickup. You will give up this fare."
        }
        return "Canceling after pickup records a two-star rating. The fuel already used on this route is spent."
    }

    private func confirmCancellation() {
        if store.cancelRide() { dismiss() }
        else { notice = CabAlertNote(title: "Dispatch update", message: store.lastMessage) }
    }

    private func closeReceipt() {
        store.clearReceipt()
        dismiss()
    }
}

struct CabTripMap: View {
    let ride: MeterRide
    var route: MeterRoute?
    var progress: Double
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var displayedProgress: Double = 0

    var body: some View {
        VStack(spacing: 0) {
            MeterRouteMap(fare: ride.fare, route: route, progress: displayedProgress)
                .frame(height: 123)
            HStack(spacing: 9) {
                Image(systemName: progress == 1 ? "flag.checkered" : "location.north.fill")
                Text(ride.fare.destination.uppercased()).lineLimit(2)
                Spacer(minLength: 0)
                if let route = ride.route { Text(CabPrintFormat.distance(route.miles).uppercased()) }
            }
            .font(MeterType.mono(10))
            .foregroundStyle(MeterInk.paper)
            .padding(.horizontal, 10)
            .frame(minHeight: 31)
            .background(MeterInk.black)
        }
        .task(id: progress) { await animateRide() }
    }

    private func animateRide() async {
        guard progress > 0, !reduceMotion else {
            displayedProgress = progress
            return
        }
        displayedProgress = progress > 0.9 ? 0.57 : 0
        do {
            try await Task.sleep(for: .milliseconds(50))
            withAnimation(.easeInOut(duration: 1.65)) { displayedProgress = progress }
        } catch { return }
    }
}

struct CabReceiptPrint: View {
    let receipt: MeterReceipt

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            CabPageHeading(label: "Redline Cab Co.   /   Shift " + CabPrintFormat.serial(receipt.shift), title: "Fare receipt")
            VStack(alignment: .leading, spacing: 14) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 3) {
                        CabKicker(text: "Collected fare", ink: MeterInk.paper)
                        Text(CabPrintFormat.dollars(receipt.total))
                            .font(MeterType.display(62))
                            .foregroundStyle(MeterInk.paper)
                    }
                    Spacer()
                    Image(systemName: "checkmark.seal")
                        .font(.system(size: 35, weight: .regular))
                        .foregroundStyle(MeterInk.paper)
                }
                .padding(15)
                .frame(maxWidth: .infinity)
                .background(MeterInk.red)
                VStack(alignment: .leading, spacing: 4) {
                    CabKicker(text: "Passenger")
                    Text(receipt.fare.passenger.uppercased()).font(MeterType.display(29))
                    Text(receipt.routeName).font(MeterType.body(15)).foregroundStyle(MeterInk.muted)
                    HStack(spacing: 4) {
                        ForEach(0..<5, id: \.self) { i in
                            Image(systemName: i < receipt.stars ? "star.fill" : "star")
                        }
                    }
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(MeterInk.red)
                    .padding(.vertical, 5)
                    .accessibilityLabel("Rating \(receipt.stars) out of five")
                    Text(receipt.feedback).font(MeterType.body(15))
                    dashedRule()
                    CabLedgerLine(label: "Meter fare", value: CabPrintFormat.dollars(receipt.base))
                    CabLedgerLine(label: "Tip", value: CabPrintFormat.dollars(receipt.tip))
                    if receipt.toll > 0 { CabLedgerLine(label: "Road toll", value: "−" + CabPrintFormat.dollars(receipt.toll)) }
                    if receipt.bonus > 0 { CabLedgerLine(label: "Bonus", value: CabPrintFormat.dollars(receipt.bonus)) }
                    dashedRule()
                    CabLedgerLine(label: "Trip total", value: CabPrintFormat.dollars(receipt.total), emphasized: true)
                    CabKicker(text: CabPrintFormat.distance(receipt.miles) + "   /   \(receipt.minutes) minutes")
                }
                .padding(.horizontal, 15)
                .padding(.bottom, 15)
            }
            .overlay { Rectangle().strokeBorder(MeterInk.black, lineWidth: 1) }
        }
    }

    private func dashedRule() -> some View {
        GeometryReader { frame in
            Path { p in
                p.move(to: .zero)
                p.addLine(to: CGPoint(x: frame.size.width, y: 0))
            }
            .stroke(MeterInk.muted, style: StrokeStyle(lineWidth: 1, dash: [3, 3]))
        }
        .frame(height: 1)
        .padding(.top, 8)
    }
}
