// Структура пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Пример создания экземпляра структуры
    let user = User {
        name: String::from("Иван"),
        age: 30,
    };
    
    println!("Пользователь: {}, возраст: {}", user.name, user.age);
    
    // Сохранение в файл (для примера будем использовать форматированный вывод)
    use std::fs::File;
    use std::io::Write;
    
    let mut file = File::create("user_data.txt").expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать в файл");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать в файл");
}