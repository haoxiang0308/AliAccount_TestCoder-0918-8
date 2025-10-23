// Rust Ownership Demonstration
// This program shows how Rust's ownership system works

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // 1. Basic ownership transfer
    println!("1. Basic Ownership Transfer:");
    let s1 = String::from("hello");
    println!("Original string: {}", s1);

    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("s1: {}", s1); // This would cause a compile error!
    println!("s2: {}", s2);
    println!("s1 is no longer valid after move\n");

    // 2. Ownership with functions
    println!("2. Ownership with Functions:");
    let s3 = String::from("world");
    println!("Before function call: {}", s3);
    
    takes_ownership(s3); // s3 is moved into the function
    // println!("After function call: {}", s3); // This would cause a compile error!
    
    let x = 5; // Integer values are copied, not moved (they implement Copy trait)
    println!("Before function call: {}", x);
    makes_copy(x); // x is copied, not moved
    println!("After function call: x is still {}", x);
    println!();

    // 3. Returning values and ownership
    println!("3. Returning Values and Ownership:");
    let s4 = gives_ownership(); // Function gives ownership of returned value
    println!("Received ownership of: {}", s4);
    
    let s5 = String::from("test");
    println!("Original s5: {}", s5);
    let s6 = takes_and_gives_back(s5); // s5 is moved to function, s6 receives returned ownership
    println!("Returned string: {}", s6);
    println!();

    // 4. References and borrowing
    println!("4. References and Borrowing:");
    let s7 = String::from("Hello");
    let len = calculate_length(&s7); // &s7 creates a reference to s7
    println!("The length of '{}' is {}.", s7, len);
    
    // Mutable reference example
    let mut s8 = String::from("Hello");
    println!("Before mutation: {}", s8);
    change(&mut s8); // Pass a mutable reference
    println!("After mutation: {}", s8);
    println!();

    // 5. Demonstrating borrowing rules
    println!("5. Borrowing Rules:");
    let mut s9 = String::from("Hello");
    
    // Multiple immutable references are allowed
    let r1 = &s9;
    let r2 = &s9;
    println!("r1: {}, r2: {} (multiple immutable refs allowed)", r1, r2);
    
    // Mutable reference - must be exclusive
    let r3 = &mut s9;
    println!("r3: {} (mutable ref - exclusive access)", r3);
    // println!("r1: {}", r1); // This would cause a compile error!
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Function received ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (integers implement Copy trait)
fn makes_copy(some_integer: i32) {
    println!("Function received a copy of integer: {}", some_integer);
    // some_integer goes out of scope here, but since i32 implements Copy, nothing special happens
}

// Function that gives ownership of a new String
fn gives_ownership() -> String {
    let some_string = String::from("Hello from function");
    some_string // Return ownership of the string
}

// Function that takes and returns ownership
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership of the received string
}

// Function that calculates length using a reference (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
    // No need to return s since we didn't take ownership
}

// Function that modifies a string through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}