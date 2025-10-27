// Rust所有权概念演示

fn main() {
    // 1. 基本的所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1; // 所有权从s1转移到s2，s1不再有效
    
    // println!("{}", s1); // 这行会报错，因为s1的所有权已经转移
    println!("s2 = {}", s2);

    // 2. 克隆（深拷贝）避免所有权转移
    println!("\n=== 克隆避免所有权转移 ===");
    let s3 = String::from("world");
    let s4 = s3.clone(); // 创建s3的深拷贝，s3和s4各自拥有独立的数据
    
    println!("s3 = {}, s4 = {}", s3, s4);

    // 3. 函数参数的所有权
    println!("\n=== 函数参数的所有权 ===");
    let s5 = String::from("hello");
    take_ownership(s5); // s5的所有权转移到函数内部
    // println!("{}", s5); // 这行会报错，因为s5的所有权已经转移
    
    let x = 5;
    make_copy(x); // 对于Copy类型（如整数），会进行复制而不是移动
    println!("x is still available: {}", x); // x仍然可用

    // 4. 函数返回值的所有权
    println!("\n=== 函数返回值的所有权 ===");
    let s6 = gives_ownership(); // 函数返回值的所有权转移给s6
    let s7 = String::from("test");
    let s8 = takes_and_gives_back(s7); // s7的所有权转移给函数，然后返回值的所有权转移给s8
    println!("s6 = {}, s8 = {}", s6, s8);

    // 5. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s9 = String::from("hello");
    let len = calculate_length(&s9); // 通过引用借用s9，不转移所有权
    println!("The length of '{}' is {}.", s9, len);

    // 6. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s10 = String::from("hello");
    println!("Before change: {}", s10);
    change(&mut s10); // 通过可变引用修改字符串
    println!("After change: {}", s10);
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在此函数结束时被丢弃，所有权也随之结束
}

// 对于Copy类型的值，会被复制而不是移动
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在此函数结束时被丢弃，但因为是Copy类型，原始值不受影响
}

// 函数返回值并转移所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // 返回值的所有权转移给调用者
}

// 函数接收所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 接收所有权并返回给调用者
}

// 使用引用计算长度（借用）
fn calculate_length(s: &String) -> usize {
    s.len() // 不获取所有权，只借用
}

// 修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world"); // 修改借用的字符串
}