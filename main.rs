use std::fs::File;
use std::io::Write;
use rand::Rng;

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
    // Создаем экземпляр пользователя
    let user = User::new("Alice".to_string(), 30);
    
    // Генерируем случайное имя файла
    let mut rng = rand::thread_rng();
    let random_number: u32 = rng.gen();
    let filename = format!("user_data_{}.json", random_number);
    
    // Сохраняем пользователя в файл в формате JSON
    let user_json = serde_json::to_string(&user).expect("Ошибка сериализации");
    let mut file = File::create(&filename).expect("Ошибка создания файла");
    file.write_all(user_json.as_bytes()).expect("Ошибка записи в файл");
    
    println!("Данные пользователя сохранены в файл: {}", filename);
}