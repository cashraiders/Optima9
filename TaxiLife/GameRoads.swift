import Foundation

extension MeterAtlas {
    static func centralViaductRoad() -> MeterCorridor {
        MeterCorridor(name: "Central Viaduct", detail: "One toll booth opens onto a straight run above the clock shops.",
                      kind: .express, distanceFactor: 0.89, timeFactor: 0.68, toll: 2)
    }

    static func mercerStreetRoad() -> MeterCorridor {
        MeterCorridor(name: "Mercer Street", detail: "Level paving and short blocks suit a careful driver.",
                      kind: .local, distanceFactor: 0.98, timeFactor: 1.0, toll: 0)
    }

    static func lanternLoopRoad() -> MeterCorridor {
        MeterCorridor(name: "Lantern Loop", detail: "Pass the old cinema signs and turn beneath the market lights.",
                      kind: .scenic, distanceFactor: 1.18, timeFactor: 1.24, toll: 0)
    }

    static func stationCutRoad() -> MeterCorridor {
        MeterCorridor(name: "Station Cut", detail: "The station flyover skips the busiest crossing for a small toll.",
                      kind: .express, distanceFactor: 0.94, timeFactor: 0.72, toll: 3)
    }

    static func printerLaneRoad() -> MeterCorridor {
        MeterCorridor(name: "Printer Lane", detail: "A steady backstreet past the early newspaper deliveries.",
                      kind: .local, distanceFactor: 1.01, timeFactor: 1.04, toll: 0)
    }

    static func bellTowerDriveRoad() -> MeterCorridor {
        MeterCorridor(name: "Bell Tower Drive", detail: "The long arc around the clock tower opens onto the square.",
                      kind: .scenic, distanceFactor: 1.24, timeFactor: 1.32, toll: 0)
    }

    static func downtownCorridors() -> [MeterCorridor] {
        [
            centralViaductRoad(),
            mercerStreetRoad(),
            lanternLoopRoad(),
            stationCutRoad(),
            printerLaneRoad(),
            bellTowerDriveRoad(),
        ]
    }

    static func docklandsSpurRoad() -> MeterCorridor {
        MeterCorridor(name: "Docklands Spur", detail: "A tolled truck road crosses the railway in one sweep.",
                      kind: .express, distanceFactor: 0.89, timeFactor: 0.68, toll: 2)
    }

    static func ropemakerRowRoad() -> MeterCorridor {
        MeterCorridor(name: "Ropemaker Row", detail: "Wide loading bays allow an easy pace around the warehouses.",
                      kind: .local, distanceFactor: 0.98, timeFactor: 1.0, toll: 0)
    }

    static func breakwaterRoadRoad() -> MeterCorridor {
        MeterCorridor(name: "Breakwater Road", detail: "Follow the harbor wall with an open view of the tugs.",
                      kind: .scenic, distanceFactor: 1.18, timeFactor: 1.24, toll: 0)
    }

    static func craneViaductRoad() -> MeterCorridor {
        MeterCorridor(name: "Crane Viaduct", detail: "An overhead toll lane clears the shift-change crowd.",
                      kind: .express, distanceFactor: 0.94, timeFactor: 0.72, toll: 3)
    }

    static func pilotStreetRoad() -> MeterCorridor {
        MeterCorridor(name: "Pilot Street", detail: "Blue pilot markers guide cabs through the low-speed quay.",
                      kind: .local, distanceFactor: 1.01, timeFactor: 1.04, toll: 0)
    }

    static func gullwatchCircuitRoad() -> MeterCorridor {
        MeterCorridor(name: "Gullwatch Circuit", detail: "A water-level loop passes the slipways and the gull roost.",
                      kind: .scenic, distanceFactor: 1.24, timeFactor: 1.32, toll: 0)
    }

    static func docksCorridors() -> [MeterCorridor] {
        [
            docklandsSpurRoad(),
            ropemakerRowRoad(),
            breakwaterRoadRoad(),
            craneViaductRoad(),
            pilotStreetRoad(),
            gullwatchCircuitRoad(),
        ]
    }

