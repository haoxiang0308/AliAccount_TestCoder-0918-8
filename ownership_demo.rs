// Rust Ownership Demonstration
// This program illustrates the core concepts of ownership in Rust

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // 1. Basic ownership - variable binding
    println!("1. Basic Ownership:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    // 2. Move semantics - transferring ownership
    println!("\n2. Move Semantics:");
    let s2 = s1;  // s1's ownership is moved to s2
    // println!("s1 = {}", s1);  // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("s1 is no longer valid after the move");

    // 3. Function ownership transfer
    println!("\n3. Function Ownership Transfer:");
    let s3 = String::from("world");
    takes_ownership(s3);  // s3's ownership is moved to the function
    // println!("s3 = {}", s3);  // This would cause a compile error!

    // 4. Copy types (integers) vs Move types (strings)
    println!("\n4. Copy vs Move:");
    let x = 5;
    let y = x;  // x is copied (not moved) because integers implement Copy
    println!("x = {}, y = {}", x, y);  // Both are valid

    let s4 = String::from("rust");
    let s5 = s4;  // s4 is moved to s5
    // println!("s4 = {}", s4);  // This would cause a compile error!
    println!("s5 = {}", s5);

    // 5. Returning values and ownership
    println!("\n5. Returning Values and Ownership:");
    let s6 = String::from("ownership");
    let s7 = gives_ownership(s6);  // s6 is moved to the function, and returned value is assigned to s7
    println!("s7 = {}", s7);
    // println!("s6 = {}", s6);  // This would cause a compile error!

    // 6. References and borrowing
    println!("\n6. References and Borrowing:");
    let s8 = String::from("borrowing");
    let len = calculate_length(&s8);  // &s8 creates a reference to s8 without taking ownership
    println!("The length of '{}' is {}.", s8, len);  // s8 is still valid here

    // 7. Mutable references
    println!("\n7. Mutable References:");
    let mut s9 = String::from("hello");
    println!("Before modification: {}", s9);
    change(&mut s9);  // Pass a mutable reference
    println!("After modification: {}", s9);

    // 8. Multiple immutable references OR one mutable reference (but not both)
    println!("\n8. Reference Rules:");
    let s10 = String::from("rules");
    let r1 = &s10;  // immutable reference
    let r2 = &s10;  // immutable reference
    println!("r1: {}, r2: {}", r1, r2);  // Both are valid
    
    let r3 = &mut s10;  // mutable reference
    println!("r3: {}", r3);  // Only r3 is valid now
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that gives ownership by returning a String
fn gives_ownership() -> String {
    let some_string = String::from("from function");
    some_string  // Return ownership of the string
}

// Function that calculates length using a reference (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len()  // s is a reference, so it doesn't take ownership
} // s goes out of scope here, but nothing happens since it doesn't own the value

// Function that modifies a string through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!");  // Append to the string
}