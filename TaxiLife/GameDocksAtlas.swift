import Foundation

extension MeterAtlas {
    static func ferryHouseStop() -> MeterPlace {
        MeterPlace(name: "Ferry House", entrance: "by the tide timetable", zone: "Ferry Quay")
    }

    static func cooperDrydockStop() -> MeterPlace {
        MeterPlace(name: "Cooper Drydock", entrance: "at the yellow crane gate", zone: "Drydock")
    }

    static func breakwaterCafeStop() -> MeterPlace {
        MeterPlace(name: "Breakwater Cafe", entrance: "under the striped canopy", zone: "Breakwater")
    }

    static func atlanticIcehouseStop() -> MeterPlace {
        MeterPlace(name: "Atlantic Icehouse", entrance: "near the chiller loading bay", zone: "North Wharf")
    }

    static func pilotStepsStop() -> MeterPlace {
        MeterPlace(name: "Pilot Steps", entrance: "beside the pilot launch bell", zone: "Ferry Quay")
    }

    static func herringExchangeStop() -> MeterPlace {
        MeterPlace(name: "Herring Exchange", entrance: "at the auction flagpole", zone: "North Wharf")
    }

    static func tugboatYardStop() -> MeterPlace {
        MeterPlace(name: "Tugboat Yard", entrance: "by the rust-red winch", zone: "Drydock")
    }

    static func ropewalkHallStop() -> MeterPlace {
        MeterPlace(name: "Ropewalk Hall", entrance: "behind the rope museum", zone: "Sailmakers")
    }

    static func sailLoftStop() -> MeterPlace {
        MeterPlace(name: "Sail Loft", entrance: "at the canvas shutters", zone: "Sailmakers")
    }

    static func beaconSlipStop() -> MeterPlace {
        MeterPlace(name: "Beacon Slip", entrance: "by the painted mooring ring", zone: "Breakwater")
    }

    static func seafarersClubStop() -> MeterPlace {
        MeterPlace(name: "Seafarers Club", entrance: "under the ship wheel sign", zone: "Ferry Quay")
    }

    static func craneNineStop() -> MeterPlace {
        MeterPlace(name: "Crane Nine", entrance: "at the blue safety hut", zone: "Drydock")
    }

    static func docksPlaces() -> [MeterPlace] {
        [
            ferryHouseStop(),
            cooperDrydockStop(),
            breakwaterCafeStop(),
            atlanticIcehouseStop(),
            pilotStepsStop(),
            herringExchangeStop(),
            tugboatYardStop(),
            ropewalkHallStop(),
            sailLoftStop(),
            beaconSlipStop(),
            seafarersClubStop(),
            craneNineStop(),
        ]
    }

    static func pearlDavisBooking() -> MeterBooking {
        MeterBooking(id: "pearlDavis", passenger: "Pearl Davis", pickupIndex: 0, dropIndex: 4, need: .prompt,
                     quote: "My pilot launch is leaving on the tide.",
                     miles: 4.1, amount: 42, vip: false)
    }

    static func lenSharpBooking() -> MeterBooking {
        MeterBooking(id: "lenSharp", passenger: "Len Sharp", pickupIndex: 1, dropIndex: 6, need: .smooth,
                     quote: "This brass gauge took days to calibrate.",
                     miles: 3.6, amount: 36, vip: false)
    }

    static func joyHanBooking() -> MeterBooking {
        MeterBooking(id: "joyHan", passenger: "Joy Han", pickupIndex: 2, dropIndex: 8, need: .social,
                     quote: "Want to hear how we stitch a sail without a crease?",
                     miles: 4.2, amount: 38, vip: false)
    }

    static func nedAmesBooking() -> MeterBooking {
        MeterBooking(id: "nedAmes", passenger: "Ned Ames", pickupIndex: 3, dropIndex: 5, need: .thrifty,
                     quote: "Auction wages only stretch so far. Keep the toll off my bill.",
                     miles: 4.8, amount: 41, vip: false)
    }

    static func bethIvesBooking() -> MeterBooking {
        MeterBooking(id: "bethIves", passenger: "Beth Ives", pickupIndex: 4, dropIndex: 9, need: .scenic,
                     quote: "I have not seen the breakwater since they rebuilt it.",
                     miles: 5.1, amount: 46, vip: false)
    }

    static func arnoValeBooking() -> MeterBooking {
        MeterBooking(id: "arnoVale", passenger: "Arno Vale", pickupIndex: 5, dropIndex: 0, need: .calm,
                     quote: "I have been calling bids since four. Quiet would be lovely.",
                     miles: 3.9, amount: 37, vip: false)
    }

    static func ruthQuillBooking() -> MeterBooking {
        MeterBooking(id: "ruthQuill", passenger: "Ruth Quill", pickupIndex: 6, dropIndex: 7, need: .smooth,
                     quote: "There is a model tug in this crate. The mast is still wet.",
                     miles: 4.5, amount: 40, vip: false)
    }

    static func iraDalyBooking() -> MeterBooking {
        MeterBooking(id: "iraDaly", passenger: "Ira Daly", pickupIndex: 7, dropIndex: 11, need: .prompt,
                     quote: "The crane inspector is waiting with her clipboard.",
                     miles: 4.6, amount: 44, vip: false)
    }

    static func mikaShawBooking() -> MeterBooking {
        MeterBooking(id: "mikaShaw", passenger: "Mika Shaw", pickupIndex: 8, dropIndex: 2, need: .social,
                     quote: "Did anyone tell you why the cafe has a ship bell?",
                     miles: 3.4, amount: 35, vip: false)
    }

    static func calBirdBooking() -> MeterBooking {
        MeterBooking(id: "calBird", passenger: "Cal Bird", pickupIndex: 9, dropIndex: 3, need: .traffic,
                     quote: "The dock shift just changed. Let us avoid the worst of that queue.",
                     miles: 5.3, amount: 46, vip: false)
    }

    static func oliveKentBooking() -> MeterBooking {
        MeterBooking(id: "oliveKent", passenger: "Olive Kent", pickupIndex: 10, dropIndex: 1, need: .calm,
                     quote: "After that sea shanty contest I need my ears to settle.",
                     miles: 4.3, amount: 39, vip: false)
    }

    static func devSinghBooking() -> MeterBooking {
        MeterBooking(id: "devSingh", passenger: "Dev Singh", pickupIndex: 11, dropIndex: 10, need: .scenic,
                     quote: "My ship sails tomorrow. Give me one last view of the harbor.",
                     miles: 6.0, amount: 89, vip: true)
    }

    static func docksBookings() -> [MeterBooking] {
        [
            pearlDavisBooking(),
            lenSharpBooking(),
            joyHanBooking(),
            nedAmesBooking(),
            bethIvesBooking(),
            arnoValeBooking(),
            ruthQuillBooking(),
            iraDalyBooking(),
            mikaShawBooking(),
            calBirdBooking(),
            oliveKentBooking(),
            devSinghBooking(),
        ]
    }
}
