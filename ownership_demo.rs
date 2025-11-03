// Rust所有权概念演示
fn main() {
    // 1. 基本所有权转移
    let s1 = String::from("hello");
    let s2 = s1; // 所有权从s1转移到s2，s1不再有效
    
    // println!("{}", s1); // 这行会报错，因为s1的所有权已经转移
    println!("s2: {}", s2);
    
    // 2. 克隆避免所有权转移
    let s3 = String::from("world");
    let s4 = s3.clone(); // 创建一个全新的副本，s3和s4都有效
    println!("s3: {}, s4: {}", s3, s4);
    
    // 3. 函数参数的所有权
    let s5 = String::from("ownership");
    takes_ownership(s5); // s5的所有权转移到函数内
    
    // println!("{}", s5); // 这行会报错，因为s5的所有权已经转移
    
    let x = 5;
    makes_copy(x); // x是Copy类型，值被复制而不是移动
    println!("x is still available: {}", x); // x仍然可用
    
    // 4. 返回值的所有权
    let s6 = gives_ownership(); // 函数返回值的所有权转移给s6
    println!("s6: {}", s6);
    
    let s7 = String::from("returned");
    let s8 = takes_and_gives_back(s7); // s7的所有权转移给函数，函数返回值的所有权转移给s8
    println!("s8: {}", s8);
    
    // 5. 引用和借用
    let s9 = String::from("hello");
    let len = calculate_length(&s9); // 使用引用，不转移所有权
    println!("The length of '{}' is {}.", s9, len); // s9仍然有效
    
    // 6. 可变引用
    let mut s10 = String::from("hello");
    change(&mut s10); // 使用可变引用修改值
    println!("s10 after change: {}", s10);
}

fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
} // some_string在这里离开作用域，被丢弃

fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
} // some_integer在这里离开作用域，但i32实现了Copy，所以不会被丢弃

fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // 将所有权返回给调用者
}

fn takes_and_gives_back(a_string: String) -> String {
    a_string // 接收所有权，然后返回所有权
}

fn calculate_length(s: &String) -> usize {
    s.len() // 使用引用，不获取所有权
} // 引用离开作用域，但不丢弃引用指向的值

fn change(some_string: &mut String) {
    some_string.push_str(", world"); // 修改引用指向的值
}