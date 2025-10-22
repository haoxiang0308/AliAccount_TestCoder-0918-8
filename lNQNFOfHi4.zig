// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
};

// Функция для создания новой точки
fn createPoint(x: f64, y: f64) Point {
    return Point{ .x = x, .y = y };
}

// Пример использования
const std = @import("std");

pub fn main() !void {
    // Создаем точку
    const point = createPoint(3.14, 2.71);
    
    // Выводим информацию о точке
    std.debug.print("Point: x={d}, y={d}\n", .{ point.x, point.y });
}