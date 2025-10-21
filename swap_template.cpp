#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::ostringstream oss;
    oss << "swap_result_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
bool save_swap_result(T& a, T& b, const std::string& description = "") {
    // 交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 打开文件进行写入
    std::ofstream file(filename);
    if (!file.is_open()) {
        std::cerr << "无法创建文件: " << filename << std::endl;
        return false;
    }
    
    // 写入描述信息（如果提供）
    if (!description.empty()) {
        file << "Description: " << description << std::endl;
    }
    
    // 写入交换后的值
    file << "After swap:" << std::endl;
    file << "Value 1: " << a << std::endl;
    file << "Value 2: " << b << std::endl;
    
    file.close();
    
    std::cout << "交换结果已保存到文件: " << filename << std::endl;
    return true;
}

// 示例用法
int main() {
    // 示例1: 整数交换
    int x = 10, y = 20;
    std::cout << "原始值: x = " << x << ", y = " << y << std::endl;
    save_swap_result(x, y, "Integer swap example");
    std::cout << "交换后: x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 示例2: 浮点数交换
    double a = 3.14, b = 2.71;
    std::cout << "原始值: a = " << a << ", b = " << b << std::endl;
    save_swap_result(a, b, "Double swap example");
    std::cout << "交换后: a = " << a << ", b = " << b << std::endl << std::endl;
    
    // 示例3: 字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "原始值: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    save_swap_result(str1, str2, "String swap example");
    std::cout << "交换后: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}