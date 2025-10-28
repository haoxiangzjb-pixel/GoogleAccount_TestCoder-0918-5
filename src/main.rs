use std::fs::File;
use std::io::Write;

// Структура пользователя с полями имя и возраст
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Алексей"),
        age: 25,
    };

    // Генерация случайного имени файла
    let random_filename = format!("user_data_{}.txt", generate_random_string(8));
    
    // Сохранение данных пользователя в файл
    let mut file = File::create(&random_filename).expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя в файл");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст в файл");
    
    println!("Данные пользователя сохранены в файл: {}", random_filename);
    println!("Структура User: {:?}", user);
}

// Функция для генерации случайной строки
fn generate_random_string(length: usize) -> String {
    use std::time::{SystemTime, UNIX_EPOCH};
    let mut result = String::new();
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Время пошло назад")
        .as_nanos();
    
    let chars = "abcdefghijklmnopqrstuvwxyz0123456789";
    let chars_len = chars.len();
    
    let mut current = now as usize;
    for _ in 0..length {
        result.push(chars.chars().nth(current % chars_len).unwrap());
        current = (current * 17) % chars_len; // Простой алгоритм генерации псевдослучайных чисел
    }
    
    result
}