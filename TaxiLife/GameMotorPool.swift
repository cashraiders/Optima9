import Foundation

extension MeterAtlas {
    static func courierCar() -> MeterCar {
        MeterCar(id: "courier", name: "Courier 88", detail: "A boxy four-door with a broad back seat and a meter that always ticks.",
                 year: 1988, price: 0, efficiency: 2, comfort: 2, requiredTrips: 0)
    }

    static func robinCar() -> MeterCar {
        MeterCar(id: "robin", name: "Robin Compact", detail: "A light city hatch with a frugal engine and a tight turning circle.",
                 year: 1982, price: 295, efficiency: 5, comfort: 2, requiredTrips: 3)
    }

    static func regentCar() -> MeterCar {
        MeterCar(id: "regent", name: "Regent Six", detail: "Soft bench seats and a quiet inline six make this a favorite with visitors.",
                 year: 1976, price: 460, efficiency: 3, comfort: 4, requiredTrips: 6)
    }

    static func courierwagonCar() -> MeterCar {
        MeterCar(id: "courierwagon", name: "Courier Estate", detail: "A long-roof station wagon with room for luggage and easy-running gears.",
                 year: 1986, price: 580, efficiency: 4, comfort: 3, requiredTrips: 9)
    }

    static func solsticeCar() -> MeterCar {
        MeterCar(id: "solstice", name: "Solstice Tourer", detail: "A glass-roofed touring sedan built for the long way around the bay.",
                 year: 1979, price: 720, efficiency: 3, comfort: 5, requiredTrips: 12)
    }

    static func crownCar() -> MeterCar {
        MeterCar(id: "crown", name: "Crown Towncar", detail: "A wide-track executive sedan with a remarkably quiet cabin.",
                 year: 1985, price: 865, efficiency: 4, comfort: 5, requiredTrips: 16)
    }

    static func arrowCar() -> MeterCar {
        MeterCar(id: "arrow", name: "Arrow Hybrid", detail: "A rare experimental hybrid from the city engineering garage.",
                 year: 1993, price: 990, efficiency: 5, comfort: 4, requiredTrips: 20)
    }

    static func ambassadorCar() -> MeterCar {
        MeterCar(id: "ambassador", name: "Ambassador LX", detail: "The flagship town car pairs deep upholstery with an economical overdrive.",
                 year: 1990, price: 1240, efficiency: 5, comfort: 5, requiredTrips: 25)
    }

    static func allCars() -> [MeterCar] {
        [
            courierCar(),
            robinCar(),
            regentCar(),
            courierwagonCar(),
            solsticeCar(),
            crownCar(),
            arrowCar(),
            ambassadorCar(),
        ]
    }
}
