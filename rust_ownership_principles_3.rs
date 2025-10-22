// Rust Ownership Principles
// This file demonstrates the core ownership concepts in Rust with detailed explanations

fn main() {
    println!("Rust Ownership Principles Demo");
    println!("==============================\n");

    // PRINCIPLE 1: Each value in Rust has a variable that's called its owner
    let owner1 = String::from("I am owned by owner1");
    println!("1. Value '{}' is owned by variable owner1", owner1);

    // PRINCIPLE 2: There can only be one owner at a time
    let owner2 = owner1;  // Ownership is moved from owner1 to owner2
    // println!("{}", owner1);  // This would cause a compile error!
    println!("2. After move, value is now owned by owner2: {}", owner2);

    // PRINCIPLE 3: When the owner goes out of scope, the value will be dropped
    {
        let inner_owner = String::from("Temporary owner");
        println!("3. Inner scope owner: {}", inner_owner);
        // inner_owner goes out of scope here and is dropped
    }
    // inner_owner is no longer accessible here

    // DEMONSTRATION: Stack vs Heap values
    let stack_val = 5;  // i32 is stored on the stack and implements Copy
    let stack_copy = stack_val;  // This is a copy, not a move
    println!("4. Stack value: {} and its copy: {}", stack_val, stack_copy);

    // DEMONSTRATION: Copy vs Move
    demonstrate_copy_vs_move();

    // DEMONSTRATION: References and Borrowing
    demonstrate_references();

    // DEMONSTRATION: Mutable References
    demonstrate_mutable_references();

    println!("\nKey Takeaways:");
    println!("- Ownership prevents memory leaks and data races at compile time");
    println!("- The ownership system eliminates the need for garbage collection");
    println!("- References allow temporary access without transferring ownership");
    println!("- Rust enforces memory safety without runtime overhead");
}

fn demonstrate_copy_vs_move() {
    println!("\n=== Copy vs Move ===");
    
    // Types that implement Copy (like integers, booleans, characters)
    let x = 5;
    let y = x;  // x is copied to y
    println!("x: {}, y: {} (both are valid because of Copy)", x, y);
    
    // Types that don't implement Copy (like String, Vec, etc.)
    let s1 = String::from("hello");
    let s2 = s1;  // s1 is moved to s2, s1 is no longer valid
    println!("s2: {} (s1 was moved to s2)", s2);
    // println!("s1: {}", s1);  // This would cause a compile error!
}

fn demonstrate_references() {
    println!("\n=== References and Borrowing ===");
    
    let original = String::from("Original data");
    let length = calculate_length(&original);  // & creates a reference
    println!("Length of '{}' is {}", original, length);  // original is still valid
    
    // References are temporary access to data without taking ownership
    print_content(&original);
}

fn demonstrate_mutable_references() {
    println!("\n=== Mutable References ===");
    
    let mut data = String::from("Mutable");
    println!("Before mutation: {}", data);
    
    // Only one mutable reference allowed at a time (or multiple immutable ones)
    add_exclamation(&mut data);
    println!("After mutation: {}", data);
    
    // This demonstrates the borrowing rules:
    // - One or more immutable references (&T)
    // - Exactly one mutable reference (&mut T)
    // - Never both at the same time
}

fn calculate_length(s: &String) -> usize {
    s.len()  // s is a reference, so it doesn't take ownership
    // When s goes out of scope, it doesn't free the memory because it doesn't own it
}

fn print_content(s: &String) {
    println!("Content: {}", s);
    // s goes out of scope but doesn't free the memory
}

fn add_exclamation(s: &mut String) {
    s.push_str("!");
    // s is a mutable reference, allowing modification without ownership transfer
}