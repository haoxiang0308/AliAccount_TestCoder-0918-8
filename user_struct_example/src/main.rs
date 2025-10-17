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

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_string: String = thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect();
    let filename = format!("{}.json", random_string);

    // Сериализуем структуру в JSON
    let json_data = serde_json::to_string(&user).expect("Ошибка сериализации");

    // Сохраняем JSON в файл
    let mut file = File::create(&filename).expect("Не удалось создать файл");
    file.write_all(json_data.as_bytes()).expect("Не удалось записать в файл");

    println!("Структура пользователя сохранена в файл: {}", filename);
}