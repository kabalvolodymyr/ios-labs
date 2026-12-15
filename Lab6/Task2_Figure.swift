enum FigureType: String {
    case unknown = "Невідомо"
    case point = "Точка"
    case line = "Лінія"
    case triangle = "Трикутник"
    case quadrilateral = "Чотирикутник"
    case polygon = "Багатокутник"
}

struct Figure {
    let points: [Point]
    let type: FigureType

    init(points: [Point]) {
        self.points = points
        switch points.count {
        case 0: type = .unknown
        case 1: type = .point
        case 2: type = .line
        case 3: type = .triangle
        case 4: type = .quadrilateral
        default: type = .polygon
        }
    }

    init(_ points: Point...) {
        self.init(points: points)
    }

    subscript(index: Int) -> Point? {
        if points.indices.contains(index) {
            return points[index]
        }
        return nil
    }
}
