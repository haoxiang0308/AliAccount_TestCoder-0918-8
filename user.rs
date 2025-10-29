/// Структура пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

// Пример использования структуры
fn main() {
    let user = User {
        name: String::from("Иван"),
        age: 30,
    };
    
    println!("Создан пользователь: {} ({} лет)", user.name, user.age);
}