extension Point {
    static func make(x: Double, y: Double) -> Point {
        return Point(x: x, y: y)
    }

    static func make(radius: Double, angle: Double) -> Point {
        return Point(radius: radius, angle: angle)
    }

    static func make(cartesian coordinates: CartesianCoordinates) -> Point {
        return Point(cartesian: coordinates)
    }

    static func make(polar coordinates: PolarCoordinates) -> Point {
        return Point(polar: coordinates)
    }
}
