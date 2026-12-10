import SwiftUI

struct CabMotorDrawing: View {
    let car: MeterCar

    var body: some View {
        Canvas { context, size in
            var drawing = CabMotorSheet(context: context, canvas: size, car: car)
            drawing.render()
        }
        .background(MeterInk.black)
        .accessibilityLabel("Side elevation of the \(car.year) \(car.name)")
    }
}

private struct CabMotorProfile {
    let tail: CGFloat
    let nose: CGFloat
    let rearWheel: CGFloat
    let frontWheel: CGFloat
    let roofRear: CGFloat
    let roofFront: CGFloat
    let roofHeight: CGFloat
    let rearGlass: CGFloat
    let frontGlass: CGFloat
    let bonnet: CGFloat
    let doors: Int
    var hatch = false
    var glassRoof = false
    var chrome = false

    static func profile(for model: String) -> Self {
        switch model {
        case "robin":
            Self(tail: 45, nose: 261, rearWheel: 85, frontWheel: 225, roofRear: 65, roofFront: 161, roofHeight: 34,
                 rearGlass: 52, frontGlass: 191, bonnet: 59, doors: 2, hatch: true)
        case "courierwagon":
            Self(tail: 22, nose: 286, rearWheel: 72, frontWheel: 238, roofRear: 33, roofFront: 171, roofHeight: 30,
                 rearGlass: 27, frontGlass: 204, bonnet: 58, doors: 4, hatch: true)
        case "solstice":
            Self(tail: 30, nose: 288, rearWheel: 79, frontWheel: 243, roofRear: 109, roofFront: 168, roofHeight: 37,
                 rearGlass: 55, frontGlass: 211, bonnet: 60, doors: 2, glassRoof: true, chrome: true)
        case "regent":
            Self(tail: 22, nose: 290, rearWheel: 76, frontWheel: 239, roofRear: 87, roofFront: 165, roofHeight: 33,
                 rearGlass: 60, frontGlass: 193, bonnet: 59, doors: 4, chrome: true)
        case "crown":
            Self(tail: 14, nose: 296, rearWheel: 70, frontWheel: 242, roofRear: 88, roofFront: 176, roofHeight: 30,
                 rearGlass: 64, frontGlass: 205, bonnet: 54, doors: 4, chrome: true)
        case "arrow":
            Self(tail: 36, nose: 282, rearWheel: 76, frontWheel: 235, roofRear: 102, roofFront: 149, roofHeight: 35,
                 rearGlass: 44, frontGlass: 219, bonnet: 66, doors: 4, hatch: true, glassRoof: true)
        case "ambassador":
            Self(tail: 11, nose: 299, rearWheel: 71, frontWheel: 245, roofRear: 81, roofFront: 181, roofHeight: 31,
                 rearGlass: 55, frontGlass: 214, bonnet: 57, doors: 4, chrome: true)
        default:
            Self(tail: 25, nose: 283, rearWheel: 74, frontWheel: 235, roofRear: 85, roofFront: 166, roofHeight: 34,
                 rearGlass: 61, frontGlass: 196, bonnet: 56, doors: 4)
        }
    }
}

private struct CabMotorSheet {
    var context: GraphicsContext
    let canvas: CGSize
    let car: MeterCar
    let profile: CabMotorProfile
    let chalk = MeterInk.paper
    let ink = MeterInk.black

    init(context: GraphicsContext, canvas: CGSize, car: MeterCar) {
        self.context = context
        self.canvas = canvas
        self.car = car
        self.profile = .profile(for: car.id)
    }

    mutating func render() {
        drawGrid()
        let zoom = min(canvas.width / 321, canvas.height / 125)
        context.translateBy(x: (canvas.width - 310 * zoom) / 2, y: (canvas.height - 125 * zoom) / 2)
        context.scaleBy(x: zoom, y: zoom)
        drawChassis()
        drawGlazing()
        drawPanels()
        drawLights()
        drawWheel(at: profile.rearWheel)
        drawWheel(at: profile.frontWheel)
        drawTaxiSign()
        drawDimension()
    }

