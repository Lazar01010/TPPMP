// Підпункт 7: розширення з чотирма функціями типу, що повертають створену точку

extension Point {
    static func makeCartesian(x: Double, y: Double) -> Point {
        return Point(x: x, y: y)
    }

    static func makePolar(radius: Double, angle: Double) -> Point {
        return Point(radius: radius, angle: angle)
    }

    static func make(from coordinates: CartesianCoordinates) -> Point {
        return Point(coordinates)
    }

    static func make(from coordinates: PolarCoordinates) -> Point {
        return Point(coordinates)
    }
}
