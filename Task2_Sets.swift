// Лабка 2 (Лекція 4), Завдання 2: Робота з множинами
// Примітка: порядок елементів у Set не гарантований і може відрізнятися між запусками.

// 1. Множина символів a, b, c, d
let chSet: Set<Character> = ["a", "b", "c", "d"]

// 2. Mutable множина на основі chSet
var mChSet = chSet

// 3. Кількість елементів
print("3. Кількість елементів mChSet: \(mChSet.count)")

// 4. Вставити символ "e"
mChSet.insert("e")
print("4. mChSet = \(mChSet)")

// 5. Відсортована версія mChSet (sorted() повертає впорядкований масив)
let srtChSet = mChSet.sorted()
print("5. srtChSet = \(srtChSet)")

// 6. Видалити "f" (його в множині немає, тому remove поверне nil)
let removedF = mChSet.remove("f")
print("6. Видалений символ: \(String(describing: removedF))")

// 7. Видалити "d" за індексом і вивести рядкове представлення
if let indexOfD = mChSet.firstIndex(of: "d") {
    mChSet.remove(at: indexOfD)
}
print("7. \(mChSet.description)")

// 8. Відстань між першим елементом і символом "a"
if let indexOfA = mChSet.firstIndex(of: "a") {
    let distance = mChSet.distance(from: mChSet.startIndex, to: indexOfA)
    print("8. Відстань від першого елемента до \"a\": \(distance)")
}

// 9. Вставити "a" (вона вже є, тому множина не зміниться)
let insertResult = mChSet.insert("a")
print("9. Вставлено нове: \(insertResult.inserted), mChSet = \(mChSet)")

// 10. Множини aSet та bSet зі змішаними типами
let aSet: Set<AnyHashable> = ["One", "Two", "Three", 1, 2]
let bSet: Set<AnyHashable> = [1, 2, 3, "One", "Two"]

// 11. Спільні елементи
print("11. intersection: \(aSet.intersection(bSet))")

// 12. Унікальні елементи aSet відносно bSet і навпаки
print("12. aSet \\ bSet: \(aSet.subtracting(bSet))")
print("    bSet \\ aSet: \(bSet.subtracting(aSet))")

// 13. Елементи, що не є спільними
print("13. symmetricDifference: \(aSet.symmetricDifference(bSet))")

// 14. Об'єднання
print("14. union: \(aSet.union(bSet))")

// 15. Числові множини
let xSet = Set(2...4)
let ySet = Set(1...6)
let zSet: Set<Int> = [3, 4, 2]
let x1Set: Set<Int> = [5, 6, 7]

// 16. xSet входить у ySet? ySet входить у xSet?
print("16. xSet ⊆ ySet: \(xSet.isSubset(of: ySet)), ySet ⊆ xSet: \(ySet.isSubset(of: xSet))")

// 17. xSet містить ySet? ySet містить xSet?
print("17. xSet ⊇ ySet: \(xSet.isSuperset(of: ySet)), ySet ⊇ xSet: \(ySet.isSuperset(of: xSet))")

// 18. xSet та zSet рівні?
print("18. xSet == zSet: \(xSet == zSet)")

// 19. xSet входить у zSet, але не рівна їй (strict subset)
print("19. xSet ⊂ zSet: \(xSet.isStrictSubset(of: zSet))")

// 20. xSet містить zSet, але не рівна їй (strict superset)
print("20. xSet ⊃ zSet: \(xSet.isStrictSuperset(of: zSet))")

// Додатково (x1Set з умови): чи не перетинаються xSet та x1Set
print("Додатково. xSet та x1Set не перетинаються: \(xSet.isDisjoint(with: x1Set))")
