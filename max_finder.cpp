#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

std::string generateRandomFilename() {
    // Generate a random filename
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::string filename = "result_";
    
    // Use time as seed for random number generator
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    // Add 10 random characters to the filename
    for (int i = 0; i < 10; ++i) {
        filename += charset[dis(gen)];
    }
    
    filename += ".txt";
    return filename;
}

int findMax(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::runtime_error("Array is empty");
    }
    
    int maxVal = arr[0];
    for (int num : arr) {
        if (num > maxVal) {
            maxVal = num;
        }
    }
    return maxVal;
}

int main() {
    // Example array - you can modify this as needed
    std::vector<int> numbers = {3, 7, 2, 9, 1, 5, 8, 4, 6, 10, -2, 15, 12};
    
    std::cout << "Array elements: ";
    for (int num : numbers) {
        std::cout << num << " ";
    }
    std::cout << std::endl;
    
    try {
        int maxNumber = findMax(numbers);
        std::cout << "Maximum number in the array: " << maxNumber << std::endl;
        
        // Generate random filename
        std::string filename = generateRandomFilename();
        
        // Write the maximum number to the file
        std::ofstream outFile(filename);
        if (outFile.is_open()) {
            outFile << maxNumber;
            outFile.close();
            std::cout << "Maximum number saved to file: " << filename << std::endl;
        } else {
            std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
            return 1;
        }
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
}