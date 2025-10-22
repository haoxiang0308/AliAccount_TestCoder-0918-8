// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создание экземпляра структуры точки
    const point = Point{
        .x = 5.5,
        .y = 7.8,
    };
    
    // Вывод информации о точке
    std.debug.print("Point coordinates: x = {}, y = {}\n", .{ point.x, point.y });
}

const std = @import("std");