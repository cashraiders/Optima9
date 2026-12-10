import Foundation

extension MeterAtlas {
    static func adaChenConversation() -> MeterEvent {
        MeterEvent(id: "talk-adaChen", title: "After the credits",
                   detail: "Ada leans forward. “If the detective had opened the red suitcase first, would you still have guessed the ending?”", answers: [
            MeterAnswer(label: "I suspected the porter. What gave it away for you?",
                        feedback: "“The ticket stub!” Ada grins and explains her favorite clue.", quality: 2, minutes: 0),
            MeterAnswer(label: "I missed that picture. Shall we stick to the radio?",
                        feedback: "Ada nods and reads the program from the cinema.", quality: 1, minutes: 0)
        ])
    }

    static func tomPriceConversation() -> MeterEvent {
        MeterEvent(id: "talk-tomPrice", title: "Market morning",
                   detail: "Tom unfolds an old photo. “Granddad sold pears from this stall. What goes fastest nowadays?”", answers: [
            MeterAnswer(label: "The warm loaves by the east door. What did he trade for lunch?",
                        feedback: "Tom tells you how a bag of pears once bought a week of soup.", quality: 2, minutes: 0),
            MeterAnswer(label: "I usually stay at the rank. I can leave you by the stall.",
                        feedback: "Tom thanks you and folds the photograph away.", quality: 1, minutes: 0)
        ])
    }

    static func joyHanConversation() -> MeterEvent {
        MeterEvent(id: "talk-joyHan", title: "A sailor’s stitch",
                   detail: "Joy holds up a palm guard. “See the dents? This is how we push a needle through canvas.”", answers: [
            MeterAnswer(label: "How do you stop the seam puckering in the wind?",
                        feedback: "Joy demonstrates the curve with a fingertip along the seat back.", quality: 2, minutes: 0),
            MeterAnswer(label: "That looks like hard work. I should watch the turn.",
                        feedback: "Joy slips the guard into a pocket and looks out at the quay.", quality: 1, minutes: 0)
        ])
    }

    static func mikaShawConversation() -> MeterEvent {
        MeterEvent(id: "talk-mikaShaw", title: "The cafe bell",
                   detail: "Mika points at the little cafe. “That ship bell never calls last orders. Guess what it rings for?”", answers: [
            MeterAnswer(label: "A boat coming home? Who gets to ring it?",
                        feedback: "“Every new harbor pilot. My sister rang it twice by mistake!”", quality: 2, minutes: 0),
            MeterAnswer(label: "I will listen next time I am at the rank.",
                        feedback: "Mika smiles and lets the bell story rest.", quality: 1, minutes: 0)
        ])
    }

    static func royEllisConversation() -> MeterEvent {
        MeterEvent(id: "talk-royEllis", title: "Late edition",
                   detail: "Roy taps his coffee flask. “You can tell a night editor by their breakfast. Want to guess?”", answers: [
            MeterAnswer(label: "Toast in one hand, proof sheets in the other?",
                        feedback: "“Close! Eggs cold, coffee hot, and three pencils behind an ear.”", quality: 2, minutes: 0),
            MeterAnswer(label: "I mostly know the morning crowd at the rank.",
                        feedback: "Roy chuckles and turns to the evening paper.", quality: 1, minutes: 0)
        ])
    }

    static func kitWardConversation() -> MeterEvent {
        MeterEvent(id: "talk-kitWard", title: "One painting",
                   detail: "Kit sketches a rectangle in the air. “One city painting for the dashboard. What scene earns the spot?”", answers: [
            MeterAnswer(label: "The station in the rain. How would you paint the reflections?",
                        feedback: "Kit describes a trick with blue ink and the edge of a train ticket.", quality: 2, minutes: 0),
            MeterAnswer(label: "I like a clear dashboard. It keeps my eyes on the street.",
                        feedback: "Kit tucks the sketchbook away and watches the shop windows.", quality: 1, minutes: 0)
        ])
    }

    static func asaColeConversation() -> MeterEvent {
        MeterEvent(id: "talk-asaCole", title: "The seed packet",
                   detail: "Asa shakes a packet smaller than a fare ticket. “A dozen, a hundred, or a thousand?”", answers: [
            MeterAnswer(label: "A thousand. What can possibly grow from something so small?",
                        feedback: "“Snapdragons!” Asa opens a corner so you can see the tiny seeds.", quality: 2, minutes: 0),
            MeterAnswer(label: "I surrender. My garden is the pot on the office sill.",
                        feedback: "Asa laughs softly and stows the packet.", quality: 1, minutes: 0)
        ])
    }

    static func otisLauConversation() -> MeterEvent {
        MeterEvent(id: "talk-otisLau", title: "By request",
                   detail: "Otis drums a rhythm on his knee. “The band plays the square on Fridays. What should we open with?”", answers: [
            MeterAnswer(label: "The old ferry waltz. Can your brass section do that gull call?",
                        feedback: "Otis hums the phrase and promises to put it on the set list.", quality: 2, minutes: 0),
            MeterAnswer(label: "Anything slow. I usually catch just the last few bars.",
                        feedback: "Otis nods and writes down a quieter number.", quality: 1, minutes: 0)
        ])
    }

    static func daleFordConversation() -> MeterEvent {
        MeterEvent(id: "talk-daleFord", title: "Winter nickname",
                   detail: "Dale peers up the slope. “Every cabbie has a name for this hill in winter. What is yours?”", answers: [
            MeterAnswer(label: "The Sugar Loaf. Have you ever seen the summit after fresh snow?",
                        feedback: "Dale tells you about sledding down the old delivery path.", quality: 2, minutes: 0),
            MeterAnswer(label: "Beacon Hill still does the job for me.",
                        feedback: "Dale settles back to watch the ridge.", quality: 1, minutes: 0)
        ])
    }

