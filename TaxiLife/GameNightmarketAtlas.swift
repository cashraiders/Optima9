import Foundation

extension MeterAtlas {
    static func emberAlleyStop() -> MeterPlace {
        MeterPlace(name: "Ember Alley", entrance: "under the noodle lantern", zone: "Wok Row")
    }

    static func moonlightArcadeStop() -> MeterPlace {
        MeterPlace(name: "Moonlight Arcade", entrance: "at the token window", zone: "Neon Mile")
    }

    static func jadeTeaRoomStop() -> MeterPlace {
        MeterPlace(name: "Jade Tea Room", entrance: "beside the bamboo screen", zone: "Canal Walk")
    }

    static func velvetRadioStop() -> MeterPlace {
        MeterPlace(name: "Velvet Radio", entrance: "by the booth on wheels", zone: "Neon Mile")
    }

    static func fiveSpiceCourtStop() -> MeterPlace {
        MeterPlace(name: "Five Spice Court", entrance: "beside the dumpling counter", zone: "Wok Row")
    }

    static func lotusBridgeStop() -> MeterPlace {
        MeterPlace(name: "Lotus Bridge", entrance: "at the stone lotus rail", zone: "Canal Walk")
    }

    static func pearlLaundryStop() -> MeterPlace {
        MeterPlace(name: "Pearl Laundry", entrance: "near the night service bell", zone: "Textile Lane")
    }

    static func mirrorPalaceStop() -> MeterPlace {
        MeterPlace(name: "Mirror Palace", entrance: "beneath the mirrorball", zone: "Neon Mile")
    }

    static func copperKettleStop() -> MeterPlace {
        MeterPlace(name: "Copper Kettle", entrance: "at the copper rain chain", zone: "Wok Row")
    }

    static func indigoWorkshopStop() -> MeterPlace {
        MeterPlace(name: "Indigo Workshop", entrance: "beside the dye line", zone: "Textile Lane")
    }

    static func paperMoonPierStop() -> MeterPlace {
        MeterPlace(name: "Paper Moon Pier", entrance: "by the lantern barges", zone: "Canal Walk")
    }

    static func silkRowStop() -> MeterPlace {
        MeterPlace(name: "Silk Row", entrance: "at the bolt fabric stall", zone: "Textile Lane")
    }

    static func nightmarketPlaces() -> [MeterPlace] {
        [
            emberAlleyStop(),
            moonlightArcadeStop(),
            jadeTeaRoomStop(),
            velvetRadioStop(),
            fiveSpiceCourtStop(),
            lotusBridgeStop(),
            pearlLaundryStop(),
            mirrorPalaceStop(),
            copperKettleStop(),
            indigoWorkshopStop(),
            paperMoonPierStop(),
            silkRowStop(),
        ]
    }

    static func juneLakeBooking() -> MeterBooking {
        MeterBooking(id: "juneLake", passenger: "June Lake", pickupIndex: 0, dropIndex: 4, need: .smooth,
                     quote: "The soup stock has been simmering since yesterday.",
                     miles: 4.1, amount: 46, vip: false)
    }

    static func nicoWadeBooking() -> MeterBooking {
        MeterBooking(id: "nicoWade", passenger: "Nico Wade", pickupIndex: 1, dropIndex: 7, need: .social,
                     quote: "Have you ever beaten the last level of the moon game?",
                     miles: 4.7, amount: 49, vip: false)
    }

    static func anyaKingBooking() -> MeterBooking {
        MeterBooking(id: "anyaKing", passenger: "Anya King", pickupIndex: 2, dropIndex: 5, need: .scenic,
                     quote: "The lantern boats only come through once an evening.",
                     miles: 5.1, amount: 53, vip: false)
    }

    static func omarValeBooking() -> MeterBooking {
        MeterBooking(id: "omarVale", passenger: "Omar Vale", pickupIndex: 3, dropIndex: 1, need: .prompt,
                     quote: "My midnight broadcast starts from the arcade booth.",
                     miles: 5.3, amount: 55, vip: false)
    }

    static func elleSnowBooking() -> MeterBooking {
        MeterBooking(id: "elleSnow", passenger: "Elle Snow", pickupIndex: 4, dropIndex: 8, need: .thrifty,
                     quote: "I need the change for ginger and scallions.",
                     miles: 3.8, amount: 43, vip: false)
    }

    static func bramHoltBooking() -> MeterBooking {
        MeterBooking(id: "bramHolt", passenger: "Bram Holt", pickupIndex: 5, dropIndex: 10, need: .calm,
                     quote: "I would like to listen to the water for a while.",
                     miles: 4.6, amount: 48, vip: false)
    }

    static func sumiWestBooking() -> MeterBooking {
        MeterBooking(id: "sumiWest", passenger: "Sumi West", pickupIndex: 6, dropIndex: 11, need: .smooth,
                     quote: "These silk cuffs just came off the steam press.",
                     miles: 3.7, amount: 43, vip: false)
    }

    static func rioGreenBooking() -> MeterBooking {
        MeterBooking(id: "rioGreen", passenger: "Rio Green", pickupIndex: 7, dropIndex: 3, need: .social,
                     quote: "Every mirror in there tells a different story. Pick one.",
                     miles: 4.9, amount: 51, vip: false)
    }

    static func leeDyerBooking() -> MeterBooking {
        MeterBooking(id: "leeDyer", passenger: "Lee Dyer", pickupIndex: 8, dropIndex: 0, need: .prompt,
                     quote: "The noodles need to reach the alley while they are hot.",
                     miles: 4.3, amount: 47, vip: false)
    }

    static func amyStarrBooking() -> MeterBooking {
        MeterBooking(id: "amyStarr", passenger: "Amy Starr", pickupIndex: 9, dropIndex: 6, need: .traffic,
                     quote: "I can see the line of brake lights from here. Can we avoid the market jam?",
                     miles: 4.0, amount: 45, vip: false)
    }

    static func boHartBooking() -> MeterBooking {
        MeterBooking(id: "boHart", passenger: "Bo Hart", pickupIndex: 10, dropIndex: 2, need: .scenic,
                     quote: "Take the canal bank. The paper moons look best in pairs.",
                     miles: 5.4, amount: 56, vip: false)
    }

    static func yaraLaneBooking() -> MeterBooking {
        MeterBooking(id: "yaraLane", passenger: "Yara Lane", pickupIndex: 11, dropIndex: 9, need: .calm,
                     quote: "I need to picture the final dress before the workshop opens.",
                     miles: 6.0, amount: 118, vip: true)
    }

    static func nightmarketBookings() -> [MeterBooking] {
        [
            juneLakeBooking(),
            nicoWadeBooking(),
            anyaKingBooking(),
            omarValeBooking(),
            elleSnowBooking(),
            bramHoltBooking(),
            sumiWestBooking(),
            rioGreenBooking(),
            leeDyerBooking(),
            amyStarrBooking(),
            boHartBooking(),
            yaraLaneBooking(),
        ]
    }
}
