import Playgrounds
import Foundation

#Playground {
    var text = "Hello World. This is Swift programming language"
    print("1. \(text.count)")

    text = text.replacingOccurrences(of: "i", with: "u")
    print("2. \(text)")

    for position in [10, 7, 4] {
        let index = text.index(text.startIndex, offsetBy: position - 1)
        text.remove(at: index)
    }
    print("3. \(text)")

    text += " (modified)"
    print("4. \(text)")
    print("5. \(text.isEmpty)")

    text.append(".")
    print("6. \(text)")
    print("7. \(text.hasPrefix("Hello"))")
    print("8. \(text.hasSuffix("world."))")

    let insertionIndex = text.index(text.startIndex, offsetBy: 10)
    text.insert("-", at: insertionIndex)
    print("9. \(text)")

    text = text.replacingOccurrences(of: "Thus us", with: "It is")
    print("10. \(text)")

    let tenth = text.index(text.startIndex, offsetBy: 9)
    let fifteenth = text.index(text.startIndex, offsetBy: 14)
    print("11. «\(text[tenth])», «\(text[fifteenth])»")
    print("12. «\(text[tenth..<fifteenth])»")
}
