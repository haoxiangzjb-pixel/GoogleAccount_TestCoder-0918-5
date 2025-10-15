use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Определение структуры пользователя
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() -> std::io::Result<()> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    // Генерируем случайное имя файла на основе текущего времени
    let duration = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("user_data_{}.txt", duration.as_nanos());

    // Создаем строку с данными пользователя в JSON-подобном формате
    let user_data = format!("{{\"name\": \"{}\", \"age\": {}}}", user.name, user.age);

    // Записываем данные в файл
    let mut file = File::create(&random_filename)?;
    file.write_all(user_data.as_bytes())?;
    
    println!("Структура пользователя сохранена в файл: {}", random_filename);
    println!("Данные: {:?}", user);
    
    Ok(())
}