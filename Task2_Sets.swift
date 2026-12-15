import Playgrounds

#Playground {
    // пункти 1–9
    let chSet: Set<Character> = ["a", "b", "c", "d"]
    var mChSet = chSet

    print("3:", mChSet.count)

    mChSet.insert("e")

    let srtChSet = mChSet.sorted()
    print("5:", srtChSet)

    if let removed = mChSet.remove("f") {
        print("6:", removed)
    } else {
        print("6: nil")
    }

    if let index = mChSet.firstIndex(of: "d") {
        mChSet.remove(at: index)
    }

    print("7:", String(describing: mChSet))

    if let index = mChSet.firstIndex(of: "a") {
        let distance = mChSet.distance(
            from: mChSet.startIndex,
            to: index
        )
        print("8:", distance)
    }

    let insertion = mChSet.insert("a")
    print("9:", insertion.inserted)

    // 10–20
    let aSet: Set<String> = ["One", "Two", "Three", "1", "2"]
    let bSet: Set<String> = ["1", "2", "3", "One", "Two"]

    let common = aSet.intersection(bSet)
    let onlyA = aSet.subtracting(bSet)
    let onlyB = bSet.subtracting(aSet)
    let different = aSet.symmetricDifference(bSet)
    let combined = aSet.union(bSet)

    print("11:", common.sorted())
    print("12:", onlyA.sorted(), onlyB.sorted())
    print("13:", different.sorted())
    print("14:", combined.sorted())

    let xSet = Set(2...4)
    let ySet = Set(1...6)
    let zSet: Set<Int> = [3, 4, 2]
    let x1Set: Set<Int> = [5, 6, 7]

    print("16:", xSet.isSubset(of: ySet), ySet.isSubset(of: xSet))
    print("17:", xSet.isSuperset(of: ySet), ySet.isSuperset(of: xSet))
    print("18:", xSet == zSet)
    print("19:", xSet.isStrictSubset(of: zSet))
    print("20:", xSet.isStrictSuperset(of: zSet))
}