    static func tessHareConversation() -> MeterEvent {
        MeterEvent(id: "talk-tessHare", title: "Stone wings",
                   detail: "Tess points at the carved eagle. “The sculptor left one feather unfinished. Do you know why?”", answers: [
            MeterAnswer(label: "To let the wind finish it? Tell me the real story.",
                        feedback: "Tess explains how generations of students polish that feather for luck.", quality: 2, minutes: 0),
            MeterAnswer(label: "I have always been watching the crossing there.",
                        feedback: "Tess glances back at the eagle as you round the bend.", quality: 1, minutes: 0)
        ])
    }

    static func paxGreyConversation() -> MeterEvent {
        MeterEvent(id: "talk-paxGrey", title: "Cardboard cockpit",
                   detail: "Pax traces a cockpit dial in the air. “Our first simulator had no engine. What do you think it did have?”", answers: [
            MeterAnswer(label: "A rocking chair and a fan? How did the controls work?",
                        feedback: "Pax laughs and describes bicycle cables running under a plywood floor.", quality: 2, minutes: 0),
            MeterAnswer(label: "I prefer my cockpit here on four wheels.",
                        feedback: "Pax grins and watches a trainer on its approach.", quality: 1, minutes: 0)
        ])
    }

    static func remyFoxConversation() -> MeterEvent {
        MeterEvent(id: "talk-remyFox", title: "Built in Mercer",
                   detail: "Remy unfolds a small blueprint. “Even the propeller came from a carpenter on the quay.”", answers: [
            MeterAnswer(label: "Which part was the hardest to find in the city?",
                        feedback: "Remy describes a clockmaker who hand-ground the little brass bearings.", quality: 2, minutes: 0),
            MeterAnswer(label: "It sounds like a good piece for the archive.",
                        feedback: "Remy rolls up the blueprint with a satisfied nod.", quality: 1, minutes: 0)
        ])
    }

    static func nicoWadeConversation() -> MeterEvent {
        MeterEvent(id: "talk-nicoWade", title: "The last level",
                   detail: "Nico taps a game token. “The moon blinks twice before the final jump. What would you do?”", answers: [
            MeterAnswer(label: "Wait for the second blink. Does the secret platform appear then?",
                        feedback: "Nico lights up and shares the trick that finally beat the machine.", quality: 2, minutes: 0),
            MeterAnswer(label: "I would save the token and watch you play.",
                        feedback: "Nico pockets the token and watches the neon pass.", quality: 1, minutes: 0)
        ])
    }

    static func rioGreenConversation() -> MeterEvent {
        MeterEvent(id: "talk-rioGreen", title: "Hall of mirrors",
                   detail: "Rio holds up a strip of carnival photos. “Pick a mirror. The tall one or the one that doubles everything?”", answers: [
            MeterAnswer(label: "The double one. Which reflection got to the radio booth first?",
                        feedback: "Rio laughs and invents an entire broadcast for the second reflection.", quality: 2, minutes: 0),
            MeterAnswer(label: "The tall one. I would finally see over the market umbrellas.",
                        feedback: "Rio smiles and slips the prints back into their sleeve.", quality: 1, minutes: 0)
        ])
    }

    static func kaiFrostConversation() -> MeterEvent {
        MeterEvent(id: "talk-kaiFrost", title: "First swim",
                   detail: "Kai rolls a striped towel under one arm. “Nobody takes the first summer swim alone. Know why?”", answers: [
            MeterAnswer(label: "Is there a lucky witness, or is that an excuse for a beach party?",
                        feedback: "“Both!” Kai tells you how the lifeguards started the tradition.", quality: 2, minutes: 0),
            MeterAnswer(label: "Sounds sensible. I will stick to the dry sand for now.",
                        feedback: "Kai nods and counts the changing huts outside.", quality: 1, minutes: 0)
        ])
    }

    static func tobyAshConversation() -> MeterEvent {
        MeterEvent(id: "talk-tobyAsh", title: "The turtle in charge",
                   detail: "Toby shows you a photo of a turtle on a brass feeding bell. “Who do you suppose runs the aquarium?”", answers: [
            MeterAnswer(label: "That turtle. Has it trained the keeper to bring seconds?",
                        feedback: "Toby laughs and describes a daily meeting called by one determined flipper.", quality: 2, minutes: 0),
            MeterAnswer(label: "I imagine the keeper still signs the checks.",
                        feedback: "Toby agrees and puts the photograph back in a pocket.", quality: 1, minutes: 0)
        ])
    }

    static func conversation(with passenger: String) -> MeterEvent? {
        switch passenger {
        case "Ada Chen": adaChenConversation()
        case "Tom Price": tomPriceConversation()
        case "Joy Han": joyHanConversation()
        case "Mika Shaw": mikaShawConversation()
        case "Roy Ellis": royEllisConversation()
        case "Kit Ward": kitWardConversation()
        case "Asa Cole": asaColeConversation()
        case "Otis Lau": otisLauConversation()
        case "Dale Ford": daleFordConversation()
        case "Tess Hare": tessHareConversation()
        case "Pax Grey": paxGreyConversation()
        case "Remy Fox": remyFoxConversation()
        case "Nico Wade": nicoWadeConversation()
        case "Rio Green": rioGreenConversation()
        case "Kai Frost": kaiFrostConversation()
        case "Toby Ash": tobyAshConversation()
        default: nil
        }
    }
}
