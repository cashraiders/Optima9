import SwiftUI

struct CabHistoryScreen: View {
    @Environment(MeterStore.self) private var store
    @State private var showBadges = false
    @State private var closeShift = false
    @State private var openReceipt: MeterReceipt?
    @State private var selectedPeriod = CabLedgerPeriod.lifetime
    @State private var notice: CabAlertNote?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                CabPageHeading(label: "Driver records / Fare ledger", title: "Logbook")
                currentShift()
                goalPanel()
                historyLedger()
                badgeDirectory()
            }
            .padding(.horizontal, 20)
            .padding(.top, 19)
            .padding(.bottom, 24)
        }
        .scrollIndicators(.hidden)
        .foregroundStyle(MeterInk.black)
        .background(MeterInk.paper)
        .sheet(item: $openReceipt) { receipt in receiptSheet(receipt) }
        .sheet(isPresented: $showBadges) { CabHonorsSheet() }
        .confirmationDialog("Close shift \(CabPrintFormat.serial(store.shift))?", isPresented: $closeShift, titleVisibility: .visible) {
            Button("Close shift", action: settleShift)
            Button("Keep working", role: .cancel) {}
        } message: {
            Text("Settle your fleet income and start a fresh shift with a new contract.")
        }
        .alert(item: $notice) { n in Alert(title: Text(n.title), message: Text(n.message)) }
    }

    private func currentShift() -> some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    CabKicker(text: "Current shift", ink: MeterInk.paper)
                    Text("NO. " + CabPrintFormat.serial(store.shift))
                        .font(MeterType.display(48)).foregroundStyle(MeterInk.paper)
                }
                Spacer()
                Image(systemName: "book.closed")
                    .font(.system(size: 28, weight: .regular))
                    .foregroundStyle(MeterInk.paper.opacity(0.82))
            }
            HStack(spacing: 8) {
                shiftFact("Fares", String(store.shiftTrips))
                shiftFact("Earned", CabPrintFormat.dollars(store.shiftEarned))
                shiftFact("Mileage", CabPrintFormat.distance(store.shiftMiles))
            }
        }
        .padding(15)
        .background(MeterInk.black)
        .overlay(alignment: .leading) { Rectangle().fill(MeterInk.red).frame(width: 4) }
    }

    private func shiftFact(_ name: String, _ amount: String) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            CabKicker(text: name, ink: MeterInk.paper.opacity(0.75))
            Text(amount).font(MeterType.mono(15)).foregroundStyle(MeterInk.paper)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }

    private func goalPanel() -> some View {
        let goal = store.shiftGoal
        return VStack(alignment: .leading, spacing: 9) {
            CabSectionHead(title: "Shift contract", aside: CabPrintFormat.dollars(goal.reward) + " bonus")
            Text(goal.name).font(MeterType.body(19))
            Text(goal.detail).font(MeterType.body(15)).foregroundStyle(MeterInk.muted)
            HStack(spacing: 10) {
                CabMeterBar(progress: store.goalProgress, target: goal.target)
                Text("\(min(store.goalProgress, goal.target)) / \(goal.target)")
                    .font(MeterType.mono(12))
            }
            CabOutlineButton(title: "Close shift", symbol: "checkmark.rectangle", action: { closeShift = true })
                .padding(.top, 3)
        }
    }

    private func historyLedger() -> some View {
        VStack(alignment: .leading, spacing: 0) {
            CabSectionHead(title: "Fare receipts", aside: "\(store.trips) lifetime")
            periodControl()
            let receipts = matchingReceipts()
            if receipts.isEmpty {
                VStack(alignment: .leading, spacing: 4) {
                    Text("No receipts \(selectedPeriod == .lifetime ? "yet" : "this shift").")
                        .font(MeterType.body(17))
                    Text("Drop off a passenger to file a receipt.")
                        .font(MeterType.body(14)).foregroundStyle(MeterInk.muted)
                }
                .padding(.vertical, 16)
            } else {
                ForEach(receipts) { receipt in
                    Button { openReceipt = receipt } label: { receiptRow(receipt) }.buttonStyle(.plain)
                }
            }
        }
    }

    private func periodControl() -> some View {
        HStack(spacing: 0) {
            ForEach(CabLedgerPeriod.allCases, id: \.self) { period in
                Button(action: { selectedPeriod = period }) {
                    Text(period.rawValue.uppercased())
                        .font(MeterType.mono(10))
                        .foregroundStyle(selectedPeriod == period ? MeterInk.paper : MeterInk.black)
                        .padding(.horizontal, 9)
                        .frame(minHeight: 44)
                        .background(selectedPeriod == period ? MeterInk.black : MeterInk.paper)
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(selectedPeriod == period ? .isSelected : [])
            }
        }
        .overlay { Rectangle().strokeBorder(MeterInk.black) }
        .padding(.top, 11)
    }

    private func matchingReceipts() -> [MeterReceipt] {
        switch selectedPeriod {
        case .lifetime: return store.history
        case .shift: return store.history.filter { $0.shift == store.shift }
        }
    }

    private func receiptRow(_ receipt: MeterReceipt) -> some View {
        HStack(alignment: .center, spacing: 10) {
            VStack(alignment: .leading, spacing: 4) {
                Text(receipt.fare.passenger).font(MeterType.body(17))
                Text(receipt.fare.destination)
                    .font(MeterType.body(14)).foregroundStyle(MeterInk.muted)
            }
            Spacer(minLength: 3)
            Text(CabPrintFormat.dollars(receipt.total)).font(MeterType.display(26))
            Image(systemName: "chevron.right").font(.system(size: 11, weight: .bold))
        }
        .padding(.vertical, 12)
        .contentShape(Rectangle())
        .overlay(alignment: .bottom) { Rectangle().fill(MeterInk.line).frame(height: 1) }
    }

    private func badgeDirectory() -> some View {
        VStack(alignment: .leading, spacing: 12) {
            CabSectionHead(title: "Driver honors", aside: "\(store.earnedBadges.count) / \(store.badges.count) earned")
            CabOutlineButton(title: "View honors", symbol: "rosette", action: { showBadges = true })
        }
    }

    private func receiptSheet(_ receipt: MeterReceipt) -> some View {
        VStack(spacing: 0) {
            CabSheetBar(title: "Driver records / Filed receipt")
            ScrollView {
                CabReceiptPrint(receipt: receipt).padding(20)
            }
        }
        .background(MeterInk.paper.ignoresSafeArea())
        .foregroundStyle(MeterInk.black)
        .preferredColorScheme(.light)
    }

    private func settleShift() {
        let oldShift = store.shift
        let income = store.fleetIncome
        if store.endShift() {
            CabFeedback.earned()
            let prefix = "Shift \(CabPrintFormat.serial(oldShift)) is on file."
            let pay = income == 0 ? "" : " Fleet income of \(CabPrintFormat.dollars(income)) was added to your funds."
            notice = CabAlertNote(title: "Shift closed", message: prefix + pay)
        } else {
            notice = CabAlertNote(title: "Dispatch office", message: store.lastMessage)
        }
    }
}

