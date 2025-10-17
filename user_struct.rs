// Определение структуры User с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    println!("Создан пользователь: {}, возраст: {}", user.name, user.age);
}