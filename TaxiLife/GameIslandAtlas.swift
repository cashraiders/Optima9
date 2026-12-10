import Foundation

extension MeterAtlas {
    static func pelicanLandingStop() -> MeterPlace {
        MeterPlace(name: "Pelican Landing", entrance: "beside the water taxi ramp", zone: "Ferry End")
    }

    static func saltairHotelStop() -> MeterPlace {
        MeterPlace(name: "Saltair Hotel", entrance: "under the shell canopy", zone: "Coral Strip")
    }

    static func gullPointLightStop() -> MeterPlace {
        MeterPlace(name: "Gull Point Light", entrance: "at the keeper cottage", zone: "Headland")
    }

    static func coralBathingClubStop() -> MeterPlace {
        MeterPlace(name: "Coral Bathing Club", entrance: "at the changing cabin gate", zone: "Coral Strip")
    }

    static func glassBeachStop() -> MeterPlace {
        MeterPlace(name: "Glass Beach", entrance: "beside the tidepool stairs", zone: "Headland")
    }

    static func seaGlassWorksStop() -> MeterPlace {
        MeterPlace(name: "Sea Glass Works", entrance: "at the kiln courtyard", zone: "Coral Strip")
    }

    static func sandpiperCourtStop() -> MeterPlace {
        MeterPlace(name: "Sandpiper Court", entrance: "near the painted cabanas", zone: "Palm End")
    }

    static func causewayCafeStop() -> MeterPlace {
        MeterPlace(name: "Causeway Cafe", entrance: "by the tollhouse mural", zone: "Ferry End")
    }

    static func coveAquariumStop() -> MeterPlace {
        MeterPlace(name: "Cove Aquarium", entrance: "under the reef mosaic", zone: "Palm End")
    }

    static func oldSignalFortStop() -> MeterPlace {
        MeterPlace(name: "Old Signal Fort", entrance: "inside the lower arch", zone: "Headland")
    }

    static func juniperMarinaStop() -> MeterPlace {
        MeterPlace(name: "Juniper Marina", entrance: "by the launch master office", zone: "Ferry End")
    }

    static func palmettoInnStop() -> MeterPlace {
        MeterPlace(name: "Palmetto Inn", entrance: "at the croquet lawn", zone: "Palm End")
    }

    static func islandPlaces() -> [MeterPlace] {
        [
            pelicanLandingStop(),
            saltairHotelStop(),
            gullPointLightStop(),
            coralBathingClubStop(),
            glassBeachStop(),
            seaGlassWorksStop(),
            sandpiperCourtStop(),
            causewayCafeStop(),
            coveAquariumStop(),
            oldSignalFortStop(),
            juniperMarinaStop(),
            palmettoInnStop(),
        ]
    }

    static func leahFinchBooking() -> MeterBooking {
        MeterBooking(id: "leahFinch", passenger: "Leah Finch", pickupIndex: 0, dropIndex: 10, need: .prompt,
                     quote: "We have one more crossing before the tide drops.",
                     miles: 5.4, amount: 57, vip: false)
    }

    static func solReedBooking() -> MeterBooking {
        MeterBooking(id: "solReed", passenger: "Sol Reed", pickupIndex: 1, dropIndex: 3, need: .smooth,
                     quote: "That cake topper is made of spun sugar.",
                     miles: 4.2, amount: 48, vip: false)
    }

    static func dinaBlairBooking() -> MeterBooking {
        MeterBooking(id: "dinaBlair", passenger: "Dina Blair", pickupIndex: 2, dropIndex: 9, need: .scenic,
                     quote: "I want to see the old fort from the coast road.",
                     miles: 6.1, amount: 62, vip: false)
    }

    static func kaiFrostBooking() -> MeterBooking {
        MeterBooking(id: "kaiFrost", passenger: "Kai Frost", pickupIndex: 3, dropIndex: 4, need: .social,
                     quote: "Do you know the island rule about the first swim of summer?",
                     miles: 4.5, amount: 50, vip: false)
    }

    static func dotPennBooking() -> MeterBooking {
        MeterBooking(id: "dotPenn", passenger: "Dot Penn", pickupIndex: 4, dropIndex: 5, need: .thrifty,
                     quote: "I am saving the last of my change for the glass furnace.",
                     miles: 4.0, amount: 46, vip: false)
    }

    static func alixValeBooking() -> MeterBooking {
        MeterBooking(id: "alixVale", passenger: "Alix Vale", pickupIndex: 5, dropIndex: 1, need: .smooth,
                     quote: "This vase was blown an hour ago. Even the rim is delicate.",
                     miles: 4.8, amount: 52, vip: false)
    }

    static func gabeMayBooking() -> MeterBooking {
        MeterBooking(id: "gabeMay", passenger: "Gabe May", pickupIndex: 6, dropIndex: 11, need: .calm,
                     quote: "I carry a crossword for these quiet afternoon rides.",
                     miles: 3.7, amount: 44, vip: false)
    }

    static func umaChanBooking() -> MeterBooking {
        MeterBooking(id: "umaChan", passenger: "Uma Chan", pickupIndex: 7, dropIndex: 0, need: .prompt,
                     quote: "My sister is coming in on the ferry with all our luggage.",
                     miles: 5.6, amount: 59, vip: false)
    }

    static func tobyAshBooking() -> MeterBooking {
        MeterBooking(id: "tobyAsh", passenger: "Toby Ash", pickupIndex: 8, dropIndex: 6, need: .social,
                     quote: "Ask me about the turtle who runs the aquarium.",
                     miles: 4.6, amount: 51, vip: false)
    }

    static func roseFinnBooking() -> MeterBooking {
        MeterBooking(id: "roseFinn", passenger: "Rose Finn", pickupIndex: 9, dropIndex: 2, need: .scenic,
                     quote: "Could we follow the headland before the beacon lights up?",
                     miles: 6.3, amount: 64, vip: false)
    }

    static func alecShawBooking() -> MeterBooking {
        MeterBooking(id: "alecShaw", passenger: "Alec Shaw", pickupIndex: 10, dropIndex: 7, need: .traffic,
                     quote: "The ferry unloaded three coaches. I would rather go around the causeway queue.",
                     miles: 5.1, amount: 54, vip: false)
    }

    static func sageNorthBooking() -> MeterBooking {
        MeterBooking(id: "sageNorth", passenger: "Sage North", pickupIndex: 11, dropIndex: 8, need: .calm,
                     quote: "The opening speech is written. Now I need quiet to rehearse.",
                     miles: 6.6, amount: 126, vip: true)
    }

    static func islandBookings() -> [MeterBooking] {
        [
            leahFinchBooking(),
            solReedBooking(),
            dinaBlairBooking(),
            kaiFrostBooking(),
            dotPennBooking(),
            alixValeBooking(),
            gabeMayBooking(),
            umaChanBooking(),
            tobyAshBooking(),
            roseFinnBooking(),
            alecShawBooking(),
            sageNorthBooking(),
        ]
    }
}
