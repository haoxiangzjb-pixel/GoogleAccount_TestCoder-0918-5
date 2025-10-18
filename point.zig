const std = @import("std");
const print = std.debug.print;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерируем случайное имя файла
    var buf: [20]u8 = undefined;
    _ = try std.fmt.bufPrint(&buf, "point_data_{}.dat", .{std.time.milliTimestamp()});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(buf[0..], .{});
    defer file.close();
    
    // Сохраняем точку в файл
    try file.writeStruct(point);
    
    print("Структура точки сохранена в файл: {s}\n", .{buf[0..]});
    print("Координаты точки: x = {}, y = {}\n", .{ point.x, point.y });
}