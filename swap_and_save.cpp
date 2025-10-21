#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFilename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999); // 生成5位随机数
    
    std::stringstream ss;
    ss << "random_file_" << dis(gen) << extension;
    return ss.str();
}

// 将两个值保存到随机命名的文件中
template<typename T>
std::string saveValuesToFile(const T& a, const T& b) {
    std::string filename = generateRandomFilename(".txt");
    
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Value 1: " << a << std::endl;
        file << "Value 2: " << b << std::endl;
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
        return filename;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
        return "";
    }
}

// 主函数演示
int main() {
    // 测试整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    
    swapValues(x, y);
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;
    
    // 保存交换后的值到随机文件
    std::string filename = saveValuesToFile(x, y);
    
    // 测试字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "\nBefore swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    swapValues(str1, str2);
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    // 保存交换后的字符串到另一个随机文件
    std::string filename2 = saveValuesToFile(str1, str2);
    
    // 测试浮点数
    double d1 = 3.14, d2 = 2.71;
    std::cout << "\nBefore swap: d1 = " << d1 << ", d2 = " << d2 << std::endl;
    
    swapValues(d1, d2);
    std::cout << "After swap: d1 = " << d1 << ", d2 = " << d2 << std::endl;
    
    // 保存交换后的浮点数到另一个随机文件
    std::string filename3 = saveValuesToFile(d1, d2);
    
    return 0;
}