// Збірка: swiftc *.swift -o point && ./point

import Foundation

var p = Point(x: 3, y: 4)
print("Точка з декартових координат:")
print("  декартова: \(p.description())")
print("  полярна:   \(p.description(in: .polar))")

let q = Point(radius: 2, angle: Double.pi / 2)
print("Точка з полярних координат:")
print("  декартова: \(q.description(in: .cartesian))")
print("  полярна:   \(q.description(in: .polar))")

p.move(toX: 6, y: 8)
print("Після move(toX: 6, y: 8): \(p.description())")
p.move(toRadius: 1, angle: 0)
print("Після move(toRadius: 1, angle: 0): \(p.description())")

print("Відстань між (0,0) і (3,4): \(Point.distance(from: Point(), to: Point(x: 3, y: 4)))")

let fromCartesian = Point(CartesianCoordinates(x: 1, y: 1))
let fromPolar = Point(PolarCoordinates(radius: 5, angle: 0.5))
print("З CartesianCoordinates: \(fromCartesian.description()), з PolarCoordinates: \(fromPolar.description(in: .polar))")

let m1 = Point.makeCartesian(x: -1, y: 2)
let m2 = Point.makePolar(radius: 3, angle: 1)
let m3 = Point.make(from: CartesianCoordinates(x: 7, y: 7))
let m4 = Point.make(from: PolarCoordinates(radius: 1, angle: 3))
print("Фабричні функції: \(m1.description()), \(m2.description()), \(m3.description()), \(m4.description(in: .polar))")
