// Rust Ownership Concept Demonstration

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1's ownership is moved to s2
    // println!("{}", s1); // This would cause a compile error: value borrowed here after move
    println!("s2: {}", s2);

    // Example 2: Function ownership transfer
    println!("\n=== Example 2: Function Ownership Transfer ===");
    let s3 = String::from("world");
    takes_ownership(s3); // s3's ownership is moved to the function
    // println!("{}", s3); // This would cause a compile error

    let x = 5;
    makes_copy(x); // x is copied (not moved) because it's an integer (Copy type)
    println!("x is still available after function call: {}", x);

    // Example 3: Returning ownership
    println!("\n=== Example 3: Returning Ownership ===");
    let s4 = String::from("hello");
    let s5 = takes_and_gives_back(s4); // ownership is moved to function and then returned
    println!("s5: {}", s5);

    // Example 4: Borrowing (references)
    println!("\n=== Example 4: Borrowing (References) ===");
    let s6 = String::from("rust");
    let len = calculate_length(&s6); // &s6 creates a reference to s6
    println!("The length of '{}' is {}.", s6, len); // s6 is still valid here

    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable Borrowing ===");
    let mut s7 = String::from("hello");
    println!("Before change: {}", s7);
    change(&mut s7); // passing a mutable reference
    println!("After change: {}", s7);

    // Example 6: Multiple immutable references OR one mutable reference
    println!("\n=== Example 6: Borrowing Rules ===");
    let mut s8 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s8;
    let r2 = &s8;
    println!("r1: {}, r2: {}", r1, r2);
    
    // Now a mutable reference (this will work only after r1 and r2 go out of scope)
    let r3 = &mut s8;
    println!("r3: {}", r3);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (for types that implement Copy trait)
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but since it's Copy, nothing special happens
}

// Function that takes ownership and returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string // a_string is returned, moving ownership back to the caller
}

// Function that borrows a reference to a String
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
    // The reference goes out of scope, but the original String is not dropped
}

// Function that mutably borrows a string
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
    // The mutable reference goes out of scope, but the original String is not dropped
}