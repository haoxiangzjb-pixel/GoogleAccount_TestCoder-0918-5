// Rust Ownership Demonstration
// This code shows how Rust's ownership system works with examples

fn main() {
    println!("=== Rust Ownership Demonstration ===\n");

    // Example 1: Basic ownership transfer
    println!("1. Basic ownership transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);

    let s2 = s1;  // Ownership is moved from s1 to s2
    // println!("s1 = {}", s1);  // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("After moving: s1 is no longer valid\n");

    // Example 2: Ownership with functions
    println!("2. Ownership with functions:");
    let s3 = String::from("world");
    println!("Before function call - s3 = {}", s3);
    
    takes_ownership(s3);  // s3's value is moved into the function
    // println!("After function call - s3 = {}", s3);  // This would cause a compile error!
    println!("After function call - s3 is no longer valid\n");

    // Example 3: Copying vs Moving (for types that implement Copy trait)
    println!("3. Copying vs Moving:");
    let x = 5;  // i32 implements Copy trait
    let y = x;  // x is copied to y, not moved
    println!("x = {}, y = {} (both are valid because i32 implements Copy)\n", x, y);

    // Example 4: Returning values and scope
    println!("4. Returning values and scope:");
    let s4 = gives_ownership();  // Function gives ownership to s4
    println!("After gives_ownership() - s4 = {}", s4);

    let s5 = String::from("test");
    println!("Before function call - s5 = {}", s5);
    let s6 = takes_and_gives_back(s5);  // s5 is moved to function, function returns ownership to s6
    // s5 is no longer valid here
    println!("After takes_and_gives_back() - s6 = {}", s6);
    println!();

    // Example 5: References and borrowing
    println!("5. References and borrowing (prevents ownership transfer):");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // &s7 creates a reference to s7 (no ownership transfer)
    println!("The length of '{}' is {}.", s7, len);  // s7 is still valid here
    println!();

    // Example 6: Mutable references
    println!("6. Mutable references:");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // Pass a mutable reference
    println!("After change: {}", s8);
    println!();

    // Example 7: Multiple immutable references OR one mutable reference (but not both)
    println!("7. Reference borrowing rules:");
    let mut s9 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s9;
    let r2 = &s9;
    println!("r1: {}, r2: {} (multiple immutable references allowed)", r1, r2);
    
    // Mutable reference (uncommenting below would cause compile error with r1 and r2 in scope)
    // let r3 = &mut s9;
    
    // But if we limit the scope of immutable references...
    {
        let r1 = &s9;
        let r2 = &s9;
        println!("Inside scope - r1: {}, r2: {} (still valid)", r1, r2);
    } // r1 and r2 go out of scope here
    
    let r3 = &mut s9;  // Now we can create a mutable reference
    println!("After scope - r3: {} (mutable reference now allowed)", r3);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that gives ownership to the caller
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string  // Return ownership to the caller
}

// Function that takes ownership and then returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // Return ownership to the caller
}

// Function that borrows a reference (doesn't take ownership)
fn calculate_length(s: &String) -> usize {
    s.len()  // s is a reference, so it doesn't take ownership
} // s goes out of scope, but since it doesn't own the value, nothing happens

// Function that modifies through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}