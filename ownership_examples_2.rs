// Rust Ownership Concept Demonstration - Alternative Example

fn main() {
    println!("=== Rust Ownership Examples ===\n");

    // Example 1: Ownership transfer with Strings
    let original_string = String::from("Hello");
    let transferred_string = original_string;  // Ownership moves to transferred_string
    // println!("original_string: {}", original_string);  // This would cause a compile error
    println!("1. transferred_string: {}", transferred_string);

    // Example 2: Functions taking ownership
    let my_string = String::from("Ownership demo");
    process_string(my_string);  // Ownership is moved to the function
    // println!("my_string: {}", my_string);  // This would cause a compile error

    // Example 3: Working with integers (Copy types)
    let int_val = 42;
    process_integer(int_val);  // Value is copied, not moved
    println!("3. int_val after function call: {}", int_val);  // This works fine

    // Example 4: Returning ownership
    let data = String::from("Returned data");
    let processed_data = process_and_return(data);  // Ownership returned from function
    println!("4. processed_data: {}", processed_data);

    // Example 5: Borrowing with references
    let original = String::from("borrowed");
    let length = get_length(&original);  // &original creates a reference
    println!("5. Length of '{}' is {}", original, length);  // original is still valid

    // Example 6: Mutable borrowing
    let mut mutable_string = String::from("Mutable");
    println!("6. Before: {}", mutable_string);
    add_text(&mut mutable_string);  // Pass mutable reference
    println!("6. After: {}", mutable_string);

    // Example 7: Slices (another form of borrowing)
    let text = String::from("Hello, world!");
    let slice = &text[0..5];  // Borrow a slice
    println!("7. Slice: {}", slice);
}

fn process_string(s: String) {
    println!("2. Processing string: {}", s);
    // s goes out of scope here and is dropped
}

fn process_integer(i: i32) {
    println!("3. Processing integer: {}", i);
    // i is copied, so the original remains valid
}

fn process_and_return(s: String) -> String {
    println!("4. Processing and returning: {}", s);
    s  // Return the string, transferring ownership back
}

fn get_length(s: &String) -> usize {
    // s is a reference, so it doesn't take ownership
    s.len()
}

fn add_text(s: &mut String) {
    // s is a mutable reference
    s.push_str(" + modified");
}