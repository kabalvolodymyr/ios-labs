import Foundation

extension Point {
    static func distance(between first: Point, and second: Point) -> Double {
        let xDifference = first.cartesian.x - second.cartesian.x
        let yDifference = first.cartesian.y - second.cartesian.y
        return hypot(xDifference, yDifference)
    }
}
