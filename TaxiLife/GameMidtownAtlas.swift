import Foundation

extension MeterAtlas {
    static func orpheumStageStop() -> MeterPlace {
        MeterPlace(name: "Orpheum Stage", entrance: "beside the stage door", zone: "Theater Mile")
    }

    static func argusPressStop() -> MeterPlace {
        MeterPlace(name: "Argus Press", entrance: "at the late-edition window", zone: "Press Row")
    }

    static func asterStudiosStop() -> MeterPlace {
        MeterPlace(name: "Aster Studios", entrance: "under the recording lamp", zone: "Music Ward")
    }

    static func sevenBellsDinerStop() -> MeterPlace {
        MeterPlace(name: "Seven Bells Diner", entrance: "at the corner booth window", zone: "Press Row")
    }

    static func atlasBallroomStop() -> MeterPlace {
        MeterPlace(name: "Atlas Ballroom", entrance: "under the gold fanlight", zone: "Theater Mile")
    }

    static func medleyRecordsStop() -> MeterPlace {
        MeterPlace(name: "Medley Records", entrance: "by the sidewalk record bin", zone: "Music Ward")
    }

    static func silversmithCourtStop() -> MeterPlace {
        MeterPlace(name: "Silversmith Court", entrance: "beside the clock repair shop", zone: "Guild Row")
    }

    static func gallerySeventeenStop() -> MeterPlace {
        MeterPlace(name: "Gallery Seventeen", entrance: "at the sculpture entrance", zone: "Guild Row")
    }

    static func broadcastHouseStop() -> MeterPlace {
        MeterPlace(name: "Broadcast House", entrance: "by the outside broadcast truck", zone: "Press Row")
    }

    static func operaAnnexStop() -> MeterPlace {
        MeterPlace(name: "Opera Annex", entrance: "beside the rehearsal gate", zone: "Theater Mile")
    }

    static func cloverTailorsStop() -> MeterPlace {
        MeterPlace(name: "Clover Tailors", entrance: "at the green fitting-room awning", zone: "Guild Row")
    }

    static func geminiLanesStop() -> MeterPlace {
        MeterPlace(name: "Gemini Lanes", entrance: "under the twin pin sign", zone: "Music Ward")
    }

    static func midtownPlaces() -> [MeterPlace] {
        [
            orpheumStageStop(),
            argusPressStop(),
            asterStudiosStop(),
            sevenBellsDinerStop(),
            atlasBallroomStop(),
            medleyRecordsStop(),
            silversmithCourtStop(),
            gallerySeventeenStop(),
            broadcastHouseStop(),
            operaAnnexStop(),
            cloverTailorsStop(),
            geminiLanesStop(),
        ]
    }

    static func almaBlakeBooking() -> MeterBooking {
        MeterBooking(id: "almaBlake", passenger: "Alma Blake", pickupIndex: 0, dropIndex: 4, need: .prompt,
                     quote: "I change costumes in exactly thirteen minutes.",
                     miles: 4.4, amount: 45, vip: false)
    }

    static func fredLinBooking() -> MeterBooking {
        MeterBooking(id: "fredLin", passenger: "Fred Lin", pickupIndex: 1, dropIndex: 8, need: .smooth,
                     quote: "Careful. These fresh proof sheets have wet ink.",
                     miles: 3.7, amount: 38, vip: false)
    }

    static func taraFinchBooking() -> MeterBooking {
        MeterBooking(id: "taraFinch", passenger: "Tara Finch", pickupIndex: 2, dropIndex: 5, need: .calm,
                     quote: "I am mixing a quartet in my head. Could we keep it quiet?",
                     miles: 3.9, amount: 39, vip: false)
    }

    static func royEllisBooking() -> MeterBooking {
        MeterBooking(id: "royEllis", passenger: "Roy Ellis", pickupIndex: 3, dropIndex: 1, need: .social,
                     quote: "I have served every night editor in town. Want a story?",
                     miles: 3.3, amount: 37, vip: false)
    }

    static func meiGrantBooking() -> MeterBooking {
        MeterBooking(id: "meiGrant", passenger: "Mei Grant", pickupIndex: 4, dropIndex: 9, need: .scenic,
                     quote: "I want to see the old marquee before our rehearsal.",
                     miles: 5.2, amount: 48, vip: false)
    }

    static func joelNorthBooking() -> MeterBooking {
        MeterBooking(id: "joelNorth", passenger: "Joel North", pickupIndex: 5, dropIndex: 11, need: .thrifty,
                     quote: "My record money is all in this sleeve. Back streets please.",
                     miles: 4.6, amount: 43, vip: false)
    }

    static func willaParkBooking() -> MeterBooking {
        MeterBooking(id: "willaPark", passenger: "Willa Park", pickupIndex: 6, dropIndex: 7, need: .smooth,
                     quote: "A silver finial keeps rolling around in this case.",
                     miles: 3.1, amount: 34, vip: false)
    }

    static func kitWardBooking() -> MeterBooking {
        MeterBooking(id: "kitWard", passenger: "Kit Ward", pickupIndex: 7, dropIndex: 10, need: .social,
                     quote: "If you could hang one city painting in your cab, which one?",
                     miles: 4.2, amount: 41, vip: false)
    }

    static func louKleinBooking() -> MeterBooking {
        MeterBooking(id: "louKlein", passenger: "Lou Klein", pickupIndex: 8, dropIndex: 0, need: .traffic,
                     quote: "The theater crowd is backing up the main road. Can we go around it?",
                     miles: 5.3, amount: 51, vip: false)
    }

    static func giaSantosBooking() -> MeterBooking {
        MeterBooking(id: "giaSantos", passenger: "Gia Santos", pickupIndex: 9, dropIndex: 2, need: .calm,
                     quote: "I need to rest my voice before the session.",
                     miles: 4.8, amount: 46, vip: false)
    }

    static func raviMayBooking() -> MeterBooking {
        MeterBooking(id: "raviMay", passenger: "Ravi May", pickupIndex: 10, dropIndex: 3, need: .thrifty,
                     quote: "My last suit job paid in meal tickets. Skip the toll?",
                     miles: 3.9, amount: 38, vip: false)
    }

    static func edieBanksBooking() -> MeterBooking {
        MeterBooking(id: "edieBanks", passenger: "Edie Banks", pickupIndex: 11, dropIndex: 6, need: .smooth,
                     quote: "The championship bowling pin has a hand-blown glass crown.",
                     miles: 5.9, amount: 94, vip: true)
    }

    static func midtownBookings() -> [MeterBooking] {
        [
            almaBlakeBooking(),
            fredLinBooking(),
            taraFinchBooking(),
            royEllisBooking(),
            meiGrantBooking(),
            joelNorthBooking(),
            willaParkBooking(),
            kitWardBooking(),
            louKleinBooking(),
            giaSantosBooking(),
            raviMayBooking(),
            edieBanksBooking(),
        ]
    }
}
