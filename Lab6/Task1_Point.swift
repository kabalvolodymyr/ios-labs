import Foundation

struct CartesianPoint {
    let x: Double
    let y: Double

    init(x: Double = 0, y: Double = 0) {
        self.x = x
        self.y = y
    }
}

struct PolarPoint {
    let radius: Double
    let angle: Double

    init(radius: Double = 0, angle: Double = 0) {
        self.radius = radius
        self.angle = angle
    }
}

enum CoordinateSystem {
    case cartesian
    case polar
}

struct Point {
    private(set) var cartesian = CartesianPoint()

    // Полярні координати обчислюються з поточних x та y.
    var polar: PolarPoint {
        let x = cartesian.x
        let y = cartesian.y
        let radius = hypot(x, y)
        if radius == 0 { return PolarPoint() }

        let degrees = atan2(y, x) * 180 / Double.pi
        let angle = degrees < 0 ? degrees + 360 : degrees
        return PolarPoint(radius: radius, angle: angle)
    }

    init(x: Double = 0, y: Double = 0) {
        cartesian = CartesianPoint(x: x, y: y)
    }

    init(radius: Double, angle: Double) {
        let radians = angle * Double.pi / 180
        self.init(x: radius * cos(radians), y: radius * sin(radians))
    }

    mutating func move(toX x: Double, y: Double) {
        cartesian = CartesianPoint(x: x, y: y)
    }

    mutating func move(toRadius radius: Double, angle: Double) {
        self = Point(radius: radius, angle: angle)
    }

    func description(in system: CoordinateSystem = .cartesian) -> String {
        switch system {
        case .cartesian:
            return String(format: "x = %.2f, y = %.2f", cartesian.x, cartesian.y)
        case .polar:
            let coordinates = polar
            return String(format: "r = %.2f, кут = %.2f°",
                          coordinates.radius, coordinates.angle)
        }
    }
}
