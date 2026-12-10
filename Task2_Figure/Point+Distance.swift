// Підпункт 5: розширення в окремому файлі — відстань між двома точками

extension Point {
    static func distance(from first: Point, to second: Point) -> Double {
        let dx = first.x - second.x
        let dy = first.y - second.y
        return (dx * dx + dy * dy).squareRoot()
    }
}
