// Rust Ownership Demonstration
// This code demonstrates the three key rules of Rust ownership:

fn main() {
    println!("=== Rust Ownership Demonstration ===\n");

    // Rule 1: Each value in Rust has a variable that's called its owner
    let s1 = String::from("hello");
    println!("1. Created s1: {}", s1);

    // Rule 2: There can only be one owner at a time
    let s2 = s1;  // s1 is moved to s2, s1 is no longer valid
    // println!("Trying to use s1 after move: {}", s1); // This would cause a compile error!
    println!("2. s1 was moved to s2, now s2: {}", s2);

    // Demonstrating ownership with functions
    let s3 = String::from("world");
    println!("3. Created s3: {}", s3);
    
    // s3 is moved into the function and is no longer valid in main
    takes_ownership(s3);
    // println!("Trying to use s3 after function call: {}", s3); // This would cause a compile error!

    // Demonstrating functions that take ownership vs borrowing
    let s4 = String::from("ownership");
    println!("\n4. Created s4: {}", s4);
    
    // Pass by value (ownership transferred)
    let s5 = takes_and_returns_ownership(s4);
    println!("5. After taking and returning ownership, s5: {}", s5);

    // Demonstrating borrowing (reference)
    let len = calculate_length(&s5);  // &s5 creates a reference to s5
    println!("6. The length of '{}' is {}", s5, len); // s5 is still valid here

    // Demonstrating mutable borrowing
    let mut s6 = String::from("Hello");
    println!("\n7. Created mutable s6: {}", s6);
    change_string(&mut s6);  // Pass a mutable reference
    println!("8. After changing through mutable reference: {}", s6);

    // Demonstrating scope and automatic deallocation
    {
        let s7 = String::from("scoped");
        println!("9. Created s7 in inner scope: {}", s7);
        // s7 goes out of scope here and is automatically deallocated
    } // s7 is automatically freed here
    println!("10. s7 is out of scope and deallocated");

    println!("\n=== End of Ownership Demo ===");
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("  Function takes ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that takes ownership and returns it
fn takes_and_returns_ownership(some_string: String) -> String {
    println!("  Function takes ownership and returns: {}", some_string);
    some_string  // Return ownership to caller
}

// Function that borrows (takes a reference) instead of taking ownership
fn calculate_length(s: &String) -> usize {
    // s is a reference to a String, not the owner
    // This does not take ownership, so s is not moved
    s.len()
}

// Function that takes a mutable reference
fn change_string(s: &mut String) {
    // s is a mutable reference, so we can modify the original
    s.push_str(", world!");
}