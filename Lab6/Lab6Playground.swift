import Playgrounds

#Playground("Лабораторна №6") {
    print("Task1 — Точка")

    let origin = Point()
    var point = Point(x: 5, y: 12)
    print("Початок координат:", origin.description())
    print("Декартові координати:", point.description())
    print("Полярні координати:", point.description(in: .polar))
    print("Відстань до початку:", Point.distance(between: origin, and: point))

    let fromPolar = Point(radius: 4, angle: 90)
    print("Точка з полярних координат:", fromPolar.description())

    point.move(toX: -3, y: 4)
    print("Після переміщення за x і y:", point.description(in: .polar))
    point.move(toRadius: 6, angle: 180)
    print("Після переміщення за радіусом і кутом:", point.description())

    let cartesian = CartesianCoordinates(x: 2, y: -3)
    let polar = PolarCoordinates(radius: 7, degrees: 90)
    print("Ініціалізатор CartesianCoordinates:", Point(cartesian: cartesian).description())
    print("Ініціалізатор PolarCoordinates:", Point(polar: polar).description())
    print("make(x:y:):", Point.make(x: 1, y: 4).description())
    print("make(radius:angle:):", Point.make(radius: 2, angle: 180).description())
    print("make(cartesian:):", Point.make(cartesian: cartesian).description())
    print("make(polar:):", Point.make(polar: polar).description())

    print("\nTask2 — Фігура")

    let a = Point()
    let b = Point(x: 6, y: 0)
    let c = Point(x: 6, y: 8)
    let d = Point(x: 0, y: 8)
    let rectangle = Figure(points: [a, b, c, d])
    let triangle = Figure(a, b, c)

    print("Тип фігури з масиву:", rectangle.type.rawValue)
    print("Площа прямокутника:", rectangle.area)
    print("Периметр прямокутника:", rectangle.perimeter)

    print("Тип фігури з ряду точок:", triangle.type.rawValue)
    print("Площа трикутника:", Figure.area(of: triangle))
    print("Периметр трикутника:", Figure.perimeter(of: triangle))
    print("Точка за індексом 1:", rectangle[1]?.description() ?? "відсутня")
    print("Точка за індексом 9:", rectangle[9]?.description() ?? "відсутня")
    print("Тип фігури без точок:", Figure(points: []).type.rawValue)
}
