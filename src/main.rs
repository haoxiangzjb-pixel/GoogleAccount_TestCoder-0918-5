use std::fs::File;
use std::io::Write;

#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Иван"),
        age: 30,
    };

    // Генерируем случайное имя файла
    use std::time::{SystemTime, UNIX_EPOCH};
    let time = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Время пошло вспять")
        .as_millis();
    let random_filename = format!("user_data_{}.txt", time);
    
    // Сохраняем в файл в простом текстовом формате
    let mut file = File::create(&random_filename).expect("Не удалось создать файл");
    writeln!(file, "name: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "age: {}", user.age).expect("Не удалось записать возраст");
    
    println!("Структура пользователя сохранена в файл: {}", random_filename);
}