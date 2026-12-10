// Лабка 5 (Лекція 7), Завдання 6: Найбільше коло, у яке входить точка
// Без класів і структур — кола та точка задані кортежами.

func largestCircle(containing point: (x: Double, y: Double),
                   in circles: [(x: Double, y: Double, radius: Double)])
                   -> (x: Double, y: Double, radius: Double)? {

    var best: (x: Double, y: Double, radius: Double)? = nil

    for circle in circles {
        let dx = point.x - circle.x
        let dy = point.y - circle.y
        let isInside = dx * dx + dy * dy <= circle.radius * circle.radius   // d^2 <= r^2

        if isInside {
            if let currentBest = best {
                if circle.radius > currentBest.radius {
                    best = circle
                }
            } else {
                best = circle
            }
        }
    }
    return best
}

let circles: [(x: Double, y: Double, radius: Double)] = [
    (0, 0, 5),
    (3, 4, 2),
    (10, 10, 1),
    (1, 1, 8),
    (-4, -4, 3)
]

let points: [(x: Double, y: Double)] = [(1, 1), (3, 4), (10, 10.5), (50, 50)]

for point in points {
    if let circle = largestCircle(containing: point, in: circles) {
        print("Точка (\(point.x), \(point.y)): найбільше коло — центр (\(circle.x), \(circle.y)), радіус \(circle.radius)")
    } else {
        print("Точка (\(point.x), \(point.y)): не входить в жодне коло")
    }
}
