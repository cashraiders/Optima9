import SwiftUI

struct CabCityScreen: View {
    @Environment(MeterStore.self) private var store
    @State private var districtFile: MeterDistrict?
    @State private var operationsSheet = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                CabPageHeading(label: "Port Mercer / District bureau", title: "City atlas")
                districtPlate(store.currentDistrict)
                districtDirectory()
                companyDesk()
            }
            .padding(.horizontal, 20)
            .padding(.top, 19)
            .padding(.bottom, 24)
        }
        .scrollIndicators(.hidden)
        .foregroundStyle(MeterInk.black)
        .background(MeterInk.paper)
        .sheet(item: $districtFile) { district in CabDistrictSheet(district: district) }
        .sheet(isPresented: $operationsSheet) { CabCompanySheet() }
    }

    private func districtPlate(_ district: MeterDistrict) -> some View {
        VStack(spacing: 0) {
            MeterDistrictMap(districtID: district.id)
                .frame(height: 154)
            HStack(spacing: 10) {
                Image(systemName: "location.fill")
                CabKicker(text: "Working district", ink: MeterInk.paper)
                Spacer(minLength: 4)
                Text(district.name.uppercased()).font(MeterType.mono(12))
            }
            .foregroundStyle(MeterInk.paper)
            .padding(.horizontal, 10)
            .frame(height: 35)
            .background(MeterInk.black)
        }
        .overlay { Rectangle().strokeBorder(MeterInk.black) }
    }

    private func districtDirectory() -> some View {
        VStack(alignment: .leading, spacing: 0) {
            CabSectionHead(title: "District permits", aside: "\(store.openDistricts.count) / \(store.districts.count) open")
            ForEach(Array(store.districts.enumerated()), id: \.element.id) { index, district in
                Button { districtFile = district } label: { districtRow(index, district) }.buttonStyle(.plain)
            }
        }
    }

    private func districtRow(_ index: Int, _ district: MeterDistrict) -> some View {
        let open = store.openDistricts.contains(district.id)
        return HStack(spacing: 12) {
            Text(String(format: "%02d", index + 1))
                .font(MeterType.mono(14))
                .foregroundStyle(open ? MeterInk.paper : MeterInk.muted)
                .frame(width: 32, height: 32)
                .background(open ? MeterInk.red : MeterInk.paper)
                .overlay { Rectangle().strokeBorder(open ? MeterInk.red : MeterInk.line) }
            VStack(alignment: .leading, spacing: 3) {
                Text(district.name).font(MeterType.body(17))
                CabKicker(text: permitStatus(district))
            }
            Spacer(minLength: 4)
            Image(systemName: open ? "chevron.right" : "lock")
                .font(.system(size: 13, weight: .semibold)).foregroundStyle(MeterInk.muted)
        }
        .padding(.vertical, 11)
        .contentShape(Rectangle())
        .overlay(alignment: .bottom) { Rectangle().fill(MeterInk.line).frame(height: 1) }
    }

    private func permitStatus(_ district: MeterDistrict) -> String {
        if store.currentDistrict.id == district.id { return "Working here" }
        if store.openDistricts.contains(district.id) { return "Permit held" }
        return "\(district.requiredTrips) trips  /  " + CabPrintFormat.dollars(district.price)
    }

    private func companyDesk() -> some View {
        VStack(alignment: .leading, spacing: 12) {
            CabSectionHead(title: "Cab company")
            HStack {
                CabFact(title: "Vehicles", value: String(store.ownedCars.count))
                CabFact(title: "Hired drivers", value: String(store.drivers))
                CabFact(title: "Fleet income", value: CabPrintFormat.dollars(store.fleetIncome))
            }
            CabOutlineButton(title: "Manage company", symbol: "person.2", action: openCompany)
        }
    }

    private func openCompany() {
        operationsSheet = true
    }
}

