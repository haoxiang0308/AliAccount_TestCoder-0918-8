use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Структура пользователя с полями имя и возраст
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры
    let user = User {
        name: String::from("Александр"),
        age: 28,
    };

    // Генерируем случайное имя файла на основе текущего времени
    let start = SystemTime::now().duration_since(UNIX_EPOCH).expect("Time went backwards");
    let random_filename = format!("user_data_{}.txt", start.as_secs());

    // Сохраняем данные пользователя в файл
    let mut file = File::create(&random_filename).expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя в файл");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст в файл");

    println!("Данные пользователя сохранены в файл: {}", random_filename);
    println!("Данные: {:?}", user);
}