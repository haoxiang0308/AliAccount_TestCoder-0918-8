// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1的所有权已经被转移
    println!("s2 = {}", s2);

    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错，因为s3的所有权已经被转移

    let x = 5;
    make_copy(x);  // 对于Copy类型，会进行复制而不是移动
    println!("x = {} (仍然可用)", x);  // x仍然可用，因为整数实现了Copy trait

    // 3. 返回值的所有权
    println!("\n=== 返回值的所有权 ===");
    let s4 = gives_ownership();  // 函数返回值的所有权转移给s4
    let s5 = String::from("test");
    let s6 = takes_and_gives_back(s5);  // 所有权先转移给函数，再返回
    println!("s4 = {}, s6 = {}", s4, s6);
    
    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 传递引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len);  // s7仍然可用

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("After change: {}", s8);
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("函数内部接收到: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// Copy类型的值会被复制，原值仍然可用
fn make_copy(some_integer: i32) {
    println!("函数内部接收到: {}", some_integer);
    // some_integer是Copy类型，会被复制，不会转移所有权
}

// 函数返回值的所有权转移给调用者
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string  // 返回值的所有权转移给调用者
}

// 函数接收一个String的所有权，然后返回该所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回传入的值，所有权转移给调用者
}

// 使用引用计算长度，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // 通过引用访问值，不获取所有权
}  // 引用s离开作用域，但不释放引用的值

// 修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");  // 通过可变引用修改值
}