import random
import string
from dataclasses import dataclass
import os

# Определение структуры пользователя с помощью dataclass
@dataclass
class User:
    name: str
    age: int

def save_user_to_random_file(user):
    """Сохраняет пользователя в файл со случайным именем"""
    # Генерация случайного имени файла
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=12))
    random_filename = f"user_data_{random_string}.txt"
    
    # Сохранение данных в файл
    with open(random_filename, 'w') as file:
        file.write(f"Name: {user.name}\n")
        file.write(f"Age: {user.age}\n")
    
    return random_filename

def main():
    # Создание экземпляра структуры
    user = User(name="Alice", age=30)
    
    # Сохранение в файл со случайным именем
    filename = save_user_to_random_file(user)
    
    print(f"User data saved to file: {filename}")
    print(f"User: Name: {user.name}, Age: {user.age}")

if __name__ == "__main__":
    main()