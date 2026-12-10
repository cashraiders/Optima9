import Foundation

extension MeterAtlas {
    static func firstFareBadge() -> MeterBadge {
        MeterBadge(id: "first-fare", name: "Flag down", detail: "Deliver your very first passenger.",
                   metric: .trips, target: 1)
    }

    static func tenTicketsBadge() -> MeterBadge {
        MeterBadge(id: "ten-tickets", name: "Ten tickets", detail: "Finish ten fares across your shifts.",
                   metric: .trips, target: 10)
    }

    static func regularServiceBadge() -> MeterBadge {
        MeterBadge(id: "regular-service", name: "Regular service", detail: "Complete thirty-five passenger fares.",
                   metric: .trips, target: 35)
    }

    static func centuryBadge() -> MeterBadge {
        MeterBadge(id: "century", name: "The century", detail: "File a hundred completed ride tickets.",
                   metric: .trips, target: 100)
    }

    static func firstHundredBadge() -> MeterBadge {
        MeterBadge(id: "first-hundred", name: "First hundred", detail: "Earn your first hundred dollars in fares.",
                   metric: .earned, target: 100)
    }

    static func redEnvelopeBadge() -> MeterBadge {
        MeterBadge(id: "red-envelope", name: "Red envelope", detail: "Collect a thousand dollars in career fares.",
                   metric: .earned, target: 1000)
    }

    static func tenGrandBadge() -> MeterBadge {
        MeterBadge(id: "ten-grand", name: "Five figures", detail: "Collect ten thousand dollars in career fares.",
                   metric: .earned, target: 10000)
    }

    static func cityMileBadge() -> MeterBadge {
        MeterBadge(id: "city-mile", name: "City miles", detail: "Drive twenty-five paid miles.",
                   metric: .miles, target: 25)
    }

    static func longOdometerBadge() -> MeterBadge {
        MeterBadge(id: "long-odometer", name: "Long odometer", detail: "Carry passengers a hundred miles.",
                   metric: .miles, target: 100)
    }

    static func coastToCoastBadge() -> MeterBadge {
        MeterBadge(id: "coast-to-coast", name: "Coast to coast", detail: "Roll over five hundred paid miles.",
                   metric: .miles, target: 500)
    }

    static func velvetRopeBadge() -> MeterBadge {
        MeterBadge(id: "velvet-rope", name: "Velvet rope", detail: "Finish your first VIP booking.",
                   metric: .vip, target: 1)
    }

    static func backDoorBadge() -> MeterBadge {
        MeterBadge(id: "back-door", name: "Stage entrance", detail: "Deliver ten VIP bookings.",
                   metric: .vip, target: 10)
    }

    static func goldBookBadge() -> MeterBadge {
        MeterBadge(id: "gold-book", name: "Gold book", detail: "Complete twenty-five VIP runs.",
                   metric: .vip, target: 25)
    }

    static func shiningMeterBadge() -> MeterBadge {
        MeterBadge(id: "shining-meter", name: "Shining meter", detail: "Receive a five-star review.",
                   metric: .excellent, target: 1)
    }

    static func steadyHandBadge() -> MeterBadge {
        MeterBadge(id: "steady-hand", name: "Steady hand", detail: "Earn ten five-star reviews.",
                   metric: .excellent, target: 10)
    }

    static func wordOfMouthBadge() -> MeterBadge {
        MeterBadge(id: "word-of-mouth", name: "Word of mouth", detail: "Earn fifty five-star passenger reviews.",
                   metric: .excellent, target: 50)
    }

    static func changeTrayBadge() -> MeterBadge {
        MeterBadge(id: "change-tray", name: "Change tray", detail: "Collect fifty dollars in tips.",
                   metric: .tips, target: 50)
    }

    static func brassJarBadge() -> MeterBadge {
        MeterBadge(id: "brass-jar", name: "Brass jar", detail: "Collect two hundred and fifty dollars in tips.",
                   metric: .tips, target: 250)
    }

    static func underTheSeatBadge() -> MeterBadge {
        MeterBadge(id: "under-the-seat", name: "Under the seat", detail: "Bring home seven hundred and fifty dollars in tips.",
                   metric: .tips, target: 750)
    }

    static func secondMapBadge() -> MeterBadge {
        MeterBadge(id: "second-map", name: "Second map", detail: "Hold permits for two districts.",
                   metric: .districts, target: 2)
    }

    static func crossTownBadge() -> MeterBadge {
        MeterBadge(id: "cross-town", name: "Cross-town", detail: "Hold permits for five districts.",
                   metric: .districts, target: 5)
    }

    static func cityKeysBadge() -> MeterBadge {
        MeterBadge(id: "city-keys", name: "Keys to the city", detail: "Unlock every Port Mercer district.",
                   metric: .districts, target: 8)
    }

    static func spareKeysBadge() -> MeterBadge {
        MeterBadge(id: "spare-keys", name: "Spare keys", detail: "Add a second cab to your motor pool.",
                   metric: .cars, target: 2)
    }

    static func collectorBadge() -> MeterBadge {
        MeterBadge(id: "collector", name: "Cab collector", detail: "Own five different cabs.",
                   metric: .cars, target: 5)
    }

