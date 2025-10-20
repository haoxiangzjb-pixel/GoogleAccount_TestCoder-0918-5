// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Пример использования структуры
pub fn main() void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    // Вывод в файл будет реализован через std.fs
    const std = @import("std");
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    // Генерация случайного имени файла
    var seed: u64 = @truncate(std.time.milliTimestamp());
    var prng = std.rand.DefaultPrng.init(seed);
    const rand = prng.random();
    
    var filename_buffer: [64]u8 = undefined;
    _ = std.fmt.bufPrint(&filename_buffer, "point_data_{}.txt", .{rand.int(u32)}) catch unreachable;
    
    // Запись информации о точке в файл
    const file = std.fs.cwd().createFile(filename_buffer[0..], .{}) catch unreachable;
    defer file.close();
    
    file.writeAll("Point coordinates:\n") catch unreachable;
    file.writeAll(std.fmt.allocPrint(allocator, "x: {d}\n", .{point.x}) catch unreachable) catch unreachable;
    file.writeAll(std.fmt.allocPrint(allocator, "y: {d}\n", .{point.y}) catch unreachable) catch unreachable;
}