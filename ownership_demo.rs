// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1的所有权已经转移
    println!("s2: {}", s2);

    // 2. 函数所有权转移
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错，因为s3的所有权已经转移

    let x = 5;
    make_copy(x);  // x是Copy类型，值被复制而不是移动
    println!("x is still valid: {}", x);  // 这行可以正常执行

    // 3. 返回值所有权
    let s4 = gives_ownership();  // 函数返回值的所有权转移给s4
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5);  // 所有权转移后又返回
    println!("s4: {}, s6: {}", s4, s6);

    // 4. 引用和借用
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 传递引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len);

    // 5. 可变引用
    let mut s8 = String::from("hello");
    change(&mut s8);  // 可变引用
    println!("s8 after change: {}", s8);
}

fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但i32实现了Copy trait，所以不会被移动
}

fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string  // 返回值的所有权转移给调用者
}

fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 接收所有权，然后返回所有权给调用者
}

fn calculate_length(s: &String) -> usize {
    s.len()  // 通过引用访问值，不获取所有权
}  // 引用离开作用域，但不丢弃引用指向的值

fn change(some_string: &mut String) {
    some_string.push_str(", world");  // 通过可变引用修改值
}