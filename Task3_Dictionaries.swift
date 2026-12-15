import Playgrounds

#Playground {
    let nDict = [
        "1": "One",
        "2": "Two",
        "3": "Three",
        "4": "Four",
        "5": "Five"
    ]

    if let value = nDict["3"] {
        print("2:", value)
    }

    if let index = nDict.index(forKey: "4") {
        print("3:", nDict[index].value)
    }

    var mNDict = nDict

    mNDict["6"] = "Seven"
    mNDict["7"] = "Six"

    mNDict.updateValue("Six", forKey: "6")
    mNDict.updateValue("Seven", forKey: "7")
    mNDict.updateValue("Eight", forKey: "8")

    mNDict.removeValue(forKey: "5")

    if let index = mNDict.index(forKey: "4") {
        mNDict.remove(at: index)
    }

    if let first = mNDict.index(forKey: "1"),
       let second = mNDict.index(forKey: "7") {
        let offset1 = mNDict.distance(
            from: mNDict.startIndex,
            to: first
        )
        let offset7 = mNDict.distance(
            from: mNDict.startIndex,
            to: second
        )

        print("9:", abs(offset7 - offset1))
    }

    let mNDictKeys = Array(mNDict.keys)
    let mNDictValues = Array(mNDict.values)

    print("10:", mNDictKeys)
    print("11:", mNDictValues)
    print("12:", mNDict.count, mNDictKeys.count, mNDictValues.count)
    print("13:", String(describing: mNDict))
}
