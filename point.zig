// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    z: f32 = 0.0,  // z-координата по умолчанию равна 0

    // Метод для вычисления расстояния от начала координат
    pub fn distanceFromOrigin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y + self.z * self.z);
    }

    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        std.debug.print("Point({d}, {d}, {d})\n", .{ self.x, self.y, self.z });
    }
};

const std = @import("std");
const print = std.debug.print;

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    // Создание экземпляра точки
    var point = Point{ .x = 3.0, .y = 4.0, .z = 5.0 };
    
    // Вывод информации о точке
    point.print();
    
    // Вывод расстояния от начала координат
    std.debug.print("Distance from origin: {d}\n", .{point.distanceFromOrigin()});
    
    // Сохранение в файл со случайным именем
    const random_name = try generateRandomFileName(allocator);
    const file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    // Подготовка данных для записи в файл
    const data = try std.fmt.allocPrint(allocator, 
        "Point: x={d}, y={d}, z={d}\nDistance from origin: {d}\n", 
        .{ point.x, point.y, point.z, point.distanceFromOrigin() });
    defer allocator.free(data);
    
    try file.writeAll(data);
    
    std.debug.print("Point data saved to file: {s}\n", .{random_name});
}

// Функция для генерации случайного имени файла
fn generateRandomFileName(allocator: std.mem.Allocator) ![]u8 {
    // Генерируем простое случайное имя на основе текущего времени
    var seed: u64 = @intCast(std.time.milliTimestamp());
    var prng = std.Random.DefaultPrng.init(seed);
    const random = prng.random();
    
    var buf: [16]u8 = undefined;
    
    for (0..buf.len) |i| {
        const c = random.int(u8) % 62;
        if (c < 10) {
            buf[i] = '0' + c;
        } else if (c < 36) {
            buf[i] = 'A' + (c - 10);
        } else {
            buf[i] = 'a' + (c - 36);
        }
    }
    
    return std.fmt.allocPrint(allocator, "point_{}.txt", .{std.fmt.fmtSliceHexLower(&buf)});
}