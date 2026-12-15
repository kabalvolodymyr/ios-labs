import Playgrounds

#Playground {
    var integerNumber: Int?
    var decimalNumber: Double?

    integerNumber = 12

    if var value = integerNumber {
        let increment = value
        value += increment
        value = -value
        integerNumber = value
        decimalNumber = Double(value)
    }

    let pairOfValues: (integer: Int?, decimal: Double?) =
        (integerNumber, decimalNumber)

    if let integer = pairOfValues.integer {
        print("integer: \(integer)")
    }

    if let decimal = pairOfValues.decimal {
        print("decimal: \(decimal)")
    }

    if let decimal = decimalNumber {
        print("decimalNumber: \(decimal)")
    }
}
