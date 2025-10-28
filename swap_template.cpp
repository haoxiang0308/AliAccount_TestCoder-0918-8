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
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::ostringstream oss;
    oss << "swap_result_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
bool saveSwapResult(T& a, T& b, const std::string& filename) {
    std::ofstream file(filename);
    if (!file.is_open()) {
        return false;
    }
    
    file << "After swap:" << std::endl;
    file << "Value 1: " << a << std::endl;
    file << "Value 2: " << b << std::endl;
    
    file.close();
    return true;
}

// 重载版本，同时完成交换和保存
template<typename T>
bool swapAndSave(T& a, T& b) {
    swapValues(a, b);  // 先交换值
    
    std::string filename = generateRandomFilename();
    return saveSwapResult(a, b, filename);
}

int main() {
    // 测试整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    
    // 交换并保存到随机文件
    if (swapAndSave(x, y)) {
        std::cout << "After swap: x = " << x << ", y = " << y << std::endl;
        std::cout << "Values saved to random file." << std::endl;
    } else {
        std::cout << "Failed to save to file." << std::endl;
    }
    
    // 测试浮点数
    double a = 3.14, b = 2.71;
    std::cout << "\nBefore swap: a = " << a << ", b = " << b << std::endl;
    
    if (swapAndSave(a, b)) {
        std::cout << "After swap: a = " << a << ", b = " << b << std::endl;
        std::cout << "Values saved to random file." << std::endl;
    } else {
        std::cout << "Failed to save to file." << std::endl;
    }
    
    // 测试字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "\nBefore swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    if (swapAndSave(str1, str2)) {
        std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
        std::cout << "Values saved to random file." << std::endl;
    } else {
        std::cout << "Failed to save to file." << std::endl;
    }
    
    return 0;
}