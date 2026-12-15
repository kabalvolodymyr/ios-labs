import Playgrounds

#Playground {
    var fibArray = [0, 1]

    while fibArray.count < 10 {
        let n = fibArray.count
        fibArray.append(fibArray[n - 2] + fibArray[n - 1])
    }

    let revArray = Array(fibArray.reversed())

    let snglArray = (2...100).filter { number in
        let limit = Int(Double(number).squareRoot())
        return limit < 2 || !(2...limit).contains(where: {
            number % $0 == 0
        })
    }

    print("1:", fibArray)
    print("2:", revArray)
    print("3:", snglArray)
    print("4:", snglArray.count)
    print("5:", snglArray[9])
    print("6:", Array(snglArray[14...19]))

    let rptArray = Array(repeating: snglArray[9], count: 10)
    print("7:", rptArray)

    var oddArray = Array<Int>(arrayLiteral: 1, 3, 5, 7, 9)

    oddArray.append(11)
    oddArray.append(contentsOf: [15, 17, 19])
    oddArray.insert(13, at: 6)
    oddArray.removeSubrange(4..<7)

    print("13:", oddArray.removeLast())

    oddArray.replaceSubrange(1..<oddArray.count, with: [2, 3, 4])

    if let index = oddArray.firstIndex(of: 3) {
        oddArray.remove(at: index)
    }

    print("16:", oddArray.contains(3))
    print("17:", String(describing: oddArray))
}
