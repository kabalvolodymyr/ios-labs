struct CartesianCoordinates {
    let x: Double
    let y: Double
}

struct PolarCoordinates {
    let radius: Double
    let degrees: Double
}

extension Point {
    init(cartesian coordinates: CartesianCoordinates) {
        self.init(x: coordinates.x, y: coordinates.y)
    }

    init(polar coordinates: PolarCoordinates) {
        self.init(radius: coordinates.radius, angle: coordinates.degrees)
    }
}
