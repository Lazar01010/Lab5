// Лабка 5 (Лекція 7), Завдання 4: Аналізатор рядка
// Підраховує кількість входжень кожного символа та друкує таблицю
// (символи йдуть у порядку першої появи в рядку).

func analyzeString(_ text: String) -> [(character: Character, count: Int)] {
    var order: [Character] = []
    var counts: [Character: Int] = [:]

    for character in text {
        if let current = counts[character] {
            counts[character] = current + 1
        } else {
            counts[character] = 1
            order.append(character)
        }
    }

    var table: [(character: Character, count: Int)] = []
    for character in order {
        table.append((character, counts[character] ?? 0))
    }

    // Друк таблиці
    print("Символ | Кількість")
    print("-------+----------")
    for row in table {
        let shown = (row.character == " ") ? "␣" : String(row.character)
        print("  \(shown)    | \(row.count)")
    }
    return table
}

_ = analyzeString("Hello, Swift world! Привіт, світе!")
