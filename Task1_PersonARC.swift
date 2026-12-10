// Лабка 3 (Лекція 5), Завдання 1: Робота з пам'яттю (ARC)
// Запускати як скрипт/Playground і дивитися на логи init / deinit.

// ---- Кроки 1-3: клас Person з name, логами в init і deinit ----
class Person {
    var name: String
    var child: Son?          // крок 7: властивість child

    init(name: String) {
        self.name = name
        print("Person \(name): init")
    }

    deinit {
        print("Person \(name): deinit")
    }
}

// ---- Крок 7: клас Son з властивістю parent ----
class Son {
    var name: String
    var parent: Person?      // сильне посилання -> разом з Person.child дає retain cycle

    init(name: String) {
        self.name = name
        print("Son \(name): init")
    }

    deinit {
        print("Son \(name): deinit")
    }
}

// ---- Кроки 4-5: об'єкт на верхньому рівні ----
print("--- Кроки 4-5: об'єкт без scope ---")
let globalPerson = Person(name: "Global")
// deinit для globalPerson НІКОЛИ не викликається: глобальна змінна живе до кінця програми.

// ---- Крок 6: об'єкт у власному scope ----
print("--- Крок 6: об'єкт у do { } ---")
do {
    let scopedPerson = Person(name: "Scoped")
    _ = scopedPerson
}   // тут scopedPerson виходить зі scope -> лічильник посилань = 0 -> deinit

// ---- Кроки 7-9: retain cycle ----
print("--- Кроки 7-9: retain cycle (deinit НЕ викликається) ---")
do {
    let parent = Person(name: "Parent")
    let son = Son(name: "Son")
    parent.child = son       // Person -> Son (strong)
    son.parent = parent      // Son -> Person (strong)
}   // обидва об'єкти залишаються в пам'яті: кожен тримає іншого (memory leak)

// ---- Крок 10: виправлення. Одне з посилань робимо weak (або unowned) ----
class FixedPerson {
    var name: String
    var child: FixedSon?     // батько тримає дитину сильним посиланням

    init(name: String) { self.name = name; print("FixedPerson \(name): init") }
    deinit { print("FixedPerson \(name): deinit") }
}

class FixedSon {
    var name: String
    weak var parent: FixedPerson?   // дитина посилається на батька СЛАБКО

    init(name: String) { self.name = name; print("FixedSon \(name): init") }
    deinit { print("FixedSon \(name): deinit") }
}

print("--- Крок 10: weak посилання, deinit викликається в обох ---")
do {
    let parent = FixedPerson(name: "Parent")
    let son = FixedSon(name: "Son")
    parent.child = son
    son.parent = parent
}
