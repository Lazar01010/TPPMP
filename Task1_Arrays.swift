// Лабка 2 (Лекція 4), Завдання 1: Робота з масивами

// 1. Перші десять чисел Фібоначчі
let fibArray = [0, 1, 1, 2, 3, 5, 8, 13, 21, 34]
print("1. fibArray = \(fibArray)")

// 2. Обернений масив
let revArray = Array(fibArray.reversed())
print("2. revArray = \(revArray)")

// 3. Прості числа, що не перевищують 100
let snglArray = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47,
                 53, 59, 61, 67, 71, 73, 79, 83, 89, 97]
print("3. snglArray = \(snglArray)")

// 4. Кількість елементів snglArray
print("4. Кількість елементів: \(snglArray.count)")

// 5. 10-й елемент (індекс 9)
print("5. 10-й елемент: \(snglArray[9])")

// 6. Підмасив з 15-го по 20-й елементи (включно) -> індекси 14...19
let subArray = Array(snglArray[14...19])
print("6. Підмасив 15-й...20-й: \(subArray)")

// 7. Масив з 10 елементів, що дорівнюють 10-му елементу snglArray
let rptArray = Array(repeating: snglArray[9], count: 10)
print("7. rptArray = \(rptArray)")

// 8. Непарні числа від 0 до 10, використовуючи init(arrayLiteral:)
var oddArray = Array(arrayLiteral: 1, 3, 5, 7, 9)
print("8. oddArray = \(oddArray)")

// 9. Додати число 11
oddArray.append(11)
print("9. oddArray = \(oddArray)")

// 10. Додати числа 15, 17, 19 як підмасив
oddArray.append(contentsOf: [15, 17, 19])
print("10. oddArray = \(oddArray)")

// 11. Вставити 13 між 11 та 15
if let indexOf15 = oddArray.firstIndex(of: 15) {
    oddArray.insert(13, at: indexOf15)
}
print("11. oddArray = \(oddArray)")

// 12. Видалити елементи з 5-го до 8-го (невключно) -> індекси 4..<7
oddArray.removeSubrange(4..<7)
print("12. oddArray = \(oddArray)")

// 13. Видалити останній елемент і вивести його
let removedLast = oddArray.removeLast()
print("13. Видалено: \(removedLast), oddArray = \(oddArray)")

// 14. Замінити елементи з 2-го до останнього на [2, 3, 4]
oddArray.replaceSubrange(1..<oddArray.count, with: [2, 3, 4])
print("14. oddArray = \(oddArray)")

// 15. Видалити елемент, що дорівнює 3
if let indexOf3 = oddArray.firstIndex(of: 3) {
    oddArray.remove(at: indexOf3)
}
print("15. oddArray = \(oddArray)")

// 16. Чи міститься число 3 в масиві
print("16. Містить 3: \(oddArray.contains(3))")

// 17. Рядкове представлення масиву
print("17. \(oddArray.description)")
