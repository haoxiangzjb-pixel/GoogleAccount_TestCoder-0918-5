use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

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

fn main() {
    // Создание экземпляра пользователя
    let user = User::new("Alice".to_string(), 30);
    
    // Генерация "случайного" имени файла на основе текущего времени
    let timestamp = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_nanos();
    let filename = format!("user_data_{}.txt", timestamp);
    
    // Сохранение данных пользователя в файл
    let mut file = File::create(&filename).expect("Unable to create file");
    writeln!(file, "Name: {}", user.name).expect("Unable to write name");
    writeln!(file, "Age: {}", user.age).expect("Unable to write age");
    
    println!("User data saved to file: {}", filename);
}

// Этот файл можно скомпилировать и запустить с помощью команды:
// rustc user_data_saver.rs && ./user_data_saver
// (если у вас установлен Rust)