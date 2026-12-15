import Playgrounds

#Playground {
    let positive: UInt8 = 12
    let negative: Int8 = -100
    let hexadecimal: UInt8 = 0x80
    let min16: Int16 = Int16.min
    let max64: Int64 = Int64.max
    let fractional: Float = 10_235.34
    let letter: Character = "а"
    let greeting: String = "Hello World"
    let truth: Bool = true
    let pair: (number: Int, word: String) = (12, "twelve")

    print("1. \(positive)")
    print("2. \(negative)")
    print("3. \(hexadecimal)")
    print("4. \(min16)")
    print("5. \(max64)")
    print("6. \(fractional)")
    print("7. \(letter)")
    print("8. \(greeting)")
    print("9. \(truth)")
    print("10. (\(pair.number), \(pair.word))")
}
