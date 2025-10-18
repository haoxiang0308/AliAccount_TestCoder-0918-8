#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <chrono>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    // 使用当前时间作为随机种子
    auto seed = std::chrono::high_resolution_clock::now().time_since_epoch().count();
    std::mt19937 gen(seed);
    std::uniform_int_distribution<> dis(0, 999999);
    
    int random_num = dis(gen);
    return "swap_result_" + std::to_string(random_num) + extension;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
std::string save_swap_result(T& a, T& b) {
    // 交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 将结果保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "a = " << a << "\n";
        file << "b = " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
        return filename;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
        return "";
    }
}

// 重载版本：如果不想在保存前交换值，只是保存当前值
template<typename T>
std::string save_current_values(T& a, T& b, const std::string& prefix = "values") {
    std::string filename = generate_random_filename(".txt");
    
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Current values:\n";
        file << "a = " << a << "\n";
        file << "b = " << b << "\n";
        file.close();
        std::cout << prefix << " saved to file: " << filename << std::endl;
        return filename;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
        return "";
    }
}

int main() {
    // 示例：使用整数
    int x = 10, y = 20;
    std::cout << "Before swap (int): x = " << x << ", y = " << y << std::endl;
    save_current_values(x, y, "Original int values");
    std::string filename1 = save_swap_result(x, y);
    std::cout << "After swap (int): x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 示例：使用浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap (double): a = " << a << ", b = " << b << std::endl;
    save_current_values(a, b, "Original double values");
    std::string filename2 = save_swap_result(a, b);
    std::cout << "After swap (double): a = " << a << ", b = " << b << std::endl << std::endl;
    
    // 示例：使用字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap (string): str1 = " << str1 << ", str2 = " << str2 << std::endl;
    save_current_values(str1, str2, "Original string values");
    std::string filename3 = save_swap_result(str1, str2);
    std::cout << "After swap (string): str1 = " << str1 << ", str2 = " << str2 << std::endl << std::endl;
    
    return 0;
}