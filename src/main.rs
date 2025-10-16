use serde::{Serialize, Deserialize};
use std::fs::File;
use std::io::Write;
use rand::distributions::Alphanumeric;
use rand::{thread_rng, Rng};

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
    // Создаем экземпляр структуры User
    let user = User {
        name: "Alice".to_string(),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_filename: String = thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect();
    
    let filename = format!("{}.json", random_filename);

    // Сериализуем структуру в JSON и сохраняем в файл
    let json_data = serde_json::to_string(&user)?;
    let mut file = File::create(&filename)?;
    file.write_all(json_data.as_bytes())?;

    println!("Структура пользователя сохранена в файл: {}", filename);
    println!("Данные: {:?}", user);

    Ok(())
}