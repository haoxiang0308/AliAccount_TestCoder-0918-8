const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерируем случайное имя файла
    var seed: u64 = undefined;
    _ = std.posix.getrandom(std.mem.asBytes(&seed));
    var prng = std.rand.Xoshiro256.init(seed);
    
    const random_num = prng.random().int(u32);
    const random_filename = try std.fmt.allocPrint(std.heap.page_allocator, "point_data_{}.txt", .{random_num});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(random_filename, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writer().print("Point coordinates: x={d}, y={d}\n", .{ point.x, point.y });
    
    std.debug.print("Point structure saved to file: {s}\n", .{random_filename});
}
