// Лабка 3 (Лекція 5), Завдання 4: Debug Memory Graph
//
// Стартовий проект ContactBook (raywenderlich.com) завантажується за посиланням
// "Download the starter project" з методички — в цьому архіві його немає.
// Тут відтворено ту саму ситуацію: Contact <-> Number з циклом посилань та виправлення.
//
// Порядок роботи в Xcode:
//  1. Запустити ContactBook, видалити кілька рядків (swipe).
//  2. Натиснути кнопку Debug Memory Graph (в нижній панелі налагодження).
//  3. У лівій панелі знайти фіолетовий знак оклику (leaked memory) - це Contact <-> Number
//     з лічильниками посилань (на схемі вузли з'єднані двосторонньою стрілкою з "2").
//  4. Виправити код як нижче (Number тримає Contact через unowned), запустити ще раз -
//     знак оклику зникає, deinit спрацьовує при видаленні рядка.

// ---------- БУЛО (є витік пам'яті) ----------
class LeakyNumber {
    var contact: LeakyContact       // сильне посилання назад на батька
    init(contact: LeakyContact) { self.contact = contact }
    deinit { print("LeakyNumber: deinit") }
}

class LeakyContact {
    var number: LeakyNumber?
    init() { number = nil }
    deinit { print("LeakyContact: deinit") }
}

// ---------- СТАЛО (за конвенцією parent -> child strong, child -> parent unowned) ----------
class Number {
    unowned var contact: Contact    // unowned: Number не володіє Contact
    init(contact: Contact) { self.contact = contact }
    deinit { print("Number: deinit") }
}

class Contact {
    var number: Number?             // Contact володіє Number
    init() { number = nil }
    deinit { print("Contact: deinit") }
}

print("--- До виправлення (deinit не викликається) ---")
do {
    let contact = LeakyContact()
    contact.number = LeakyNumber(contact: contact)
}

print("--- Після виправлення (unowned): deinit викликається ---")
do {
    let contact = Contact()
    contact.number = Number(contact: contact)
}
