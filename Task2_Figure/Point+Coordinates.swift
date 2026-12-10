// Підпункт 6: користувацькі типи координат + додаткові ініціалізатори Point

struct CartesianCoordinates {
    var x: Double
    var y: Double
}

struct PolarCoordinates {
    var radius: Double
    var angle: Double
}

extension Point {
    // Делегуємо вже наявним ініціалізаторам
    init(_ coordinates: CartesianCoordinates) {
        self.init(x: coordinates.x, y: coordinates.y)
    }

    init(_ coordinates: PolarCoordinates) {
        self.init(radius: coordinates.radius, angle: coordinates.angle)
    }
}
