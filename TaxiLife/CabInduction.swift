import SwiftUI
import StoreKit
import UIKit

@MainActor
enum CabFeedback {
    static func tick() {
        guard UserDefaults.standard.object(forKey: "redline.cab.feedback") as? Bool ?? true else { return }
        UISelectionFeedbackGenerator().selectionChanged()
    }

    static func earned() {
        guard UserDefaults.standard.object(forKey: "redline.cab.feedback") as? Bool ?? true else { return }
        UINotificationFeedbackGenerator().notificationOccurred(.success)
    }
}

struct CabSplashScreen: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        ZStack {
            MeterInk.red.ignoresSafeArea()
            VStack(spacing: 0) {
                Spacer()
                Image(systemName: "steeringwheel")
                    .font(.system(size: 48, weight: .semibold))
                    .padding(.bottom, 14)
                Text("REDLINE")
                    .font(MeterType.display(81))
                    .minimumScaleFactor(0.7)
                Text("C A B   C O.")
                    .font(MeterType.mono(18))
                Spacer()
                TimelineView(.animation(minimumInterval: 0.13, paused: reduceMotion)) { timeline in
                    loadingStrip(timeline.date)
                }
                .frame(width: 132, height: 8)
                Text("TUNING DISPATCH")
                    .font(MeterType.mono(10))
                    .tracking(1.0)
                    .padding(.top, 10)
                    .padding(.bottom, 34)
            }
            .foregroundStyle(MeterInk.paper)
            .padding(.horizontal, 28)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Redline Cab Company. Loading dispatch.")
    }

    private func loadingStrip(_ date: Date) -> some View {
        let phase = reduceMotion ? 5 : Int(date.timeIntervalSinceReferenceDate * 8) % 12
        return HStack(spacing: 3) {
            ForEach(0..<12, id: \.self) { cell in
                Rectangle().fill(MeterInk.paper.opacity((cell + 12 - phase) % 12 < 5 ? 1 : 0.33))
            }
        }
    }
}

private enum CabHandbookPage: Int, CaseIterable, Identifiable {
    case license, dispatch, fleet
    var id: Int { rawValue }

    var heading: String {
        switch self {
        case .license: "TAKE THE WHEEL."
        case .dispatch: "READ THE FARE."
        case .fleet: "BUILD A FLEET."
        }
    }

    var label: String {
        switch self {
        case .license: "Driver orientation"
        case .dispatch: "Dispatch procedure"
        case .fleet: "Owner operations"
        }
    }

    var message: String {
        switch self {
        case .license: "Your first cab is waiting in Downtown. Clock in, take a call and learn the streets of Port Mercer."
        case .dispatch: "Listen to your passenger before choosing a route. Time, tolls and a little conversation can change your tip."
        case .fleet: "Keep fuel in the tank and your cab in shape. Spend your fares on district permits, new cars and drivers of your own."
        }
    }

    var symbol: String {
        switch self {
        case .license: "steeringwheel"
        case .dispatch: "point.topleft.down.to.point.bottomright.curvepath"
        case .fleet: "wrench.and.screwdriver"
        }
    }
}

struct CabOnboardingScreen: View {
    var onFinish: () -> Void
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var page: CabHandbookPage = .license

