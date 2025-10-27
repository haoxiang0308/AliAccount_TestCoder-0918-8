import random
import string
from dataclasses import dataclass

# Определение структуры пользователя с помощью dataclass
@dataclass
class User:
    name: str
    age: int

def main():
    # Создание экземпляра структуры
    user = User(name="Alice", age=30)
    
    # Генерация случайного имени файла
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    random_filename = f"user_data_{random_string}.txt"
    
    # Сохранение данных в файл
    with open(random_filename, 'w') as file:
        file.write(f"Name: {user.name}\n")
        file.write(f"Age: {user.age}\n")
    
    print(f"User data saved to file: {random_filename}")
    print(f"User: Name: {user.name}, Age: {user.age}")

if __name__ == "__main__":
    main()