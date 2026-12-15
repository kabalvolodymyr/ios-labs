// xcode: set sdk=iOS

import Playgrounds

// Task1 — Факторіал

func factorial(_ number: Int) -> Int? {
    guard number >= 0 else { return nil }

    var result = 1

    if number > 1 {
        for multiplier in 2...number {
            guard result <= Int.max / multiplier else { return nil }
            result *= multiplier
        }
    }

    return result
}


// Task2 — Сортування масиву

enum SortAlgorithm {
    case bubble
    case selection
}

func sortNumbers(
    _ numbers: [Int],
    using algorithm: SortAlgorithm = .bubble
) -> [Int] {
    var result = numbers
    if result.count < 2 { return result }

    switch algorithm {
    case .bubble:
        for pass in 0..<(result.count - 1) {
            for index in 0..<(result.count - 1 - pass) {
                if result[index] > result[index + 1] {
                    let temp = result[index]
                    result[index] = result[index + 1]
                    result[index + 1] = temp
                }
            }
        }

    case .selection:
        for index in 0..<(result.count - 1) {
            var minIndex = index

            for next in (index + 1)..<result.count {
                if result[next] < result[minIndex] {
                    minIndex = next
                }
            }

            let temp = result[index]
            result[index] = result[minIndex]
            result[minIndex] = temp
        }
    }

    return result
}


// Task3 — Аналіз символа

@discardableResult
func analyzeCharacter(_ symbol: Character) -> String {
    let digits = "0123456789"
    let english = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
    let ukrainian = "АБВГҐДЕЄЖЗИІЇЙКЛМНОПРСТУФХЦЧШЩЬЮЯабвгґдеєжзиіїйклмнопрстуфхцчшщьюя"

    if digits.contains(symbol) {
        let result = "«\(symbol)» — цифра"
        print(result)
        return result
    }

    if !symbol.isLetter {
        let result = "«\(symbol)» — інший символ"
        print(result)
        return result
    }

    var alphabet = "інша абетка"
    if english.contains(symbol) {
        alphabet = "англійська абетка"
    } else if ukrainian.contains(symbol) {
        alphabet = "українська абетка"
    }

    var letterCase = "без регістру"
    if symbol.isUppercase {
        letterCase = "великий регістр"
    } else if symbol.isLowercase {
        letterCase = "малий регістр"
    }

    let result = "«\(symbol)» — літера, \(alphabet), \(letterCase)"
    print(result)
    return result
}


// Task4 — Аналіз рядка

func analyzeString(_ text: String) -> [(symbol: Character, count: Int)] {
    var counts: [Character: Int] = [:]
    var symbols: [Character] = []

    for symbol in text {
        if counts[symbol] == nil {
            symbols.append(symbol)
        }

        counts[symbol, default: 0] += 1
    }

    var table: [(symbol: Character, count: Int)] = []

    for symbol in symbols {
        table.append((symbol: symbol, count: counts[symbol, default: 0]))
    }

    return table
}


// Task5 — Калькулятор

typealias Calculation = (Int, Int) -> Int?

func calculate(_ a: Int, _ b: Int, operation: Calculation) -> Int? {
    return operation(a, b)
}

func add(_ a: Int, _ b: Int) -> Int? {
    let result = a.addingReportingOverflow(b)
    return result.overflow ? nil : result.partialValue
}

func subtract(_ a: Int, _ b: Int) -> Int? {
    let result = a.subtractingReportingOverflow(b)
    return result.overflow ? nil : result.partialValue
}

func multiply(_ a: Int, _ b: Int) -> Int? {
    let result = a.multipliedReportingOverflow(by: b)
    return result.overflow ? nil : result.partialValue
}

func remainder(_ a: Int, _ b: Int) -> Int? {
    if b == 0 { return nil }
    if b == -1 { return 0 }
    return a % b
}

func power(_ base: Int, _ exponent: Int) -> Int? {
    if exponent < 0 { return nil }
    if exponent == 0 { return 1 }
    if base == 0 || base == 1 { return base }
    if base == -1 { return exponent % 2 == 0 ? 1 : -1 }

    var result = 1

    for _ in 0..<exponent {
        guard let product = multiply(result, base) else { return nil }
        result = product
    }

    return result
}

func selectOperation(_ number: Int) -> (name: String, function: Calculation)? {
    switch number {
    case 1: return ("Додавання", add)
    case 2: return ("Віднімання", subtract)
    case 3: return ("Множення", multiply)
    case 4: return ("Остача від ділення", remainder)
    case 5: return ("Піднесення до степеня", power)
    default: return nil
    }
}


// Task6 — Точка і кола

typealias Point = (x: Double, y: Double)
typealias Circle = (center: Point, radius: Double)

func largestCircle(containing point: Point, in circles: [Circle]) -> Circle? {
    var largest: Circle?

    for circle in circles {
        if circle.radius < 0 { continue }

        let dx = point.x - circle.center.x
        let dy = point.y - circle.center.y

        if dx * dx + dy * dy <= circle.radius * circle.radius {
            if circle.radius > (largest?.radius ?? -1) {
                largest = circle
            }
        }
    }

    return largest
}


// Перевірка завдань

#Playground("Лабораторна №5") {
    print("Task1 — Факторіал")
    print("5! = \(factorial(5) ?? 0)")
    print("7! = \(factorial(7) ?? 0)")
    print("0! = \(factorial(0) ?? 0)")

    print("\nTask2 — Сортування масиву")

    let numbers = [5, 2, 9, 1, 5]
    print("Початковий масив:", numbers)
    print("Бульбашкою:", sortNumbers(numbers))
    print("Вибором:", sortNumbers(numbers, using: .selection))

    print("\nTask3 — Аналіз символа")

    for symbol in "Aї7!" {
        analyzeCharacter(symbol)
    }

    print("\nTask4 — Аналіз рядка")

    let text = "мама і тато"
    print("Рядок: «\(text)»")
    print("Символ\tКількість")

    for row in analyzeString(text) {
        let name = row.symbol == " " ? "Пробіл" : String(row.symbol)
        print("\(name)\t\(row.count)")
    }

    print("\nTask5 — Калькулятор")

    // Вхідні числа і номер пункту меню можна змінити перед запуском.
    let a = 7
    let b = 3
    let choice = 5

    print("Числа:", a, b)
    print("""
    1 — Додавання
    2 — Віднімання
    3 — Множення
    4 — Остача від ділення
    5 — Піднесення до степеня
    """)

    if let operation = selectOperation(choice) {
        if let result = calculate(a, b, operation: operation.function) {
            print("Обрана операція — \(operation.name): \(result)")
        } else {
            print("Обрана операція — \(operation.name): помилка обчислення")
        }
    } else {
        print("Обери номер операції від 1 до 5")
    }

    var results = "Послідовна перевірка всіх операцій:"
    for number in 1...5 {
        if let operation = selectOperation(number) {
            if let result = calculate(a, b, operation: operation.function) {
                results += "\n\(number). \(operation.name): \(result)"
            } else {
                results += "\n\(number). \(operation.name): помилка обчислення"
            }
        }
    }
    print(results)

    print("\nTask6 — Точка і кола")

    let point: Point = (1, 1)
    let circles: [Circle] = [
        (center: (0, 0), radius: 2),
        (center: (1, 1), radius: 4),
        (center: (20, 20), radius: 10)
    ]

    if let circle = largestCircle(containing: point, in: circles) {
        print("Центр найбільшого кола:", circle.center)
        print("Радіус:", circle.radius)
    } else {
        print("Точка лежить поза всіма колами")
    }
}
