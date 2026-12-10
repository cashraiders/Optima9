import SwiftUI

struct MercerRadioSheet: View {
    let radio: MercerRadio
    @Environment(MeterStore.self) private var store
    @State private var checkedAt: Date?
    @State private var dialing = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        VStack(spacing: 0) {
            CabSheetBar(title: "Redline Cab Co. / Communications")
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    CabPageHeading(label: "Port Mercer / District channel", title: "Dispatch radio")
                    receiverFace()
                    transmission()
                    readouts()
                    MeterPrimaryButton(title: "Check frequency", systemImage: "waveform", action: requestSignal)
                    if let checkedAt {
                        Text("Frequency checked at " + checkedAt.formatted(date: .omitted, time: .standard))
                            .font(MeterType.mono(10))
                            .foregroundStyle(MeterInk.muted)
                    }
                }
                .padding(20)
            }
        }
        .background(MeterInk.paper.ignoresSafeArea())
        .foregroundStyle(MeterInk.black)
        .preferredColorScheme(.light)
        .task(id: dialing) {
            guard dialing else { return }
            try? await Task.sleep(for: .milliseconds(480))
            if !Task.isCancelled { dialing = false }
        }
    }

    private func channelIndex() -> Int {
        store.districts.firstIndex { $0.id == radio.bulletin.districtID } ?? 0
    }

    private func receiverFace() -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .firstTextBaseline) {
                Text("MERCER BAND").font(MeterType.display(25)).tracking(-0.4)
                Spacer()
                Text("CH. " + MercerFormat.index(channelIndex() + 1)).font(MeterType.mono(13))
                    .foregroundStyle(MeterInk.bright)
            }
            MercerTuningScale(index: channelIndex(), count: store.districts.count, scanning: dialing && !reduceMotion)
                .frame(height: 50)
            HStack {
                Image(systemName: "dot.radiowaves.left.and.right")
                Text(radio.connectionLabel.uppercased())
                Spacer()
                MeterCheckStrip().frame(width: 30, height: 8)
            }
            .font(MeterType.mono(10))
        }
        .padding(15)
        .foregroundStyle(MeterInk.paper)
        .background(MeterInk.black)
    }

    private func transmission() -> some View {
        VStack(alignment: .leading, spacing: 7) {
            MercerFineLabel(text: radio.bulletin.district + "  /  Traffic bulletin", color: MeterInk.red)
            Text(radio.bulletin.headline).font(MeterType.block(31)).fixedSize(horizontal: false, vertical: true)
            Text(radio.bulletin.detail).font(MeterType.body(18)).lineSpacing(2)
        }
    }

    private func readouts() -> some View {
        VStack(spacing: 0) {
            CabLedgerLine(label: "Street traffic", value: radio.bulletin.traffic)
            CabLedgerLine(label: "Route delay", value: "\(radio.bulletin.delayMinutes) min")
            CabLedgerLine(label: "District fare bonus", value: MercerFormat.dollars(radio.bulletin.fareBonus))
        }
    }

    private func requestSignal() {
        CabFeedback.tick()
        radio.requestUpdate()
        MercerCabSpeaker.shared.play(.radio)
        checkedAt = Date()
        withAnimation(reduceMotion ? nil : .easeInOut(duration: 0.18)) { dialing = true }
    }
}

private struct MercerTuningScale: View {
    let index: Int
    let count: Int
    let scanning: Bool

    var body: some View {
        Canvas { context, size in
            let channels = max(2, count)
            let inset: CGFloat = 12
            let step = (size.width - 2 * inset) / CGFloat(channels - 1)
            for tick in 0...((channels - 1) * 5) {
                let x = inset + CGFloat(tick) * step / 5
                let full = tick.isMultiple(of: 5)
                let mark = CGRect(x: x, y: 4, width: full ? 1.6 : 1, height: full ? 14 : 7)
                context.fill(Path(mark), with: .color(MeterInk.black.opacity(full ? 0.85 : 0.45)))
                if full {
                    let label = Text(MercerFormat.index(tick / 5 + 1)).font(MeterType.mono(10)).foregroundStyle(MeterInk.muted)
                    context.draw(label, at: CGPoint(x: x, y: size.height - 11))
                }
            }
            let needle = inset + CGFloat(index) * step + (scanning ? 3 : 0)
            context.fill(Path(CGRect(x: needle - 1.3, y: 0, width: 2.6, height: 28)), with: .color(MeterInk.red))
            var tip = Path()
            tip.move(to: CGPoint(x: needle - 4.5, y: 0))
            tip.addLine(to: CGPoint(x: needle + 4.5, y: 0))
            tip.addLine(to: CGPoint(x: needle, y: 6))
            tip.closeSubpath()
            context.fill(tip, with: .color(MeterInk.red))
        }
        .background(MeterInk.paper)
        .accessibilityHidden(true)
    }
}
