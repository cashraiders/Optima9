import Foundation

extension MeterAtlas {
    static func stationClockEvent() -> MeterEvent {
        MeterEvent(id: "stationClock", title: "Station clock", detail: "The station clock rings as a porter waves beside a crossing.", answers: [
            MeterAnswer(label: "Leave room for the trolley", feedback: "The porter rolls through and gives you a grateful nod.", quality: 2, minutes: 2),
            MeterAnswer(label: "Use the open side lane", feedback: "The cab slips by before the next signal.", quality: 1, minutes: 0)
        ])
    }

    static func umbrellaStandEvent() -> MeterEvent {
        MeterEvent(id: "umbrellaStand", title: "Umbrella stand", detail: "A gust scatters bright umbrellas beside the market.", answers: [
            MeterAnswer(label: "Wait for the footpath to clear", feedback: "The stallholder gathers the last umbrella before you ease away.", quality: 1, minutes: 0),
            MeterAnswer(label: "Circle the block", feedback: "The next block is clear, though the detour takes a moment.", quality: 2, minutes: 2)
        ])
    }

    static func streetQuartetEvent() -> MeterEvent {
        MeterEvent(id: "streetQuartet", title: "Street quartet", detail: "A quartet is playing under the station arch.", answers: [
            MeterAnswer(label: "Lower the window a little", feedback: "A few bars of brass drift into the cab.", quality: 2, minutes: 2),
            MeterAnswer(label: "Keep the windows closed", feedback: "The music fades behind the glass.", quality: 1, minutes: 0)
        ])
    }

    static func bellTowerEvent() -> MeterEvent {
        MeterEvent(id: "bellTower", title: "Bell tower", detail: "The clock tower sounds just as you reach its shadow.", answers: [
            MeterAnswer(label: "Point out the clock face", feedback: "Your passenger catches a glimpse of the hand-painted clock.", quality: 2, minutes: 2),
            MeterAnswer(label: "Stay in the through lane", feedback: "The cab clears the intersection on green.", quality: 1, minutes: 0)
        ])
    }

    static func proofDeliveryEvent() -> MeterEvent {
        MeterEvent(id: "proofDelivery", title: "Proof delivery", detail: "A paper van is unloading at the usual curb.", answers: [
            MeterAnswer(label: "Use the marked pickup bay", feedback: "There is plenty of room to pull in smoothly.", quality: 1, minutes: 0),
            MeterAnswer(label: "Continue to the next bay", feedback: "You find an empty bay a short walk farther on.", quality: 2, minutes: 2)
        ])
    }

    static func marketShuttersEvent() -> MeterEvent {
        MeterEvent(id: "marketShutters", title: "Market shutters", detail: "A florist is rolling a heavy tub across the service lane.", answers: [
            MeterAnswer(label: "Let the florist cross", feedback: "The florist thanks you with a small wave.", quality: 2, minutes: 2),
            MeterAnswer(label: "Take the signed detour", feedback: "You rejoin the street beside a wall of flower boxes.", quality: 1, minutes: 0)
        ])
    }

    static func silverScreenEvent() -> MeterEvent {
        MeterEvent(id: "silverScreen", title: "Silver screen", detail: "A cinema poster comes loose in the wind ahead.", answers: [
            MeterAnswer(label: "Take the clear lane", feedback: "The usher reaches the poster as your cab passes.", quality: 2, minutes: 2),
            MeterAnswer(label: "Pull in until it settles", feedback: "The poster is safely taped up before you move off.", quality: 1, minutes: 0)
        ])
    }

    static func arcadeAwningEvent() -> MeterEvent {
        MeterEvent(id: "arcadeAwning", title: "Arcade awning", detail: "Rain starts beneath the covered arcade.", answers: [
            MeterAnswer(label: "Meet the covered entrance", feedback: "Your passenger steps out without catching the rain.", quality: 1, minutes: 0),
            MeterAnswer(label: "Use the main entrance", feedback: "The main door is close and the cab arrives promptly.", quality: 2, minutes: 2)
        ])
    }

    static func downtownEvents() -> [MeterEvent] {
        [
            stationClockEvent(),
            umbrellaStandEvent(),
            streetQuartetEvent(),
            bellTowerEvent(),
            proofDeliveryEvent(),
            marketShuttersEvent(),
            silverScreenEvent(),
            arcadeAwningEvent(),
        ]
    }

