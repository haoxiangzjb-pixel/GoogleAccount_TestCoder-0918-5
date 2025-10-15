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
        name: String::from("Иван"),
        age: 28,
    };

    // Генерируем случайное имя файла на основе текущего времени
    let duration = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    let random_filename = format!("user_instance_{}.json", duration.as_nanos());

    // Создаем строку с сериализованными данными пользователя
    let user_data = format!("{{\"name\":\"{}\",\"age\":{}}}", user.name, user.age);

    // Записываем сериализованный экземпляр структуры в файл
    let mut file = File::create(&random_filename)?;
    file.write_all(user_data.as_bytes())?;
    
    println!("Экземпляр структуры пользователя сохранен в файл: {}", random_filename);
    println!("Данные: {:?}", user);
    
    Ok(())
}