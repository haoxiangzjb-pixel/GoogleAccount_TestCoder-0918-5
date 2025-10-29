const std = @import("std");
const print = std.debug.print;

// Define a structure to store point information
const Point = struct {
    x: f64,
    y: f64,
    
    // Constructor function
    pub fn init(x_val: f64, y_val: f64) Point {
        return Point{ .x = x_val, .y = y_val };
    }
    
    // Function to display the point
    pub fn display(self: Point) void {
        print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Create a sample point
    var point = Point.init(10.5, 20.3);
    
    // Display the point
    point.display();
    
    // Save the point to a file with a random name
    const random_name = try generateRandomName();
    const file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    // Write the point data to the file
    try file.writeAll("Point coordinates:\n");
    try file.print("x: {d}\n", .{point.x});
    try file.print("y: {d}\n", .{point.y});
    
    print("Point data saved to file: {s}\n", .{random_name});
}

// Function to generate a random filename
fn generateRandomName() ![]u8 {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    const allocator = gpa.allocator();
    
    var buf: [16]u8 = undefined;
    const chars = "abcdefghijklmnopqrstuvwxyz0123456789";
    
    var i: usize = 0;
    while (i < buf.len) : (i += 1) {
        const random_index = std.crypto.random.uintAtMost(usize, chars.len - 1);
        buf[i] = chars[random_index];
    }
    
    const random_name = try std.fmt.allocPrint(allocator, "point_{s}.txt", .{buf[0..]});
    return random_name;
}