    static func swingBridgeEvent() -> MeterEvent {
        MeterEvent(id: "swingBridge", title: "Swing bridge", detail: "The bridge keeper is lowering the barrier for a pilot boat.", answers: [
            MeterAnswer(label: "Follow the marked quay loop", feedback: "You see the boat pass safely from the next street.", quality: 2, minutes: 2),
            MeterAnswer(label: "Wait for the bridge", feedback: "The deck lowers and the harbor traffic starts again.", quality: 1, minutes: 0)
        ])
    }

    static func craneSignalEvent() -> MeterEvent {
        MeterEvent(id: "craneSignal", title: "Crane signal", detail: "A crane operator raises a flag over the loading road.", answers: [
            MeterAnswer(label: "Use the public perimeter road", feedback: "The cargo lowers well behind your cab.", quality: 1, minutes: 0),
            MeterAnswer(label: "Wait at the signal", feedback: "The operator signals the road clear a minute later.", quality: 2, minutes: 2)
        ])
    }

    static func ferryHornEvent() -> MeterEvent {
        MeterEvent(id: "ferryHorn", title: "Ferry horn", detail: "A ferry sounds its horn while a cyclist checks in at the booth.", answers: [
            MeterAnswer(label: "Allow boarding traffic to pass", feedback: "The final bike rolls onto the ramp before you pull through.", quality: 2, minutes: 2),
            MeterAnswer(label: "Follow the exit signs", feedback: "The exit road carries you past the ferry queue.", quality: 1, minutes: 0)
        ])
    }

    static func saltSprayEvent() -> MeterEvent {
        MeterEvent(id: "saltSpray", title: "Salt spray", detail: "A burst of salt spray films the outer windshield.", answers: [
            MeterAnswer(label: "Wash the windshield", feedback: "The harbor comes back into clear focus.", quality: 2, minutes: 2),
            MeterAnswer(label: "Pull into the sheltered bay", feedback: "The spray settles before you return to the road.", quality: 1, minutes: 0)
        ])
    }

    static func ropeCartEvent() -> MeterEvent {
        MeterEvent(id: "ropeCart", title: "Rope cart", detail: "A sailmaker is pushing a long cart along the quay.", answers: [
            MeterAnswer(label: "Leave a full cart width", feedback: "The sailmaker handles the turn easily.", quality: 1, minutes: 0),
            MeterAnswer(label: "Take the inland lane", feedback: "The detour returns you to the quay past the cart.", quality: 2, minutes: 2)
        ])
    }

    static func fishAuctionEvent() -> MeterEvent {
        MeterEvent(id: "fishAuction", title: "Fish auction", detail: "Buyers fill the road outside the fish exchange.", answers: [
            MeterAnswer(label: "Follow the marshal", feedback: "A gap opens between the buyers and the ice trucks.", quality: 2, minutes: 2),
            MeterAnswer(label: "Use the warehouse loop", feedback: "The warehouse road is nearly empty.", quality: 1, minutes: 0)
        ])
    }

    static func tugSaluteEvent() -> MeterEvent {
        MeterEvent(id: "tugSalute", title: "Tug salute", detail: "A restored tug is passing its former yard.", answers: [
            MeterAnswer(label: "Slow beside the rail", feedback: "The crew tips a cap from the tug wheelhouse.", quality: 2, minutes: 2),
            MeterAnswer(label: "Hold a steady pace", feedback: "The tug slides astern as the cab carries on.", quality: 1, minutes: 0)
        ])
    }

    static func fogMarkerEvent() -> MeterEvent {
        MeterEvent(id: "fogMarker", title: "Fog marker", detail: "Fog has hidden the lettering on the harbor gate.", answers: [
            MeterAnswer(label: "Check the enamel berth number", feedback: "The matching berth number leads to the correct gate.", quality: 1, minutes: 0),
            MeterAnswer(label: "Ask the dock attendant", feedback: "The attendant points out the gate through the fog.", quality: 2, minutes: 2)
        ])
    }

    static func docksEvents() -> [MeterEvent] {
        [
            swingBridgeEvent(),
            craneSignalEvent(),
            ferryHornEvent(),
            saltSprayEvent(),
            ropeCartEvent(),
            fishAuctionEvent(),
            tugSaluteEvent(),
            fogMarkerEvent(),
        ]
    }

