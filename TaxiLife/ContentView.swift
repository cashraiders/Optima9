import SwiftUI

enum MercerConsoleTab: String, CaseIterable, Identifiable {
    case dispatch = "Dispatch"
    case garage = "Garage"
    case atlas = "City atlas"
    case log = "Logbook"

    var id: Self { self }

    var symbol: String {
        switch self {
        case .dispatch: "dot.radiowaves.left.and.right"
        case .garage: "car.side"
        case .atlas: "map"
        case .log: "book.closed"
        }
    }
}

private enum MercerPanel: Identifiable {
    case fare(String)
    case settings
    case radio

    var id: String {
        switch self {
        case .fare(let id): "fare-" + id
        case .settings: "settings"
        case .radio: "radio"
        }
    }
}

struct MercerControlRoom: View {
    @State private var store = MeterStore()
    @State private var radio = MercerRadio()
    @State private var tab = MercerConsoleTab.dispatch
    @State private var panel: MercerPanel?
    @State private var isBooting = true
    @AppStorage("mercer.driver.handbookSeen") private var handbookSeen = false
    @Environment(\.scenePhase) private var phase
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        Group {
            if isBooting {
                CabSplashScreen()
            } else if handbookSeen {
                dashboard()
            } else {
                CabOnboardingScreen(onFinish: clockIn)
            }
        }
        .background(MeterInk.paper.ignoresSafeArea())
        .foregroundStyle(MeterInk.black)
        .environment(store)
        .task { await boot() }
        .onChange(of: phase) { _, value in updateRadio(value) }
        .onChange(of: store.currentDistrict.id) { _, _ in tuneRadio() }
        .onChange(of: store.activeRide?.stage) { _, stage in
            if stage == .encounter { MercerCabSpeaker.shared.play(.meter) }
        }
        .onChange(of: store.lastReceipt?.id) { _, id in
            if id != nil { MercerCabSpeaker.shared.play(.receipt) }
        }
        .onChange(of: radio.bulletin) { _, _ in applyTransmission() }
    }

    private func dashboard() -> some View {
        VStack(spacing: 0) {
            masthead()
            Group {
                switch tab {
                case .dispatch: MercerDispatchDesk(inspectFare: inspectFare, openGarage: { navigate(.garage) }, openAtlas: { navigate(.atlas) })
                case .garage: CabGarageScreen()
                case .atlas: CabCityScreen()
                case .log: CabHistoryScreen()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            tabBar()
        }
        .sheet(item: $panel) { item in
            switch item {
            case .settings: CabSettingsScreen()
            case .fare(let id): CabFareScreen(fareID: id)
            case .radio: MercerRadioSheet(radio: radio)
            }
        }
    }

    private func masthead() -> some View {
        HStack(spacing: 8) {
            MercerWordmark()
            Spacer(minLength: 4)
            Button(action: openRadio) {
                HStack(spacing: 5) {
                    Image(systemName: "waveform").font(.system(size: 12, weight: .semibold))
                    Text("Radio").font(MeterType.mono(11))
                }
                .padding(.horizontal, 4)
                .frame(minHeight: 44)
                .contentShape(Rectangle())
            }
            .accessibilityLabel("Dispatch radio")
            .buttonStyle(MercerPress())
            MercerCircleControl(symbol: "gearshape", title: "Settings", action: openSettings)
        }
        .padding(.leading, 19)
        .padding(.trailing, 13)
        .frame(height: 52)
        .overlay(alignment: .bottom) { Rectangle().fill(MeterInk.black).frame(height: 1) }
    }

    private func tabBar() -> some View {
        HStack(spacing: 0) {
            ForEach(MercerConsoleTab.allCases) { item in
                Button { navigate(item) } label: {
                    VStack(spacing: 4) {
                        Image(systemName: item.symbol)
                            .font(.system(size: 19, weight: tab == item ? .bold : .regular))
                            .frame(height: 24)
                        Text(item.rawValue)
                            .font(MeterType.mono(10))
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 51)
                    .contentShape(Rectangle())
                }
                .accessibilityAddTraits(item == tab ? .isSelected : [])
                .accessibilityIdentifier("tab." + item.rawValue)
                .foregroundStyle(tab == item ? MeterInk.red : MeterInk.muted)
                .buttonStyle(MercerPress())
            }
        }
        .padding(.top, 5)
        .padding(.horizontal, 9)
        .padding(.bottom, 1)
        .background(MeterInk.paper.ignoresSafeArea(edges: .bottom))
        .overlay(alignment: .top) { Rectangle().fill(MeterInk.black).frame(height: 1) }
    }

    private func navigate(_ destination: MercerConsoleTab) {
        CabFeedback.tick()
        tab = destination
    }

    private func openRadio() { panel = .radio }
    private func openSettings() { panel = .settings }
    private func inspectFare(_ id: String) { panel = .fare(id) }

    private func clockIn() {
        MercerCabSpeaker.shared.play(.radio)
        withAnimation(reduceMotion ? nil : .easeOut(duration: 0.18)) { handbookSeen = true }
    }

    private func boot() async {
        updateRadio(phase)
        try? await Task.sleep(for: .milliseconds(1000))
        guard !Task.isCancelled else { return }
        withAnimation(reduceMotion ? nil : .easeOut(duration: 0.2)) { isBooting = false }
    }

    private func updateRadio(_ value: ScenePhase) {
        switch value {
        case .active: radio.start(); tuneRadio()
        case .background: radio.stop()
        default: break
        }
    }

    private func tuneRadio() {
        radio.tune(district: store.currentDistrict.name)
        applyTransmission()
    }

    private func applyTransmission() {
        let signal = radio.bulletin
        guard signal.districtID == store.currentDistrict.id else { return }
        store.applyBulletin(signal.id, districtID: signal.districtID, fareBonus: signal.fareBonus,
                            headline: signal.headline, delayMinutes: signal.delayMinutes)
    }
}