    static func motorMuseumBadge() -> MeterBadge {
        MeterBadge(id: "motor-museum", name: "Motor museum", detail: "Collect the full city cab catalog.",
                   metric: .cars, target: 8)
    }

    static func secondShiftBadge() -> MeterBadge {
        MeterBadge(id: "second-shift", name: "Second shift", detail: "Open your second shift.",
                   metric: .shifts, target: 2)
    }

    static func tenClocksBadge() -> MeterBadge {
        MeterBadge(id: "ten-clocks", name: "Ten clocks", detail: "Begin your tenth shift.",
                   metric: .shifts, target: 10)
    }

    static func monthOnBadge() -> MeterBadge {
        MeterBadge(id: "month-on", name: "Month on the road", detail: "Start thirty separate shifts.",
                   metric: .shifts, target: 30)
    }

    static func dispatcherBadge() -> MeterBadge {
        MeterBadge(id: "dispatcher", name: "Dispatcher", detail: "Hire a driver for your fleet.",
                   metric: .drivers, target: 1)
    }

    static func radioRoomBadge() -> MeterBadge {
        MeterBadge(id: "radio-room", name: "Radio room", detail: "Employ three drivers.",
                   metric: .drivers, target: 3)
    }

    static func nightOfficeBadge() -> MeterBadge {
        MeterBadge(id: "night-office", name: "Night office", detail: "Employ six fleet drivers.",
                   metric: .drivers, target: 6)
    }

    static func cargoCareBadge() -> MeterBadge {
        MeterBadge(id: "cargo-care", name: "Cargo care", detail: "Carry five passengers who want a smooth ride.",
                   metric: .smooth, target: 5)
    }

    static func thriftClubBadge() -> MeterBadge {
        MeterBadge(id: "thrift-club", name: "Thrift club", detail: "Carry five cost-conscious passengers.",
                   metric: .thrifty, target: 5)
    }

    static func clockSaverBadge() -> MeterBadge {
        MeterBadge(id: "clock-saver", name: "Clock saver", detail: "Carry five passengers in a hurry.",
                   metric: .prompt, target: 5)
    }

    static func conversationPieceBadge() -> MeterBadge {
        MeterBadge(id: "conversation-piece", name: "Conversation piece", detail: "Carry five talkative passengers.",
                   metric: .social, target: 5)
    }

    static func quietCarBadge() -> MeterBadge {
        MeterBadge(id: "quiet-car", name: "Quiet car", detail: "Serve five passengers who want quiet.",
                   metric: .calm, target: 5)
    }

    static func postcardBadge() -> MeterBadge {
        MeterBadge(id: "postcard", name: "Postcard route", detail: "Serve five passengers who request a view.",
                   metric: .scenic, target: 5)
    }

    static func fastLaneBadge() -> MeterBadge {
        MeterBadge(id: "fast-lane", name: "Fast lane", detail: "Take fifteen express routes.",
                   metric: .expressRoad, target: 15)
    }

    static func localGuideBadge() -> MeterBadge {
        MeterBadge(id: "local-guide", name: "Local guide", detail: "Take fifteen local routes.",
                   metric: .localRoad, target: 15)
    }

    static func sightseerBadge() -> MeterBadge {
        MeterBadge(id: "sightseer", name: "Sightseer", detail: "Take fifteen scenic routes.",
                   metric: .scenicRoad, target: 15)
    }

    static func facesBadge() -> MeterBadge {
        MeterBadge(id: "faces", name: "Familiar faces", detail: "Serve twenty different passengers.",
                   metric: .distinctRiders, target: 20)
    }

    static func switchboardBadge() -> MeterBadge {
        MeterBadge(id: "switchboard", name: "City switchboard", detail: "Meet sixty different passengers.",
                   metric: .distinctRiders, target: 60)
    }

    static func allBadges() -> [MeterBadge] {
        [
            firstFareBadge(),
            tenTicketsBadge(),
            regularServiceBadge(),
            centuryBadge(),
            firstHundredBadge(),
            redEnvelopeBadge(),
            tenGrandBadge(),
            cityMileBadge(),
            longOdometerBadge(),
            coastToCoastBadge(),
            velvetRopeBadge(),
            backDoorBadge(),
            goldBookBadge(),
            shiningMeterBadge(),
            steadyHandBadge(),
            wordOfMouthBadge(),
            changeTrayBadge(),
            brassJarBadge(),
            underTheSeatBadge(),
            secondMapBadge(),
            crossTownBadge(),
            cityKeysBadge(),
            spareKeysBadge(),
            collectorBadge(),
            motorMuseumBadge(),
            secondShiftBadge(),
            tenClocksBadge(),
            monthOnBadge(),
            dispatcherBadge(),
            radioRoomBadge(),
            nightOfficeBadge(),
            cargoCareBadge(),
            thriftClubBadge(),
            clockSaverBadge(),
            conversationPieceBadge(),
            quietCarBadge(),
            postcardBadge(),
            fastLaneBadge(),
            localGuideBadge(),
            sightseerBadge(),
            facesBadge(),
            switchboardBadge(),
        ]
    }
}
