import Foundation

enum MeterAtlas {
    static func downtownDistrict() -> MeterDistrict {
        MeterDistrict(id: "downtown", name: "Downtown",
                      detail: "Brick hotels, clock towers and a constant stream of station fares.", price: 0, requiredTrips: 0)
    }

    static func docksDistrict() -> MeterDistrict {
        MeterDistrict(id: "docks", name: "East Docks",
                      detail: "Shipyards and ferry slips along the working waterfront.", price: 115, requiredTrips: 2)
    }

    static func midtownDistrict() -> MeterDistrict {
        MeterDistrict(id: "midtown", name: "Midtown",
                      detail: "Theater crowds and press deadlines keep the meter turning.", price: 180, requiredTrips: 4)
    }

    static func gardensDistrict() -> MeterDistrict {
        MeterDistrict(id: "gardens", name: "Glass Gardens",
                      detail: "Trams thread the greenhouses and old exhibition grounds.", price: 260, requiredTrips: 6)
    }

    static func heightsDistrict() -> MeterDistrict {
        MeterDistrict(id: "heights", name: "Beacon Heights",
                      detail: "Hill climbs link observatories, villas and radio towers.", price: 340, requiredTrips: 9)
    }

    static func airportDistrict() -> MeterDistrict {
        MeterDistrict(id: "airport", name: "Airfield",
                      detail: "Red-eye crews and runway transfers around Mercer Field.", price: 435, requiredTrips: 12)
    }

    static func nightmarketDistrict() -> MeterDistrict {
        MeterDistrict(id: "nightmarket", name: "Night Market",
                      detail: "After-hours kitchens and neon arcades on the old canal.", price: 530, requiredTrips: 15)
    }

    static func islandDistrict() -> MeterDistrict {
        MeterDistrict(id: "island", name: "Pelican Island",
                      detail: "Coastal hotels and lighthouse roads beyond the causeway.", price: 690, requiredTrips: 19)
    }

    static func allDistricts() -> [MeterDistrict] {
        [
            downtownDistrict(),
            docksDistrict(),
            midtownDistrict(),
            gardensDistrict(),
            heightsDistrict(),
            airportDistrict(),
            nightmarketDistrict(),
            islandDistrict(),
        ]
    }

    static func places(in districtID: String) -> [MeterPlace] {
        switch districtID {
        case "docks": docksPlaces()
        case "midtown": midtownPlaces()
        case "gardens": gardensPlaces()
        case "heights": heightsPlaces()
        case "airport": airportPlaces()
        case "nightmarket": nightmarketPlaces()
        case "island": islandPlaces()
        default: downtownPlaces()
        }
    }

    static func bookings(in districtID: String) -> [MeterBooking] {
        switch districtID {
        case "docks": docksBookings()
        case "midtown": midtownBookings()
        case "gardens": gardensBookings()
        case "heights": heightsBookings()
        case "airport": airportBookings()
        case "nightmarket": nightmarketBookings()
        case "island": islandBookings()
        default: downtownBookings()
        }
    }

    static func corridors(in districtID: String) -> [MeterCorridor] {
        switch districtID {
        case "docks": docksCorridors()
        case "midtown": midtownCorridors()
        case "gardens": gardensCorridors()
        case "heights": heightsCorridors()
        case "airport": airportCorridors()
        case "nightmarket": nightmarketCorridors()
        case "island": islandCorridors()
        default: downtownCorridors()
        }
    }

    static func events(in districtID: String) -> [MeterEvent] {
        switch districtID {
        case "docks": docksEvents()
        case "midtown": midtownEvents()
        case "gardens": gardensEvents()
        case "heights": heightsEvents()
        case "airport": airportEvents()
        case "nightmarket": nightmarketEvents()
        case "island": islandEvents()
        default: downtownEvents()
        }
    }

    static func contracts(in districtID: String) -> [MeterContract] {
        switch districtID {
        case "docks": docksContracts()
        case "midtown": midtownContracts()
        case "gardens": gardensContracts()
        case "heights": heightsContracts()
        case "airport": airportContracts()
        case "nightmarket": nightmarketContracts()
        case "island": islandContracts()
        default: downtownContracts()
        }
    }
}