    static func curtainCallEvent() -> MeterEvent {
        MeterEvent(id: "curtainCall", title: "Curtain call", detail: "Audience members spill onto the theater crossing.", answers: [
            MeterAnswer(label: "Give the crowd a full light", feedback: "The last patron clears the road comfortably.", quality: 2, minutes: 2),
            MeterAnswer(label: "Use the signed side street", feedback: "The cab joins a quieter queue behind the theater.", quality: 1, minutes: 0)
        ])
    }

    static func liveMicrophoneEvent() -> MeterEvent {
        MeterEvent(id: "liveMicrophone", title: "Live microphone", detail: "A sound truck is recording outside Broadcast House.", answers: [
            MeterAnswer(label: "Mute the cab radio", feedback: "The engineer raises a hand in thanks.", quality: 1, minutes: 0),
            MeterAnswer(label: "Use the studio bypass", feedback: "You pass behind the truck without disturbing the recording.", quality: 2, minutes: 2)
        ])
    }

    static func wardrobeRailEvent() -> MeterEvent {
        MeterEvent(id: "wardrobeRail", title: "Wardrobe rail", detail: "Two dressers are crossing with a full costume rail.", answers: [
            MeterAnswer(label: "Make room for the rail", feedback: "The last feathered hat clears your bumper.", quality: 2, minutes: 2),
            MeterAnswer(label: "Use the lower arcade", feedback: "The arcade rejoins the street at the far stage door.", quality: 1, minutes: 0)
        ])
    }

    static func neonReflectionEvent() -> MeterEvent {
        MeterEvent(id: "neonReflection", title: "Neon reflection", detail: "New marquee lamps turn the wet road into a mirror.", answers: [
            MeterAnswer(label: "Ease past the bright corner", feedback: "The tires stay steady across the painted lines.", quality: 2, minutes: 2),
            MeterAnswer(label: "Turn at the dimmer junction", feedback: "You rejoin the route under softer streetlights.", quality: 1, minutes: 0)
        ])
    }

    static func editionDropEvent() -> MeterEvent {
        MeterEvent(id: "editionDrop", title: "Edition drop", detail: "Readers crowd around a fresh stack of evening papers.", answers: [
            MeterAnswer(label: "Pick the rear entrance", feedback: "The stagehand opens a clear space for the cab.", quality: 1, minutes: 0),
            MeterAnswer(label: "Wait beside the kiosk", feedback: "The first readers move along with their papers.", quality: 2, minutes: 2)
        ])
    }

    static func drumRehearsalEvent() -> MeterEvent {
        MeterEvent(id: "drumRehearsal", title: "Drum rehearsal", detail: "A drummer is testing the bass at an open rehearsal window.", answers: [
            MeterAnswer(label: "Roll up the window", feedback: "The deep beat recedes to a gentle thump.", quality: 2, minutes: 2),
            MeterAnswer(label: "Use the theater frontage", feedback: "The rehearsal gives your cab a brief soundtrack.", quality: 1, minutes: 0)
        ])
    }

    static func galleryQueueEvent() -> MeterEvent {
        MeterEvent(id: "galleryQueue", title: "Gallery queue", detail: "An opening reception has taken over the gallery entrance.", answers: [
            MeterAnswer(label: "Use the sculpture courtyard", feedback: "The side gate gives your rider a quiet arrival.", quality: 2, minutes: 2),
            MeterAnswer(label: "Join the main queue", feedback: "The doorman clears a space beside the gallery.", quality: 1, minutes: 0)
        ])
    }

    static func spotlightSweepEvent() -> MeterEvent {
        MeterEvent(id: "spotlightSweep", title: "Spotlight sweep", detail: "A premiere spotlight is brushing across the windscreen.", answers: [
            MeterAnswer(label: "Take the shaded approach", feedback: "The building shades the cab until the final turn.", quality: 1, minutes: 0),
            MeterAnswer(label: "Wait out the sweep", feedback: "The moving light passes before you carry on.", quality: 2, minutes: 2)
        ])
    }

    static func midtownEvents() -> [MeterEvent] {
        [
            curtainCallEvent(),
            liveMicrophoneEvent(),
            wardrobeRailEvent(),
            neonReflectionEvent(),
            editionDropEvent(),
            drumRehearsalEvent(),
            galleryQueueEvent(),
            spotlightSweepEvent(),
        ]
    }

