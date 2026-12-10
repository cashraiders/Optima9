import SwiftUI

struct MercerDispatchDesk: View {
    let inspectFare: (String) -> Void
    let openGarage: () -> Void
    let openAtlas: () -> Void
    @Environment(MeterStore.self) private var store

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                deskHeading()
                cityPostcard()
                dashboardMeters()
                if let ride = store.activeRide {
                    openDocket(title: "Trip in progress", action: "Resume trip", fare: ride.fare)
                } else if let receipt = store.lastReceipt {
                    openDocket(title: "Trip complete", action: "View receipt", fare: receipt.fare)
                } else {
                    fareBoard()
                }
                shiftAssignment()
            }
            .padding(.horizontal, 18)
            .padding(.bottom, 22)
        }
        .scrollIndicators(.hidden)
    }

    private func deskHeading() -> some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 6) {
                Rectangle().fill(MeterInk.red).frame(width: 18, height: 2)
                MercerFineLabel(text: "SHIFT " + MercerFormat.shift(store.shift) + "  /  OPERATIONS", color: MeterInk.red)
            }
            HStack(alignment: .center) {
                Text("Dispatch Board")
                    .font(MeterType.display(48))
                    .tracking(-1.6)
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)
                    .accessibilityAddTraits(.isHeader)
                Spacer(minLength: 8)
                dutyPill()
            }
        }
        .padding(.top, 17)
        .padding(.bottom, 11)
    }

    private func dutyPill() -> some View {
        HStack(spacing: 5) {
            Circle().fill(MeterInk.red).frame(width: 5, height: 5)
            Text(store.activeRide == nil ? "ON DUTY" : "ON A FARE").font(MeterType.mono(9.5)).tracking(0.4)
        }
        .fixedSize()
        .padding(.horizontal, 8)
        .padding(.vertical, 5)
        .overlay(Capsule().strokeBorder(MeterInk.line))
    }

    private func cityPostcard() -> some View {
        Button(action: openAtlas) {
            ZStack(alignment: .topLeading) {
                Image("MercerDispatchPrint")
                    .resizable()
                    .aspectRatio(2.40, contentMode: .fit)
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 0) {
                    HStack(spacing: 4) {
                        Image(systemName: "scope").font(.system(size: 9, weight: .bold))
                        MercerFineLabel(text: "SERVICE AREA", color: MeterInk.black, size: 8)
                    }
                    Text("PORT\nMERCER")
                        .font(MeterType.display(29))
                        .tracking(-0.9)
                        .lineSpacing(-7)
                        .fixedSize()
                    Text(store.currentDistrict.name.uppercased())
                        .font(MeterType.mono(8))
                        .lineLimit(1)
                        .padding(.horizontal, 5)
                        .padding(.vertical, 2)
                        .foregroundStyle(MeterInk.white)
                        .background(MeterInk.black)
                        .padding(.top, 4)
                }
                .padding(.top, 11)
                .padding(.leading, 12)
            }
            .overlay(Rectangle().strokeBorder(MeterInk.black, lineWidth: 1))
        }
        .buttonStyle(MercerPress())
        .accessibilityLabel("Open city atlas, serving " + store.currentDistrict.name)
    }

    private func dashboardMeters() -> some View {
        HStack(spacing: 0) {
            metric("WALLET", value: MercerFormat.dollars(store.cash), symbol: "banknote")
            meterDivider()
            metric("RATING", value: MercerFormat.rating(store.rating), symbol: "star")
            meterDivider()
            Button(action: openGarage) {
                metric("FUEL", value: "\(store.fuel)%", symbol: "fuelpump")
            }
            .buttonStyle(MercerPress())
            .accessibilityLabel("Fuel \(store.fuel) percent, open garage")
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 9)
        .background(MeterInk.black)
    }

    private func metric(_ title: String, value: String, symbol: String) -> some View {
        HStack(spacing: 7) {
            Image(systemName: symbol).font(.system(size: 14, weight: .medium))
                .foregroundStyle(MeterInk.bright)
            VStack(alignment: .leading, spacing: 0) {
                Text(title).font(MeterType.mono(8.5)).tracking(0.7)
                    .foregroundStyle(MeterInk.paper.opacity(0.8))
                Text(value).font(MeterType.block(23)).foregroundStyle(MeterInk.white)
            }
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .combine)
    }

    private func meterDivider() -> some View {
        Rectangle().fill(MeterInk.paper.opacity(0.22)).frame(width: 1, height: 28)
    }

    private func fareBoard() -> some View {
        VStack(alignment: .leading, spacing: 9) {
            HStack(spacing: 8) {
                Text("Incoming fares").font(MeterType.block(27)).tracking(-0.4)
                    .accessibilityAddTraits(.isHeader)
                Text(MercerFormat.index(store.offers.count))
                    .font(MeterType.mono(10))
                    .padding(.horizontal, 5)
                    .padding(.vertical, 2)
                    .overlay(Rectangle().strokeBorder(MeterInk.line, lineWidth: 0.8))
                Spacer()
                Button(action: refresh) {
                    HStack(spacing: 4) {
                        Image(systemName: "arrow.clockwise").font(.system(size: 11, weight: .semibold))
                        Text("Refresh").font(MeterType.mono(10))
                    }
                    .foregroundStyle(MeterInk.muted)
                    .frame(minHeight: 44)
                    .contentShape(Rectangle())
                }
                .buttonStyle(MercerPress())
                .accessibilityLabel("Refresh incoming fares")
            }
            ForEach(Array(store.offers.enumerated()), id: \.element.id) { entry in
                MercerFareTicket(fare: entry.element, ordinal: entry.offset + 1) {
                    inspectFare(entry.element.id)
                }
            }
        }
        .padding(.top, 10)
    }

    private func refresh() {
        CabFeedback.tick()
        if store.refreshOffers() { MercerCabSpeaker.shared.play(.radio) }
    }

    private func openDocket(title: String, action: String, fare: MeterFare) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                MercerFineLabel(text: title, color: MeterInk.red)
                Spacer()
                Image(systemName: "ticket").foregroundStyle(MeterInk.red)
            }
            Text(fare.destination).font(MeterType.block(32))
            Text(fare.passenger + "  /  " + fare.preference).font(MeterType.body(16))
            MeterPrimaryButton(title: action, systemImage: "arrow.right") { inspectFare(fare.id) }
        }
        .padding(15)
        .background(MeterInk.white)
        .overlay(Rectangle().strokeBorder(MeterInk.line))
        .padding(.top, 18)
    }

    private func shiftAssignment() -> some View {
        let contract = store.shiftGoal
        let progress = min(store.goalProgress, contract.target)
        return VStack(alignment: .leading, spacing: 8) {
            HStack {
                MercerFineLabel(text: "Shift contract", color: MeterInk.red)
                Spacer()
                Image(systemName: "flag.checkered").font(.system(size: 14)).foregroundStyle(MeterInk.red)
            }
            HStack(alignment: .firstTextBaseline) {
                Text(contract.name).font(MeterType.block(25))
                Spacer()
                Text("+\(MercerFormat.dollars(contract.reward))").font(MeterType.mono(13))
            }
            Text(contract.detail).font(MeterType.body(15)).foregroundStyle(MeterInk.muted)
            ProgressView(value: Double(progress), total: Double(max(1, contract.target))).tint(MeterInk.red)
            Text("\(progress) / \(contract.target)").font(MeterType.mono(10))
        }
        .padding(.top, 18)
        .padding(.bottom, 8)
    }
}

