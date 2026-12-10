import SwiftUI

struct CabGarageScreen: View {
    @Environment(MeterStore.self) private var store
    @State private var selectedCar: MeterCar?
    @State private var notice: CabAlertNote?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 21) {
                CabPageHeading(label: "Port Mercer / Motor pool", title: "Garage")
                vehiclePlate()
                maintenance()
                catalog()
            }
            .padding(.horizontal, 20)
            .padding(.top, 19)
            .padding(.bottom, 24)
        }
        .scrollIndicators(.hidden)
        .foregroundStyle(MeterInk.black)
        .background(MeterInk.paper)
        .sheet(item: $selectedCar) { car in CabVehicleSheet(car: car) }
        .alert(item: $notice) { notice in
            Alert(title: Text(notice.title), message: Text(notice.message))
        }
    }

    private func vehiclePlate() -> some View {
        VStack(spacing: 0) {
            CabMotorDrawing(car: store.currentCar)
                .frame(height: 139)
            HStack(alignment: .firstTextBaseline, spacing: 10) {
                CabKicker(text: "Assigned cab", ink: MeterInk.paper)
                Spacer(minLength: 3)
                Text(store.currentCar.name.uppercased())
                    .font(MeterType.display(25))
                    .foregroundStyle(MeterInk.paper)
            }
            .padding(.horizontal, 12)
            .frame(minHeight: 37)
            .background(MeterInk.red)
        }
    }

    private func maintenance() -> some View {
        VStack(alignment: .leading, spacing: 11) {
            CabSectionHead(title: "Service bay", aside: CabPrintFormat.dollars(store.cash) + " on hand")
            serviceLine("Fuel level", store.fuel, "fuelpump", "Refuel", store.refuelPrice, action: refuel)
            serviceLine("Condition", store.condition, "wrench.and.screwdriver", "Repair", store.servicePrice, action: service)
        }
    }

    private func serviceLine(_ title: String, _ percent: Int, _ icon: String, _ actionTitle: String,
                             _ cost: Int, action: @escaping () -> Void) -> some View {
        HStack(spacing: 13) {
            Image(systemName: icon)
                .font(.system(size: 17, weight: .medium))
                .foregroundStyle(MeterInk.red)
                .frame(width: 29, alignment: .center)
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(title).font(MeterType.body(15))
                    Text("\(percent)%").font(MeterType.mono(11)).foregroundStyle(MeterInk.muted)
                }
                GeometryReader { frame in
                    ZStack(alignment: .leading) {
                        Rectangle().fill(MeterInk.line)
                        Rectangle().fill(MeterInk.red).frame(width: frame.size.width * CGFloat(percent) / 100)
                    }
                }
                .frame(height: 4)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if percent < 100 {
                Button(action: action) {
                    Text(actionTitle.uppercased() + " " + CabPrintFormat.dollars(cost))
                        .font(MeterType.mono(11))
                        .foregroundStyle(MeterInk.black)
                        .padding(.horizontal, 8)
                        .frame(minHeight: 44)
                        .overlay { Rectangle().strokeBorder(MeterInk.black) }
                }
                .buttonStyle(.plain)
                .accessibilityLabel(actionTitle + " for " + CabPrintFormat.dollars(cost))
            } else {
                Label("FULL", systemImage: "checkmark")
                    .font(MeterType.mono(11))
                    .foregroundStyle(MeterInk.muted)
            }
        }
        .padding(.vertical, 4)
    }

    private func catalog() -> some View {
        VStack(alignment: .leading, spacing: 0) {
            CabSectionHead(title: "Vehicle catalog", aside: "\(store.ownedCars.count) owned")
            ForEach(store.cars) { car in
                Button { selectedCar = car } label: { catalogRow(car) }
                    .buttonStyle(.plain)
            }
        }
    }

    private func catalogRow(_ car: MeterCar) -> some View {
        HStack(spacing: 12) {
            Text(String(car.year))
                .font(MeterType.mono(12))
                .foregroundStyle(MeterInk.red)
                .padding(.horizontal, 5)
                .frame(height: 27)
                .overlay { Rectangle().strokeBorder(MeterInk.red) }
            VStack(alignment: .leading, spacing: 2) {
                Text(car.name).font(MeterType.body(17))
                CabKicker(text: vehicleStatus(car))
            }
            Spacer(minLength: 3)
            Image(systemName: "chevron.right").font(.system(size: 12, weight: .bold))
        }
        .contentShape(Rectangle())
        .padding(.vertical, 13)
        .overlay(alignment: .bottom) { Rectangle().fill(MeterInk.line).frame(height: 1) }
    }

    private func vehicleStatus(_ car: MeterCar) -> String {
        if store.currentCar.id == car.id { return "Assigned" }
        if store.ownedCars.contains(car.id) { return "In your fleet" }
        return CabPrintFormat.dollars(car.price) + "   /   \(car.requiredTrips) trips"
    }

    private func refuel() {
        if store.refuel() { CabFeedback.earned() }
        else { notice = CabAlertNote(title: "Fuel desk", message: store.lastMessage) }
    }

    private func service() {
        if store.service() { CabFeedback.earned() }
        else { notice = CabAlertNote(title: "Service desk", message: store.lastMessage) }
    }
}

