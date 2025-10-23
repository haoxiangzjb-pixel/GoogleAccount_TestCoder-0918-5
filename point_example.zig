// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
};

pub fn main() void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Выводим информацию о точке
    std.debug.print("Point coordinates: x = {}, y = {}\n", .{ point.x, point.y });
}

const std = @import("std");