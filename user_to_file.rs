// Структура пользователя с полями имя и возраст
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

impl User {
    fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
}

// Эта функция будет сохранять экземпляр структуры в файл
fn save_user_to_file(user: &User) -> std::io::Result<()> {
    use std::fs::File;
    use std::io::Write;
    use std::time::{SystemTime, UNIX_EPOCH};
    
    // Генерируем случайное имя файла на основе текущего времени
    let start = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("user_output_{}.txt", start.as_secs());

    let mut file = File::create(&random_filename)?;
    writeln!(file, "Имя: {}", user.name)?;
    writeln!(file, "Возраст: {}", user.age)?;
    
    println!("Данные пользователя сохранены в файл: {}", random_filename);
    Ok(())
}

fn main() -> std::io::Result<()> {
    // Создаем экземпляр структуры
    let user = User::new("Анна".to_string(), 27);
    
    // Сохраняем в файл
    save_user_to_file(&user)?;
    
    println!("Структура User:");
    println!("Имя: {}", user.name);
    println!("Возраст: {}", user.age);
    
    Ok(())
}