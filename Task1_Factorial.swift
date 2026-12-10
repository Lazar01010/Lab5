// Лабка 5 (Лекція 7), Завдання 1: Факторіал числа
// Без вбудованих математичних функцій Swift.

// Повертає nil для від'ємних чисел і для n > 20 (21! не вміщається в Int64).
func factorial(_ n: Int) -> Int? {
    guard n >= 0 else { return nil }
    guard n <= 20 else { return nil }

    var result = 1
    var i = 2
    while i <= n {
        result *= i
        i += 1
    }
    return result
}

for n in [0, 1, 5, 10, 20, 21, -3] {
    if let value = factorial(n) {
        print("\(n)! = \(value)")
    } else {
        print("\(n)! — неможливо обчислити (n має бути від 0 до 20)")
    }
}
