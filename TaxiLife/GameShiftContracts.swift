import Foundation

extension MeterAtlas {
    static func firstBoardContract() -> MeterContract {
        MeterContract(id: "first-board", name: "First board", detail: "Complete three trips on this shift.",
                      metric: .trips, target: 3, reward: 35)
    }

    static func clockworkContract() -> MeterContract {
        MeterContract(id: "clockwork", name: "Clockwork", detail: "Deliver one passenger who is in a hurry.",
                      metric: .prompt, target: 1, reward: 28)
    }

    static func marketLoopContract() -> MeterContract {
        MeterContract(id: "market-loop", name: "Market loop", detail: "Complete two rides using local roads.",
                      metric: .localRoad, target: 2, reward: 32)
    }

    static func tipsJarContract() -> MeterContract {
        MeterContract(id: "tips-jar", name: "Tips jar", detail: "Earn twelve dollars in tips this shift.",
                      metric: .tips, target: 12, reward: 30)
    }

    static func downtownContracts() -> [MeterContract] {
        [
            firstBoardContract(),
            clockworkContract(),
            marketLoopContract(),
            tipsJarContract(),
        ]
    }

    static func portOfCallContract() -> MeterContract {
        MeterContract(id: "port-of-call", name: "Port of call", detail: "Serve three different passengers on this shift.",
                      metric: .distinctRiders, target: 3, reward: 39)
    }

    static func harborMileContract() -> MeterContract {
        MeterContract(id: "harbor-mile", name: "Harbor miles", detail: "Drive nine paid miles before clocking out.",
                      metric: .miles, target: 9, reward: 36)
    }

    static func shipshapeContract() -> MeterContract {
        MeterContract(id: "shipshape", name: "Shipshape", detail: "Receive two five-star reviews on this shift.",
                      metric: .excellent, target: 2, reward: 42)
    }

    static func dockDividendContract() -> MeterContract {
        MeterContract(id: "dock-dividend", name: "Dock dividend", detail: "Collect ninety dollars from passenger fares.",
                      metric: .earned, target: 90, reward: 32)
    }

    static func docksContracts() -> [MeterContract] {
        [
            portOfCallContract(),
            harborMileContract(),
            shipshapeContract(),
            dockDividendContract(),
        ]
    }

    static func headlineRunContract() -> MeterContract {
        MeterContract(id: "headline-run", name: "Headline run", detail: "Deliver two fares using express routes.",
                      metric: .expressRoad, target: 2, reward: 42)
    }

    static func afterCurtainContract() -> MeterContract {
        MeterContract(id: "after-curtain", name: "After the curtain", detail: "Carry one passenger who enjoys conversation.",
                      metric: .social, target: 1, reward: 33)
    }

    static func matineeContract() -> MeterContract {
        MeterContract(id: "matinee", name: "Matinee service", detail: "Close three tickets before the curtain rises.",
                      metric: .trips, target: 3, reward: 45)
    }

    static func studioSilenceContract() -> MeterContract {
        MeterContract(id: "studio-silence", name: "Studio silence", detail: "Give a quiet ride to one passenger.",
                      metric: .calm, target: 1, reward: 31)
    }

    static func midtownContracts() -> [MeterContract] {
        [
            headlineRunContract(),
            afterCurtainContract(),
            matineeContract(),
            studioSilenceContract(),
        ]
    }

    static func greenCircleContract() -> MeterContract {
        MeterContract(id: "green-circle", name: "Green circle", detail: "Take the scenic route on two completed trips.",
                      metric: .scenicRoad, target: 2, reward: 43)
    }

    static func glassCareContract() -> MeterContract {
        MeterContract(id: "glass-care", name: "Handle with care", detail: "Serve one passenger who requests a smooth ride.",
                      metric: .smooth, target: 1, reward: 36)
    }

    static func gardenGatesContract() -> MeterContract {
        MeterContract(id: "garden-gates", name: "Garden gates", detail: "Deliver three different garden patrons.",
                      metric: .distinctRiders, target: 3, reward: 47)
    }

    static func rainyDayContract() -> MeterContract {
        MeterContract(id: "rainy-day", name: "Rainy day fund", detail: "Collect sixteen dollars in tips this shift.",
                      metric: .tips, target: 16, reward: 40)
    }

    static func gardensContracts() -> [MeterContract] {
        [
            greenCircleContract(),
            glassCareContract(),
            gardenGatesContract(),
            rainyDayContract(),
        ]
    }