    private func drawGrid() {
        let grid = chalk.opacity(0.11)
        let step: CGFloat = 17
        for index in 0...max(0, Int(canvas.width / step)) {
            let x = CGFloat(index) * step
            context.stroke(polyline([(x,0),(x,canvas.height)]), with: .color(grid), lineWidth: 0.5)
        }
        for index in 0...max(0, Int(canvas.height / step)) {
            let y = CGFloat(index) * step
            context.stroke(polyline([(0,y),(canvas.width,y)]), with: .color(grid), lineWidth: 0.5)
        }
    }

    private func polyline(_ coords: [(CGFloat,CGFloat)], closed: Bool = false) -> Path {
        Path { path in
            guard let first = coords.first else { return }
            path.move(to: CGPoint(x: first.0, y: first.1))
            for pair in coords.dropFirst() { path.addLine(to: CGPoint(x: pair.0, y: pair.1)) }
            if closed { path.closeSubpath() }
        }
    }

    private func drawChassis() {
        let p = profile
        let stem: CGFloat = p.hatch ? 63 : 59
        let silhouette = polyline([(p.tail,76),(p.tail+1,stem),(p.rearGlass-4,56),(p.roofRear-4,p.roofHeight+4),
                                   (p.roofRear+4,p.roofHeight),(p.roofFront-3,p.roofHeight),(p.roofFront+4,p.roofHeight+2),
                                   (p.frontGlass,55),(p.nose-9,p.bonnet),(p.nose,p.bonnet+5),(p.nose+1,78),
                                   (p.nose-7,84),(p.tail+12,84),(p.tail,79)], closed: true)
        context.fill(silhouette, with: .color(MeterInk.red))
        context.stroke(silhouette, with: .color(chalk), style: StrokeStyle(lineWidth: 1.7, lineJoin: .round))
        context.stroke(polyline([(p.tail + 7,79),(p.nose - 3,79)]), with: .color(ink), lineWidth: 2.8)
        context.stroke(polyline([(p.tail - 2,78),(p.tail + 10,78)]), with: .color(chalk), lineWidth: 4.1)
        context.stroke(polyline([(p.nose - 9,78),(p.nose + 3,78)]), with: .color(chalk), lineWidth: 4.1)
        if p.chrome {
            context.stroke(polyline([(p.tail + 2,72),(p.nose - 2,72)]), with: .color(chalk), lineWidth: 1.3)
        }
    }

    private func drawGlazing() {
        let p = profile
        let bottom: CGFloat = 54
        let top = p.roofHeight + 3
        let front = p.frontGlass - 5
        let rear = p.rearGlass + 4
        let divider = (p.roofRear + p.roofFront) * (p.doors == 4 ? 0.5 : 0.46)
        let glass = polyline([(rear,bottom),(p.roofRear + 4,top),(p.roofFront - 2,top),(front,bottom)], closed: true)
        context.fill(glass, with: .color(chalk))
        context.stroke(glass, with: .color(ink), style: StrokeStyle(lineWidth: 1.25, lineJoin: .round))
        context.stroke(polyline([(divider,top),(divider-2,bottom)]), with: .color(ink), lineWidth: 3)
        if p.hatch || p.doors == 4 {
            context.stroke(polyline([(p.roofRear+9,top),(p.roofRear+5,bottom)]), with: .color(ink), lineWidth: 1.6)
        }
        context.stroke(polyline([(front-7,bottom-1),(p.roofFront-7,top+1)]), with: .color(MeterInk.muted.opacity(0.62)), lineWidth: 1)
        if p.glassRoof {
            context.stroke(polyline([(p.roofRear+7,top-4),(p.roofFront-8,top-4)]), with: .color(MeterInk.bright), lineWidth: 2.5)
        }
        let mirror = polyline([(front-2,bottom-2),(front+7,bottom-4),(front+8,bottom),(front,bottom+1)], closed: true)
        context.fill(mirror, with: .color(chalk))
        context.stroke(mirror, with: .color(ink), lineWidth: 1)
    }

