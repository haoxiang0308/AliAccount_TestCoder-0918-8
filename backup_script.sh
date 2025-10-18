#!/bin/bash

# Функция для создания резервной копии файла с случайным именем
create_backup() {
    local source_file="$1"
    
    # Проверяем, существует ли файл
    if [[ ! -f "$source_file" ]]; then
        echo "Ошибка: файл $source_file не существует."
        exit 1
    fi
    
    # Генерируем случайное имя файла
    random_name=$(date +%s%N)
    backup_name="/workspace/${random_name}.$(basename "$source_file")"
    
    # Создаем копию файла
    cp "$source_file" "$backup_name"
    
    echo "Резервная копия файла создана: $backup_name"
}

# Проверяем, передан ли аргумент
if [[ $# -ne 1 ]]; then
    echo "Использование: $0 <путь_к_файлу_для_резервного_копирования>"
    exit 1
fi

create_backup "$1"