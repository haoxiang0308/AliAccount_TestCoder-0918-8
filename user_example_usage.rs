// Пример использования структуры User
// Этот код можно скомпилировать и запустить с помощью команды: rustc user_example_usage.rs && ./user_example_usage

// Определение структуры пользователя
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Иван"),
        age: 30,
    };

    // Вывод информации о пользователе
    println!("Имя: {}, Возраст: {}", user.name, user.age);

    // Сохранение в файл (в формате JSON для примера)
    use std::fs::File;
    use std::io::Write;
    
    let user_data = format!("{{\"name\":\"{}\",\"age\":{}}}", user.name, user.age);
    let mut file = File::create("user_output.json").expect("Не удалось создать файл");
    file.write_all(user_data.as_bytes()).expect("Не удалось записать в файл");
    
    println!("Данные пользователя сохранены в файл user_output.json");
}