    static func ridgeRunContract() -> MeterContract {
        MeterContract(id: "ridge-run", name: "Ridge runner", detail: "Log twelve paid miles along the city roads.",
                      metric: .miles, target: 12, reward: 47)
    }

    static func highMarksContract() -> MeterContract {
        MeterContract(id: "high-marks", name: "High marks", detail: "Earn two five-star ratings in one shift.",
                      metric: .excellent, target: 2, reward: 50)
    }

    static func clearSkiesContract() -> MeterContract {
        MeterContract(id: "clear-skies", name: "Clear skies", detail: "Serve a rider asking for the scenic route.",
                      metric: .scenic, target: 1, reward: 40)
    }

    static func hillClimbContract() -> MeterContract {
        MeterContract(id: "hill-climb", name: "Hill climb", detail: "Complete four hill-country dispatches.",
                      metric: .trips, target: 4, reward: 53)
    }

    static func heightsContracts() -> [MeterContract] {
        [
            ridgeRunContract(),
            highMarksContract(),
            clearSkiesContract(),
            hillClimbContract(),
        ]
    }

    static func boardingPassContract() -> MeterContract {
        MeterContract(id: "boarding-pass", name: "Boarding pass", detail: "Take one time-sensitive passenger to their destination.",
                      metric: .prompt, target: 1, reward: 44)
    }

    static func groundCrewContract() -> MeterContract {
        MeterContract(id: "ground-crew", name: "Ground crew", detail: "Finish two trips on local routes.",
                      metric: .localRoad, target: 2, reward: 48)
    }

    static func crewTransferContract() -> MeterContract {
        MeterContract(id: "crew-transfer", name: "Crew transfer", detail: "Carry three different passengers this shift.",
                      metric: .distinctRiders, target: 3, reward: 55)
    }

    static func flightMoneyContract() -> MeterContract {
        MeterContract(id: "flight-money", name: "Flight money", detail: "Collect a hundred and thirty dollars from fares.",
                      metric: .earned, target: 130, reward: 52)
    }

    static func airportContracts() -> [MeterContract] {
        [
            boardingPassContract(),
            groundCrewContract(),
            crewTransferContract(),
            flightMoneyContract(),
        ]
    }

    static func neonLoopContract() -> MeterContract {
        MeterContract(id: "neon-loop", name: "Neon loop", detail: "Complete two trips along the scenic roads.",
                      metric: .scenicRoad, target: 2, reward: 53)
    }

    static func nightTalkContract() -> MeterContract {
        MeterContract(id: "night-talk", name: "Night talk", detail: "Meet a passenger who likes to talk.",
                      metric: .social, target: 1, reward: 45)
    }

    static func marketValueContract() -> MeterContract {
        MeterContract(id: "market-value", name: "Market value", detail: "Deliver a passenger who asks to skip tolls.",
                      metric: .thrifty, target: 1, reward: 46)
    }

    static func closingTimeContract() -> MeterContract {
        MeterContract(id: "closing-time", name: "Closing time", detail: "Close four fare tickets this shift.",
                      metric: .trips, target: 4, reward: 58)
    }

    static func nightmarketContracts() -> [MeterContract] {
        [
            neonLoopContract(),
            nightTalkContract(),
            marketValueContract(),
            closingTimeContract(),
        ]
    }

    static func keeperRoundContract() -> MeterContract {
        MeterContract(id: "keeper-round", name: "Keeper rounds", detail: "Drive fourteen paid miles before shift change.",
                      metric: .miles, target: 14, reward: 55)
    }

    static func coastalCountContract() -> MeterContract {
        MeterContract(id: "coastal-count", name: "Coastal count", detail: "Earn a hundred and fifty dollars in fares.",
                      metric: .earned, target: 150, reward: 56)
    }

    static func islandHushContract() -> MeterContract {
        MeterContract(id: "island-hush", name: "Island hush", detail: "Give a quiet passenger an island ride.",
                      metric: .calm, target: 1, reward: 45)
    }

    static func fiveShellsContract() -> MeterContract {
        MeterContract(id: "five-shells", name: "Five shells", detail: "Deliver three five-star rides this shift.",
                      metric: .excellent, target: 3, reward: 65)
    }

    static func islandContracts() -> [MeterContract] {
        [
            keeperRoundContract(),
            coastalCountContract(),
            islandHushContract(),
            fiveShellsContract(),
        ]
    }

    static func allContracts() -> [MeterContract] {
        allDistricts().flatMap { contracts(in: $0.id) }
    }
}
