// Лабка 5 (Лекція 7), Завдання 2: Сортування масиву
// Алгоритм обирається при виклику; за замовчуванням — бульбашка.
// Без вбудованих sort / swap.

enum SortAlgorithm {
    case bubble
    case selection
}

func sortArray(_ array: [Int], using algorithm: SortAlgorithm = .bubble) -> [Int] {
    var result = array
    let count = result.count
    if count < 2 { return result }

    switch algorithm {
    case .bubble:
        for i in 0..<(count - 1) {
            var swapped = false
            for j in 0..<(count - 1 - i) {
                if result[j] > result[j + 1] {
                    let temp = result[j]            // обмін вручну
                    result[j] = result[j + 1]
                    result[j + 1] = temp
                    swapped = true
                }
            }
            if !swapped { break }                   // масив уже відсортований
        }

    case .selection:
        for i in 0..<(count - 1) {
            var minIndex = i
            for j in (i + 1)..<count {
                if result[j] < result[minIndex] {
                    minIndex = j
                }
            }
            if minIndex != i {
                let temp = result[i]
                result[i] = result[minIndex]
                result[minIndex] = temp
            }
        }
    }
    return result
}

let numbers = [64, 25, 12, 22, 11, -5, 90, 0]
print("Вихідний масив:        \(numbers)")
print("Бульбашка (default):   \(sortArray(numbers))")
print("Бульбашка:             \(sortArray(numbers, using: .bubble))")
print("Вибором:               \(sortArray(numbers, using: .selection))")
