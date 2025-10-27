use user_struct::user_operations::User;
use std::time::{SystemTime, UNIX_EPOCH};

fn main() {
    // Создание экземпляра структуры
    let user = User::new("Alice".to_string(), 30);

    // Сохранение в файл со случайным именем
    match user.save_to_random_file() {
        Ok(filename) => {
            println!("User data saved to file: {}", filename);
            println!("User: {:?}", user);
        }
        Err(e) => {
            eprintln!("Error saving user data: {}", e);
        }
    }
}