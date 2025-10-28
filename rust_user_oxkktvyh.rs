// Структура пользователя в Rust
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

// Пример использования
fn main() {
    let user = User {
        name: String::from("Мария"),
        age: 28,
    };
    
    println("Пользователь: {}", user.name);
    println("Возраст: {}", user.age);
}