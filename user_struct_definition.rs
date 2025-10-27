// Определение структуры пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

// Реализация для создания нового пользователя
impl User {
    fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
}

fn main() {
    // Создаем экземпляр структуры
    let user = User::new("Елена".to_string(), 29);
    
    println!("Структура User определена:");
    println!("Имя: {}", user.name);
    println!("Возраст: {}", user.age);
}