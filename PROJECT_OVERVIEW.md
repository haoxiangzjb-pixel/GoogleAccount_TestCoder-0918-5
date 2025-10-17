# Обзор проекта: Структура Rust для пользователя

## Цель
Создать структуру Rust для пользователя с полями имя и возраст и сохранить в файл со случайным именем.

## Созданные файлы

### 1. `/workspace/user_struct.rs`
- Определение структуры `User` с полями `name` и `age`
- Реализация метода `new` для создания экземпляров структуры

### 2. `/workspace/main.rs`
- Код для создания экземпляра структуры `User`
- Логика сохранения данных в JSON-файл со случайным именем

### 3. `/workspace/Cargo.toml`
- Файл зависимостей для Rust-проекта
- Содержит зависимости `serde`, `serde_json` и `rand`

### 4. `/workspace/user_data_*.json` (например, `/workspace/user_data_20ba8faf.json`)
- Файл с данными пользователя в формате JSON
- Содержит поля `name` и `age` в JSON-формате

### 5. `/workspace/rust_user_project/` (полноценный проект)
- `/workspace/rust_user_project/src/main.rs` - исходный код
- `/workspace/rust_user_project/Cargo.toml` - зависимости
- `/workspace/rust_user_project/README.md` - документация

## Структура данных
```rust
pub struct User {
    pub name: String,    // поле имени
    pub age: u32,        // поле возраста
}
```

## Содержимое JSON-файла
```json
{
    "name": "Alice",
    "age": 30
}
```

## Использование
Для запуска полноценного Rust-проекта:
```bash
cd /workspace/rust_user_project
cargo run
```