    static func marqueeOverpassRoad() -> MeterCorridor {
        MeterCorridor(name: "Marquee Overpass", detail: "The ticketed flyover avoids the theater queue below.",
                      kind: .express, distanceFactor: 0.89, timeFactor: 0.68, toll: 3)
    }

    static func tailorStreetRoad() -> MeterCorridor {
        MeterCorridor(name: "Tailor Street", detail: "Quiet service doors line the level guild quarter.",
                      kind: .local, distanceFactor: 0.98, timeFactor: 1.0, toll: 0)
    }

    static func playbillParadeRoad() -> MeterCorridor {
        MeterCorridor(name: "Playbill Parade", detail: "Music drifts into the cab from the old rehearsal halls.",
                      kind: .scenic, distanceFactor: 1.18, timeFactor: 1.24, toll: 0)
    }

    static func editionExpressRoad() -> MeterCorridor {
        MeterCorridor(name: "Edition Express", detail: "Pay at the press ramp and cross Midtown in one run.",
                      kind: .express, distanceFactor: 0.94, timeFactor: 0.72, toll: 4)
    }

    static func backstageLaneRoad() -> MeterCorridor {
        MeterCorridor(name: "Backstage Lane", detail: "A gentle one-way road threads the dressing-room entrances.",
                      kind: .local, distanceFactor: 1.01, timeFactor: 1.04, toll: 0)
    }

    static func gramophoneDriveRoad() -> MeterCorridor {
        MeterCorridor(name: "Gramophone Drive", detail: "Pass the record stalls and the neon listening booths.",
                      kind: .scenic, distanceFactor: 1.24, timeFactor: 1.32, toll: 0)
    }

    static func midtownCorridors() -> [MeterCorridor] {
        [
            marqueeOverpassRoad(),
            tailorStreetRoad(),
            playbillParadeRoad(),
            editionExpressRoad(),
            backstageLaneRoad(),
            gramophoneDriveRoad(),
        ]
    }

    static func glasshouseLinkRoad() -> MeterCorridor {
        MeterCorridor(name: "Glasshouse Link", detail: "The private exhibition road charges for a fast crossing.",
                      kind: .express, distanceFactor: 0.89, timeFactor: 0.68, toll: 3)
    }

    static func fernStreetRoad() -> MeterCorridor {
        MeterCorridor(name: "Fern Street", detail: "Well-tended pavers cut between the glasshouses.",
                      kind: .local, distanceFactor: 0.98, timeFactor: 1.0, toll: 0)
    }

    static func willowPromenadeRoad() -> MeterCorridor {
        MeterCorridor(name: "Willow Promenade", detail: "A slower circuit follows the lilypads on the lake.",
                      kind: .scenic, distanceFactor: 1.18, timeFactor: 1.24, toll: 0)
    }

    static func arborParkwayRoad() -> MeterCorridor {
        MeterCorridor(name: "Arbor Parkway", detail: "The express gate opens directly onto the exhibition lawns.",
                      kind: .express, distanceFactor: 0.94, timeFactor: 0.72, toll: 4)
    }

    static func cedarCrescentRoad() -> MeterCorridor {
        MeterCorridor(name: "Cedar Crescent", detail: "Low traffic and evenly banked curves through the trees.",
                      kind: .local, distanceFactor: 1.01, timeFactor: 1.04, toll: 0)
    }

    static func petalDriveRoad() -> MeterCorridor {
        MeterCorridor(name: "Petal Drive", detail: "The rose beds and old bandstand are visible from the bend.",
                      kind: .scenic, distanceFactor: 1.24, timeFactor: 1.32, toll: 0)
    }

    static func gardensCorridors() -> [MeterCorridor] {
        [
            glasshouseLinkRoad(),
            fernStreetRoad(),
            willowPromenadeRoad(),
            arborParkwayRoad(),
            cedarCrescentRoad(),
            petalDriveRoad(),
        ]
    }

