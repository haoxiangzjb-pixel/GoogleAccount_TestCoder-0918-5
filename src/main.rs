use serde::{Deserialize, Serialize};
use std::fs;
use rand::Rng;

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn generate_random_filename() -> String {
    let mut rng = rand::thread_rng();
    let random_number: u32 = rng.gen_range(1000..9999);
    format!("user_{}.json", random_number)
}

fn main() {
    // Создаем пользователя
    let user = User {
        name: String::from("Иван"),
        age: 25,
    };

    // Генерируем случайное имя файла
    let filename = generate_random_filename();

    // Сериализуем пользователя в JSON
    let json = serde_json::to_string_pretty(&user).expect("Ошибка сериализации");

    // Сохраняем в файл
    fs::write(&filename, &json).expect("Ошибка записи в файл");

    println!("Пользователь сохранен в файл: {}", filename);
    println!("Данные:\n{}", json);
}