private enum CabLedgerPeriod: String, CaseIterable {
    case lifetime = "All shifts"
    case shift = "This shift"
}

struct CabMeterBar: View {
    var progress: Int
    var target: Int

    var body: some View {
        GeometryReader { frame in
            ZStack(alignment: .leading) {
                Rectangle().fill(MeterInk.line)
                Rectangle().fill(MeterInk.red).frame(width: frame.size.width * fraction())
            }
        }
        .frame(height: 5)
        .accessibilityHidden(true)
    }

    private func fraction() -> CGFloat {
        min(1, max(0, CGFloat(progress) / CGFloat(max(1, target))))
    }
}

struct CabHonorsSheet: View {
    @Environment(MeterStore.self) private var store

    var body: some View {
        VStack(spacing: 0) {
            CabSheetBar(title: "Driver records / Honors")
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 0) {
                    CabPageHeading(label: "\(store.earnedBadges.count) of \(store.badges.count) earned", title: "Driver honors")
                        .padding(.bottom, 15)
                    ForEach(store.badges) { badge in badgeRow(badge) }
                }
                .padding(20)
            }
        }
        .foregroundStyle(MeterInk.black)
        .background(MeterInk.paper.ignoresSafeArea())
        .preferredColorScheme(.light)
    }

    private func badgeRow(_ badge: MeterBadge) -> some View {
        let progress = min(store.progress(for: badge), badge.target)
        let earned = progress >= badge.target
        return HStack(alignment: .top, spacing: 12) {
            Image(systemName: earned ? "rosette" : "seal")
                .font(.system(size: 24, weight: .medium))
                .foregroundStyle(earned ? MeterInk.red : MeterInk.muted)
                .frame(width: 28)
            VStack(alignment: .leading, spacing: 5) {
                Text(badge.name).font(MeterType.body(17))
                Text(badge.detail).font(MeterType.body(14)).foregroundStyle(MeterInk.muted)
                HStack(spacing: 12) {
                    CabMeterBar(progress: progress, target: badge.target)
                    CabKicker(text: earned ? "Earned" : "\(progress) / \(badge.target)", ink: earned ? MeterInk.red : MeterInk.muted)
                }
            }
        }
        .padding(.vertical, 13)
        .overlay(alignment: .bottom) { Rectangle().fill(MeterInk.line).frame(height: 1) }
        .accessibilityElement(children: .combine)
    }
}