struct CabDistrictSheet: View {
    let district: MeterDistrict
    @Environment(MeterStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @State private var notice: CabAlertNote?

    var body: some View {
        VStack(spacing: 0) {
            CabSheetBar(title: "District bureau / Permit office")
            ScrollView {
                VStack(alignment: .leading, spacing: 19) {
                    CabPageHeading(label: "Port Mercer  /  Permit file", title: district.name)
                    MeterDistrictMap(districtID: district.id)
                        .frame(height: 157)
                        .overlay { Rectangle().strokeBorder(MeterInk.black) }
                    Text(district.detail).font(MeterType.body(17))
                    VStack(alignment: .leading, spacing: 0) {
                        CabSectionHead(title: "Permit terms")
                        CabLedgerLine(label: "Permit cost", value: CabPrintFormat.dollars(district.price))
                        CabLedgerLine(label: "Trips required", value: String(district.requiredTrips))
                        CabLedgerLine(label: "Your completed trips", value: String(store.trips))
                        CabLedgerLine(label: "Your funds", value: CabPrintFormat.dollars(store.cash))
                    }
                    if district.id == store.currentDistrict.id {
                        Label("You work this district", systemImage: "checkmark.circle.fill")
                            .foregroundStyle(MeterInk.red).font(MeterType.body(17))
                    } else {
                        MeterPrimaryButton(title: districtActionTitle(), systemImage: "location", action: applyPermit)
                    }
                }
                .padding(20)
            }
        }
        .foregroundStyle(MeterInk.black)
        .background(MeterInk.paper.ignoresSafeArea())
        .preferredColorScheme(.light)
        .alert(item: $notice) { n in
            Alert(title: Text(n.title), message: Text(n.message))
        }
    }

    private func districtActionTitle() -> String {
        store.openDistricts.contains(district.id) ? "Work this district" : "Buy district permit"
    }

    private func applyPermit() {
        let held = store.openDistricts.contains(district.id)
        let success = held ? store.selectDistrict(district) : store.unlock(district)
        if success { CabFeedback.earned(); dismiss() }
        else { notice = CabAlertNote(title: "Permit office", message: store.lastMessage) }
    }
}

struct CabCompanySheet: View {
    @Environment(MeterStore.self) private var store
    @State private var notice: CabAlertNote?

    var body: some View {
        VStack(spacing: 0) {
            CabSheetBar(title: "Redline Cab Co. / Company office")
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    CabPageHeading(label: "Company office", title: "Your fleet")
                    VStack(alignment: .leading, spacing: 6) {
                        CabKicker(text: "Estimated shift payout", ink: MeterInk.paper)
                        Text(CabPrintFormat.dollars(store.fleetIncome))
                            .font(MeterType.display(58))
                            .foregroundStyle(MeterInk.paper)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(15)
                    .background(MeterInk.red)
                    Text("Add vehicles to your garage and hire drivers to earn company income when you close a shift.")
                        .font(MeterType.body(17))
                    VStack(spacing: 0) {
                        CabSectionHead(title: "Company ledger")
                        CabLedgerLine(label: "Cabs owned", value: String(store.ownedCars.count))
                        CabLedgerLine(label: "Drivers hired", value: String(store.drivers))
                        CabLedgerLine(label: "Cabs available to staff", value: String(max(0, store.ownedCars.count - store.drivers - 1)))
                        CabLedgerLine(label: "Hiring fee", value: CabPrintFormat.dollars(store.driverPrice))
                        CabLedgerLine(label: "Available funds", value: CabPrintFormat.dollars(store.cash))
                    }
                    MeterPrimaryButton(title: "Hire driver  ·  " + CabPrintFormat.dollars(store.driverPrice),
                                       systemImage: "person.badge.plus", action: hire)
                    vipClearance()
                }
                .padding(20)
            }
        }
        .foregroundStyle(MeterInk.black)
        .background(MeterInk.paper.ignoresSafeArea())
        .preferredColorScheme(.light)
        .alert(item: $notice) { n in Alert(title: Text(n.title), message: Text(n.message)) }
    }

    private func vipClearance() -> some View {
        VStack(alignment: .leading, spacing: 7) {
            CabSectionHead(title: "VIP dispatch", aside: store.vipEligible ? "Cleared" : "In training")
            if store.vipEligible {
                Text("VIP requests now appear in your incoming fares.")
                    .font(MeterType.body(15))
            } else {
                CabLedgerLine(label: "Completed fares", value: "\(min(store.trips, store.vipTripRequirement)) / \(store.vipTripRequirement)")
                CabLedgerLine(label: "Driver rating", value: String(format: "%.2f / %.2f", store.rating, store.vipRatingRequirement))
            }
        }
    }

    private func hire() {
        if store.hireDriver() { CabFeedback.earned() }
        else { notice = CabAlertNote(title: "Hiring desk", message: store.lastMessage) }
    }
}
