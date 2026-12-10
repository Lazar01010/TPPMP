// Лабка 2 (Лекція 4), Завдання 3: Робота зі словниками
// Примітка: порядок елементів у Dictionary не гарантований.

// 1. Словник: рядкові числа 1...5 -> англійські назви
let nDict: [String: String] = ["1": "One", "2": "Two", "3": "Three", "4": "Four", "5": "Five"]

// 2. Значення за ключем "3"
print("2. nDict[\"3\"] = \(String(describing: nDict["3"]))")

// 3. Значення за індексом ключа "4"
if let indexOfKey4 = nDict.index(forKey: "4") {
    print("3. Елемент за індексом ключа 4: \(nDict[indexOfKey4])")
}

// 4. Mutable словник
var mNDict = nDict

// 5. Додати 6:Seven та 7:Six (навмисно з помилками, виправляються в п. 6)
mNDict["6"] = "Seven"
mNDict["7"] = "Six"
print("5. \(mNDict)")

// 6. Оновити значення без subscript: 6:Six, 7:Seven, 8:Eight
mNDict.updateValue("Six", forKey: "6")
mNDict.updateValue("Seven", forKey: "7")
mNDict.updateValue("Eight", forKey: "8")
print("6. \(mNDict)")

// 7. Видалити елемент за ключем 5
mNDict.removeValue(forKey: "5")
print("7. \(mNDict)")

// 8. Видалити елемент за індексом ключа 4
if let indexOfKey4 = mNDict.index(forKey: "4") {
    mNDict.remove(at: indexOfKey4)
}
print("8. \(mNDict)")

// 9. Відстань між парами 1:One та 7:Seven
if let index1 = mNDict.index(forKey: "1"), let index7 = mNDict.index(forKey: "7") {
    let distance = mNDict.distance(from: index1, to: index7)
    print("9. Відстань між 1:One та 7:Seven: \(distance)")
}

// 10. Масив усіх ключів
let mNDictKeys = Array(mNDict.keys)
print("10. mNDictKeys = \(mNDictKeys)")

// 11. Масив усіх значень (в умові помилково знову mNDictKeys — тут mNDictValues)
let mNDictValues = Array(mNDict.values)
print("11. mNDictValues = \(mNDictValues)")

// 12. Кількість елементів, ключів та значень
print("12. Елементів: \(mNDict.count), ключів: \(mNDict.keys.count), значень: \(mNDict.values.count)")

// 13. Рядкове представлення словника
print("13. \(mNDict.description)")
