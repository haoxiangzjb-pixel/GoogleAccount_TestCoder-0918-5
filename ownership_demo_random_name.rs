// Rust Ownership Demonstration

fn main() {
    // 1. Basic ownership
    println!("=== Basic Ownership ===");
    {
        let s = String::from("hello"); // s is owner of the string
        println!("Value of s: {}", s);
        // s goes out of scope here and is dropped
    } // s is no longer valid here

    // 2. Move semantics
    println!("\n=== Move Semantics ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("{}", s1); // This would cause a compile error
    println!("Value of s2: {}", s2);

    // 3. Clone to create a deep copy
    println!("\n=== Clone (Deep Copy) ===");
    let s3 = String::from("hello");
    let s4 = s3.clone(); // Creates a deep copy
    println!("Value of s3: {}", s3); // s3 is still valid
    println!("Value of s4: {}", s4);

    // 4. Ownership with functions
    println!("\n=== Ownership with Functions ===");
    let s5 = String::from("hello");
    takes_ownership(s5); // s5 is moved to the function
    // println!("{}", s5); // This would cause a compile error

    let x = 5; // Integer types implement Copy trait
    makes_copy(x); // x is copied, not moved
    println!("Value of x after makes_copy: {}", x); // x is still valid

    // 5. Return values and scope
    println!("\n=== Return Values and Scope ===");
    let s6 = gives_ownership(); // Function gives ownership to s6
    println!("Value of s6: {}", s6);

    let s7 = String::from("world");
    let s8 = takes_and_gives_back(s7); // s7 is moved to function, s8 gets returned value
    println!("Value of s8: {}", s8);

    // 6. References and borrowing
    println!("\n=== References and Borrowing ===");
    let s9 = String::from("hello");
    let len = calculate_length(&s9); // &s9 creates a reference to s9
    println!("The length of '{}' is {}.", s9, len); // s9 is still valid

    // 7. Mutable references
    println!("\n=== Mutable References ===");
    let mut s10 = String::from("hello");
    println!("Before change: {}", s10);
    change(&mut s10); // Pass mutable reference
    println!("After change: {}", s10);

    // 8. Multiple immutable references or one mutable reference
    println!("\n=== Borrowing Rules ===");
    let mut s11 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s11;
    let r2 = &s11;
    println!("r1: {}, r2: {}", r1, r2);
    
    // Now a mutable reference
    let r3 = &mut s11;
    println!("r3: {}", r3);
}

fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope here, but since i32 implements Copy, nothing special happens
}

fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // Move some_string to the caller
}

fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership to the caller
}

fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so no ownership is transferred
} // s goes out of scope, but nothing happens since it doesn't own the value

fn change(some_string: &mut String) {
    some_string.push_str(", world");
}