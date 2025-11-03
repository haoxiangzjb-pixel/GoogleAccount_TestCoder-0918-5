struct Point {
    var x: Double
    var y: Double
    
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
    
    // Optional: A computed property to get the distance from origin
    var distanceFromOrigin: Double {
        return sqrt(x * x + y * y)
    }
}

// Example usage:
let point = Point(x: 3.0, y: 4.0)
print("Point: (\(point.x), \(point.y))")
print("Distance from origin: \(point.distanceFromOrigin)")