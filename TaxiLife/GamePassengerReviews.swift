import Foundation

struct MeterReviewPair {
    let delighted: String
    let missed: String
}

extension MeterAtlas {
    static func downtownPromptReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "I caught the station announcement as we pulled in. You made every minute count.",
                        missed: "The station clock was closer to departure than I hoped.")
    }

    static func downtownCalmReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "That was the first quiet moment I have had since the market opened.",
                        missed: "The noise from the junction carried right into the back seat.")
    }

    static func downtownSocialReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "You have better stories than the whole queue at the newspaper kiosk.",
                        missed: "I was hoping we could trade a few city stories.")
    }

    static func downtownScenicReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "The old cinema lettering looks lovely from a cab window.",
                        missed: "I would gladly have traded a few minutes for a look at the square.")
    }

    static func downtownThriftyReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "There is still change in my pocket for the market. Much appreciated.",
                        missed: "I try to keep the extra fees off my city rides.")
    }

    static func downtownSmoothReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "Not even the cobbles by the station disturbed my things.",
                        missed: "A gentler turn through the old blocks would have helped.")
    }

    static func downtownReview(for need: MeterPreference) -> MeterReviewPair {
        switch need {
        case .prompt: downtownPromptReview()
        case .calm: downtownCalmReview()
        case .social: downtownSocialReview()
        case .scenic: downtownScenicReview()
        case .thrifty: downtownThriftyReview()
        case .smooth: downtownSmoothReview()
        case .traffic: trafficReview()
        }
    }

    static func docksPromptReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "We beat the next ferry horn. Nicely timed.",
                        missed: "I kept one eye on the harbor clock all the way.")
    }

    static func docksCalmReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "It was a relief to leave the winches and horns outside the cab.",
                        missed: "I was hoping to leave more of the dock noise behind.")
    }

    static func docksSocialReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "Your dock stories could fill the next tide table.",
                        missed: "I wanted to hear what the waterfront looks like from the driver seat.")
    }

    static func docksScenicReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "The tug passing the breakwater was the best part of my morning.",
                        missed: "There was a harbor view I would have liked to catch.")
    }

    static func docksThriftyReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "No extra on the harbor slip. That leaves me lunch money.",
                        missed: "Dock pay does not leave much room for tolls.")
    }

    static func docksSmoothReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "My things barely shifted over those dockside tracks.",
                        missed: "The cargo rolled a little as we crossed the wharf.")
    }

    static func docksReview(for need: MeterPreference) -> MeterReviewPair {
        switch need {
        case .prompt: docksPromptReview()
        case .calm: docksCalmReview()
        case .social: docksSocialReview()
        case .scenic: docksScenicReview()
        case .thrifty: docksThriftyReview()
        case .smooth: docksSmoothReview()
        case .traffic: trafficReview()
        }
    }

    static func midtownPromptReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "The stage door is still open. That is a perfectly timed entrance.",
                        missed: "I had to keep checking my rehearsal call time.")
    }

    static func midtownCalmReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "I could hear myself think even when we passed the theaters.",
                        missed: "A quieter street would have given me a little more focus.")
    }

    static func midtownSocialReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "The ride felt like a conversation in the diner after a show.",
                        missed: "I had a whole backstage story ready to tell.")
    }

    static func midtownScenicReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "You found the exact angle for seeing all three marquees.",
                        missed: "Next time I hope we can go past the old marquees.")
    }

    static func midtownThriftyReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "I have enough left for a balcony seat. Thanks for watching the toll.",
                        missed: "That toll takes a bite out of my theater money.")
    }

    static func midtownSmoothReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "You carried my things as carefully as a stagehand with a prop.",
                        missed: "A softer stop would have suited the cargo better.")
    }

    static func midtownReview(for need: MeterPreference) -> MeterReviewPair {
        switch need {
        case .prompt: midtownPromptReview()
        case .calm: midtownCalmReview()
        case .social: midtownSocialReview()
        case .scenic: midtownScenicReview()
        case .thrifty: midtownThriftyReview()
        case .smooth: midtownSmoothReview()
        case .traffic: trafficReview()
        }
    }

    static func gardensPromptReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "I am here before the exhibition bell. Wonderful timing.",
                        missed: "I had my eye on the garden clock at every bend.")
    }

    static func gardensCalmReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "We could have heard a leaf fall in that cab. Thank you.",
                        missed: "I would have liked a quieter approach to the gardens.")
    }

    static func gardensSocialReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "I never knew so much about the city beyond the garden gates.",
                        missed: "I still have a few garden stories left for the next ride.")
    }

    static func gardensScenicReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "The glasshouses and the lake were beautiful from the road.",
                        missed: "I would have loved one more stretch beside the garden.")
    }

    static func gardensThriftyReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "Plenty of change left for seeds. Just as I hoped.",
                        missed: "My seed money had to stretch to cover the extra toll.")
    }

    static func gardensSmoothReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "Even my most fragile parcel arrived untouched.",
                        missed: "A softer approach to the garden gates would help with delicate things.")
    }

    static func gardensReview(for need: MeterPreference) -> MeterReviewPair {
        switch need {
        case .prompt: gardensPromptReview()
        case .calm: gardensCalmReview()
        case .social: gardensSocialReview()
        case .scenic: gardensScenicReview()
        case .thrifty: gardensThriftyReview()
        case .smooth: gardensSmoothReview()
        case .traffic: trafficReview()
        }
    }

    static func heightsPromptReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "We made the summit on time without wasting a turn.",
                        missed: "The hill climb took longer than I had allowed.")
    }

    static func heightsCalmReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "That ride was nearly as quiet as the observatory dome.",
                        missed: "The busier climb made it difficult to settle down.")
    }

    static func heightsSocialReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "Your hill stories have given me plenty to tell the next visitor.",
                        missed: "I was looking forward to hearing about the old ridge road.")
    }

    static func heightsScenicReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "I could pick out the whole city from the ridge. What a view.",
                        missed: "I hoped for a clearer view from the ridge on the way.")
    }

    static func heightsThriftyReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "Thanks for finding a hill road that leaves the toll off my bill.",
                        missed: "I would have preferred a free crossing of the ridge.")
    }

    static func heightsSmoothReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "No sliding about on those grades. That takes a steady hand.",
                        missed: "Some of those hill bends were a bit much for my things.")
    }

    static func heightsReview(for need: MeterPreference) -> MeterReviewPair {
        switch need {
        case .prompt: heightsPromptReview()
        case .calm: heightsCalmReview()
        case .social: heightsSocialReview()
        case .scenic: heightsScenicReview()
        case .thrifty: heightsThriftyReview()
        case .smooth: heightsSmoothReview()
        case .traffic: trafficReview()
        }
    }

    static func airportPromptReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "I will make the gate comfortably. That was a well-timed transfer.",
                        missed: "I will have to hurry through the terminal after this.")
    }

    static func airportCalmReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "Even beside the runway I got a few minutes of peace.",
                        missed: "I was hoping for a calmer transfer after the flight.")
    }

    static func airportSocialReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "Your airport stories made this transfer pass in a flash.",
                        missed: "It would have been nice to chat on the way to the apron.")
    }

    static func airportScenicReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "I could even see a plane touch down from the window.",
                        missed: "I would have liked to see more of the old hangars.")
    }

    static func airportThriftyReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "The ride stayed within the travel allowance. I appreciate it.",
                        missed: "I will have to explain that extra charge on the expense claim.")
    }

    static func airportSmoothReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "Every item in my flight bag stayed exactly where I put it.",
                        missed: "My kit rattled a bit more than I expected on this run.")
    }

    static func airportReview(for need: MeterPreference) -> MeterReviewPair {
        switch need {
        case .prompt: airportPromptReview()
        case .calm: airportCalmReview()
        case .social: airportSocialReview()
        case .scenic: airportScenicReview()
        case .thrifty: airportThriftyReview()
        case .smooth: airportSmoothReview()
        case .traffic: trafficReview()
        }
    }

    static func nightmarketPromptReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "You timed the market lights perfectly. I arrived right on cue.",
                        missed: "I could have used a quicker run through the market.")
    }

    static func nightmarketCalmReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "It was a peaceful little island in all that neon and noise.",
                        missed: "The market bustle followed us into the cab.")
    }

    static func nightmarketSocialReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "I could listen to your after-hours stories all night.",
                        missed: "I still wanted to ask you about the midnight stalls.")
    }

    static func nightmarketScenicReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "The lanterns reflecting in the canal were worth every minute.",
                        missed: "I wish we had passed the lanterns along the canal.")
    }

    static func nightmarketThriftyReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "That leaves enough in my pocket for a bowl of noodles.",
                        missed: "I try to save the toll money for the market stalls.")
    }

    static func nightmarketSmoothReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "Nothing spilled, even through the narrow market turns.",
                        missed: "A couple of those narrow turns tipped my parcels.")
    }

    static func nightmarketReview(for need: MeterPreference) -> MeterReviewPair {
        switch need {
        case .prompt: nightmarketPromptReview()
        case .calm: nightmarketCalmReview()
        case .social: nightmarketSocialReview()
        case .scenic: nightmarketScenicReview()
        case .thrifty: nightmarketThriftyReview()
        case .smooth: nightmarketSmoothReview()
        case .traffic: trafficReview()
        }
    }

    static func islandPromptReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "Right on the island timetable. We made excellent time.",
                        missed: "I kept wondering if the tide would turn before we arrived.")
    }

    static func islandCalmReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "I could almost hear the ocean through the silence of the cab.",
                        missed: "I was counting on a quieter run along the coast.")
    }

    static func islandSocialReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "Every bend came with another island story. Lovely company.",
                        missed: "I hoped to learn a little more about the island on the way.")
    }

    static func islandScenicReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "That curve below the lighthouse is a memory to take home.",
                        missed: "I would have liked to see the headland from the coast road.")
    }

    static func islandThriftyReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "The island ride stayed within my budget. Thank you.",
                        missed: "The extra charge was more than I had planned to spend.")
    }

    static func islandSmoothReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "My bag hardly moved, even on the windward bends.",
                        missed: "The cargo shifted a little on the coastal curves.")
    }

    static func islandReview(for need: MeterPreference) -> MeterReviewPair {
        switch need {
        case .prompt: islandPromptReview()
        case .calm: islandCalmReview()
        case .social: islandSocialReview()
        case .scenic: islandScenicReview()
        case .thrifty: islandThriftyReview()
        case .smooth: islandSmoothReview()
        case .traffic: trafficReview()
        }
    }

    static func trafficReview() -> MeterReviewPair {
        MeterReviewPair(delighted: "All those brake lights and we slipped right around them. Great choice.",
                        missed: "I would have preferred a longer road with less time sitting in traffic.")
    }

    static func passengerReview(for fare: MeterFare) -> MeterReviewPair {
        switch fare.districtID {
        case "docks": docksReview(for: fare.need)
        case "midtown": midtownReview(for: fare.need)
        case "gardens": gardensReview(for: fare.need)
        case "heights": heightsReview(for: fare.need)
        case "airport": airportReview(for: fare.need)
        case "nightmarket": nightmarketReview(for: fare.need)
        case "island": islandReview(for: fare.need)
        default: downtownReview(for: fare.need)
        }
    }
}
