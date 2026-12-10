// Лабка 3 (Лекція 5), Завдання 2: Reference cycles у closures

// ================= Частина 1 =================
// 1-2. Operand з властивістю number і властивістю operand: Operand?
class Operand {
    var number: Int
    var operand: Operand?
    var sumClosure: (() -> Int)?

    init(number: Int) {
        self.number = number
        print("Operand \(number): init")
    }

    deinit {
        print("Operand \(number): deinit")
    }

    // 3-4. Closure обчислює суму чисел двох Operand-ів і захоплює self СИЛЬНО -> retain cycle
    //      (self -> sumClosure -> self)
    func makeLeakySumClosure() {
        sumClosure = {
            return self.number + (self.operand?.number ?? 0)
        }
    }

    // 5. Виправлення: [weak self] у capture list (альтернатива: [unowned self])
    func makeSafeSumClosure() {
        sumClosure = { [weak self] in
            guard let strongSelf = self else { return 0 }
            return strongSelf.number + (strongSelf.operand?.number ?? 0)
        }
    }
}

print("--- Частина 1: retain cycle у closure ---")
do {
    let first = Operand(number: 10)
    let second = Operand(number: 20)
    first.operand = second
    first.makeLeakySumClosure()
    print("Сума: \(first.sumClosure!())")
}   // deinit НЕ викликається: first <-> sumClosure

print("--- Частина 1: виправлено ([weak self]) ---")
do {
    let first = Operand(number: 1)
    let second = Operand(number: 2)
    first.operand = second
    first.makeSafeSumClosure()
    print("Сума: \(first.sumClosure!())")
}   // deinit викликається для обох

// ================= Частина 2 =================
// Closure-властивість aBlock, яка виконується в init
class BlockOperand {
    let aConstant = 42
    var aBlock: (() -> ())?

    init(useWeakCapture: Bool) {
        print("BlockOperand (weak: \(useWeakCapture)): init")
        if useWeakCapture {
            // 4. Рішення: weak / unowned у capture list
            aBlock = { [weak self] in
                print(self?.aConstant ?? -1)
            }
        } else {
            // Проблемна версія: closure захоплює self сильно
            aBlock = {
                print(self.aConstant)
            }
        }
        aBlock?()
    }

    deinit {
        print("BlockOperand: deinit")
    }
}

print("--- Частина 2: проблемна версія (deinit не викликається) ---")
var leaky: BlockOperand? = BlockOperand(useWeakCapture: false)
leaky = nil        // 2-3. занулили, але deinit НЕ спрацював

print("--- Частина 2: з [weak self] (deinit викликається) ---")
var safe: BlockOperand? = BlockOperand(useWeakCapture: true)
safe = nil         // deinit спрацював
