// Підпункти 5-6 Завдання 2: розширення в окремому файлі — площа та периметр

extension Figure {

    // 5. Функції типу: периметр і площа
    static func computePerimeter(of figure: Figure) -> Double {
        let count = figure.points.count
        if count < 2 { return 0 }
        if count == 2 { return Point.distance(from: figure[0], to: figure[1]) }   // лінія: її довжина

        var total = 0.0
        for i in 0..<count {
            let next = (i + 1) % count               // остання точка з'єднується з першою
            total += Point.distance(from: figure[i], to: figure[next])
        }
        return total
    }

    // Площа за формулою Гаусса (shoelace); для точки та лінії площа = 0
    static func computeArea(of figure: Figure) -> Double {
        let count = figure.points.count
        if count < 3 { return 0 }

        var sum = 0.0
        for i in 0..<count {
            let next = (i + 1) % count
            sum += figure[i].x * figure[next].y - figure[next].x * figure[i].y
        }
        return abs(sum) / 2
    }

    // 6. Властивості площі та периметра
    var area: Double {
        return Figure.computeArea(of: self)
    }

    var perimeter: Double {
        return Figure.computePerimeter(of: self)
    }
}
