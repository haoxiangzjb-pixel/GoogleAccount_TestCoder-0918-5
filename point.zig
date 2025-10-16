const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Создаем файл со случайным именем
    var random_name: [16]u8 = undefined;
    std.crypto.random.bytes(&random_name);
    var file_name: [32]u8 = undefined;
    var fba = std.heap.FixedBufferAllocator.init(&file_name);
    const allocator = fba.allocator();
    
    _ = try std.fmt.bufPrint(&file_name, "point_{}.dat", .{std.fmt.fmtSliceHexLower(&random_name)});
    
    var file = try std.fs.cwd().createFile(file_name[0..], .{});
    defer file.close();
    
    // Записываем структуру в файл
    try file.writeAll(std.mem.asBytes(&point));
}