# Rust Ownership Demo

This project contains a Rust program that demonstrates the concept of ownership, which is a fundamental feature of the Rust programming language.

## About the Code

The `ownership_demo.rs` file demonstrates several key aspects of Rust's ownership system:

1. **Basic ownership transfer** - Shows how values are moved between variables
2. **Ownership with functions** - Demonstrates how ownership is transferred when passing values to functions
3. **Returning values and ownership** - Shows how functions can return ownership
4. **References and borrowing** - Explains how to use references to avoid taking ownership
5. **Borrowing rules** - Demonstrates Rust's rules for mutable and immutable references

## How to Run

To run this code, you need to have Rust installed on your system. If you don't have Rust installed, follow these steps:

1. Install Rust using rustup:
   ```bash
   curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
   ```

2. Once installed, compile and run the code:
   ```bash
   rustc ownership_demo.rs
   ./ownership_demo
   ```

Alternatively, if you have Cargo (Rust's package manager and build system):
   ```bash
   # Create a new project
   cargo new ownership_demo
   cd ownership_demo
   
   # Replace the contents of src/main.rs with our code
   # Then run:
   cargo run
   ```

## Expected Output

When you run the program, you should see output similar to:
```
=== Rust Ownership Demo ===

1. Basic Ownership Transfer:
Original string: hello
s2: hello
s1 is no longer valid after move

2. Ownership with Functions:
Before function call: world
Function received ownership of: world
Before function call: 5
After function call: x is still 5

3. Returning Values and Ownership:
Received ownership of: Hello from function
Original s5: test
Returned string: test

4. References and Borrowing:
The length of 'Hello' is 5.
Before mutation: Hello
After mutation: Hello, world!

5. Borrowing Rules:
r1: Hello, r2: Hello (multiple immutable refs allowed)
r3: Hello (mutable ref - exclusive access)
```

## Key Concepts Demonstrated

- **Ownership**: Each value in Rust has a variable that's called its owner
- **Move semantics**: When assigning a value to another variable or passing to a function, ownership is transferred
- **Borrowing**: Using references (&) to access values without taking ownership
- **Mutable references**: How to modify data through mutable references (&mut)
- **Borrowing rules**: At any given time, you can have either one mutable reference or any number of immutable references