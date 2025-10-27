// Это Rust-код, который демонстрирует структуру и сохранение в файл
// Для запуска потребуется: cargo add serde --features derive && cargo add toml

use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};
use serde::Serialize;

// Структура пользователя с полями имя и возраст
#[derive(Serialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() -> std::io::Result<()> {
    // Создаем экземпляр структуры
    let user = User {
        name: "Дмитрий".to_string(),
        age: 35,
    };
    
    // Генерируем случайное имя файла на основе текущего времени
    let start = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("user_data_{}.toml", start.as_secs());

    // Преобразуем структуру в TOML и записываем в файл
    let toml_data = toml::to_string(&user).expect("Failed to serialize user to TOML");
    let mut file = File::create(&random_filename)?;
    file.write_all(toml_data.as_bytes())?;
    
    println!("Данные пользователя сохранены в файл: {}", random_filename);
    println!("Структура User: {:#?}", user);
    
    Ok(())
}