import SwiftUI

struct MeterRouteMap: View, Animatable {
    let fare: MeterFare
    var route: MeterRoute? = nil
    var progress: Double = 0

    var animatableData: Double {
        get { progress }
        set { progress = newValue }
    }

    var body: some View {
        Canvas { context, size in
            let plate = MercerStreetPlate(context: context, size: size)
            plate.drawDistrict(fare.districtID)
            plate.drawItinerary(fare, route: route, progress: progress)
            plate.drawCompass()
        }
        .background(MeterInk.paper)
        .clipped()
        .accessibilityLabel("Route map from \(fare.pickup) to \(fare.destination)")
    }
}

struct MeterDistrictMap: View {
    let districtID: String

    var body: some View {
        Canvas { context, size in
            let plate = MercerStreetPlate(context: context, size: size)
            plate.drawDistrict(districtID)
            plate.drawDistrictPin(districtID)
            plate.drawCompass()
        }
        .background(MeterInk.paper)
        .clipped()
        .accessibilityLabel("Street plan of \(districtID)")
    }
}

private struct MercerStreetPlate {
    var context: GraphicsContext
    let size: CGSize
    private let limestone = Color(red: 0.87, green: 0.86, blue: 0.8)
    private let shore = Color(red: 0.72, green: 0.74, blue: 0.68)
    private let park = Color(red: 0.74, green: 0.76, blue: 0.66)
    private let street = Color(red: 0.98, green: 0.97, blue: 0.93)

    init(context: GraphicsContext, size: CGSize) {
        self.context = context
        self.size = size
    }

    private func key(_ value: String) -> Int {
        value.utf8.reduce(17) { ($0 * 37 + Int($1)) % 65521 }
    }

    private func point(_ x: CGFloat, _ y: CGFloat) -> CGPoint {
        CGPoint(x: x * size.width, y: y * size.height)
    }

    private func rectangle(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat) -> CGRect {
        CGRect(origin: point(x, y), size: CGSize(width: size.width * w, height: size.height * h))
    }

    private func path(_ points: [CGPoint], close: Bool = false) -> Path {
        Path { line in
            guard let first = points.first else { return }
            line.move(to: first)
            for next in points.dropFirst() { line.addLine(to: next) }
            if close { line.closeSubpath() }
        }
    }

    func drawDistrict(_ district: String) {
        let seed = key(district)
        context.fill(Path(rectangle(0, 0, 1, 1)), with: .color(limestone))
        drawBlocks(seed)
        drawParks(seed)
        drawStreetGrid()
        drawWaterfront(seed)
        drawBridges(seed)
        drawCrosstown()
        drawStreetNames(district)
    }

    private func drawBlocks(_ seed: Int) {
        for row in 0..<7 {
            for column in 0..<11 {
                let origin = gridPoint(column, row)
                let shift = CGFloat((row * 17 + column * 11 + seed) % 4)
                let footprint = CGRect(x: origin.x+4, y: origin.y+3, width: max(2, size.width * 0.071-shift), height: max(2, size.height * 0.11-shift))
                context.fill(Path(footprint), with: .color(.black.opacity(0.032 * (1 + Double((column + row) % 3)))))
                context.stroke(Path(footprint), with: .color(.black.opacity(0.085)), lineWidth: 0.5)
            }
        }
    }

    private func drawParks(_ seed: Int) {
        let x = CGFloat(seed % 4 + 1) * 0.094
        let box = rectangle(x, 0.19, 0.185, 0.26)
        context.fill(Path(roundedRect: box, cornerRadius: 2), with: .color(park))
        var local = context
        local.clip(to: Path(box))
        for stripe in -6..<20 {
            let from = CGPoint(x: box.minX + CGFloat(stripe) * 6, y: box.maxY)
            let to = CGPoint(x: from.x + box.height * 0.6, y: box.minY)
            local.stroke(path([from,to]), with: .color(.black.opacity(0.14)), lineWidth: 0.65)
        }
    }

