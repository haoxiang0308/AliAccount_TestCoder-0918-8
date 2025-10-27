use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Простая структура пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

impl User {
    fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
    
    // Метод для сохранения пользователя в файл
    fn save_to_file(&self) -> std::io::Result<()> {
        // Генерируем случайное имя файла на основе текущего времени
        let start = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .expect("Time went backwards");
        let random_filename = format!("rust_user_{}.txt", start.as_secs());

        let mut file = File::create(&random_filename)?;
        writeln!(file, "name={}", self.name)?;
        writeln!(file, "age={}", self.age)?;
        
        println!("Пользователь сохранен в файл: {}", random_filename);
        Ok(())
    }
}

fn main() -> std::io::Result<()> {
    // Создаем экземпляр структуры
    let user = User::new("Ольга".to_string(), 24);
    
    // Сохраняем в файл
    user.save_to_file()?;
    
    println!("Структура User создана:");
    println!("  Имя: {}", user.name);
    println!("  Возраст: {}", user.age);
    
    Ok(())
}