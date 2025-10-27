// Rust Ownership Concept Demonstration
// This code shows the three key rules of ownership in Rust

fn main() {
    // Rule 1: Each value in Rust has a variable that's called its owner
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // Rule 2: There can only be one owner at a time
    // When we transfer ownership, the original variable becomes invalid
    let s2 = s1; // s1's ownership is moved to s2
    // println!("s1: {}", s1); // This would cause a compile-time error!
    println!("s2: {}", s2);

    // Demonstrating ownership transfer with functions
    let s3 = String::from("world");
    takes_ownership(s3); // s3's ownership is moved to the function
    // println!("{}", s3); // This would cause a compile-time error!

    let x = 5;
    makes_copy(x); // x is copied (not moved) because it's an integer (Copy trait)
    println!("x is still accessible after function call: {}", x); // This works fine

    // Returning ownership
    let s4 = gives_ownership(); // Function gives ownership to s4
    let s5 = String::from("test");
    let s6 = takes_and_gives_back(s5); // Transfers ownership to function, then back
    println!("s4: {}, s6: {}", s4, s6);
}

fn takes_ownership(some_string: String) {
    println!("String taken by function: {}", some_string);
    // some_string goes out of scope here and is dropped
}

fn makes_copy(some_integer: i32) {
    println!("Integer copied to function: {}", some_integer);
    // some_integer goes out of scope, but since i32 implements Copy, nothing special happens
}

fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // Ownership is transferred to the caller
}

fn takes_and_gives_back(a_string: String) -> String {
    println!("Received string: {}", a_string);
    a_string // Ownership is returned to the caller
}