// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    
    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        const std = @import("std");
        std.debug.print("Point({d:.2}, {d:.2})\n", .{self.x, self.y});
    }
};

// Функция для создания новой точки
pub fn createPoint(x: f64, y: f64) Point {
    return Point{ .x = x, .y = y };
}

// Пример использования
pub fn main() void {
    const myPoint = createPoint(5.5, 7.7);
    myPoint.print();
}
