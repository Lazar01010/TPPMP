// Лабка 6 (Лекція 8), Завдання 1: Геометричний примітив "Точка"
// Підпункти 1-4: структури CartesianPoint, PolarPoint, Point + ініціалізатори,
// переміщення та рядкове представлення.

import Foundation

enum CoordinateSystem {
    case cartesian
    case polar
}

// 1. Декартові координати: властивості недоступні для зміни ззовні, мають значення за замовчуванням
struct CartesianPoint {
    private(set) var x: Double = 0
    private(set) var y: Double = 0

    init() {}
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
}

// 1. Полярні координати (angle — в радіанах)
struct PolarPoint {
    private(set) var radius: Double = 0
    private(set) var angle: Double = 0

    init() {}
    init(radius: Double, angle: Double) {
        self.radius = radius
        self.angle = angle
    }
}

// 1. Точка в обох системах координат одночасно
struct Point {
    private(set) var cartesian = CartesianPoint()
    private(set) var polar = PolarPoint()

    // Зручний доступ (лише читання)
    var x: Double { return cartesian.x }
    var y: Double { return cartesian.y }
    var radius: Double { return polar.radius }
    var angle: Double { return polar.angle }

    init() {}

    // 2. Створення за декартовими координатами автоматично визначає полярні
    init(x: Double, y: Double) {
        cartesian = CartesianPoint(x: x, y: y)
        polar = PolarPoint(radius: (x * x + y * y).squareRoot(), angle: atan2(y, x))
    }

    // 2. Створення за полярними координатами автоматично визначає декартові
    init(radius: Double, angle: Double) {
        polar = PolarPoint(radius: radius, angle: angle)
        cartesian = CartesianPoint(x: radius * cos(angle), y: radius * sin(angle))
    }

    // 3. Зміщення точки в нову позицію
    mutating func move(toX x: Double, y: Double) {
        self = Point(x: x, y: y)
    }

    mutating func move(toRadius radius: Double, angle: Double) {
        self = Point(radius: radius, angle: angle)
    }

    // 4. Рядкове представлення (за замовчуванням декартова система)
    func description(in system: CoordinateSystem = .cartesian) -> String {
        switch system {
        case .cartesian:
            return "(x: \(x), y: \(y))"
        case .polar:
            return "(radius: \(radius), angle: \(angle) rad = \(angle * 180 / Double.pi)°)"
        }
    }
}
