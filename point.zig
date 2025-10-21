const std = @import("std");
const mem = std.mem;
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерируем случайное имя файла
    var seed: u64 = @bitCast(std.time.milliTimestamp());
    var prng = std.rand.DefaultPrng.init(seed);
    var random = prng.random();
    
    var filename: [16]u8 = undefined;
    const charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    for (&filename) |*byte| {
        byte.* = charset[random.uintAtMost(usize, charset.len - 1)];
    }
    filename[filename.len - 4] = '.';
    filename[filename.len - 3] = 'd';
    filename[filename.len - 2] = 'a';
    filename[filename.len - 1] = 't';
    
    const file = try std.fs.cwd().createFile(&filename, .{});
    defer file.close();
    
    // Записываем точку в файл в бинарном формате
    try file.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Point {{x={}, y={}}} saved to file: {s}\n", .{ point.x, point.y, &filename });
}