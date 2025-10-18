// Rust Ownership Demonstration

fn main() {
    println!("=== Rust Ownership Demonstration ===\n");

    // 1. Basic ownership transfer
    println!("1. Basic Ownership Transfer:");
    let s1 = String::from("hello");
    println!("Original string: {}", s1);
    
    let s2 = s1;  // s1 is moved to s2, s1 is no longer valid
    // println!("s1: {}", s1);  // This would cause a compile error!
    println!("After move, s2: {}", s2);
    println!();

    // 2. Ownership with functions
    println!("2. Ownership with Functions:");
    let s3 = String::from("world");
    println!("Before function call: {}", s3);
    
    take_ownership(s3);  // s3 is moved into the function
    // println!("After function call: {}", s3);  // This would cause a compile error!
    
    let x = 5;  // Integer values are copied, not moved (they implement Copy trait)
    println!("Before function call: {}", x);
    make_copy(x);  // x is copied, not moved
    println!("After function call: {}", x);  // This works fine
    println!();

    // 3. Returning ownership
    println!("3. Returning Ownership:");
    let s4 = String::from("hello");
    println!("Original string: {}", s4);
    
    let s5 = give_ownership(s4);  // Ownership is moved to give_ownership and then back
    println!("After returning from function: {}", s5);
    println!();

    // 4. Borrowing
    println!("4. Borrowing (References):");
    let s6 = String::from("rust");
    let len = calculate_length(&s6);  // Borrow s6 without taking ownership
    println!("The length of '{}' is {}.", s6, len);
    println!();

    // 5. Mutable borrowing
    println!("5. Mutable Borrowing:");
    let mut s7 = String::from("hello");
    println!("Before mutation: {}", s7);
    change(&mut s7);  // Mutable borrow
    println!("After mutation: {}", s7);
    println!();

    // 6. Demonstrating borrowing rules
    println!("6. Borrowing Rules - Cannot have multiple mutable references:");
    let mut s8 = String::from("hello");
    
    {
        let r1 = &mut s8; // First mutable reference
        println!("First mutable reference: {}", r1);
    } // r1 goes out of scope here
    
    let r2 = &mut s8; // Now we can create a new mutable reference
    println!("Second mutable reference: {}", r2);
    println!();
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Function took ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (for types that implement Copy trait)
fn make_copy(some_integer: i32) {
    println!("Function worked with a copy of: {}", some_integer);
    // some_integer goes out of scope, but since i32 implements Copy, nothing special happens
}

// Function that takes ownership and returns it
fn give_ownership(some_string: String) -> String {
    println!("Function received ownership of: {}", some_string);
    some_string  // Return ownership to the caller
}

// Function that borrows a reference to a String (no ownership transfer)
fn calculate_length(s: &String) -> usize {
    s.len()  // s is a reference, so it doesn't take ownership
}          // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that mutably borrows a string
fn change(some_string: &mut String) {
    some_string.push_str(", world!");  // Modify the original string
}