    private func gridPoint(_ column: Int, _ row: Int) -> CGPoint {
        point(0.046 + CGFloat(column) * 0.094 + CGFloat(row) * 0.008, 0.02 + CGFloat(row) * 0.143 - CGFloat(column) * 0.012)
    }

    private func drawStreetGrid() {
        for c in -1...11 { drawRoad([gridPoint(c, -2), gridPoint(c, 9)], width: c.isMultiple(of: 3) ? 4.7 : 3.2) }
        for r in -1...8 { drawRoad([gridPoint(-2, r), gridPoint(13, r)], width: r.isMultiple(of: 3) ? 5 : 3.0) }
    }

    private func drawRoad(_ points: [CGPoint], width: CGFloat) {
        let line = path(points)
        context.stroke(line, with: .color(MeterInk.muted.opacity(0.25)), lineWidth: width + 1)
        context.stroke(line, with: .color(street), lineWidth: width)
    }

    private func riverEdge(_ seed: Int) -> [CGPoint] {
        let bend = CGFloat(seed % 3) * 0.025
        return [point(0.76+bend,-0.05), point(0.79+bend, 0.14), point(0.77+bend,0.3), point(0.84,0.48),
                point(0.89,0.66), point(0.87,0.87), point(0.9,1.05)]
    }

    private func drawWaterfront(_ seed: Int) {
        let edge = riverEdge(seed)
        let water = path(edge + [point(1.05,1.05),point(1.05,-0.05)], close: true)
        context.fill(water, with: .color(shore))
        var local = context
        local.clip(to: water)
        for i in 0...45 {
            let x = CGFloat(i) / 35
            local.stroke(path([point(x, 1),point(x + 0.32,0)]), with: .color(.black.opacity(0.15)), lineWidth: 0.55)
        }
        context.stroke(path(edge), with: .color(MeterInk.muted.opacity(0.65)), lineWidth: 1.5)
    }

    private func drawBridges(_ seed: Int) {
        let y = seed.isMultiple(of: 2) ? 0.21 : 0.68
        let line = path([point(0.73, y), point(1.02, y - 0.06)])
        context.stroke(line, with: .color(MeterInk.muted), lineWidth: 7)
        context.stroke(line, with: .color(street), lineWidth: 5)
    }

    private func drawCrosstown() {
        let line = [point(-0.02,0.94), gridPoint(2,4), gridPoint(4,3), gridPoint(6,2), point(0.81,-0.02)]
        drawRoad(line, width: 7)
    }

    private func drawStreetNames(_ district: String) {
        let corridors = MeterAtlas.corridors(in: district)
        for (index, position) in [(1, gridPoint(1,1)), (2, gridPoint(4,6))] where corridors.indices.contains(index) {
            var textContext = context
            textContext.translateBy(x: position.x, y: position.y)
            textContext.rotate(by: .degrees(-3))
            let streetSign = Text(corridors[index].name.uppercased()).font(MeterType.mono(7)).foregroundStyle(MeterInk.muted)
            textContext.draw(streetSign, at: .zero, anchor: .leading)
        }
    }

    private func address(_ place: String, district: String) -> (Int, Int) {
        let stops = MeterAtlas.places(in: district)
        let index = stops.firstIndex { $0.name == place } ?? key(place)
        let points = [(1,4), (6,2), (2,2), (7,5), (1,5), (5,1), (3,1), (6,4), (5,5), (2,3), (4,2), (3,5)]
        return points[index % points.count]
    }

    private func itinerary(_ fare: MeterFare, route: MeterRoute?) -> [CGPoint] {
        let (x1,y1) = address(fare.pickup, district: fare.districtID)
        let (x2,y2) = address(fare.destination, district: fare.districtID)
        let a = gridPoint(x1,y1), b = gridPoint(x2,y2)
        switch route?.kind {
        case .scenic:
            return [a,gridPoint(x1,6),gridPoint(x2,6),b]
        case .express:
            return [a,gridPoint(x1,4),gridPoint(2,4),gridPoint(4,3),gridPoint(6,2),gridPoint(x2,2),b]
        default:
            let cross = (x1+x2)/2
            return [a,gridPoint(cross,y1),gridPoint(cross,y2),b]
        }
    }

