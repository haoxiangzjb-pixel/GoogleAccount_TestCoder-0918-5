use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};
use rand::Rng;

// Включение определения структуры User
mod user_struct {
    #[derive(Debug, Clone)]
    pub struct User {
        pub name: String,
        pub age: u32,
    }

    impl User {
        pub fn new(name: String, age: u32) -> Self {
            User { name, age }
        }
    }
}

use user_struct::User;

fn main() {
    // Создание экземпляра пользователя
    let user = User::new("Alice".to_string(), 30);
    
    // Генерация случайного имени файла
    let random_suffix = rand::thread_rng().gen::<u32>();
    let timestamp = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_secs();
    let filename = format!("user_data_{}_{}.txt", timestamp, random_suffix);
    
    // Сохранение данных пользователя в файл
    let mut file = File::create(&filename).expect("Unable to create file");
    writeln!(file, "Name: {}", user.name).expect("Unable to write name");
    writeln!(file, "Age: {}", user.age).expect("Unable to write age");
    
    println!("User data saved to file: {}", filename);
}