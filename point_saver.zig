const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();
    
    // Создаем экземпляр точки
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(blk: {
        var seed: u64 = undefined;
        try std.posix.clock_gettime(.realtime, &seed);
        break :blk seed;
    });
    const rand = prng.random();
    
    var file_name: [16]u8 = undefined;
    const alphabet = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (&file_name) |*c| {
        c.* = alphabet[rand.intRangeAtMost(usize, 0, alphabet.len - 1)];
    }
    
    // Добавляем расширение .dat
    var full_name: [20]u8 = undefined;
    @memcpy(full_name[0..16], &file_name);
    @memcpy(full_name[16..20], ".dat");
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(&full_name, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writer().writeStruct(point);
    
    try stdout.print("Точка сохранена в файл: {s}\n", .{&full_name});
}