import SwiftUI

struct CabKicker: View {
    var text: String
    var ink: Color = MeterInk.muted

    var body: some View {
        Text(text.uppercased())
            .font(MeterType.mono(10))
            .tracking(1.05)
            .foregroundStyle(ink)
            .fixedSize(horizontal: false, vertical: true)
    }
}

struct CabPageHeading: View {
    var label: String
    var title: String

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            CabKicker(text: label, ink: MeterInk.red)
            Text(title.uppercased())
                .font(MeterType.display(48))
                .foregroundStyle(MeterInk.black)
                .minimumScaleFactor(0.82)
                .accessibilityAddTraits(.isHeader)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct CabSectionHead: View {
    var title: String
    var aside: String = ""

    var body: some View {
        HStack(alignment: .lastTextBaseline, spacing: 10) {
            Text(title.uppercased())
                .font(MeterType.display(27))
                .foregroundStyle(MeterInk.black)
                .accessibilityAddTraits(.isHeader)
            Spacer(minLength: 0)
            if !aside.isEmpty {
                CabKicker(text: aside)
                    .multilineTextAlignment(.trailing)
            }
        }
        .padding(.bottom, 6)
        .overlay(alignment: .bottom) {
            Rectangle().fill(MeterInk.black).frame(height: 1.5)
        }
    }
}

struct CabSheetBar: View {
    @Environment(\.dismiss) private var dismiss
    var title: String

    var body: some View {
        HStack {
            CabKicker(text: title, ink: MeterInk.black)
            Spacer()
            Button(action: close) {
                Image(systemName: "xmark")
                    .font(.system(size: 15, weight: .bold))
                    .frame(width: 44, height: 44)
                    .foregroundStyle(MeterInk.black)
            }
            .accessibilityLabel("Close")
        }
        .padding(.leading, 20)
        .padding(.trailing, 7)
        .frame(minHeight: 47)
        .overlay(alignment: .bottom) { Rectangle().fill(MeterInk.line).frame(height: 1) }
        .background(MeterInk.paper)
    }

    private func close() {
        dismiss()
    }
}

struct CabOutlineButton: View {
    var title: String
    var symbol: String
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: symbol).font(.system(size: 13, weight: .bold))
                Text(title.uppercased()).font(MeterType.mono(12))
            }
            .foregroundStyle(MeterInk.black)
            .padding(.horizontal, 12)
            .frame(maxWidth: .infinity, minHeight: 45)
            .background(MeterInk.paper)
            .overlay { Rectangle().strokeBorder(MeterInk.black, lineWidth: 1) }
        }
        .buttonStyle(.plain)
    }
}

struct CabLedgerLine: View {
    var label: String
    var value: String
    var emphasized = false

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            Text(label).font(MeterType.body(15))
            Spacer(minLength: 6)
            Text(value).font(MeterType.mono(14)).multilineTextAlignment(.trailing)
        }
        .foregroundStyle(emphasized ? MeterInk.red : MeterInk.black)
        .padding(.vertical, 7)
        .accessibilityElement(children: .combine)
    }
}

struct CabFact: View {
    var title: String
    var value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            CabKicker(text: title)
            Text(value)
                .font(MeterType.display(27))
                .foregroundStyle(MeterInk.black)
                .minimumScaleFactor(0.75)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }
}

struct CabEndpointPair: View {
    var origin: String
    var destination: String

    var body: some View {
        HStack(alignment: .top, spacing: 13) {
            VStack(spacing: 2) {
                Circle().strokeBorder(MeterInk.red, lineWidth: 2).frame(width: 12, height: 12)
                Rectangle().fill(MeterInk.red).frame(width: 1, height: 27)
                Rectangle().fill(MeterInk.red).frame(width: 10, height: 10)
            }
            .padding(.top, 4)
            .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 11) {
                endpoint("Pick up", origin)
                endpoint("Drop off", destination)
            }
        }
    }

    private func endpoint(_ label: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            CabKicker(text: label)
            Text(value).font(MeterType.body(16)).foregroundStyle(MeterInk.black)
        }
        .accessibilityElement(children: .combine)
    }
}

struct CabChoiceTile: View {
    var index: Int
    var title: String
    var detail: String
    var footnote: String = ""
    var selected: Bool = false
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(alignment: .top, spacing: 12) {
                Text(String(format: "%02d", index + 1))
                    .font(MeterType.mono(12))
                    .foregroundStyle(selected ? MeterInk.paper : MeterInk.red)
                    .frame(width: 32, height: 32)
                    .background(selected ? MeterInk.red : MeterInk.paper)
                    .overlay { Rectangle().strokeBorder(MeterInk.red, lineWidth: 1) }
                VStack(alignment: .leading, spacing: 5) {
                    Text(title).font(MeterType.body(17)).foregroundStyle(MeterInk.black)
                    if !detail.isEmpty {
                        Text(detail).font(MeterType.body(14)).foregroundStyle(MeterInk.muted)
                    }
                    if !footnote.isEmpty {
                        Text(footnote.uppercased()).font(MeterType.mono(11)).foregroundStyle(MeterInk.red)
                            .padding(.top, 3)
                    }
                }
                Spacer(minLength: 0)
                Image(systemName: selected ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundStyle(selected ? MeterInk.red : MeterInk.muted)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(13)
            .background(selected ? MeterInk.red.opacity(0.045) : MeterInk.paper)
            .overlay { Rectangle().strokeBorder(selected ? MeterInk.red : MeterInk.line, lineWidth: selected ? 1.5 : 1) }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(selected ? .isSelected : [])
    }
}

enum CabPrintFormat {
    static func dollars(_ amount: Int) -> String {
        "$\(amount.formatted(.number.locale(Locale(identifier: "en_US"))))"
    }

