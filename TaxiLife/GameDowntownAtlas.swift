import Foundation

extension MeterAtlas {
    static func unionStationStop() -> MeterPlace {
        MeterPlace(name: "Union Station", entrance: "under the departures clock", zone: "Station Row")
    }

    static func marlowHotelStop() -> MeterPlace {
        MeterPlace(name: "Marlow Hotel", entrance: "beside the brass luggage cart", zone: "Old Arcade")
    }

    static func mercerMarketStop() -> MeterPlace {
        MeterPlace(name: "Mercer Market", entrance: "at the blue florist awning", zone: "Market Ward")
    }

    static func harborTerminalStop() -> MeterPlace {
        MeterPlace(name: "Harbor Terminal", entrance: "by the foot ferry stairs", zone: "Quay End")
    }

    static func capitolCinemaStop() -> MeterPlace {
        MeterPlace(name: "Capitol Cinema", entrance: "under the letterboard", zone: "Picture Row")
    }

    static func lanternSquareStop() -> MeterPlace {
        MeterPlace(name: "Lantern Square", entrance: "at the newspaper kiosk", zone: "Old Arcade")
    }

    static func bishopLibraryStop() -> MeterPlace {
        MeterPlace(name: "Bishop Library", entrance: "at the west reading-room steps", zone: "Civic Mile")
    }

    static func civicExchangeStop() -> MeterPlace {
        MeterPlace(name: "Civic Exchange", entrance: "beside the parcel entrance", zone: "Civic Mile")
    }

    static func grandArcadeStop() -> MeterPlace {
        MeterPlace(name: "Grand Arcade", entrance: "at the covered clock passage", zone: "Old Arcade")
    }

    static func bellFoundryStop() -> MeterPlace {
        MeterPlace(name: "Bell Foundry", entrance: "by the cast iron gate", zone: "Market Ward")
    }

    static func dunlinBakeryStop() -> MeterPlace {
        MeterPlace(name: "Dunlin Bakery", entrance: "beside the red bread rack", zone: "Station Row")
    }

    static func cityRecordHallStop() -> MeterPlace {
        MeterPlace(name: "City Record Hall", entrance: "under the registry portico", zone: "Civic Mile")
    }

    static func downtownPlaces() -> [MeterPlace] {
        [
            unionStationStop(),
            marlowHotelStop(),
            mercerMarketStop(),
            harborTerminalStop(),
            capitolCinemaStop(),
            lanternSquareStop(),
            bishopLibraryStop(),
            civicExchangeStop(),
            grandArcadeStop(),
            bellFoundryStop(),
            dunlinBakeryStop(),
            cityRecordHallStop(),
        ]
    }

    static func noraEllisBooking() -> MeterBooking {
        MeterBooking(id: "noraEllis", passenger: "Nora Ellis", pickupIndex: 0, dropIndex: 1, need: .smooth,
                     quote: "The pastry boxes on my lap are for a wedding. Easy on the corners?",
                     miles: 3.2, amount: 32, vip: false)
    }

    static func jonahReedBooking() -> MeterBooking {
        MeterBooking(id: "jonahReed", passenger: "Jonah Reed", pickupIndex: 2, dropIndex: 3, need: .prompt,
                     quote: "The ferry boards in ten. Can we catch the next green light?",
                     miles: 5.4, amount: 43, vip: false)
    }

    static func adaChenBooking() -> MeterBooking {
        MeterBooking(id: "adaChen", passenger: "Ada Chen", pickupIndex: 4, dropIndex: 5, need: .social,
                     quote: "That double feature was something. Have you seen the first one?",
                     miles: 2.6, amount: 26, vip: false)
    }

    static func samBellBooking() -> MeterBooking {
        MeterBooking(id: "samBell", passenger: "Sam Bell", pickupIndex: 6, dropIndex: 7, need: .calm,
                     quote: "I have a whole speech to memorize. A little quiet would help.",
                     miles: 3.8, amount: 34, vip: false)
    }

    static func beaPorterBooking() -> MeterBooking {
        MeterBooking(id: "beaPorter", passenger: "Bea Porter", pickupIndex: 8, dropIndex: 9, need: .thrifty,
                     quote: "The cash in my apron has to cover the way home too.",
                     miles: 4.1, amount: 37, vip: false)
    }

    static func ottoKleinBooking() -> MeterBooking {
        MeterBooking(id: "ottoKlein", passenger: "Otto Klein", pickupIndex: 10, dropIndex: 0, need: .prompt,
                     quote: "First bread is due on the station platform before six.",
                     miles: 3.6, amount: 34, vip: false)
    }

    static func livHallBooking() -> MeterBooking {
        MeterBooking(id: "livHall", passenger: "Liv Hall", pickupIndex: 11, dropIndex: 6, need: .smooth,
                     quote: "There are thirty glass negatives in this envelope.",
                     miles: 3.4, amount: 35, vip: false)
    }

    static func cleoMossBooking() -> MeterBooking {
        MeterBooking(id: "cleoMoss", passenger: "Cleo Moss", pickupIndex: 1, dropIndex: 4, need: .scenic,
                     quote: "Show me the neon signs before the matinee starts.",
                     miles: 4.7, amount: 41, vip: false)
    }

    static func tomPriceBooking() -> MeterBooking {
        MeterBooking(id: "tomPrice", passenger: "Tom Price", pickupIndex: 7, dropIndex: 2, need: .social,
                     quote: "My granddad ran a stall here. What still sells out first?",
                     miles: 3.7, amount: 34, vip: false)
    }

    static func minaFrostBooking() -> MeterBooking {
        MeterBooking(id: "minaFrost", passenger: "Mina Frost", pickupIndex: 5, dropIndex: 10, need: .calm,
                     quote: "I just closed the night switchboard. A quiet seat sounds perfect.",
                     miles: 2.9, amount: 29, vip: false)
    }

    static func gusFlintBooking() -> MeterBooking {
        MeterBooking(id: "gusFlint", passenger: "Gus Flint", pickupIndex: 9, dropIndex: 8, need: .traffic,
                     quote: "The market junction has been backed up all day. Please take whichever road is moving.",
                     miles: 4.3, amount: 38, vip: false)
    }

    static func imaniWestBooking() -> MeterBooking {
        MeterBooking(id: "imaniWest", passenger: "Imani West", pickupIndex: 0, dropIndex: 11, need: .prompt,
                     quote: "The registrar is holding the book open for me.",
                     miles: 5.8, amount: 82, vip: true)
    }

    static func downtownBookings() -> [MeterBooking] {
        [
            noraEllisBooking(),
            jonahReedBooking(),
            adaChenBooking(),
            samBellBooking(),
            beaPorterBooking(),
            ottoKleinBooking(),
            livHallBooking(),
            cleoMossBooking(),
            tomPriceBooking(),
            minaFrostBooking(),
            gusFlintBooking(),
            imaniWestBooking(),
        ]
    }
}