struct MercerFareTicket: View {
    let fare: MeterFare
    let ordinal: Int
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 0) {
                HStack(alignment: .center, spacing: 8) {
                    VStack(alignment: .leading, spacing: 6) {
                        ticketTitle()
                        waypoints()
                    }
                    Spacer(minLength: 2)
                    VStack(alignment: .trailing, spacing: -1) {
                        Text(MercerFormat.dollars(fare.amount))
                            .font(MeterType.display(34)).tracking(-1.2)
                            .foregroundStyle(MeterInk.red)
                        MercerFineLabel(text: "BASE FARE", size: 8)
                    }
                }
                .padding(.horizontal, 13)
                .padding(.top, 10)
                .padding(.bottom, 10)
                MercerDashedRule()
                    .stroke(MeterInk.line, style: StrokeStyle(lineWidth: 0.8, dash: [3,3]))
                    .frame(height: 0.8)
                    .padding(.horizontal, 5)
                ticketFoot()
            }
            .background(MercerTicketPaper().fill(MeterInk.white))
            .overlay(MercerTicketPaper().stroke(MeterInk.line, lineWidth: 0.85))
            .contentShape(Rectangle())
        }
        .buttonStyle(MercerPress())
        .accessibilityLabel("\(fare.passenger), \(fare.pickup) to \(fare.destination), \(fare.amount) dollars. \(fare.preference). View fare.")
        .accessibilityIdentifier("desk.fare.\(ordinal)")
    }

    private func ticketTitle() -> some View {
        HStack(spacing: 5) {
            Image(systemName: fare.vip ? "star.fill" : "ticket.fill")
                .font(.system(size: 10, weight: .regular))
            Text(fare.vip ? "VIP FARE" : "FARE " + MercerFormat.index(ordinal))
                .font(MeterType.mono(9.5)).tracking(0.5)
            Text("/").foregroundStyle(MeterInk.line)
            Text(fare.passenger.uppercased()).font(MeterType.mono(9)).tracking(0.2)
                .foregroundStyle(MeterInk.muted)
        }
        .font(MeterType.mono(10))
        .foregroundStyle(MeterInk.red)
        .lineLimit(1)
        .minimumScaleFactor(0.75)
    }

    private func waypoints() -> some View {
        HStack(spacing: 7) {
            VStack(spacing: 0) {
                Circle().strokeBorder(MeterInk.black, lineWidth: 1.4).frame(width: 6.5, height: 6.5)
                Rectangle().fill(MeterInk.muted).frame(width: 1, height: 14)
                Rectangle().fill(MeterInk.red).frame(width: 6.5, height: 6.5)
            }
            VStack(alignment: .leading, spacing: 1) {
                Text(fare.pickup).font(MeterType.strong(16))
                Text(fare.destination).font(MeterType.strong(16))
            }
            .lineLimit(1)
            .minimumScaleFactor(0.73)
        }
    }

    private func ticketFoot() -> some View {
        HStack(spacing: 5) {
            Image(systemName: preferenceSymbol()).font(.system(size: 10, weight: .semibold))
            Text(fare.preference)
                .font(MeterType.mono(9.5))
            Spacer(minLength: 4)
            Text(MercerFormat.miles(fare.miles) + "  ·  \(fare.minutes) min")
                .font(MeterType.mono(9.5))
            ZStack {
                Circle().fill(MeterInk.black)
                Image(systemName: "arrow.up.right").font(.system(size: 9, weight: .bold)).foregroundStyle(MeterInk.white)
            }.frame(width: 17, height: 17).padding(.leading, 3)
        }
        .padding(.horizontal, 13)
        .frame(height: 34)
        .foregroundStyle(MeterInk.muted)
    }

    private func preferenceSymbol() -> String {
        switch fare.need {
        case .calm: "speaker.slash"
        case .social: "bubble.left.and.bubble.right"
        case .scenic: "mountain.2"
        case .thrifty: "banknote"
        case .smooth: "water.waves"
        case .prompt: "bolt"
        case .traffic: "arrow.triangle.branch"
        }
    }
}
