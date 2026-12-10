// Лабка 6 (Лекція 8), Завдання 2: Геометричний примітив "Фігура"
// Використовує структуру Point із Завдання 1 (файли Point*.swift скопійовано в цю папку).

// 2. Тип фігури
enum FigureType {
    case unknown
    case point
    case line
    case triangle
    case quadrilateral
    case polygon
}

struct Figure {
    // 1. Список точок закритий на зміну ззовні
    private(set) var points: [Point]

    // 2. Властивість, що представляє тип фігури
    private(set) var figureType: FigureType

    // 3. Ініціалізатор з масивом точок; тип визначається в момент створення
    init(points: [Point]) {
        self.points = points
        self.figureType = Figure.determineType(forPointCount: points.count)
    }

    // 3. Ініціалізатор з рядом точок (variadic)
    init(_ points: Point...) {
        self.init(points: points)
    }

    // 4. Індексатор: точка фігури за індексом
    subscript(index: Int) -> Point {
        return points[index]
    }

    private static func determineType(forPointCount count: Int) -> FigureType {
        switch count {
        case 0:  return .unknown
        case 1:  return .point
        case 2:  return .line
        case 3:  return .triangle
        case 4:  return .quadrilateral
        default: return .polygon
        }
    }
}
