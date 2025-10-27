use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Определение структуры пользователя
#[derive(Debug)]
pub struct User {
    pub name: String,
    pub age: u32,
}

impl User {
    pub fn new(name: String, age: u32) -> Self {
        User { name, age }
    }

    pub fn save_to_random_file(&self) -> std::io::Result<String> {
        // Генерация случайного имени файла на основе текущего времени
        let start = SystemTime::now();
        let since_the_epoch = start
            .duration_since(UNIX_EPOCH)
            .expect("Time went backwards");
        let random_filename = format!("user_data_{}.txt", since_the_epoch.as_millis());
        
        // Формирование данных для записи
        let data = format!("Name: {}\nAge: {}", self.name, self.age);
        
        // Сохранение данных в файл
        let mut file = File::create(&random_filename)?;
        file.write_all(data.as_bytes())?;
        
        Ok(random_filename)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_user_creation() {
        let user = User::new("Alice".to_string(), 30);
        assert_eq!(user.name, "Alice");
        assert_eq!(user.age, 30);
    }
}