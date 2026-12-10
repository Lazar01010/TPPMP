// Лабка 1 (Лекція 3), Завдання 3: Робота з рядками
// Усі позиції символів у завданні нумеруються з 1, тому використовуємо допоміжну
// функцію, яка перетворює позицію (з 1) на String.Index.
import Foundation

var text = "Hello World. This is Swift programming language"

func index(of position: Int, in string: String) -> String.Index {
    return string.index(string.startIndex, offsetBy: position - 1)
}

// 1. Довжина рядка
print("1. Довжина: \(text.count)")

// 2. Замінити кожне входження "i" на "u"
text = text.replacingOccurrences(of: "i", with: "u")
print("2. \(text)")

// 3. Видалити 4-й, 7-й та 10-й символи.
//    Видаляємо з кінця (10, 7, 4), щоб позиції не "з'їжджали" після кожного видалення.
for position in [10, 7, 4] {
    text.remove(at: index(of: position, in: text))
}
print("3. \(text)")

// 4. Додати " (modified)"
text += " (modified)"
print("4. \(text)")

// 5. Чи рядок порожній
print("5. isEmpty: \(text.isEmpty)")

// 6. Додати "." в кінець
text.append(Character("."))
print("6. \(text)")

// 7. Чи починається з "Hello"
//    (після видалення 4-го символа початок уже "Helo", тому буде false)
print("7. hasPrefix(\"Hello\"): \(text.hasPrefix("Hello"))")

// 8. Чи закінчується на "world."
print("8. hasSuffix(\"world.\"): \(text.hasSuffix("world."))")

// 9. Вставити "-" після 10-го символа
text.insert(Character("-"), at: index(of: 11, in: text))
print("9. \(text)")

// 10. Замінити "Thus us" на "It is"
text = text.replacingOccurrences(of: "Thus us", with: "It is")
print("10. \(text)")

// 11. 10-й та 15-й символи
print("11. 10-й символ: \"\(text[index(of: 10, in: text)])\", 15-й символ: \"\(text[index(of: 15, in: text)])\"")

// 12. Підрядок від 10-го (включно) до 15-го (невключно)
let substring = text[index(of: 10, in: text)..<index(of: 15, in: text)]
print("12. Підрядок: \"\(substring)\"")
