const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    z: f64,

    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        std.debug.print("Point({d}, {d}, {d})\n", .{ self.x, self.y, self.z });
    }
};

pub fn main() !void {
    const allocator = std.heap.page_allocator;

    // Создаем случайное имя файла
    const random_name = try std.fmt.allocPrint(allocator, "point_{}.zig", .{
        try std.fmt.allocPrint(allocator, "{d}", .{std.time.timestamp()})
    });

    defer allocator.free(random_name);

    // Создаем точку
    const point = Point{ .x = 1.5, .y = 2.7, .z = -3.14 };

    // Создаем файл
    const file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();

    // Записываем информацию о точке в файл
    const writer = file.writer();
    try writer.print("// Автоматически сгенерированный файл\n");
    try writer.print("// Точка: ({d}, {d}, {d})\n", .{ point.x, point.y, point.z });
    try writer.writeAll("\n");
    try writer.writeAll("const std = @import(\"std\");\n\n");
    try writer.writeAll("const Point = struct {\n");
    try writer.writeAll("    x: f64,\n");
    try writer.writeAll("    y: f64,\n");
    try writer.writeAll("    z: f64,\n");
    try writer.writeAll("};\n\n");
    try writer.writeAll("pub fn main() !void {\n");
    try writer.writeAll("    const point = Point{ .x = ");
    try writer.print("{d}", .{point.x});
    try writer.writeAll(", .y = ");
    try writer.print("{d}", .{point.y});
    try writer.writeAll(", .z = ");
    try writer.print("{d}", .{point.z});
    try writer.writeAll(" };\n");
    try writer.writeAll("    std.debug.print(\"Point({d}, {d}, {d})\\n\", .{ point.x, point.y, point.z });\n");
    try writer.writeAll("}\n");

    std.debug.print("Файл \"{s}\" успешно создан!\n", .{random_name});
}
