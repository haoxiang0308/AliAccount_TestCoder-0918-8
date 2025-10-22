// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
};

// Функция для создания новой точки
fn createPoint(x: f64, y: f64) Point {
    return Point{ .x = x, .y = y };
}

const std = @import("std");

// Основная функция
pub fn main() !void {
    // Создаем точку
    const point = createPoint(3.14, 2.71);
    
    // Выводим информацию о точке
    std.debug.print("Point: x={d}, y={d}\n", .{ point.x, point.y });
    
    // Сохраняем точку в файл
    const file = try std.fs.cwd().createFile("point_data.txt", .{});
    defer file.close();
    
    try file.writeAll("Point coordinates:\n");
    try file.print("x: {d}\n", .{point.x});
    try file.print("y: {d}\n", .{point.y});
}