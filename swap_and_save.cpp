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
    
    std::stringstream ss;
    ss << "random_" << dis(gen) << extension;
    return ss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
bool save_swapped_values(T& a, T& b, const std::string& prefix = "") {
    // 首先交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 如果提供了前缀，则使用前缀
    if (!prefix.empty()) {
        std::random_device rd;
        std::mt19937 gen(rd());
        std::uniform_int_distribution<> dis(100000, 999999);
        std::stringstream ss;
        ss << prefix << "_" << dis(gen) << ".txt";
        filename = ss.str();
    }
    
    // 打开文件并写入交换后的值
    std::ofstream file(filename);
    if (!file.is_open()) {
        std::cerr << "无法创建文件: " << filename << std::endl;
        return false;
    }
    
    file << "交换后的值:" << std::endl;
    file << "a = " << a << std::endl;
    file << "b = " << b << std::endl;
    
    file.close();
    
    std::cout << "值已交换并保存到文件: " << filename << std::endl;
    return true;
}

// 示例用法
int main() {
    // 测试整数
    int x = 10, y = 20;
    std::cout << "交换前: x = " << x << ", y = " << y << std::endl;
    save_swapped_values(x, y, "integers");
    std::cout << "交换后: x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 测试浮点数
    double a = 3.14, b = 2.71;
    std::cout << "交换前: a = " << a << ", b = " << b << std::endl;
    save_swapped_values(a, b, "doubles");
    std::cout << "交换后: a = " << a << ", b = " << b << std::endl << std::endl;
    
    // 测试字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "交换前: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    save_swapped_values(str1, str2, "strings");
    std::cout << "交换后: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}