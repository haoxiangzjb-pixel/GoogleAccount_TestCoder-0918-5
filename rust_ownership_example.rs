// Rust Ownership Concepts
// Demonstrates the core ownership system in Rust

fn main() {
    println!("=== Rust Ownership Concepts ===\n");

    // 1. Ownership basics
    println!("1. Ownership Basics:");
    let original_string = String::from("Hello, Rust!");
    println!("Created string: {}", original_string);
    
    let moved_string = original_string;  // Ownership is transferred/moved
    // println!("original_string: {}", original_string); // This would cause a compile error
    println!("After move, the value is in: {}", moved_string);
    println!("");

    // 2. Functions and ownership
    println!("2. Functions and Ownership:");
    let my_string = String::from("Ownership in functions");
    println!("Before function call: {}", my_string);
    
    consume_string(my_string);  // my_string is moved to the function
    // println!("After function: {}", my_string); // This would cause a compile error
    
    let my_number = 42;  // i32 implements Copy trait
    println!("Before function call: {}", my_number);
    copy_integer(my_number);  // my_number is copied, not moved
    println!("After function: {}", my_number);  // This works fine
    println!("");

    // 3. References and borrowing
    println!("3. References and Borrowing:");
    let data = String::from("Borrowed data");
    let length = get_length(&data);  // Pass a reference, not ownership
    println!("Data: '{}', Length: {}", data, length);  // data is still valid
    println!("");

    // 4. Mutable references
    println!("4. Mutable References:");
    let mut mutable_data = String::from("Mutable");
    println!("Before mutation: {}", mutable_data);
    add_exclamation(&mut mutable_data);  // Pass mutable reference
    println!("After mutation: {}", mutable_data);
    println!("");

    // 5. Multiple references rules
    println!("5. Reference Rules:");
    let mut text = String::from("Reference rules");
    
    {
        let r1 = &text;  // immutable reference
        let r2 = &text;  // another immutable reference
        println!("r1: {}, r2: {} (Multiple immutable references allowed)", r1, r2);
    } // r1 and r2 go out of scope here
    
    {
        let r3 = &mut text;  // mutable reference
        println!("r3: {} (Mutable reference)", r3);
    } // r3 goes out of scope
    
    println!("text is still accessible: {}", text);
}

// Function that takes ownership of a string
fn consume_string(s: String) {
    println!("Consumed string: {}", s);
    // s goes out of scope here and is dropped
}

// Function that works with a copy (i32 implements Copy trait)
fn copy_integer(i: i32) {
    println!("Received integer: {}", i);
    // i goes out of scope but is copied, not moved
}

// Function that borrows a reference to avoid taking ownership
fn get_length(s: &String) -> usize {
    s.len()
} // s (the reference) goes out of scope, but the original String is not dropped

// Function that mutates data through a mutable reference
fn add_exclamation(s: &mut String) {
    s.push_str("!");
}