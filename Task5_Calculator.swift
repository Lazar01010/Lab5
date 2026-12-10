// Лабка 5 (Лекція 7), Завдання 5: Функція-калькулятор
// Основна функція calculate приймає два операнди та функцію-операцію.
// Меню (chooseOperation) лише повертає обрану функцію й НЕ викликає calculate.
// Без вбудованих математичних функцій (pow тощо).



// ---- Функції-операції ----
func add(_ a: Int, _ b: Int) -> Int? { return a + b }
func subtract(_ a: Int, _ b: Int) -> Int? { return a - b }
func multiply(_ a: Int, _ b: Int) -> Int? { return a * b }

func modulo(_ a: Int, _ b: Int) -> Int? {
    if b == 0 { return nil }                 // ділення на нуль
    return a % b
}

func power(_ base: Int, _ exponent: Int) -> Int? {
    if exponent < 0 { return nil }           // лише невід'ємні цілі степені
    var result = 1
    var i = 0
    while i < exponent {
        result *= base
        i += 1
    }
    return result
}

// ---- Основна функція-калькулятор ----
func calculate(_ a: Int, _ b: Int, operation: (Int, Int) -> Int?) -> Int? {
    return operation(a, b)
}

// ---- Меню вибору операції (до calculate НЕ звертається) ----
func chooseOperation() -> (symbol: String, function: (Int, Int) -> Int?) {
    while true {
        print("Оберіть операцію:")
        print("  1 — додавання (+)")
        print("  2 — віднімання (-)")
        print("  3 — множення (*)")
        print("  4 — остача від ділення (%)")
        print("  5 — піднесення до степеня (^)")
        print("Ваш вибір: ", terminator: "")

        switch readLine() {
        case "1": return ("+", add)
        case "2": return ("-", subtract)
        case "3": return ("*", multiply)
        case "4": return ("%", modulo)
        case "5": return ("^", power)
        default:  print("Невірний вибір, спробуйте ще раз.\n")
        }
    }
}

func readInteger(prompt: String) -> Int {
    while true {
        print(prompt, terminator: "")
        if let line = readLine(), let value = Int(line) {
            return value
        }
        print("Введіть ціле число.")
    }
}

// ---- Використання: користувач лише вводить дані ----
let selected = chooseOperation()
let firstOperand = readInteger(prompt: "Перший операнд: ")
let secondOperand = readInteger(prompt: "Другий операнд: ")

if let result = calculate(firstOperand, secondOperand, operation: selected.function) {
    print("\(firstOperand) \(selected.symbol) \(secondOperand) = \(result)")
} else {
    print("Операцію виконати неможливо (ділення на нуль або від'ємний степінь).")
}
