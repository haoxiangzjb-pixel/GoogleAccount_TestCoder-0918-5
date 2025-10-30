// Define an enum to represent different types of messages
#[derive(Debug)]
enum Message {
    Quit,
    Move { x: i32, y: i32 },
    Write(String),
    ChangeColor(i32, i32, i32),
}

// Function that uses match to handle different enum values
fn handle_message(msg: Message) {
    match msg {
        Message::Quit => {
            println!("Received Quit message");
        }
        Message::Move { x, y } => {
            println!("Moving to position x: {}, y: {}", x, y);
        }
        Message::Write(text) => {
            println!("Writing text: {}", text);
        }
        Message::ChangeColor(r, g, b) => {
            println!("Changing color to RGB({}, {}, {})", r, g, b);
        }
    }
}

fn main() {
    // Create different enum values and handle them with match
    let messages = vec![
        Message::Quit,
        Message::Move { x: 10, y: 20 },
        Message::Write(String::from("Hello, Rust!")),
        Message::ChangeColor(255, 0, 0),
    ];

    for msg in messages {
        handle_message(msg);
    }
}