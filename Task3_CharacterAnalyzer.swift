// Лабка 5 (Лекція 7), Завдання 3: Аналізатор символа
// Визначає: літера чи цифра, англійська чи українська абетка, великий чи малий регістр.

let englishLower = "abcdefghijklmnopqrstuvwxyz"
let englishUpper = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
let ukrainianLower = "абвгґдеєжзиіїйклмнопрстуфхцчшщьюя"
let ukrainianUpper = "АБВГҐДЕЄЖЗИІЇЙКЛМНОПРСТУФХЦЧШЩЬЮЯ"
let digitCharacters = "0123456789"

// Результат аналізу: (тип символа, абетка, регістр). Для цифр і "інших" абетка/регістр = nil.
func analyzeCharacter(_ character: Character) -> (kind: String, alphabet: String?, letterCase: String?) {
    var result: (kind: String, alphabet: String?, letterCase: String?)

    if digitCharacters.contains(character) {
        result = ("цифра", nil, nil)
    } else if englishLower.contains(character) {
        result = ("літера", "англійська", "малий регістр")
    } else if englishUpper.contains(character) {
        result = ("літера", "англійська", "великий регістр")
    } else if ukrainianLower.contains(character) {
        result = ("літера", "українська", "малий регістр")
    } else if ukrainianUpper.contains(character) {
        result = ("літера", "українська", "великий регістр")
    } else {
        result = ("інший символ (не літера англійської/української абетки і не цифра)", nil, nil)
    }

    // Зрозумілий вивід для користувача
    print("Символ \"\(character)\":")
    print("  - тип: \(result.kind)")
    if let alphabet = result.alphabet {
        print("  - абетка: \(alphabet)")
    }
    if let letterCase = result.letterCase {
        print("  - регістр: \(letterCase)")
    }
    return result
}

for character in ["a", "Z", "7", "ж", "Ї", "ґ", "#"] as [Character] {
    _ = analyzeCharacter(character)
}
