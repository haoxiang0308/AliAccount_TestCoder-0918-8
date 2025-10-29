import json
import random
import string
from datetime import datetime

# Определение структуры пользователя (имитация Rust структуры)
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создание экземпляра структуры
user = User("Иван", 30)

print(f"Создан пользователь: Имя - {user.name}, Возраст - {user.age}")

# Генерация случайного имени файла
random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
filename = f"user_data_{random_suffix}_{int(datetime.now().timestamp())}.json"

# Сохранение данных в файл
user_data = {
    "name": user.name,
    "age": user.age
}

with open(filename, 'w', encoding='utf-8') as file:
    json.dump(user_data, file, ensure_ascii=False, indent=2)

print(f"Данные пользователя сохранены в файл: {filename}")