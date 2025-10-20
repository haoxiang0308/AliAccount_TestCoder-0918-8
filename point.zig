const std = @import("std");
const print = std.debug.print;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    
    // Конструктор для создания новой точки
    fn init(x_val: f64, y_val: f64) Point {
        return Point{ .x = x_val, .y = y_val };
    }
    
    // Метод для вывода информации о точке
    fn display(self: Point) void {
        print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаём экземпляр структуры Point
    var point = Point.init(3.5, 7.2);
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var rand = prng.random();
    
    var filename_buffer: [32]u8 = undefined;
    const filename = try std.fmt.bufPrint(&filename_buffer, "point_data_{}.dat", .{rand.int(u32)});
    
    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll(std.mem.asBytes(&point));
    
    print("Point data saved to file: {s}\n", .{filename});
}