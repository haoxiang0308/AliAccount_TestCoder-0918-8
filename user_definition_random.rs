// Структура пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

// Пример реализации
impl User {
    fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
    
    fn to_string(&self) -> String {
        format!("Имя: {}, Возраст: {}", self.name, self.age)
    }
}