    static func distance(_ value: Double) -> String {
        String(format: "%.1f mi", value)
    }

    static func serial(_ shift: Int) -> String {
        String(format: "%03d", shift)
    }
}

struct CabAlertNote: Identifiable {
    let id = UUID()
    var title: String
    var message: String
}

struct CabStreetPlan: View {
    var body: some View {
        Canvas { context, canvas in
            let factor = max(canvas.width / 360, canvas.height / 150)
            context.translateBy(x: (canvas.width - 360 * factor) / 2, y: (canvas.height - 150 * factor) / 2)
            context.scaleBy(x: factor, y: factor)
            drawPaper(&context)
            drawBlocks(&context)
            drawWater(&context)
            drawRail(&context)
            drawRoute(&context)
        }
        .clipped()
        .accessibilityHidden(true)
    }

    private func drawPaper(_ context: inout GraphicsContext) {
        context.fill(Path(CGRect(x: -30, y: -30, width: 420, height: 215)),
                     with: .color(MeterInk.paper))
    }

    private func drawBlocks(_ context: inout GraphicsContext) {
        var city = context
        city.translateBy(x: 150, y: 80)
        city.rotate(by: .degrees(-17))
        let fill = MeterInk.black.opacity(0.085)
        let line = MeterInk.black.opacity(0.23)
        for column in -6...7 {
            for row in -6...6 {
                let x = CGFloat(column * 35 + (row > 1 ? 8 : 0))
                let y = CGFloat(row * 22)
                let rect = CGRect(x: x, y: y, width: 28, height: 15)
                let block = Path(rect)
                city.fill(block, with: .color(fill))
                city.stroke(block, with: .color(line), lineWidth: 0.55)
                if (column + row).isMultiple(of: 3) {
                    city.fill(Path(CGRect(x: x + 3, y: y + 3, width: 12, height: 6)), with: .color(line))
                }
            }
        }
    }

    private func drawWater(_ context: inout GraphicsContext) {
        var shore = Path()
        shore.move(to: CGPoint(x: 277, y: -20))
        shore.addQuadCurve(to: CGPoint(x: 268, y: 70), control: CGPoint(x: 239, y: 32))
        shore.addQuadCurve(to: CGPoint(x: 240, y: 175), control: CGPoint(x: 286, y: 122))
        context.stroke(shore, with: .color(MeterInk.paper), style: StrokeStyle(lineWidth: 38))
        context.stroke(shore, with: .color(MeterInk.black.opacity(0.2)), style: StrokeStyle(lineWidth: 33))
        context.stroke(shore, with: .color(MeterInk.paper), style: StrokeStyle(lineWidth: 1, dash: [4, 3]))
    }

    private func drawRail(_ context: inout GraphicsContext) {
        var rail = Path()
        rail.move(to: CGPoint(x: -10, y: 28))
        rail.addLine(to: CGPoint(x: 127, y: 81))
        rail.addLine(to: CGPoint(x: 177, y: 63))
        rail.addLine(to: CGPoint(x: 371, y: 104))
        let tone = MeterInk.black.opacity(0.48)
        context.stroke(rail, with: .color(tone), lineWidth: 1)
        context.stroke(rail, with: .color(tone), style: StrokeStyle(lineWidth: 4, dash: [1, 5]))
    }

    private func drawRoute(_ context: inout GraphicsContext) {
        let points = [CGPoint(x: 64, y: 107), CGPoint(x: 77, y: 133), CGPoint(x: 173, y: 102),
                      CGPoint(x: 166, y: 80), CGPoint(x: 239, y: 56), CGPoint(x: 294, y: 64)]
        guard let start = points.first, let end = points.last else { return }
        var route = Path()
        route.move(to: start)
        for point in points.dropFirst() { route.addLine(to: point) }
        context.stroke(route, with: .color(MeterInk.paper), style: StrokeStyle(lineWidth: 6, lineCap: .round, lineJoin: .round))
        context.stroke(route, with: .color(MeterInk.red), style: StrokeStyle(lineWidth: 3.5, lineCap: .round, lineJoin: .round))
        drawDot(&context, at: start, end: false)
        drawDot(&context, at: end, end: true)
    }

    private func drawDot(_ context: inout GraphicsContext, at point: CGPoint, end: Bool) {
        let rect = CGRect(x: point.x - 6, y: point.y - 6, width: 12, height: 12)
        let path = end ? Path(rect) : Path(ellipseIn: rect)
        context.fill(path, with: .color(MeterInk.paper))
        context.stroke(path, with: .color(MeterInk.red), lineWidth: 3)
    }
}
