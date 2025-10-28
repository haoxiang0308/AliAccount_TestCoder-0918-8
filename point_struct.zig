const std = @import("std");
const print = std.debug.print;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаём экземпляр структуры точки
    const my_point = Point{
        .x = 10.5,
        .y = 20.3,
    };
    
    my_point.display();
    
    // Сохраняем информацию о точке в файл со случайным именем
    const random_name = "point_data_" ++ getRandomString() ++ ".txt";
    var file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "Point coordinates: x = {}, y = {}\n", .{ my_point.x, my_point.y }));
    
    print("Data saved to file: {s}\n", .{random_name});
}

// Функция для генерации случайной строки
fn getRandomString() []const u8 {
    const random_chars = "abcdefghijklmnopqrstuvwxyz0123456789";
    var result: [8]u8 = undefined;
    const random = std.crypto.random;
    
    for (&result) |*byte| {
        byte.* = random_chars[random.intRangeAtMost(usize, 0, random_chars.len - 1)];
    }
    
    return std.fmt.allocPrint(std.heap.page_allocator, "{any}", .{result}) catch "random";
}