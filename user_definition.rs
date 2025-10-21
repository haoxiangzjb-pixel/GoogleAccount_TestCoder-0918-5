// Определение структуры User на языке Rust
use serde::{Serialize, Deserialize};
use rand::{distributions::Alphanumeric, Rng};
use std::fs::File;
use std::io::Write;
use bincode;

#[derive(Debug, Serialize, Deserialize)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерация случайного имени файла
    let random_filename: String = rand::thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect::<String>()
        .to_owned() + ".bin";

    // Сериализация и сохранение в файл
    let encoded: Vec<u8> = bincode::serialize(&user).unwrap();
    let mut file = File::create(&random_filename).unwrap();
    file.write_all(&encoded).unwrap();

    println!("Структура пользователя сохранена в файл: {}", random_filename);
    println!("Создан пользователь: {:?}", user);
}