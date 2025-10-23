const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;
const Random = std.Random;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    name: []const u8 = "Point",
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point {s}: ({d:.2}, {d:.2})\n", .{ self.name, self.x, self.y });
    }
};

pub fn main() !void {
    // Создаём генератор случайных чисел
    var prng = Random.DefaultPrng.init(@as(u64, @intFromPtr("seed")));
    const random = prng.random();
    
    // Создаём точку со случайными координатами
    const point = Point{
        .x = @as(f64, @floatFromInt(random.intRangeAtMost(i32, -100, 100))) + random.float() * 2.0 - 1.0,
        .y = @as(f64, @floatFromInt(random.intRangeAtMost(i32, -100, 100))) + random.float() * 2.0 - 1.0,
        .name = "MyPoint",
    };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var filename = ArrayList(u8).init(allocator);
    defer filename.deinit();
    
    try filename.appendSlice("point_data_");
    
    for (0..8) |_| {
        const c = random.intRangeAtMost(u8, '0', '9');
        try filename.append(c);
    }
    
    try filename.appendSlice(".txt");
    
    print("Сохраняем точку в файл: {s}\n", .{filename.items});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(filename.items, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll("Point Data:\n");
    try file.writeAll("Name: ");
    try file.writeAll(point.name);
    try file.writeAll("\n");
    
    var buffer: [50]u8 = undefined;
    const x_str = try std.fmt.bufPrint(&buffer, "X: {d:.6}\n", .{point.x});
    try file.writeAll(x_str);
    
    const y_str = try std.fmt.bufPrint(&buffer, "Y: {d:.6}\n", .{point.y});
    try file.writeAll(y_str);
    
    print("Точка успешно сохранена в файл {s}\n", .{filename.items});
}