    static func tramCrossingEvent() -> MeterEvent {
        MeterEvent(id: "tramCrossing", title: "Tram crossing", detail: "The garden tram bell rings at a leafy crossing.", answers: [
            MeterAnswer(label: "Wait behind the line", feedback: "The tram clears the tracks with a friendly double bell.", quality: 2, minutes: 2),
            MeterAnswer(label: "Use the marked underpass", feedback: "The underpass brings you out beside the tram shelter.", quality: 1, minutes: 0)
        ])
    }

    static func glassDeliveryEvent() -> MeterEvent {
        MeterEvent(id: "glassDelivery", title: "Glass delivery", detail: "A rack of new greenhouse panes is turning across the road.", answers: [
            MeterAnswer(label: "Leave space for the rack", feedback: "The rack rolls into the greenhouse intact.", quality: 1, minutes: 0),
            MeterAnswer(label: "Go via the east gate", feedback: "You reach the next block through the exhibition grounds.", quality: 2, minutes: 2)
        ])
    }

    static func duckParadeEvent() -> MeterEvent {
        MeterEvent(id: "duckParade", title: "Duck parade", detail: "A duck family is crossing the lakeside lane.", answers: [
            MeterAnswer(label: "Wait for the last duckling", feedback: "The family settles safely in the reeds.", quality: 2, minutes: 2),
            MeterAnswer(label: "Take the garden loop", feedback: "The lake slips out of sight while the ducks cross.", quality: 1, minutes: 0)
        ])
    }

    static func pollenCloudEvent() -> MeterEvent {
        MeterEvent(id: "pollenCloud", title: "Pollen cloud", detail: "A gust sends yellow pollen across the open cab window.", answers: [
            MeterAnswer(label: "Close the vents briefly", feedback: "The air clears as you leave the lime trees behind.", quality: 2, minutes: 2),
            MeterAnswer(label: "Pull into the sheltered lane", feedback: "The hedge keeps the gust off your passenger.", quality: 1, minutes: 0)
        ])
    }

    static func gardenRecitalEvent() -> MeterEvent {
        MeterEvent(id: "gardenRecital", title: "Garden recital", detail: "A string recital begins at the outdoor bandstand.", answers: [
            MeterAnswer(label: "Coast past the benches", feedback: "The tune follows the cab around the bend.", quality: 1, minutes: 0),
            MeterAnswer(label: "Use the nursery lane", feedback: "The hedge keeps the concert pleasantly distant.", quality: 2, minutes: 2)
        ])
    }

    static func wateringHourEvent() -> MeterEvent {
        MeterEvent(id: "wateringHour", title: "Watering hour", detail: "A sprinkler is reaching across the pickup bay.", answers: [
            MeterAnswer(label: "Stop under the pergola", feedback: "Your passenger finds a dry route from the door.", quality: 2, minutes: 2),
            MeterAnswer(label: "Wait for the sprinkler turn", feedback: "The water swings away before you open the door.", quality: 1, minutes: 0)
        ])
    }

    static func tramTokensEvent() -> MeterEvent {
        MeterEvent(id: "tramTokens", title: "Tram tokens", detail: "A gardener drops a bag of brass tokens at the stop.", answers: [
            MeterAnswer(label: "Pause for the gardener", feedback: "The last token is back in its bag before you pull out.", quality: 2, minutes: 2),
            MeterAnswer(label: "Use the next marked stop", feedback: "The cab reaches another clear pickup spot.", quality: 1, minutes: 0)
        ])
    }

    static func seedFairEvent() -> MeterEvent {
        MeterEvent(id: "seedFair", title: "Seed fair", detail: "Signs redirect cars away from the packed seed fair.", answers: [
            MeterAnswer(label: "Follow the green arrows", feedback: "The arrows lead to a clear visitor lane.", quality: 1, minutes: 0),
            MeterAnswer(label: "Ask the fair steward", feedback: "The steward guides you into a quiet drop-off bay.", quality: 2, minutes: 2)
        ])
    }

    static func gardensEvents() -> [MeterEvent] {
        [
            tramCrossingEvent(),
            glassDeliveryEvent(),
            duckParadeEvent(),
            pollenCloudEvent(),
            gardenRecitalEvent(),
            wateringHourEvent(),
            tramTokensEvent(),
            seedFairEvent(),
        ]
    }

