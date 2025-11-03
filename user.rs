use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use rand::Rng;

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let mut rng = rand::thread_rng();
    let random_filename = format!("user_data_{}.toml", rng.gen::<u32>());
    
    // Сохраняем структуру в файл
    let toml_data = toml::to_string(&user).expect("Could not serialize user data");
    let mut file = File::create(&random_filename).expect("Could not create file");
    file.write_all(toml_data.as_bytes()).expect("Could not write to file");
    
    println!("User data saved to file: {}", random_filename);
}