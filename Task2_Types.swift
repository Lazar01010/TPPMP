// Лабка 1 (Лекція 3), Завдання 2: Робота з типами

// 1. Ціле десяткове число 12 з мінімально необхідною розрядною сіткою (8 біт, беззнакове)
let twelve: UInt8 = 12

// 2. Ціле десяткове число -100 з мінімально необхідною розрядною сіткою (8 біт, знакове)
let minusHundred: Int8 = -100

// 3. Ціле шістнадцяткове число, рівне десятковому 128 (0x80)
let hex128: UInt8 = 0x80

// 4. Мінімальне десяткове значення в межах 16-розрядної сітки
let minInt16: Int16 = Int16.min          // -32768

// 5. Максимальне десяткове значення в межах 64-розрядної сітки
let maxInt64: Int64 = Int64.max          // 9223372036854775807
// (для беззнакового 64-бітного: UInt64.max = 18446744073709551615)

// 6. Число з плаваючою крапкою 10 235.34 з мінімально необхідною розрядною сіткою (32 біти)
let floatNumber: Float = 10235.34

// 7. Символ "а"
let symbol: Character = "а"

// 8. Рядок "Hello World"
let helloString: String = "Hello World"

// 9. Істина
let truth: Bool = true

// 10. Число 12 та його рядкове представлення "twelve" (кортеж)
let twelveTuple: (Int, String) = (12, "twelve")

print("1.  \(twelve)  (\(type(of: twelve)))")
print("2.  \(minusHundred)  (\(type(of: minusHundred)))")
print("3.  \(hex128)  (\(type(of: hex128)))")
print("4.  \(minInt16)  (\(type(of: minInt16)))")
print("5.  \(maxInt64)  (\(type(of: maxInt64)))")
print("6.  \(floatNumber)  (\(type(of: floatNumber)))")
print("7.  \(symbol)  (\(type(of: symbol)))")
print("8.  \(helloString)  (\(type(of: helloString)))")
print("9.  \(truth)  (\(type(of: truth)))")
print("10. \(twelveTuple)  (\(type(of: twelveTuple)))")
