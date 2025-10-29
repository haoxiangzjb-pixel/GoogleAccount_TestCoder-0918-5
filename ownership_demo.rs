// Rust所有权概念演示
fn main() {
    // 1. 基本所有权转移
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1的所有权已经被转移
    println!("s2: {}", s2);

    // 2. 函数参数的所有权转移
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错，因为s3的所有权已经被转移

    // 3. 返回值的所有权转移
    let s4 = give_ownership();
    println!("Returned string: {}", s4);

    // 4. 引用和借用
    let s5 = String::from("Rust");
    let len = calculate_length(&s5);  // 传递引用，不转移所有权
    println!("The length of '{}' is {}", s5, len);  // s5仍然有效

    // 5. 可变引用
    let mut s6 = String::from("Hello");
    change(&mut s6);  // 传递可变引用
    println!("Changed string: {}", s6);

    // 6. 悬垂引用示例（被注释，因为这会产生编译错误）
    // let reference_to_nothing = dangle();
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("Took ownership of: {}", some_string);
}  // some_string在这里离开作用域并被丢弃

// 函数返回值转移所有权
fn give_ownership() -> String {
    String::from("Hello from function")
}  // 返回值的所有权转移给调用者

// 函数使用引用（借用），不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // s是引用，不拥有值，所以不会在离开作用域时被丢弃
}

// 函数修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}  // 引用离开作用域，但不释放内存

// 演示悬垂引用（此函数不会编译通过）
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s  // s在函数结束时被丢弃，返回悬垂引用
// }