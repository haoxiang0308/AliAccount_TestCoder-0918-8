use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Определение структуры пользователя с полями имя и возраст
struct User {
    name: String,  // поле для хранения имени
    age: u32,      // поле для хранения возраста
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерация случайного имени файла на основе текущего времени
    let start = SystemTime::now();
    let since_the_epoch = start
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("user_data_{}.txt", since_the_epoch.as_nanos());
    
    // Формирование простого текстового представления структуры
    let data = format!("Name: {}\nAge: {}", user.name, user.age);
    
    // Сохранение данных в файл
    let mut file = File::create(&random_filename).expect("File creation failed");
    file.write_all(data.as_bytes()).expect("Write failed");
    
    println!("User data saved to file: {}", random_filename);
    println!("User: Name: {}, Age: {}", user.name, user.age);
}