    static func summitTunnelRoad() -> MeterCorridor {
        MeterCorridor(name: "Summit Tunnel", detail: "A toll tunnel cuts under the steepest hill.",
                      kind: .express, distanceFactor: 0.89, timeFactor: 0.68, toll: 4)
    }

    static func contourRoadRoad() -> MeterCorridor {
        MeterCorridor(name: "Contour Road", detail: "Gentle gradients follow the old survey markers.",
                      kind: .local, distanceFactor: 0.98, timeFactor: 1.0, toll: 0)
    }

    static func lookoutRimRoad() -> MeterCorridor {
        MeterCorridor(name: "Lookout Rim", detail: "Clear weather brings the whole city into view.",
                      kind: .scenic, distanceFactor: 1.18, timeFactor: 1.24, toll: 0)
    }

    static func relayExpressRoad() -> MeterCorridor {
        MeterCorridor(name: "Relay Express", detail: "The tower service tunnel bypasses the crowded summit stairs.",
                      kind: .express, distanceFactor: 0.94, timeFactor: 0.72, toll: 5)
    }

    static func academyTerraceRoad() -> MeterCorridor {
        MeterCorridor(name: "Academy Terrace", detail: "A gradual climb lined with old stone retaining walls.",
                      kind: .local, distanceFactor: 1.01, timeFactor: 1.04, toll: 0)
    }

    static func stargazerRoadRoad() -> MeterCorridor {
        MeterCorridor(name: "Stargazer Road", detail: "The dome, mast and sea appear in turn on the ridge.",
                      kind: .scenic, distanceFactor: 1.24, timeFactor: 1.32, toll: 0)
    }

    static func heightsCorridors() -> [MeterCorridor] {
        [
            summitTunnelRoad(),
            contourRoadRoad(),
            lookoutRimRoad(),
            relayExpressRoad(),
            academyTerraceRoad(),
            stargazerRoadRoad(),
        ]
    }

    static func terminalExpressRoad() -> MeterCorridor {
        MeterCorridor(name: "Terminal Express", detail: "The priority ramp charges a toll at the runway bridge.",
                      kind: .express, distanceFactor: 0.89, timeFactor: 0.68, toll: 4)
    }

    static func groundCrewRoadRoad() -> MeterCorridor {
        MeterCorridor(name: "Ground Crew Road", detail: "Low-speed surface streets connect the crew stops.",
                      kind: .local, distanceFactor: 0.98, timeFactor: 1.0, toll: 0)
    }

    static func windsockLoopRoad() -> MeterCorridor {
        MeterCorridor(name: "Windsock Loop", detail: "The perimeter fence has a front-row view of the landings.",
                      kind: .scenic, distanceFactor: 1.18, timeFactor: 1.24, toll: 0)
    }

    static func apronConnectorRoad() -> MeterCorridor {
        MeterCorridor(name: "Apron Connector", detail: "The elevated airport toll lane skips the parking queues.",
                      kind: .express, distanceFactor: 0.94, timeFactor: 0.72, toll: 5)
    }

    static func hangarLaneRoad() -> MeterCorridor {
        MeterCorridor(name: "Hangar Lane", detail: "Level service roads run along the aircraft workshops.",
                      kind: .local, distanceFactor: 1.01, timeFactor: 1.04, toll: 0)
    }

    static func propellerDriveRoad() -> MeterCorridor {
        MeterCorridor(name: "Propeller Drive", detail: "A quiet sweep past the restored planes on the east apron.",
                      kind: .scenic, distanceFactor: 1.24, timeFactor: 1.32, toll: 0)
    }

    static func airportCorridors() -> [MeterCorridor] {
        [
            terminalExpressRoad(),
            groundCrewRoadRoad(),
            windsockLoopRoad(),
            apronConnectorRoad(),
            hangarLaneRoad(),
            propellerDriveRoad(),
        ]
    }