    var body: some View {
        GeometryReader { frame in
            VStack(spacing: 0) {
                masthead()
                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        VStack(alignment: .leading, spacing: 10) {
                            CabKicker(text: "Port Mercer  /  Driver’s handbook", ink: MeterInk.red)
                            Text(page.heading)
                                .font(MeterType.display(min(69, frame.size.width * 0.164)))
                                .lineLimit(1)
                                .minimumScaleFactor(0.68)
                                .foregroundStyle(MeterInk.black)
                                .accessibilityAddTraits(.isHeader)
                        }
                        .padding(.top, frame.size.height < 625 ? 16 : 29)
                        .padding(.bottom, 16)
                        illustration(height: (frame.size.width - 42) * 2 / 3)
                            .padding(.bottom, 20)
                        HStack(alignment: .firstTextBaseline, spacing: 8) {
                            Text(String(format: "%02d", page.rawValue + 1))
                                .font(MeterType.mono(13)).foregroundStyle(MeterInk.red)
                            Rectangle().fill(MeterInk.red).frame(width: 17, height: 1)
                                .alignmentGuide(.firstTextBaseline) { d in d[.bottom] + 4 }
                            Text(page.label.uppercased())
                                .font(MeterType.mono(12)).foregroundStyle(MeterInk.black)
                        }
                        Text(page.message)
                            .font(MeterType.body(18))
                            .foregroundStyle(MeterInk.black)
                            .lineSpacing(3)
                            .padding(.top, 10)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 21)
                    .padding(.bottom, 20)
                }
                .scrollIndicators(.hidden)
                .id(page)
                controlBar()
            }
        }
        .background(MeterInk.paper.ignoresSafeArea())
        .preferredColorScheme(.light)
    }

    private func masthead() -> some View {
        HStack(spacing: 8) {
            MercerWordmark()
            Spacer()
            Button("Skip", action: onFinish)
                .font(MeterType.mono(12))
                .foregroundStyle(MeterInk.muted)
                .frame(minWidth: 48, minHeight: 44, alignment: .trailing)
                .accessibilityLabel("Skip handbook")
                .accessibilityIdentifier("Skip")
        }
        .padding(.horizontal, 21)
        .frame(minHeight: 54)
        .overlay(alignment: .bottom) { Rectangle().fill(MeterInk.black).frame(height: 1.4) }
    }

    private func illustration(height: CGFloat) -> some View {
        VStack(spacing: 0) {
            ZStack {
                switch page {
                case .license:
                    MeterCabArt().frame(maxWidth: .infinity, maxHeight: .infinity)
                case .dispatch:
                    CabStreetPlan()
                case .fleet:
                    CabFleetBlueprint()
                }
            }
            .frame(height: height)
            HStack {
                Image(systemName: page.symbol)
                Text(page == .dispatch ? "ROUTE PLANNING" : page == .fleet ? "SERVICE DEPARTMENT" : "PORT MERCER MOTOR POOL")
                Spacer()
                Text(String(format: "PL. %02d", page.rawValue + 1))
            }
            .font(MeterType.mono(10))
            .tracking(0.4)
            .foregroundStyle(MeterInk.paper)
            .padding(.horizontal, 10)
            .frame(height: 26)
            .background(MeterInk.black)
        }
        .overlay { Rectangle().strokeBorder(MeterInk.black, lineWidth: 1) }
        .accessibilityHidden(true)
    }

    private func controlBar() -> some View {
        VStack(spacing: 11) {
            HStack(spacing: 5) {
                ForEach(CabHandbookPage.allCases) { entry in
                    Rectangle()
                        .fill(entry.rawValue <= page.rawValue ? MeterInk.red : MeterInk.line)
                        .frame(maxWidth: .infinity)
                        .frame(height: 3)
                }
            }
            .accessibilityLabel("Page \(page.rawValue + 1) of 3")
            HStack(spacing: 8) {
                if page != .license {
                    Button(action: back) {
                        Image(systemName: "arrow.left")
                            .foregroundStyle(MeterInk.black)
                            .frame(width: 47, height: 47)
                            .overlay { Rectangle().strokeBorder(MeterInk.black) }
                    }
                    .accessibilityLabel("Previous page")
                }
                MeterPrimaryButton(title: page == .fleet ? "Clock in" : "Continue", systemImage: "arrow.right", action: advance)
            }
        }
        .padding(.horizontal, 21)
        .padding(.top, 5)
        .padding(.bottom, 9)
    }

    private func advance() {
        CabFeedback.tick()
        if let next = CabHandbookPage(rawValue: page.rawValue + 1) {
            switchTo(next)
        } else {
            onFinish()
        }
    }

    private func back() {
        if let previous = CabHandbookPage(rawValue: page.rawValue - 1) { switchTo(previous) }
    }

    private func switchTo(_ next: CabHandbookPage) {
        withAnimation(reduceMotion ? nil : .easeInOut(duration: 0.2)) { page = next }
    }
}

struct CabFleetBlueprint: View {
    var body: some View {
        ZStack {
            MeterInk.red
            Canvas { context, canvas in
                guard canvas.width > 0, canvas.height > 0 else { return }
                let column = canvas.width / 18
                for index in 0...18 {
                    let x = CGFloat(index) * column
                    var grid = Path()
                    grid.move(to: CGPoint(x: x, y: 0))
                    grid.addLine(to: CGPoint(x: x, y: canvas.height))
                    context.stroke(grid, with: .color(MeterInk.paper.opacity(0.16)), lineWidth: 0.5)
                }
                for index in 0...Int(canvas.height / column) {
                    let y = CGFloat(index) * column
                    var row = Path()
                    row.move(to: CGPoint(x: 0, y: y))
                    row.addLine(to: CGPoint(x: canvas.width, y: y))
                    context.stroke(row, with: .color(MeterInk.paper.opacity(0.16)), lineWidth: 0.5)
                }
                drawWheel(&context, canvas)
            }
        }
        .clipped()
        .accessibilityHidden(true)
    }

