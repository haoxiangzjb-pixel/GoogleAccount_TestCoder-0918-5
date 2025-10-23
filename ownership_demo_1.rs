// Rust Ownership Demo
// This program demonstrates the core concept of ownership in Rust

fn main() {
    // 1. Basic ownership: when a variable goes out of scope, its value is dropped
    {
        let s = String::from("hello"); // s is valid from this point forward
        println!("Value of s: {}", s);
        // s goes out of scope here and Rust calls drop() to free the memory
    } // s is no longer valid here

    // 2. Moving ownership: when assigning a value to another variable, ownership is transferred
    let s1 = String::from("hello");
    let s2 = s1; // s1's ownership is moved to s2
    // println!("{}", s1); // This would cause a compile-time error because s1 no longer owns the data

    println!("Value of s2: {}", s2);

    // 3. Cloning to duplicate data
    let s3 = String::from("hello");
    let s4 = s3.clone(); // Deep copy is made

    println!("s3: {}, s4: {}", s3, s4); // Both s3 and s4 are valid

    // 4. Ownership and functions
    let s5 = String::from("hello"); // s5 comes into scope
    takes_ownership(s5); // s5's value moves into the function...
    // ... and so is no longer valid here

    let x = 5; // x comes into scope
    makes_copy(x); // x would move into the function,
    // but i32 is Copy, so x is still valid
    println!("x is still valid: {}", x);
}

// This function takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Value in function that takes ownership: {}", some_string);
} // some_string goes out of scope and `drop` is called. Memory is freed.

// This function works with a copy of the data (i32 implements Copy trait)
fn makes_copy(some_integer: i32) {
    println!("Value in function that makes copy: {}", some_integer);
} // some_integer goes out of scope. Nothing special happens.