    static func hillFogEvent() -> MeterEvent {
        MeterEvent(id: "hillFog", title: "Hill fog", detail: "Cloud curls across the upper bends of the ridge.", answers: [
            MeterAnswer(label: "Switch to the lower approach", feedback: "The lower road gives you a clear view of the curb.", quality: 2, minutes: 2),
            MeterAnswer(label: "Wait at the lookout", feedback: "The cloud lifts from the next bend.", quality: 1, minutes: 0)
        ])
    }

    static func observatoryRedLightsEvent() -> MeterEvent {
        MeterEvent(id: "observatoryRedLights", title: "Observatory red lights", detail: "A star party has dimmed the observatory approach.", answers: [
            MeterAnswer(label: "Follow the shaded access road", feedback: "The telescope crews keep their night vision.", quality: 1, minutes: 0),
            MeterAnswer(label: "Stop at the visitor bay", feedback: "An astronomer guides your passenger from the bay.", quality: 2, minutes: 2)
        ])
    }

    static func surveyTripodEvent() -> MeterEvent {
        MeterEvent(id: "surveyTripod", title: "Survey tripod", detail: "A survey crew is measuring the only level turnoff.", answers: [
            MeterAnswer(label: "Use the next lay-by", feedback: "The crew keeps its survey line clear.", quality: 2, minutes: 2),
            MeterAnswer(label: "Wait for the survey flag", feedback: "The flag drops as the final reading is taken.", quality: 1, minutes: 0)
        ])
    }

    static func fallenConesEvent() -> MeterEvent {
        MeterEvent(id: "fallenCones", title: "Fallen cones", detail: "A gust has toppled a row of training cones near the academy.", answers: [
            MeterAnswer(label: "Use the open entrance", feedback: "The coach points toward a clear approach.", quality: 2, minutes: 2),
            MeterAnswer(label: "Let the coach reset the cones", feedback: "The class is back in position when you pass.", quality: 1, minutes: 0)
        ])
    }

    static func towerTestEvent() -> MeterEvent {
        MeterEvent(id: "towerTest", title: "Tower test", detail: "The radio relay is sending a test tone through the speakers.", answers: [
            MeterAnswer(label: "Turn the radio down", feedback: "The test tone ends before the next corner.", quality: 1, minutes: 0),
            MeterAnswer(label: "Tune to the weather band", feedback: "A soft hill weather report fills the cab.", quality: 2, minutes: 2)
        ])
    }

    static func summitRunnersEvent() -> MeterEvent {
        MeterEvent(id: "summitRunners", title: "Summit runners", detail: "Hill runners emerge along a narrow switchback.", answers: [
            MeterAnswer(label: "Stay back until the turnout", feedback: "The runners wave the cab past on the wide stretch.", quality: 2, minutes: 2),
            MeterAnswer(label: "Use the lower contour", feedback: "The contour lane bypasses the running course.", quality: 1, minutes: 0)
        ])
    }

    static func looseGravelEvent() -> MeterEvent {
        MeterEvent(id: "looseGravel", title: "Loose gravel", detail: "Fresh gravel covers a steep driveway.", answers: [
            MeterAnswer(label: "Take the paved entrance", feedback: "The car climbs the smoother drive with ease.", quality: 2, minutes: 2),
            MeterAnswer(label: "Wait for the groundskeeper", feedback: "The groundskeeper directs you to a swept section.", quality: 1, minutes: 0)
        ])
    }

    static func telescopeCaseEvent() -> MeterEvent {
        MeterEvent(id: "telescopeCase", title: "Telescope case", detail: "An astronomy club is moving a long telescope through the gate.", answers: [
            MeterAnswer(label: "Let the club pass", feedback: "The lens case reaches the other side without a bump.", quality: 1, minutes: 0),
            MeterAnswer(label: "Use the second gate", feedback: "The other gate leads to the same courtyard.", quality: 2, minutes: 2)
        ])
    }

    static func heightsEvents() -> [MeterEvent] {
        [
            hillFogEvent(),
            observatoryRedLightsEvent(),
            surveyTripodEvent(),
            fallenConesEvent(),
            towerTestEvent(),
            summitRunnersEvent(),
            looseGravelEvent(),
            telescopeCaseEvent(),
        ]
    }

