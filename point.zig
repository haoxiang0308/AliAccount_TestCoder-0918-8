const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        std.debug.print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    point.print();
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr("random_seed")));
    const random_name = try std.fmt.allocPrint(std.heap.page_allocator, "point_data_{}.txt", .{prng.random().int(u32)});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writer().print("Point coordinates: x={d}, y={d}\n", .{ point.x, point.y });
    
    std.debug.print("Data saved to file: {s}\n", .{random_name});
}