// Определение структуры User с полями имя и возраст
#[derive(serde::Serialize)]
struct User {
    name: String,
    age: u32,
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерация случайного имени файла
    use std::iter;
    use std::fs::File;
    use std::io::Write;
    
    let random_string: String = iter::repeat(())
        .map(|()| rand::random::<char>())
        .filter(|c| c.is_ascii_alphanumeric())
        .take(10)
        .collect();
        
    let filename = format!("{}.json", random_string);

    // Сериализация структуры в JSON
    let json_data = serde_json::to_string(&user)?;

    // Запись JSON в файл
    let mut file = File::create(&filename)?;
    file.write_all(json_data.as_bytes())?;

    println!("Структура пользователя сохранена в файл: {}", filename);
    Ok(())
}