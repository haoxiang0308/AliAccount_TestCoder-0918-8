// Пример Rust-кода с использованием JSON для сериализации структуры
// Обратите внимание: для запуска потребуется добавить зависимость serde_json

use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};
use serde::Serialize;

#[derive(Serialize)]
struct User {
    name: String,
    age: u32,
}

fn main() -> std::io::Result<()> {
    let user = User {
        name: "Ivan".to_string(),
        age: 30,
    };

    // Генерируем случайное имя файла
    let start = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("user_json_{}.json", start.as_secs());

    // Сериализуем в JSON и записываем в файл
    let json_data = serde_json::to_string_pretty(&user).expect("Failed to serialize user to JSON");
    let mut file = File::create(&random_filename)?;
    file.write_all(json_data.as_bytes())?;

    println!("User data saved to file: {}", random_filename);
    Ok(())
}