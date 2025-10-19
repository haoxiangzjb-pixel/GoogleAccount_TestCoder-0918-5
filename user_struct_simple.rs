use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

struct User {
    name: String,
    age: u32,
}

fn main() -> std::io::Result<()> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерируем случайное (уникальное) имя файла на основе текущего времени
    let duration = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("user_data_{}.txt", duration.as_nanos());
    
    // Сохраняем структуру в файл в текстовом формате
    let mut file = File::create(&random_filename)?;
    writeln!(file, "Name: {}", user.name)?;
    writeln!(file, "Age: {}", user.age)?;
    
    println!("Структура пользователя сохранена в файл: {}", random_filename);
    Ok(())
}