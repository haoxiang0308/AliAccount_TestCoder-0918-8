import Foundation

/// A structure representing a point with x and y coordinates
struct Point {
    var x: Double
    var y: Double
    
    /// Initializes a point with given x and y coordinates
    init(x: Double = 0.0, y: Double = 0.0) {
        self.x = x
        self.y = y
    }
    
    /// Calculates the distance from the origin (0, 0)
    func distanceFromOrigin() -> Double {
        return sqrt(x * x + y * y)
    }
    
    /// Calculates the distance to another point
    func distance(to otherPoint: Point) -> Double {
        let dx = self.x - otherPoint.x
        let dy = self.y - otherPoint.y
        return sqrt(dx * dx + dy * dy)
    }
    
    /// Returns a new point translated by the given offsets
    func translated(byX deltaX: Double, byY deltaY: Double) -> Point {
        return Point(x: self.x + deltaX, y: self.y + deltaY)
    }
}

// Example usage:
let origin = Point() // Creates a point at (0, 0)
let pointA = Point(x: 3.0, y: 4.0)
let pointB = Point(x: 7.0, y: 1.0)

print("Point A: (\(pointA.x), \(pointA.y))")
print("Point B: (\(pointB.x), \(pointB.y))")
print("Distance from A to origin: \(pointA.distanceFromOrigin())")
print("Distance from A to B: \(pointA.distance(to: pointB))")

let translatedPoint = pointA.translated(byX: 2.0, byY: 3.0)
print("Point A translated by (2, 3): (\(translatedPoint.x), \(translatedPoint.y))")