import json
import random
import string

# Определение "структуры" пользователя (аналог Rust-структуры)
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создание экземпляра "структуры"
user = User("John Doe", 30)

# Генерация случайного имени файла
random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.json'

# Сохранение в файл
with open(random_filename, 'w') as f:
    json.dump({"name": user.name, "age": user.age}, f)

print(f"Структура пользователя сохранена в файл: {random_filename}")