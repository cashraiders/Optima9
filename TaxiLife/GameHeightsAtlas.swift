import Foundation

extension MeterAtlas {
    static func beaconObservatoryStop() -> MeterPlace {
        MeterPlace(name: "Beacon Observatory", entrance: "beside the telescope dome", zone: "Summit")
    }

    static func wrenAcademyStop() -> MeterPlace {
        MeterPlace(name: "Wren Academy", entrance: "at the headmaster gate", zone: "Academy Rise")
    }

    static func towerRelayStop() -> MeterPlace {
        MeterPlace(name: "Tower Relay", entrance: "below the radio mast", zone: "Summit")
    }

    static func starlightInnStop() -> MeterPlace {
        MeterPlace(name: "Starlight Inn", entrance: "at the crescent driveway", zone: "High Street")
    }

    static func contourStepsStop() -> MeterPlace {
        MeterPlace(name: "Contour Steps", entrance: "by the lower rail", zone: "West Bluff")
    }

    static func quarryLookoutStop() -> MeterPlace {
        MeterPlace(name: "Quarry Lookout", entrance: "beside the survey marker", zone: "West Bluff")
    }

    static func pikeTerraceStop() -> MeterPlace {
        MeterPlace(name: "Pike Terrace", entrance: "at the painted bench", zone: "High Street")
    }

    static func signalMuseumStop() -> MeterPlace {
        MeterPlace(name: "Signal Museum", entrance: "under the semaphore sign", zone: "Summit")
    }

    static func eagleCourtStop() -> MeterPlace {
        MeterPlace(name: "Eagle Court", entrance: "beside the stone bird", zone: "Academy Rise")
    }

    static func hillcrestBathsStop() -> MeterPlace {
        MeterPlace(name: "Hillcrest Baths", entrance: "under the tiled awning", zone: "High Street")
    }

    static func compassLodgeStop() -> MeterPlace {
        MeterPlace(name: "Compass Lodge", entrance: "at the hikers porch", zone: "West Bluff")
    }

    static func altitudeClubStop() -> MeterPlace {
        MeterPlace(name: "Altitude Club", entrance: "beside the brass lift", zone: "Academy Rise")
    }

    static func heightsPlaces() -> [MeterPlace] {
        [
            beaconObservatoryStop(),
            wrenAcademyStop(),
            towerRelayStop(),
            starlightInnStop(),
            contourStepsStop(),
            quarryLookoutStop(),
            pikeTerraceStop(),
            signalMuseumStop(),
            eagleCourtStop(),
            hillcrestBathsStop(),
            compassLodgeStop(),
            altitudeClubStop(),
        ]
    }

    static func orlaVegaBooking() -> MeterBooking {
        MeterBooking(id: "orlaVega", passenger: "Orla Vega", pickupIndex: 0, dropIndex: 2, need: .smooth,
                     quote: "There is a polished telescope mirror in the padded case.",
                     miles: 4.5, amount: 48, vip: false)
    }

    static func leonPageBooking() -> MeterBooking {
        MeterBooking(id: "leonPage", passenger: "Leon Page", pickupIndex: 1, dropIndex: 8, need: .prompt,
                     quote: "My team is lining up for the school photograph.",
                     miles: 3.9, amount: 43, vip: false)
    }

    static func unaMarshBooking() -> MeterBooking {
        MeterBooking(id: "unaMarsh", passenger: "Una Marsh", pickupIndex: 2, dropIndex: 7, need: .calm,
                     quote: "The relay hummed in my ears all night.",
                     miles: 4.2, amount: 44, vip: false)
    }

    static func daleFordBooking() -> MeterBooking {
        MeterBooking(id: "daleFord", passenger: "Dale Ford", pickupIndex: 3, dropIndex: 9, need: .social,
                     quote: "What do the cab drivers call this hill when it snows?",
                     miles: 4.9, amount: 49, vip: false)
    }

    static func kiraWestBooking() -> MeterBooking {
        MeterBooking(id: "kiraWest", passenger: "Kira West", pickupIndex: 4, dropIndex: 5, need: .scenic,
                     quote: "I brought my camera for the curve above the quarry.",
                     miles: 5.7, amount: 54, vip: false)
    }

    static func ivanPikeBooking() -> MeterBooking {
        MeterBooking(id: "ivanPike", passenger: "Ivan Pike", pickupIndex: 5, dropIndex: 10, need: .thrifty,
                     quote: "The survey allowance does not cover tolls.",
                     miles: 4.8, amount: 48, vip: false)
    }

    static func janeSnowBooking() -> MeterBooking {
        MeterBooking(id: "janeSnow", passenger: "Jane Snow", pickupIndex: 6, dropIndex: 3, need: .smooth,
                     quote: "There is a birthday trifle in this tin.",
                     miles: 3.4, amount: 39, vip: false)
    }

    static func wesMoonBooking() -> MeterBooking {
        MeterBooking(id: "wesMoon", passenger: "Wes Moon", pickupIndex: 7, dropIndex: 0, need: .prompt,
                     quote: "The telescope slot is mine for just twenty minutes.",
                     miles: 5.1, amount: 52, vip: false)
    }

    static func tessHareBooking() -> MeterBooking {
        MeterBooking(id: "tessHare", passenger: "Tess Hare", pickupIndex: 8, dropIndex: 11, need: .social,
                     quote: "Do you know why there is a stone eagle by the court?",
                     miles: 4.4, amount: 46, vip: false)
    }

    static func lyleNashBooking() -> MeterBooking {
        MeterBooking(id: "lyleNash", passenger: "Lyle Nash", pickupIndex: 9, dropIndex: 6, need: .calm,
                     quote: "I finally left the echo of that pool. Peace and quiet, please.",
                     miles: 3.9, amount: 43, vip: false)
    }

    static func noaPriceBooking() -> MeterBooking {
        MeterBooking(id: "noaPrice", passenger: "Noa Price", pickupIndex: 10, dropIndex: 4, need: .traffic,
                     quote: "The ridge road jams whenever the lookout fills. Could you steer clear of the line?",
                     miles: 5.3, amount: 51, vip: false)
    }

    static func maeDarrowBooking() -> MeterBooking {
        MeterBooking(id: "maeDarrow", passenger: "Mae Darrow", pickupIndex: 11, dropIndex: 1, need: .scenic,
                     quote: "Could we pass the overlook? My old school is visible from it.",
                     miles: 6.4, amount: 104, vip: true)
    }

    static func heightsBookings() -> [MeterBooking] {
        [
            orlaVegaBooking(),
            leonPageBooking(),
            unaMarshBooking(),
            daleFordBooking(),
            kiraWestBooking(),
            ivanPikeBooking(),
            janeSnowBooking(),
            wesMoonBooking(),
            tessHareBooking(),
            lyleNashBooking(),
            noaPriceBooking(),
            maeDarrowBooking(),
        ]
    }
}