    static func gateChangeEvent() -> MeterEvent {
        MeterEvent(id: "gateChange", title: "Gate change", detail: "A departure board redirects travelers to a different door.", answers: [
            MeterAnswer(label: "Check the door with your rider", feedback: "Your passenger confirms the letter on the ticket.", quality: 2, minutes: 2),
            MeterAnswer(label: "Use the terminal information bay", feedback: "An attendant reads the new gate off the board.", quality: 1, minutes: 0)
        ])
    }

    static func shuttleMergeEvent() -> MeterEvent {
        MeterEvent(id: "shuttleMerge", title: "Shuttle merge", detail: "A crew shuttle is easing out of the service lane.", answers: [
            MeterAnswer(label: "Leave a gap for the shuttle", feedback: "The crew reaches the apron and the lane moves again.", quality: 1, minutes: 0),
            MeterAnswer(label: "Choose the outer lane", feedback: "The outer lane takes you past the shuttle stop.", quality: 2, minutes: 2)
        ])
    }

    static func baggageTrainEvent() -> MeterEvent {
        MeterEvent(id: "baggageTrain", title: "Baggage train", detail: "A line of luggage carts is crossing at the marked gate.", answers: [
            MeterAnswer(label: "Wait for the cart marshal", feedback: "The marshal signals once the final cart clears.", quality: 2, minutes: 2),
            MeterAnswer(label: "Use the passenger loop", feedback: "The cab avoids the service crossing entirely.", quality: 1, minutes: 0)
        ])
    }

    static func arrivalDelayEvent() -> MeterEvent {
        MeterEvent(id: "arrivalDelay", title: "Arrival delay", detail: "The arrivals board rolls to a new baggage belt.", answers: [
            MeterAnswer(label: "Confirm the meeting door", feedback: "Your passenger sends the correct door to the waiting party.", quality: 2, minutes: 2),
            MeterAnswer(label: "Stop by the information desk", feedback: "The staff confirm the new belt and door.", quality: 1, minutes: 0)
        ])
    }

    static func weatherBalloonEvent() -> MeterEvent {
        MeterEvent(id: "weatherBalloon", title: "Weather balloon", detail: "A weather observer is walking a balloon to the launch lawn.", answers: [
            MeterAnswer(label: "Give the observer space", feedback: "The balloon lifts cleanly above your cab.", quality: 1, minutes: 0),
            MeterAnswer(label: "Take the alternate service lane", feedback: "You see the balloon rising from the next street.", quality: 2, minutes: 2)
        ])
    }

    static func headsetCheckEvent() -> MeterEvent {
        MeterEvent(id: "headsetCheck", title: "Headset check", detail: "A pilot is checking a headset at an open hangar door.", answers: [
            MeterAnswer(label: "Keep the approach quiet", feedback: "The pilot finishes the check as you pass.", quality: 2, minutes: 2),
            MeterAnswer(label: "Use the visitor entrance", feedback: "The side entrance keeps you clear of the test.", quality: 1, minutes: 0)
        ])
    }

    static func shiftBusEvent() -> MeterEvent {
        MeterEvent(id: "shiftBus", title: "Shift bus", detail: "The last crew bus is unloading at your usual bay.", answers: [
            MeterAnswer(label: "Use the signed taxi rank", feedback: "The rank has a free spot near the terminal door.", quality: 2, minutes: 2),
            MeterAnswer(label: "Wait for the bus to leave", feedback: "The bus pulls out and the curb opens up.", quality: 1, minutes: 0)
        ])
    }

    static func archiveCratesEvent() -> MeterEvent {
        MeterEvent(id: "archiveCrates", title: "Archive crates", detail: "A museum crew is moving a wing section across the apron road.", answers: [
            MeterAnswer(label: "Follow the escort directions", feedback: "The wing passes the cab with room to spare.", quality: 1, minutes: 0),
            MeterAnswer(label: "Take the public frontage", feedback: "The public road circles the archive building.", quality: 2, minutes: 2)
        ])
    }

    static func airportEvents() -> [MeterEvent] {
        [
            gateChangeEvent(),
            shuttleMergeEvent(),
            baggageTrainEvent(),
            arrivalDelayEvent(),
            weatherBalloonEvent(),
            headsetCheckEvent(),
            shiftBusEvent(),
            archiveCratesEvent(),
        ]
    }

