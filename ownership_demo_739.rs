// Rust Ownership Demonstration
// This code shows how Rust's ownership system works with examples

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // Example 1: Basic ownership transfer
    println!("1. Basic Ownership Transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    let s2 = s1; // Ownership of the string data is moved from s1 to s2
    // println!("s1 = {}", s1); // This would cause a compile error because s1 is no longer valid
    println!("s2 = {} (s1's value was moved to s2)\n", s2);

    // Example 2: Ownership with functions
    println!("2. Ownership with Functions:");
    let s3 = String::from("world");
    println!("Before function call, s3 = {}", s3);
    
    take_ownership(s3); // s3's value is moved into the function
    // println!("s3 = {}", s3); // This would cause a compile error
    
    let x = 5; // Integer types implement Copy trait, so they behave differently
    println!("Before function call, x = {}", x);
    make_copy(x); // x is copied (not moved) because integers are Copy types
    println!("After function call, x = {} (x was copied, not moved)\n", x);

    // Example 3: Returning ownership
    println!("3. Returning Ownership:");
    let s4 = String::from("hello");
    println!("Original s4 = {}", s4);
    
    let s5 = take_and_return_ownership(s4); // s4 is moved to the function, then returned
    // s4 is no longer valid here
    println!("After function call, s5 = {} (ownership was returned)\n", s5);

    // Example 4: Borrowing (using references)
    println!("4. Borrowing (References):");
    let s6 = String::from("Rust");
    let len = calculate_length(&s6); // &s6 creates a reference to s6
    println!("The length of '{}' is {} (s6 was borrowed, not moved)\n", s6, len);

    // Example 5: Mutable borrowing
    println!("5. Mutable Borrowing:");
    let mut s7 = String::from("Hello");
    println!("Before mutation: {}", s7);
    change_string(&mut s7); // Pass a mutable reference
    println!("After mutation: {}\n", s7);

    // Example 6: Demonstrating the borrowing rules
    println!("6. Borrowing Rules:");
    let mut s8 = String::from("Ownership");
    
    let r1 = &s8; // immutable reference
    let r2 = &s8; // another immutable reference
    println!("r1: {}, r2: {} (Multiple immutable references allowed)", r1, r2);
    
    // let r3 = &mut s8; // This would cause a compile error - can't have mutable ref with immutable refs
    // println!("r3: {}", r3);
    
    let r3 = &mut s8; // This is fine - mutable reference
    // println!("r1: {}, r2: {}, r3: {}", r1, r2, r3); // This would be an error - can't use immutable refs after mutable ref
    
    println!("r3: {} (Mutable reference created)", r3);
    println!("Borrowing rules: Either one mutable reference OR multiple immutable references, but not both!\n");
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("  Function received: {}", some_string);
    // some_string goes out of scope here and is dropped (memory is freed)
}

// Function that takes a copy of a Copy type (like i32)
fn make_copy(some_integer: i32) {
    println!("  Function received: {}", some_integer);
    // some_integer goes out of scope here, but since it's a Copy type, nothing special happens
}

// Function that takes ownership and returns it
fn take_and_return_ownership(a_string: String) -> String {
    println!("  Function received: {}", a_string);
    a_string // Return ownership of the string back to the caller
}

// Function that takes a reference to a String (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
} // s goes out of scope here, but since it doesn't have ownership, nothing happens

// Function that takes a mutable reference
fn change_string(some_string: &mut String) {
    some_string.push_str(", World!"); // Modify the string through the mutable reference
} // some_string goes out of scope, but since it's just a reference, nothing is dropped