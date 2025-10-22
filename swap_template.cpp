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
    std::uniform_int_distribution<> dis(10000, 99999);
    
    std::ostringstream oss;
    oss << "random_file_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到文件
template<typename T>
bool save_swap_result_to_file(T a, T b, const std::string& filename) {
    std::ofstream file(filename);
    if (!file.is_open()) {
        return false;
    }
    
    // 交换值
    swap_values(a, b);
    
    // 写入文件
    file << "After swap:" << std::endl;
    file << "First value: " << a << std::endl;
    file << "Second value: " << b << std::endl;
    
    file.close();
    return true;
}

int main() {
    // 示例：交换整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    std::cout << "Generated random filename: " << filename << std::endl;
    
    // 交换并保存到文件
    if (save_swap_result_to_file(x, y, filename)) {
        std::cout << "Swap result saved to file: " << filename << std::endl;
        std::cout << "After swap: x = " << x << ", y = " << y << std::endl;
    } else {
        std::cout << "Failed to save to file." << std::endl;
        return 1;
    }
    
    // 示例：交换字符串
    std::string str1 = "Hello";
    std::string str2 = "World";
    std::string filename2 = generate_random_filename(".txt");
    
    std::cout << "\nString example:" << std::endl;
    std::cout << "Before swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    if (save_swap_result_to_file(str1, str2, filename2)) {
        std::cout << "String swap result saved to file: " << filename2 << std::endl;
        std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    } else {
        std::cout << "Failed to save string swap to file." << std::endl;
        return 1;
    }
    
    // 示例：交换浮点数
    double d1 = 3.14, d2 = 2.71;
    std::string filename3 = generate_random_filename(".txt");
    
    std::cout << "\nDouble example:" << std::endl;
    std::cout << "Before swap: d1 = " << d1 << ", d2 = " << d2 << std::endl;
    
    if (save_swap_result_to_file(d1, d2, filename3)) {
        std::cout << "Double swap result saved to file: " << filename3 << std::endl;
        std::cout << "After swap: d1 = " << d1 << ", d2 = " << d2 << std::endl;
    } else {
        std::cout << "Failed to save double swap to file." << std::endl;
        return 1;
    }
    
    return 0;
}