    private func drawWheel(_ context: inout GraphicsContext, _ size: CGSize) {
        let radius = min(size.width * 0.29, size.height * 0.41)
        context.translateBy(x: size.width / 2, y: size.height / 2)
        for (fraction, width) in [(1.0, 4.0), (0.91, 1.2), (0.72, 4.0), (0.64, 1.0), (0.18, 3.0)] {
            let r = radius * fraction
            let ring = Path(ellipseIn: CGRect(x: -r, y: -r, width: r * 2, height: r * 2))
            context.stroke(ring, with: .color(MeterInk.paper), lineWidth: width)
        }
        for index in 0..<18 {
            var spoke = context
            spoke.rotate(by: .degrees(Double(index) * 20))
            var line = Path()
            line.move(to: CGPoint(x: radius * 0.26, y: 0))
            line.addLine(to: CGPoint(x: radius * 0.60, y: radius * 0.08))
            spoke.stroke(line, with: .color(MeterInk.paper), lineWidth: radius * 0.045)
        }
    }
}

struct CabSettingsScreen: View {
    private static let privacyPolicyURL = URL(string: "https://storepal.app/taxi-lifes/privacy")!
    @Environment(\.openURL) private var openURL
    @Environment(\.requestReview) private var requestReview
    @AppStorage("redline.cab.feedback") private var feedback = true
    @AppStorage("mercer.cab.sound.enabled") private var sound = true
    @State private var replaying = false

    var body: some View {
        VStack(spacing: 0) {
            CabSheetBar(title: "Redline Cab Co. / Driver desk")
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    CabPageHeading(label: "Driver desk", title: "Settings")
                    VStack(alignment: .leading, spacing: 0) {
                        CabSectionHead(title: "Preferences")
                        Toggle(isOn: $feedback) {
                            Label("Haptic feedback", systemImage: "waveform.path")
                                .font(MeterType.body(17))
                        }
                        .tint(MeterInk.red)
                        .padding(.vertical, 12)
                        .onChange(of: feedback) { _, value in
                            if value { CabFeedback.tick() }
                        }
                        Divider()
                        Toggle(isOn: $sound) {
                            Label("Cab sound effects", systemImage: "speaker.wave.2")
                                .font(MeterType.body(17))
                        }
                        .tint(MeterInk.red)
                        .padding(.vertical, 12)
                        .onChange(of: sound) { _, value in
                            if value { MercerCabSpeaker.shared.play(.radio) }
                        }
                        Divider()
                    }
                    VStack(alignment: .leading, spacing: 0) {
                        CabSectionHead(title: "Driver resources")
                        settingsRow("Driver’s handbook", "book.closed", action: openHandbook)
                        settingsRow("Rate App", "star", action: rateApp)
                        settingsRow("Privacy Policy", "hand.raised") {
                            openURL(Self.privacyPolicyURL)
                        }
                        .accessibilityAddTraits(.isLink)
                    }
                    VStack(alignment: .leading, spacing: 9) {
                        MeterCheckStrip().frame(width: 55, height: 12)
                        Text("REDLINE CAB CO.").font(MeterType.display(26))
                        CabKicker(text: "Port Mercer  /  Version \(versionText())")
                    }
                    .padding(.top, 8)
                }
                .foregroundStyle(MeterInk.black)
                .padding(20)
            }
        }
        .background(MeterInk.paper.ignoresSafeArea())
        .preferredColorScheme(.light)
        .fullScreenCover(isPresented: $replaying) {
            CabOnboardingScreen { replaying = false }
        }
    }

    private func settingsRow(_ title: String, _ symbol: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Image(systemName: symbol).frame(width: 23)
                Text(title).font(MeterType.body(17))
                Spacer()
                Image(systemName: "chevron.right").font(.system(size: 13, weight: .semibold))
            }
            .frame(minHeight: 52)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .overlay(alignment: .bottom) { Rectangle().fill(MeterInk.line).frame(height: 1) }
    }

    private func openHandbook() {
        replaying = true
    }

    private func rateApp() {
        requestReview()
    }

    private func versionText() -> String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }
}
