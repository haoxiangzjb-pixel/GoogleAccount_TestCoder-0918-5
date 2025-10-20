struct Point {
    var x: Double
    var y: Double
    
    // Initialize with default values
    init() {
        self.x = 0.0
        self.y = 0.0
    }
    
    // Initialize with custom values
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
}

// Example usage:
let origin = Point() // Creates point at (0.0, 0.0)
let customPoint = Point(x: 3.5, y: 7.2) // Creates point at (3.5, 7.2)

print("Origin: (\(origin.x), \(origin.y))")
print("Custom Point: (\(customPoint.x), \(customPoint.y))")