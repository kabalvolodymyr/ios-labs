extension Figure {
    static func area(of figure: Figure) -> Double {
        let points = figure.points
        if points.count < 3 { return 0 }

        let origin = points[0].cartesian
        var sum = 0.0

        // Додаємо подвоєні площі трикутників зі знаком.
        for index in 1..<(points.count - 1) {
            let a = points[index].cartesian
            let b = points[index + 1].cartesian
            let ax = a.x - origin.x
            let ay = a.y - origin.y
            let bx = b.x - origin.x
            let by = b.y - origin.y
            sum += ax * by - ay * bx
        }

        return abs(sum) / 2
    }

    static func perimeter(of figure: Figure) -> Double {
        let points = figure.points
        if points.count < 2 { return 0 }

        var length = 0.0
        for index in 1..<points.count {
            length += Point.distance(between: points[index - 1], and: points[index])
        }

        // Замикаємо контур багатокутника. Для лінії достатньо одного відрізка.
        if points.count > 2 {
            length += Point.distance(between: points[points.count - 1], and: points[0])
        }
        return length
    }

    var area: Double {
        return Figure.area(of: self)
    }

    var perimeter: Double {
        return Figure.perimeter(of: self)
    }
}