    func drawItinerary(_ fare: MeterFare, route: MeterRoute?, progress: Double) {
        let stops = itinerary(fare, route: route)
        guard let a = stops.first, let b = stops.last else { return }
        let line = path(stops)
        context.stroke(line, with: .color(street), style: StrokeStyle(lineWidth: 6, lineCap: .round, lineJoin: .round))
        context.stroke(line, with: .color(MeterInk.red), style: StrokeStyle(lineWidth: 3.1, lineCap: .round, lineJoin: .round))
        drawMarker(a, letter: "A", color: MeterInk.black)
        drawMarker(b, letter: "B", color: MeterInk.red)
        if progress > 0 && progress < 1 { drawMovingCab(stops, fraction: progress) }
    }

    private func drawMovingCab(_ stops: [CGPoint], fraction: Double) {
        let segments = zip(stops, stops.dropFirst()).map { a, b in
            (a, b, hypot(b.x-a.x, b.y-a.y))
        }
        var distance = segments.reduce(CGFloat.zero) { $0 + $1.2 } * fraction
        for (a,b,length) in segments where length > 0 {
            if distance > length { distance -= length; continue }
            let t = distance / length
            var cab = context
            cab.translateBy(x: a.x + (b.x-a.x)*t, y: a.y + (b.y-a.y)*t)
            cab.rotate(by: .radians(atan2(b.y-a.y,b.x-a.x)))
            let body = Path(roundedRect: CGRect(x: -9, y: -4.8, width: 18, height: 9.6), cornerRadius: 2)
            cab.fill(body, with: .color(MeterInk.red))
            cab.stroke(body, with: .color(MeterInk.black), lineWidth: 1.5)
            cab.fill(Path(CGRect(x: -4, y: -3.4, width: 7.3, height: 6.8)), with: .color(street))
            cab.fill(Path(CGRect(x: 2, y: -3.2, width: 2.4, height: 6.4)), with: .color(MeterInk.black))
            return
        }
    }

    private func drawMarker(_ position: CGPoint, letter: String, color: Color) {
        let circle = Path(ellipseIn: CGRect(x: position.x-10, y: position.y-10, width: 20, height: 20))
        context.fill(circle, with: .color(color))
        context.stroke(circle, with: .color(street), lineWidth: 2)
        context.draw(Text(letter).font(MeterType.mono(10)).foregroundStyle(.white), at: position)
    }

    func drawDistrictPin(_ district: String) {
        let seed = key(district)
        let position = gridPoint(2 + seed % 4, 2 + seed % 3)
        let outer = Path(ellipseIn: CGRect(x: position.x-16, y: position.y-16, width: 32, height: 32))
        context.fill(outer, with: .color(MeterInk.red.opacity(0.17)))
        context.stroke(outer, with: .color(MeterInk.red), style: StrokeStyle(lineWidth: 1, dash: [2,2]))
        let pin = Path(ellipseIn: CGRect(x: position.x-5, y: position.y-5, width: 10, height: 10))
        context.fill(pin, with: .color(MeterInk.red))
        context.stroke(pin, with: .color(MeterInk.white), lineWidth: 2)
    }

    func drawCompass() {
        let pivot = CGPoint(x: size.width-19, y: 22)
        let ring = Path(ellipseIn: CGRect(x: pivot.x-10, y: pivot.y-10, width: 20, height: 20))
        context.fill(ring, with: .color(MeterInk.paper.opacity(0.85)))
        context.stroke(ring, with: .color(MeterInk.muted), lineWidth: 0.65)
        let arrow = path([CGPoint(x:pivot.x, y:pivot.y-7), CGPoint(x:pivot.x+3, y:pivot.y+5), pivot, CGPoint(x:pivot.x-3, y:pivot.y+5)], close:true)
        context.fill(arrow, with: .color(MeterInk.black))
    }
}