    static func lanternBargeEvent() -> MeterEvent {
        MeterEvent(id: "lanternBarge", title: "Lantern barge", detail: "A lantern barge passes beneath the open drawbridge.", answers: [
            MeterAnswer(label: "Use the waterside turnout", feedback: "The bridge settles after a fine view of the barge.", quality: 2, minutes: 2),
            MeterAnswer(label: "Cross at the next bridge", feedback: "The next crossing keeps your cab moving.", quality: 1, minutes: 0)
        ])
    }

    static func noodleCartEvent() -> MeterEvent {
        MeterEvent(id: "noodleCart", title: "Noodle cart", detail: "A vendor is trying to fit a noodle cart through a narrow gap.", answers: [
            MeterAnswer(label: "Leave space by the awning", feedback: "The cart rolls into position for the evening rush.", quality: 1, minutes: 0),
            MeterAnswer(label: "Take the signed delivery road", feedback: "The delivery road brings you around the back of the stall.", quality: 2, minutes: 2)
        ])
    }

    static func arcadeJackpotEvent() -> MeterEvent {
        MeterEvent(id: "arcadeJackpot", title: "Arcade jackpot", detail: "A crowd cheers as a machine pays out near the curb.", answers: [
            MeterAnswer(label: "Meet at the quieter entrance", feedback: "Your passenger finds the cab away from the crowd.", quality: 2, minutes: 2),
            MeterAnswer(label: "Wait at the token kiosk", feedback: "The winner clears a path past the kiosk.", quality: 1, minutes: 0)
        ])
    }

    static func teaDeliveryEvent() -> MeterEvent {
        MeterEvent(id: "teaDelivery", title: "Tea delivery", detail: "A stack of tea tins is being wheeled across the lane.", answers: [
            MeterAnswer(label: "Wait for the last tin", feedback: "The delivery arrives without losing a lid.", quality: 2, minutes: 2),
            MeterAnswer(label: "Follow the canal bend", feedback: "The bend takes you behind the tea room.", quality: 1, minutes: 0)
        ])
    }

    static func lanternRepairEvent() -> MeterEvent {
        MeterEvent(id: "lanternRepair", title: "Lantern repair", detail: "An electrician is lowering a lantern string at the market gate.", answers: [
            MeterAnswer(label: "Use the opposite gate", feedback: "Your cab passes beneath a fully secured string.", quality: 1, minutes: 0),
            MeterAnswer(label: "Wait for the all-clear", feedback: "The repaired lanterns blink back on overhead.", quality: 2, minutes: 2)
        ])
    }

    static func fabricBoltsEvent() -> MeterEvent {
        MeterEvent(id: "fabricBolts", title: "Fabric bolts", detail: "A tailor is unloading long bolts of cloth under the shutters.", answers: [
            MeterAnswer(label: "Use the wide turning circle", feedback: "The tailor keeps the cloth dry and the cab turns easily.", quality: 2, minutes: 2),
            MeterAnswer(label: "Pause at the corner", feedback: "The final bolt disappears into the workshop.", quality: 1, minutes: 0)
        ])
    }

    static func radioDedicationEvent() -> MeterEvent {
        MeterEvent(id: "radioDedication", title: "Radio dedication", detail: "A late-night host asks listeners to wave as cabs pass.", answers: [
            MeterAnswer(label: "Raise a hand at the booth", feedback: "The host returns your greeting on air.", quality: 2, minutes: 2),
            MeterAnswer(label: "Pass quietly behind the booth", feedback: "The broadcast fades as you rejoin the canal.", quality: 1, minutes: 0)
        ])
    }

    static func rainOnNeonEvent() -> MeterEvent {
        MeterEvent(id: "rainOnNeon", title: "Rain on neon", detail: "A shower has filled the closest curb with bright puddles.", answers: [
            MeterAnswer(label: "Stop on the raised paving", feedback: "Your passenger has dry ground to step onto.", quality: 1, minutes: 0),
            MeterAnswer(label: "Use the covered alley", feedback: "The canopy covers the last few steps.", quality: 2, minutes: 2)
        ])
    }

    static func nightmarketEvents() -> [MeterEvent] {
        [
            lanternBargeEvent(),
            noodleCartEvent(),
            arcadeJackpotEvent(),
            teaDeliveryEvent(),
            lanternRepairEvent(),
            fabricBoltsEvent(),
            radioDedicationEvent(),
            rainOnNeonEvent(),
        ]
    }

