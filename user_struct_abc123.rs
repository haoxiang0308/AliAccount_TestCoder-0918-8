// Определение структуры пользователя
struct User {
    name: String,
    age: u32,
}

// Функция main не требуется для определения структуры
// Ниже приведен пример использования структуры

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn create_user() {
        let user = User {
            name: String::from("Иван"),
            age: 30,
        };
        
        assert_eq!(user.name, "Иван");
        assert_eq!(user.age, 30);
    }
}