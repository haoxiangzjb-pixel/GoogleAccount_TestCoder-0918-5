// Rust Ownership Demonstration
// This program illustrates Rust's ownership system with examples

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // Example 1: Basic ownership transfer
    println!("1. Basic Ownership Transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    let s2 = s1;  // s1 is moved to s2, s1 is no longer valid
    // println!("s1 = {}", s1);  // This would cause a compile-time error
    println!("s2 = {}", s2);
    println!("After move: s1 is no longer valid\n");

    // Example 2: Function ownership transfer
    println!("2. Function Ownership Transfer:");
    let s3 = String::from("world");
    println!("Before function call: s3 = {}", s3);
    
    takes_ownership(s3);  // s3 is moved into the function
    // println!("s3 = {}", s3);  // This would cause a compile-time error
    
    let x = 5;
    println!("Before function call: x = {}", x);
    makes_copy(x);  // x is copied (i32 implements Copy trait)
    println!("After function call: x = {} (still valid)\n", x);

    // Example 3: Returning ownership
    println!("3. Returning Ownership:");
    let s4 = String::from("hello");
    println!("Original string: s4 = {}", s4);
    
    let (s5, len) = calculate_length_with_return(s4);
    println!("After function: s5 = {}, length = {}\n", s5, len);

    // Example 4: Borrowing (reference)
    println!("4. Borrowing (References):");
    let s6 = String::from("Rust programming");
    println!("Original string: s6 = {}", s6);
    
    let len = calculate_length_with_reference(&s6);  // Pass a reference
    println!("Length calculated via reference: {}", len);
    println!("s6 is still valid: {}", s6);  // s6 is still valid because we borrowed it
    println!("");

    // Example 5: Mutable borrowing
    println!("5. Mutable Borrowing:");
    let mut s7 = String::from("Hello");
    println!("Before mutation: s7 = {}", s7);
    
    change_string(&mut s7);  // Pass a mutable reference
    println!("After mutation: s7 = {}", s7);
    
    // Demonstrate borrowing rules
    println!("\n6. Borrowing Rules:");
    let r1 = &s7;  // immutable reference
    let r2 = &s7;  // immutable reference
    println!("r1: {}, r2: {} (multiple immutable references allowed)", r1, r2);
    
    // let r3 = &mut s7;  // This would cause a compile-time error
    // println!("r3: {}", r3);
    
    let r3 = &mut s7;  // This is okay - now we have a mutable reference
    println!("r3: {} (mutable reference now allowed after other references ended)", r3);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (i32 implements Copy trait)
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope here, but since it's Copy, nothing special happens
}

// Function that takes ownership and returns it
fn calculate_length_with_return(s: String) -> (String, usize) {
    let length = s.len(); // len() returns the length of a String
    (s, length) // Return both the String and its length
}

// Function that takes a reference to avoid taking ownership
fn calculate_length_with_reference(s: &String) -> usize {
    s.len()  // s is a reference, so it doesn't take ownership
} // s goes out of scope here, but since it doesn't have ownership, nothing happens

// Function that modifies a string through a mutable reference
fn change_string(some_string: &mut String) {
    some_string.push_str(", World!");
}