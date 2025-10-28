use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() -> std::io::Result<()> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем "случайное" имя файла на основе текущего времени
    let duration = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let timestamp = duration.as_nanos();
    let random_filename = format!("user_data_{}.txt", timestamp);
    
    // Открываем файл для записи
    let mut file = File::create(&random_filename)?;
    
    // Записываем данные в файл
    writeln!(file, "Name: {}", user.name)?;
    writeln!(file, "Age: {}", user.age)?;
    
    println!("User data saved to file: {}", random_filename);
    Ok(())
}