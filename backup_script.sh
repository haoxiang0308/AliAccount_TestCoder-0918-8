#!/bin/bash

# Функция для создания резервной копии файла со случайным именем
create_backup() {
    local source_file="$1"
    
    # Проверяем, существует ли исходный файл
    if [[ ! -f "$source_file" ]]; then
        echo "Ошибка: файл $source_file не существует"
        return 1
    fi
    
    # Генерируем случайное имя для резервной копии
    local random_name=$(mktemp --suffix=.bak)
    local backup_name="/workspace/$(basename $random_name)"
    
    # Создаем копию файла
    cp "$source_file" "$backup_name"
    
    echo "Резервная копия файла создана: $backup_name"
    return 0
}

# Если скрипт вызван с аргументом, используем его как имя файла для резервного копирования
if [[ $# -eq 1 ]]; then
    create_backup "$1"
else
    echo "Использование: $0 <имя_файла_для_резервного_копирования>"
    echo "Или вызовите без аргументов и укажите имя файла внутри скрипта для тестирования"
fi