    static func causewayBellEvent() -> MeterEvent {
        MeterEvent(id: "causewayBell", title: "Causeway bell", detail: "The tide bell marks a change in the causeway lane.", answers: [
            MeterAnswer(label: "Follow the keeper signal", feedback: "The keeper waves the cab through the open lane.", quality: 2, minutes: 2),
            MeterAnswer(label: "Take the high island road", feedback: "The high road clears the tidal stretch.", quality: 1, minutes: 0)
        ])
    }

    static func pelicanLandingEvent() -> MeterEvent {
        MeterEvent(id: "pelicanLanding", title: "Pelican landing", detail: "A pelican lands in the marina access lane.", answers: [
            MeterAnswer(label: "Pause until the bird moves", feedback: "The pelican waddles down to the launching ramp.", quality: 1, minutes: 0),
            MeterAnswer(label: "Take the harbor circle", feedback: "You pass the bird from the other side of the water.", quality: 2, minutes: 2)
        ])
    }

    static func beachWeddingEvent() -> MeterEvent {
        MeterEvent(id: "beachWedding", title: "Beach wedding", detail: "A wedding party is lining up outside the bathing club.", answers: [
            MeterAnswer(label: "Use the garden entrance", feedback: "The photographs go ahead with a clear backdrop.", quality: 2, minutes: 2),
            MeterAnswer(label: "Wait by the cabanas", feedback: "The newlyweds wave as the cab pulls forward.", quality: 1, minutes: 0)
        ])
    }

    static func sandDriftEvent() -> MeterEvent {
        MeterEvent(id: "sandDrift", title: "Sand drift", detail: "Windblown sand has gathered on the corner of the coast road.", answers: [
            MeterAnswer(label: "Use the swept approach", feedback: "The cab stays steady beside the lighthouse wall.", quality: 2, minutes: 2),
            MeterAnswer(label: "Wait for the road sweeper", feedback: "The brush clears a clean path around the bend.", quality: 1, minutes: 0)
        ])
    }

    static func keeperRoundsEvent() -> MeterEvent {
        MeterEvent(id: "keeperRounds", title: "Keeper rounds", detail: "The lighthouse keeper is wheeling supplies through the gate.", answers: [
            MeterAnswer(label: "Leave the gate clear", feedback: "The keeper unlocks a convenient side entrance.", quality: 1, minutes: 0),
            MeterAnswer(label: "Wait at the public steps", feedback: "The keeper finishes before your passenger arrives.", quality: 2, minutes: 2)
        ])
    }

    static func aquariumReleaseEvent() -> MeterEvent {
        MeterEvent(id: "aquariumRelease", title: "Aquarium release", detail: "A volunteer van is carrying a turtle down to the water.", answers: [
            MeterAnswer(label: "Make room for the van", feedback: "The volunteer team reaches the shore quickly.", quality: 2, minutes: 2),
            MeterAnswer(label: "Use the upper promenade", feedback: "Your cab passes above the little release party.", quality: 1, minutes: 0)
        ])
    }

    static func sailParadeEvent() -> MeterEvent {
        MeterEvent(id: "sailParade", title: "Sail parade", detail: "Junior sailors are carrying sails across the marina entrance.", answers: [
            MeterAnswer(label: "Follow the harbor marshal", feedback: "The last sail clears before you turn toward the water.", quality: 2, minutes: 2),
            MeterAnswer(label: "Use the landward gate", feedback: "The landward gate keeps the cab clear of the parade.", quality: 1, minutes: 0)
        ])
    }

    static func seaMistEvent() -> MeterEvent {
        MeterEvent(id: "seaMist", title: "Sea mist", detail: "A band of mist blows across the island promenade.", answers: [
            MeterAnswer(label: "Take the sheltered streets", feedback: "The cottages block the worst of the spray.", quality: 1, minutes: 0),
            MeterAnswer(label: "Wait beside the wall", feedback: "The headland reappears as the mist passes.", quality: 2, minutes: 2)
        ])
    }

    static func islandEvents() -> [MeterEvent] {
        [
            causewayBellEvent(),
            pelicanLandingEvent(),
            beachWeddingEvent(),
            sandDriftEvent(),
            keeperRoundsEvent(),
            aquariumReleaseEvent(),
            sailParadeEvent(),
            seaMistEvent(),
        ]
    }

}
