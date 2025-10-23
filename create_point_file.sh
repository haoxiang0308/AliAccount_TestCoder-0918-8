#!/bin/bash

# Генерируем случайное имя файла
RANDOM_FILE="point_data_$RANDOM.txt"

# Записываем информацию о точке в файл
echo "Point coordinates: x=3.5, y=7.2" > "$RANDOM_FILE"

echo "Point structure saved to file: $RANDOM_FILE"