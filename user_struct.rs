use std::fs::File;
use std::io::Write;
use bincode;
use serde::{Deserialize, Serialize};
use rand::{distributions::Alphanumeric, Rng};

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_filename: String = rand::thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect::<String>()
        .to_owned() + ".bin";

    // Сериализуем структуру и записываем в файл
    let encoded: Vec<u8> = bincode::serialize(&user)?;
    let mut file = File::create(&random_filename)?;
    file.write_all(&encoded)?;

    println!("Структура пользователя сохранена в файл: {}", random_filename);
    println!("Имя: {}, Возраст: {}", user.name, user.age);

    Ok(())
}