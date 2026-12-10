import Foundation

extension MeterAtlas {
    static func terminalOneStop() -> MeterPlace {
        MeterPlace(name: "Terminal One", entrance: "by the domestic pickup pillar", zone: "Departures")
    }

    static func cargoGateCStop() -> MeterPlace {
        MeterPlace(name: "Cargo Gate C", entrance: "at the marked staff lay-by", zone: "Freight Apron")
    }

    static func crewLodgeStop() -> MeterPlace {
        MeterPlace(name: "Crew Lodge", entrance: "beneath the shuttle canopy", zone: "Crew Village")
    }

    static func meridianHangarStop() -> MeterPlace {
        MeterPlace(name: "Meridian Hangar", entrance: "at the visitor barrier", zone: "East Apron")
    }

    static func runwayCafeStop() -> MeterPlace {
        MeterPlace(name: "Runway Cafe", entrance: "by the propeller sign", zone: "Crew Village")
    }

    static func terminalThreeStop() -> MeterPlace {
        MeterPlace(name: "Terminal Three", entrance: "at the arrivals clock", zone: "Arrivals")
    }

    static func pilotSchoolStop() -> MeterPlace {
        MeterPlace(name: "Pilot School", entrance: "at the simulator building", zone: "East Apron")
    }

    static func airMailDepotStop() -> MeterPlace {
        MeterPlace(name: "Air Mail Depot", entrance: "beside the blue parcel cage", zone: "Freight Apron")
    }

    static func aviationArchiveStop() -> MeterPlace {
        MeterPlace(name: "Aviation Archive", entrance: "at the model aircraft window", zone: "East Apron")
    }

    static func weatherStationStop() -> MeterPlace {
        MeterPlace(name: "Weather Station", entrance: "below the windsock", zone: "Crew Village")
    }

    static func controlAnnexStop() -> MeterPlace {
        MeterPlace(name: "Control Annex", entrance: "at the ground crew entrance", zone: "Departures")
    }

    static func westParkadeStop() -> MeterPlace {
        MeterPlace(name: "West Parkade", entrance: "beside the lift to arrivals", zone: "Arrivals")
    }

    static func airportPlaces() -> [MeterPlace] {
        [
            terminalOneStop(),
            cargoGateCStop(),
            crewLodgeStop(),
            meridianHangarStop(),
            runwayCafeStop(),
            terminalThreeStop(),
            pilotSchoolStop(),
            airMailDepotStop(),
            aviationArchiveStop(),
            weatherStationStop(),
            controlAnnexStop(),
            westParkadeStop(),
        ]
    }

    static func selaByrdBooking() -> MeterBooking {
        MeterBooking(id: "selaByrd", passenger: "Sela Byrd", pickupIndex: 0, dropIndex: 5, need: .prompt,
                     quote: "Our gate changed terminals. Boarding has already started.",
                     miles: 5.6, amount: 56, vip: false)
    }

    static func kianCrossBooking() -> MeterBooking {
        MeterBooking(id: "kianCross", passenger: "Kian Cross", pickupIndex: 1, dropIndex: 7, need: .smooth,
                     quote: "The instrument crate must stay level through every bend.",
                     miles: 4.7, amount: 49, vip: false)
    }

    static func veraMossBooking() -> MeterBooking {
        MeterBooking(id: "veraMoss", passenger: "Vera Moss", pickupIndex: 2, dropIndex: 4, need: .calm,
                     quote: "My crew just crossed six time zones.",
                     miles: 3.6, amount: 43, vip: false)
    }

    static func paxGreyBooking() -> MeterBooking {
        MeterBooking(id: "paxGrey", passenger: "Pax Grey", pickupIndex: 3, dropIndex: 6, need: .social,
                     quote: "Want to hear what the first simulator was made of?",
                     miles: 4.1, amount: 45, vip: false)
    }

    static func zaraKeelBooking() -> MeterBooking {
        MeterBooking(id: "zaraKeel", passenger: "Zara Keel", pickupIndex: 4, dropIndex: 9, need: .scenic,
                     quote: "Take me by the fence where you can see the seaplanes.",
                     miles: 5.3, amount: 53, vip: false)
    }

    static func julesColeBooking() -> MeterBooking {
        MeterBooking(id: "julesCole", passenger: "Jules Cole", pickupIndex: 5, dropIndex: 11, need: .thrifty,
                     quote: "The airline gave me a very small transfer voucher.",
                     miles: 3.9, amount: 44, vip: false)
    }

    static func ianLimBooking() -> MeterBooking {
        MeterBooking(id: "ianLim", passenger: "Ian Lim", pickupIndex: 6, dropIndex: 3, need: .smooth,
                     quote: "I carry this old gyro in a padded lunchbox.",
                     miles: 4.5, amount: 48, vip: false)
    }

    static func elsaRoweBooking() -> MeterBooking {
        MeterBooking(id: "elsaRowe", passenger: "Elsa Rowe", pickupIndex: 7, dropIndex: 1, need: .prompt,
                     quote: "The last postal aircraft is loading right now.",
                     miles: 5.9, amount: 58, vip: false)
    }

    static func remyFoxBooking() -> MeterBooking {
        MeterBooking(id: "remyFox", passenger: "Remy Fox", pickupIndex: 8, dropIndex: 10, need: .social,
                     quote: "I cataloged a plane made entirely in this city.",
                     miles: 4.4, amount: 48, vip: false)
    }

    static func neilDunneBooking() -> MeterBooking {
        MeterBooking(id: "neilDunne", passenger: "Neil Dunne", pickupIndex: 9, dropIndex: 2, need: .calm,
                     quote: "It has been a long storm watch. No radio, thanks.",
                     miles: 4.8, amount: 50, vip: false)
    }

    static func eveGlassBooking() -> MeterBooking {
        MeterBooking(id: "eveGlass", passenger: "Eve Glass", pickupIndex: 10, dropIndex: 8, need: .traffic,
                     quote: "I have already queued at arrivals. Please find the least congested road.",
                     miles: 5.5, amount: 55, vip: false)
    }

    static func lucaFinchBooking() -> MeterBooking {
        MeterBooking(id: "lucaFinch", passenger: "Luca Finch", pickupIndex: 11, dropIndex: 0, need: .prompt,
                     quote: "The orchestra flies tonight. Their conductor is in your cab.",
                     miles: 6.2, amount: 112, vip: true)
    }

    static func airportBookings() -> [MeterBooking] {
        [
            selaByrdBooking(),
            kianCrossBooking(),
            veraMossBooking(),
            paxGreyBooking(),
            zaraKeelBooking(),
            julesColeBooking(),
            ianLimBooking(),
            elsaRoweBooking(),
            remyFoxBooking(),
            neilDunneBooking(),
            eveGlassBooking(),
            lucaFinchBooking(),
        ]
    }
}
