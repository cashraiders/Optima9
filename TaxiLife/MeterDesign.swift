import SwiftUI

enum MeterInk {
    static let paper = Color("LaunchPaper")
    static let white = Color(red: 253 / 255, green: 252 / 255, blue: 247 / 255)
    static let black = Color(red: 27 / 255, green: 27 / 255, blue: 24 / 255)
    static let red = Color("AccentColor")
    static let bright = Color(red: 245 / 255, green: 78 / 255, blue: 52 / 255)
    static let muted = Color(red: 97 / 255, green: 95 / 255, blue: 85 / 255)
    static let line = Color(red: 191 / 255, green: 188 / 255, blue: 175 / 255)
}

enum MeterType {
    static func display(_ size: CGFloat) -> Font { .custom("BarlowCondensed-ExtraBoldItalic", size: size) }
    static func block(_ size: CGFloat) -> Font { .custom("BarlowCondensed-Bold", size: size) }
    static func mono(_ size: CGFloat) -> Font { .custom("IBMPlexMono-Medium", size: size) }
    static func body(_ size: CGFloat) -> Font { .custom("Barlow-Regular", size: size) }
    static func strong(_ size: CGFloat) -> Font { .custom("Barlow-SemiBold", size: size) }
}

struct MeterCheckStrip: View {
    var body: some View {
        Canvas { context, size in
            let side = size.height / 2
            guard side > 0 else { return }
            for column in 0..<Int(ceil(size.width / side)) {
                let origin = CGPoint(x: CGFloat(column) * side, y: column.isMultiple(of: 2) ? 0 : side)
                let box = CGRect(origin: origin, size: CGSize(width: side, height: side))
                context.fill(Path(box), with: .foreground)
            }
        }
        .accessibilityHidden(true)
    }
}

struct MeterCabArt: View {
    var body: some View {
        Image("MercerCabEtching")
            .resizable()
            .scaledToFit()
            .accessibilityLabel("A red taxi on a Port Mercer street")
    }
}

struct MercerSpeedMark: View {
    var body: some View {
        Canvas { context, size in
            let stepX = size.width / 4.65
            let stepY = size.height / 3
            for y in 0..<3 {
                for x in 0..<4 where (x + y).isMultiple(of: 2) {
                    let left = CGFloat(x) * stepX + CGFloat(2 - y) * stepX * 0.23 + stepX * 0.20
                    let top = CGFloat(y) * stepY
                    var cell = Path()
                    cell.move(to: CGPoint(x: left + stepX * 0.23, y: top))
                    cell.addLine(to: CGPoint(x: left + stepX * 1.23, y: top))
                    cell.addLine(to: CGPoint(x: left + stepX, y: top + stepY))
                    cell.addLine(to: CGPoint(x: left, y: top + stepY))
                    cell.closeSubpath()
                    context.fill(cell, with: .foreground)
                }
            }
        }
        .accessibilityHidden(true)
    }
}

struct MercerWordmark: View {
    var body: some View {
        HStack(spacing: 5) {
            MercerSpeedMark().frame(width: 32, height: 23)
            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text("REDLINE").font(MeterType.display(28)).tracking(-1.3)
                Text("CAB CO.").font(MeterType.block(14)).tracking(-0.2)
            }
        }
        .foregroundStyle(MeterInk.red)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Redline Cab Company")
    }
}

struct MeterPrimaryButton: View {
    let title: String
    var systemImage: String? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Text(title).font(MeterType.strong(18))
                Spacer(minLength: 4)
                if let systemImage {
                    Image(systemName: systemImage).font(.system(size: 16, weight: .semibold))
                }
            }
            .padding(.horizontal, 17)
            .frame(minHeight: 50)
            .foregroundStyle(MeterInk.white)
            .background(MeterInk.red)
            .contentShape(Rectangle())
        }
        .buttonStyle(MercerPress())
    }
}

struct MercerPress: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .opacity(configuration.isPressed ? 0.68 : 1)
            .scaleEffect(configuration.isPressed ? 0.992 : 1)
    }
}

struct MercerFineLabel: View {
    let text: String
    var color: Color = MeterInk.muted
    var size: CGFloat = 10

    var body: some View {
        Text(text.uppercased())
            .font(MeterType.mono(size))
            .tracking(0.65)
            .foregroundStyle(color)
    }
}

struct MercerCircleControl: View {
    let symbol: String
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: symbol)
                .font(.system(size: 16, weight: .medium))
                .frame(width: 34, height: 34)
                .overlay(Circle().strokeBorder(MeterInk.line, lineWidth: 1))
                .frame(width: 44, height: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(MercerPress())
        .accessibilityLabel(title)
    }
}

struct MercerTicketPaper: Shape {
    var seamHeight: CGFloat = 35

    func path(in rect: CGRect) -> Path {
        let notch: CGFloat = 4
        let seam = rect.maxY - min(rect.height * 0.4, seamHeight)
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: seam - notch))
        path.addQuadCurve(to: CGPoint(x: rect.maxX, y: seam + notch), control: CGPoint(x: rect.maxX - 2 * notch, y: seam))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: seam + notch))
        path.addQuadCurve(to: CGPoint(x: rect.minX, y: seam - notch), control: CGPoint(x: rect.minX + 2 * notch, y: seam))
        path.closeSubpath()
        return path
    }
}

struct MercerDashedRule: Shape {
    func path(in rect: CGRect) -> Path {
        Path { line in
            line.move(to: CGPoint(x: rect.minX, y: rect.midY))
            line.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
        }
    }
}

enum MercerFormat {
    static func dollars(_ amount: Int) -> String { "$" + String(amount) }
    static func index(_ number: Int) -> String { String(format: "%02d", number) }
    static func shift(_ number: Int) -> String { String(format: "%03d", number) }
    static func rating(_ number: Double) -> String { String(format: "%.2f", number) }
    static func miles(_ number: Double) -> String { String(format: "%.1f mi", number) }
}
