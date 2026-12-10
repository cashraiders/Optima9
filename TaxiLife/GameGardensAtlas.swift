import Foundation

extension MeterAtlas {
    static func northConservatoryStop() -> MeterPlace {
        MeterPlace(name: "North Conservatory", entrance: "at the fern house doors", zone: "Palm Quarter")
    }

    static func dahliaPavilionStop() -> MeterPlace {
        MeterPlace(name: "Dahlia Pavilion", entrance: "beside the ticket pergola", zone: "Showgrounds")
    }

    static func orchidHouseStop() -> MeterPlace {
        MeterPlace(name: "Orchid House", entrance: "at the misting arch", zone: "Palm Quarter")
    }

    static func willowBoathouseStop() -> MeterPlace {
        MeterPlace(name: "Willow Boathouse", entrance: "by the oar racks", zone: "Lake Walk")
    }

    static func cedarTramStopStop() -> MeterPlace {
        MeterPlace(name: "Cedar Tram Stop", entrance: "near the enamel route board", zone: "Arbor Hill")
    }

    static func bloomExchangeStop() -> MeterPlace {
        MeterPlace(name: "Bloom Exchange", entrance: "at the seed counter", zone: "Showgrounds")
    }

    static func palmTerraceStop() -> MeterPlace {
        MeterPlace(name: "Palm Terrace", entrance: "beside the mosaic fountain", zone: "Palm Quarter")
    }

    static func pondsideBandstandStop() -> MeterPlace {
        MeterPlace(name: "Pondside Bandstand", entrance: "at the folding chair store", zone: "Lake Walk")
    }

    static func stoneGazeboStop() -> MeterPlace {
        MeterPlace(name: "Stone Gazebo", entrance: "under the ivy steps", zone: "Arbor Hill")
    }

    static func finchAviaryStop() -> MeterPlace {
        MeterPlace(name: "Finch Aviary", entrance: "at the keeper gate", zone: "Arbor Hill")
    }

    static func hothouseKitchenStop() -> MeterPlace {
        MeterPlace(name: "Hothouse Kitchen", entrance: "beside the herb delivery porch", zone: "Showgrounds")
    }

    static func rillCottageStop() -> MeterPlace {
        MeterPlace(name: "Rill Cottage", entrance: "by the wooden footbridge", zone: "Lake Walk")
    }

    static func gardensPlaces() -> [MeterPlace] {
        [
            northConservatoryStop(),
            dahliaPavilionStop(),
            orchidHouseStop(),
            willowBoathouseStop(),
            cedarTramStopStop(),
            bloomExchangeStop(),
            palmTerraceStop(),
            pondsideBandstandStop(),
            stoneGazeboStop(),
            finchAviaryStop(),
            hothouseKitchenStop(),
            rillCottageStop(),
        ]
    }

    static func ivyHartBooking() -> MeterBooking {
        MeterBooking(id: "ivyHart", passenger: "Ivy Hart", pickupIndex: 0, dropIndex: 2, need: .smooth,
                     quote: "This orchid has not dropped a petal in six weeks.",
                     miles: 3.5, amount: 39, vip: false)
    }

    static func maxSotoBooking() -> MeterBooking {
        MeterBooking(id: "maxSoto", passenger: "Max Soto", pickupIndex: 1, dropIndex: 5, need: .prompt,
                     quote: "The blue ribbon judging starts with or without me.",
                     miles: 4.9, amount: 48, vip: false)
    }

    static func fayeLewisBooking() -> MeterBooking {
        MeterBooking(id: "fayeLewis", passenger: "Faye Lewis", pickupIndex: 2, dropIndex: 6, need: .calm,
                     quote: "I would like to enjoy the rain against the roof.",
                     miles: 4.1, amount: 42, vip: false)
    }

    static func ariHartBooking() -> MeterBooking {
        MeterBooking(id: "ariHart", passenger: "Ari Hart", pickupIndex: 3, dropIndex: 7, need: .scenic,
                     quote: "There should be swans by the bend in the lake today.",
                     miles: 5.8, amount: 52, vip: false)
    }

    static func millieRayBooking() -> MeterBooking {
        MeterBooking(id: "millieRay", passenger: "Millie Ray", pickupIndex: 4, dropIndex: 8, need: .thrifty,
                     quote: "The tram is out. I have exactly enough for a local cab.",
                     miles: 3.6, amount: 38, vip: false)
    }

    static func asaColeBooking() -> MeterBooking {
        MeterBooking(id: "asaCole", passenger: "Asa Cole", pickupIndex: 5, dropIndex: 10, need: .social,
                     quote: "Guess how many seeds fit in this little paper packet.",
                     miles: 4.2, amount: 43, vip: false)
    }

    static func rosaBeckBooking() -> MeterBooking {
        MeterBooking(id: "rosaBeck", passenger: "Rosa Beck", pickupIndex: 6, dropIndex: 1, need: .smooth,
                     quote: "The fountain tiles are antiques. I wrapped each one twice.",
                     miles: 4.6, amount: 45, vip: false)
    }

    static func otisLauBooking() -> MeterBooking {
        MeterBooking(id: "otisLau", passenger: "Otis Lau", pickupIndex: 7, dropIndex: 3, need: .social,
                     quote: "You must hear the band from your stand. Any requests?",
                     miles: 3.8, amount: 40, vip: false)
    }

    static func nilaGreyBooking() -> MeterBooking {
        MeterBooking(id: "nilaGrey", passenger: "Nila Grey", pickupIndex: 8, dropIndex: 11, need: .scenic,
                     quote: "The cedar walk looks different after every rain.",
                     miles: 5.1, amount: 49, vip: false)
    }

    static func piaLongBooking() -> MeterBooking {
        MeterBooking(id: "piaLong", passenger: "Pia Long", pickupIndex: 9, dropIndex: 4, need: .prompt,
                     quote: "The keeper is waiting at the tram with a spare key.",
                     miles: 4.5, amount: 45, vip: false)
    }

    static func zekeTranBooking() -> MeterBooking {
        MeterBooking(id: "zekeTran", passenger: "Zeke Tran", pickupIndex: 10, dropIndex: 0, need: .traffic,
                     quote: "The flower show always snarls a junction. Take the road with the lightest traffic.",
                     miles: 4.3, amount: 43, vip: false)
    }

    static func ettaWellsBooking() -> MeterBooking {
        MeterBooking(id: "ettaWells", passenger: "Etta Wells", pickupIndex: 11, dropIndex: 9, need: .calm,
                     quote: "My field microphone is still picking up the garden sounds.",
                     miles: 5.6, amount: 98, vip: true)
    }

    static func gardensBookings() -> [MeterBooking] {
        [
            ivyHartBooking(),
            maxSotoBooking(),
            fayeLewisBooking(),
            ariHartBooking(),
            millieRayBooking(),
            asaColeBooking(),
            rosaBeckBooking(),
            otisLauBooking(),
            nilaGreyBooking(),
            piaLongBooking(),
            zekeTranBooking(),
            ettaWellsBooking(),
        ]
    }
}
