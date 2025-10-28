use rand::Rng;

// Структура пользователя с полями имя и возраст
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Иван"),
        age: 30,
    };
    
    println!("Создан пользователь: {} ({} лет)", user.name, user.age);
    
    // Сохранение в файл со случайным именем
    use std::fs::File;
    use std::io::Write;
    
    // Генерация случайного имени файла
    let random_filename = format!("user_data_{}.txt", rand::random::<u32>());
    let mut file = File::create(&random_filename).expect("Не удалось создать файл");
    
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать в файл");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать в файл");
    
    println!("Данные пользователя сохранены в файл: {}", random_filename);
}

// Добавим необходимые зависимости в Cargo.toml если это полноценный проект