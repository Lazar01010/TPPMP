// Збірка: swiftc *.swift -o figure && ./figure

import Foundation

let noFigure = Figure(points: [])
let dot = Figure(Point(x: 1, y: 1))
let line = Figure(Point(x: 0, y: 0), Point(x: 3, y: 4))
let triangle = Figure(Point(x: 0, y: 0), Point(x: 4, y: 0), Point(x: 0, y: 3))
let square = Figure(points: [Point(x: 0, y: 0), Point(x: 2, y: 0), Point(x: 2, y: 2), Point(x: 0, y: 2)])
let pentagon = Figure(points: [Point(x: 0, y: 0), Point(x: 4, y: 0), Point(x: 5, y: 3),
                               Point(x: 2, y: 5), Point(x: -1, y: 3)])

let figures: [(String, Figure)] = [("порожня", noFigure), ("точка", dot), ("лінія", line),
                                   ("трикутник", triangle), ("чотирикутник", square), ("багатокутник", pentagon)]

for (name, figure) in figures {
    print("\(name): тип \(figure.figureType), точок \(figure.points.count), " +
          "площа \(figure.area), периметр \(figure.perimeter)")
}

// Індексатор
print("Друга точка трикутника: \(triangle[1].description())")
// Статичні функції
print("Площа трикутника (функція типу): \(Figure.computeArea(of: triangle))")
print("Периметр квадрата (функція типу): \(Figure.computePerimeter(of: square))")
