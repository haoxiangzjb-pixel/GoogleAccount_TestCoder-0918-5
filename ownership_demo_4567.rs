// Rust Ownership Demonstration
// This code shows how ownership works in Rust

fn main() {
    // 1. Basic ownership: when a value is assigned to a variable, that variable owns the value
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // 2. Moving ownership: when we assign s1 to s2, ownership is moved to s2
    // s1 is no longer valid after this point
    let s2 = s1;  // s1 is moved to s2
    // println!("s1: {}", s1);  // This would cause a compile-time error!
    println!("s2: {}", s2);

    // 3. Cloning: to create a new independent copy
    let s3 = s2.clone();  // Now both s2 and s3 own their own data
    println!("s2: {}, s3: {}", s2, s3);

    // 4. Function ownership demonstration
    let s4 = String::from("world");
    takes_ownership(s4);  // s4's value is moved into the function
    // println!("s4: {}", s4);  // This would cause a compile-time error!

    let x = 5;
    makes_copy(x);  // x is copied (not moved) because it's an integer (Copy type)
    println!("x is still valid after function call: {}", x);  // This works!

    // 5. Return values and scope
    let s5 = gives_ownership();  // Function gives ownership to s5
    let s6 = String::from("hello");
    let s7 = takes_and_gives_back(s6);  // s6 is moved to function, then s7 gets ownership
    println!("s5: {}, s7: {}", s5, s7);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("String in takes_ownership: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a Copy type (like integers)
fn makes_copy(some_integer: i32) {
    println!("Integer in makes_copy: {}", some_integer);
    // some_integer goes out of scope, but since it's Copy, nothing special happens
}

// Function that gives ownership to the caller
fn gives_ownership() -> String {
    let some_string = String::from("hello from gives_ownership");
    some_string  // Return ownership to caller
}

// Function that takes ownership and then returns it
fn takes_and_gives_back(a_string: String) -> String {
    println!("Processing string: {}", a_string);
    a_string  // Return ownership to caller
}