struct CabVehicleSheet: View {
    let car: MeterCar
    @Environment(MeterStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @State private var notice: CabAlertNote?

    var body: some View {
        VStack(spacing: 0) {
            CabSheetBar(title: "Redline Cab Co. / Vehicle file")
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    CabPageHeading(label: String(car.year) + "  /  Fleet catalog", title: car.name)
                    CabMotorDrawing(car: car).frame(height: 153)
                    Text(car.detail).font(MeterType.body(17))
                    VStack(alignment: .leading, spacing: 3) {
                        CabSectionHead(title: "Specifications")
                        scoreRow("Fuel economy", car.efficiency)
                        scoreRow("Passenger comfort", car.comfort)
                        CabLedgerLine(label: "Trip requirement", value: "\(car.requiredTrips)")
                        if !store.ownedCars.contains(car.id) {
                            CabLedgerLine(label: "Purchase price", value: CabPrintFormat.dollars(car.price))
                            CabLedgerLine(label: "Your funds", value: CabPrintFormat.dollars(store.cash))
                        }
                    }
                    if car.id == store.currentCar.id {
                        Label("Currently assigned", systemImage: "checkmark.circle.fill")
                            .foregroundStyle(MeterInk.red).font(MeterType.body(17))
                    } else {
                        MeterPrimaryButton(title: vehicleActionTitle(), systemImage: "key", action: acquireOrAssign)
                    }
                }
                .padding(20)
            }
        }
        .foregroundStyle(MeterInk.black)
        .background(MeterInk.paper.ignoresSafeArea())
        .preferredColorScheme(.light)
        .alert(item: $notice) { note in
            Alert(title: Text(note.title), message: Text(note.message))
        }
    }

    private func scoreRow(_ label: String, _ value: Int) -> some View {
        HStack {
            Text(label).font(MeterType.body(15))
            Spacer()
            HStack(spacing: 3) {
                ForEach(1...5, id: \.self) { mark in
                    Rectangle()
                        .fill(mark <= value ? MeterInk.red : MeterInk.line)
                        .frame(width: 13, height: 7)
                }
            }
        }
        .padding(.vertical, 9)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(label), \(value) out of five")
    }

    private func vehicleActionTitle() -> String {
        store.ownedCars.contains(car.id) ? "Assign this cab" : "Buy for " + CabPrintFormat.dollars(car.price)
    }

    private func acquireOrAssign() {
        let acquired = store.ownedCars.contains(car.id) ? store.selectCar(car) : store.buyCar(car)
        if acquired { CabFeedback.earned(); dismiss() }
        else { notice = CabAlertNote(title: "Motor pool", message: store.lastMessage) }
    }
}
