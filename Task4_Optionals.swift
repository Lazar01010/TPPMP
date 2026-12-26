// Лабка 1 (Лекція 3), Завдання 4: Робота з optionals (Swift)

// 1. Ціле число, що може бути відсутнім (без значення за замовчуванням)
var integerNumber: Int?

// 2. Число з плаваючою крапкою, що може бути відсутнім
var decimalNumber: Double?

// 3. Присвоїти значення integerNumber
integerNumber = 5
print("3. integerNumber = \(String(describing: integerNumber))")

// 4. Додати до integerNumber те ж значення (compound-оператор; ++/-- у Swift 3+ прибрано)
if let value = integerNumber {
    integerNumber? += value
}
print("4. integerNumber = \(integerNumber!)")        // 10

// 5. Змінити знак на протилежний (unary minus)
if let value = integerNumber {
    integerNumber? += value
}
print("5. integerNumber = \(integerNumber!)")        // -10

// 6. Присвоїти decimalNumber значення integerNumber (потрібне явне перетворення типу)
decimalNumber = Double(integerNumber!)
print("6. decimalNumber = \(decimalNumber!)")        // -10.0

// 7. Сутність, що містить або не містить значення integerNumber та decimalNumber
//    (у завданні вона то pairOrValues, то pairOfValues — використовуємо pairOfValues)
let pairOfValues: (Int?, Double?) = (integerNumber, decimalNumber)

// 8. Перевірити, чи містить pairOfValues ціле число, і вивести його
if let integerValue = pairOfValues.0 {
    print("8. Ціле значення: \(integerValue)")
} else {
    print("8. Цілого значення немає")
}

// 9. Перевірити, чи містить pairOfValues число з плаваючою крапкою, і вивести його
if let decimalValue = pairOfValues.1 {
    print("9. Дробове значення: \(decimalValue)")
} else {
    print("9. Дробового значення немає")
}

// 10. Вивести decimalNumber за допомогою optional binding
if let value = decimalNumber {
    print("10. decimalNumber = \(value)")
} else {
    print("10. decimalNumber не має значення")
}