    private func drawPanels() {
        let p = profile
        let middle = (p.roofRear + p.roofFront) * 0.5
        let seam = p.doors == 4 ? middle : p.roofRear + 8
        context.stroke(polyline([(p.frontGlass-1,56),(p.frontGlass-2,76),(p.frontGlass-8,80),(seam+2,80),(seam,56)]),
                       with: .color(ink), lineWidth: 1.25)
        if p.doors == 4 {
            context.stroke(polyline([(seam+1,80),(p.rearGlass+21,80),(p.rearGlass+7,58)]), with: .color(ink), lineWidth: 1.15)
            handle(x: p.rearGlass + 13)
        }
        handle(x: seam + 8)
        let start = p.frontGlass - 37
        for i in 0..<12 {
            let x = start + CGFloat(i * 3)
            let y = CGFloat(i.isMultiple(of: 2) ? 62 : 65)
            context.fill(Path(CGRect(x: x, y: y, width: 3, height: 3)), with: .color(chalk))
        }
        if p.hatch && p.doors == 4 {
            context.stroke(polyline([(p.roofRear+1,56),(p.tail+13,76)]), with: .color(ink), lineWidth: 1)
        }
    }

    private func handle(x: CGFloat) {
        context.stroke(polyline([(x,59),(x+6,59)]), with: .color(chalk), style: StrokeStyle(lineWidth: 1.7, lineCap: .round))
    }

    private func drawLights() {
        let p = profile
        context.fill(Path(CGRect(x: p.nose-8, y: p.bonnet+6, width: 8, height: 4)), with: .color(chalk))
        context.fill(Path(CGRect(x: p.tail, y: 62, width: p.chrome ? 8 : 5, height: 5)), with: .color(ink))
        context.stroke(polyline([(p.tail+1,63),(p.tail+1,67)]), with: .color(chalk), lineWidth: 1.3)
        for i in 0..<3 {
            let y = p.bonnet + 13 + CGFloat(i * 2)
            context.stroke(polyline([(p.nose-4,y),(p.nose,y)]), with: .color(ink), lineWidth: 0.9)
        }
    }

    private func drawWheel(at x: CGFloat) {
        var arch = Path()
        arch.addArc(center: CGPoint(x: x, y: 80), radius: 16.7, startAngle: .degrees(184), endAngle: .degrees(356), clockwise: false)
        context.stroke(arch, with: .color(ink), lineWidth: 5)
        context.stroke(arch, with: .color(chalk), lineWidth: 1.4)
        let center = CGPoint(x: x, y: 81)
        for (r, fill) in [(14.2,ink),(10.1,chalk),(8.2,ink),(4.5,chalk)] {
            let rect = CGRect(x: center.x-r, y: center.y-r, width: 2*r, height: 2*r)
            context.fill(Path(ellipseIn: rect), with: .color(fill))
            if r > 14 { context.stroke(Path(ellipseIn: rect), with: .color(chalk), lineWidth: 0.8) }
        }
        for i in 0..<(profile.chrome ? 12 : 6) {
            let steps = profile.chrome ? 12 : 6
            let a = Double(i) * 2 * .pi / Double(steps)
            context.stroke(polyline([(x+5*cos(a),81+5*sin(a)),(x+7.5*cos(a),81+7.5*sin(a))]),
                           with: .color(chalk), lineWidth: 1.15)
        }
    }

    private func drawTaxiSign() {
        let mid = (profile.roofFront + profile.roofRear) * 0.5
        let y = profile.roofHeight
        let cap = polyline([(mid-9,y),(mid-7,y-7),(mid+8,y-7),(mid+10,y)], closed: true)
        context.fill(cap, with: .color(chalk))
        context.draw(Text("TAXI").font(.system(size: 5, weight: .black)).foregroundStyle(ink),
                     at: CGPoint(x: mid+0.5, y: y-3.1))
    }

    private func drawDimension() {
        let p = profile
        context.stroke(polyline([(p.tail,97),(p.tail,106),(p.tail,102),(p.nose,102),(p.nose,97),(p.nose,106)]),
                       with: .color(chalk.opacity(0.55)), lineWidth: 0.75)
        let caption = String(car.year) + "   /   " + car.name.uppercased()
        context.draw(Text(caption).font(MeterType.mono(7.5)).foregroundStyle(chalk.opacity(0.9)),
                     at: CGPoint(x: (p.tail+p.nose)/2, y: 113))
    }
}