    static func canalUnderpassRoad() -> MeterCorridor {
        MeterCorridor(name: "Canal Underpass", detail: "The tolled tunnel cuts below the evening crowds.",
                      kind: .express, distanceFactor: 0.89, timeFactor: 0.68, toll: 5)
    }

    static func lanternLaneRoad() -> MeterCorridor {
        MeterCorridor(name: "Lantern Lane", detail: "Delivery traffic has settled to a slow crawl along the shops.",
                      kind: .local, distanceFactor: 0.98, timeFactor: 1.0, toll: 0)
    }

    static func lotusEmbankmentRoad() -> MeterCorridor {
        MeterCorridor(name: "Lotus Embankment", detail: "Take in the colors of the lantern boats along the canal.",
                      kind: .scenic, distanceFactor: 1.18, timeFactor: 1.24, toll: 0)
    }

    static func nightOwlLinkRoad() -> MeterCorridor {
        MeterCorridor(name: "Night Owl Link", detail: "The private market bypass saves several red lights.",
                      kind: .express, distanceFactor: 0.94, timeFactor: 0.72, toll: 6)
    }

    static func pearlStreetRoad() -> MeterCorridor {
        MeterCorridor(name: "Pearl Street", detail: "A level backstreet skirts the busiest food stalls.",
                      kind: .local, distanceFactor: 1.01, timeFactor: 1.04, toll: 0)
    }

    static func moonBridgeLoopRoad() -> MeterCorridor {
        MeterCorridor(name: "Moon Bridge Loop", detail: "Cross the water twice for changing views of the neon.",
                      kind: .scenic, distanceFactor: 1.24, timeFactor: 1.32, toll: 0)
    }

    static func nightmarketCorridors() -> [MeterCorridor] {
        [
            canalUnderpassRoad(),
            lanternLaneRoad(),
            lotusEmbankmentRoad(),
            nightOwlLinkRoad(),
            pearlStreetRoad(),
            moonBridgeLoopRoad(),
        ]
    }

    static func causewayFastLaneRoad() -> MeterCorridor {
        MeterCorridor(name: "Causeway Fast Lane", detail: "The island pass pays for the shorter raised crossing.",
                      kind: .express, distanceFactor: 0.89, timeFactor: 0.68, toll: 5)
    }

    static func cottageRoadRoad() -> MeterCorridor {
        MeterCorridor(name: "Cottage Road", detail: "Steady bends lead through sheltered island gardens.",
                      kind: .local, distanceFactor: 0.98, timeFactor: 1.0, toll: 0)
    }

    static func pelicanCoastRoad() -> MeterCorridor {
        MeterCorridor(name: "Pelican Coast", detail: "Sea stacks and the keeper cottage line the open coast.",
                      kind: .scenic, distanceFactor: 1.18, timeFactor: 1.24, toll: 0)
    }

    static func marinaTunnelRoad() -> MeterCorridor {
        MeterCorridor(name: "Marina Tunnel", detail: "The harbor toll tunnel avoids the promenade traffic.",
                      kind: .express, distanceFactor: 0.94, timeFactor: 0.72, toll: 6)
    }

    static func coralCrescentRoad() -> MeterCorridor {
        MeterCorridor(name: "Coral Crescent", detail: "Low-speed streets circle the island bathing houses.",
                      kind: .local, distanceFactor: 1.01, timeFactor: 1.04, toll: 0)
    }

    static func gullPointDriveRoad() -> MeterCorridor {
        MeterCorridor(name: "Gull Point Drive", detail: "The long headland road passes below the flashing beacon.",
                      kind: .scenic, distanceFactor: 1.24, timeFactor: 1.32, toll: 0)
    }

    static func islandCorridors() -> [MeterCorridor] {
        [
            causewayFastLaneRoad(),
            cottageRoadRoad(),
            pelicanCoastRoad(),
            marinaTunnelRoad(),
            coralCrescentRoad(),
            gullPointDriveRoad(),
        ]
    }

}
