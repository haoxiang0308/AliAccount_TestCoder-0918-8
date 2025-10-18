#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

std::string generateRandomFileName() {
    // Generate a random filename with a .txt extension
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::string result = "max_result_";
    
    // Use time as seed for random number generator
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    // Add 10 random characters to the filename
    for (int i = 0; i < 10; ++i) {
        result += charset[dis(gen)];
    }
    
    result += ".txt";
    return result;
}

int findMaxInArray(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::invalid_argument("Array is empty");
    }
    
    int max = arr[0];
    for (size_t i = 1; i < arr.size(); ++i) {
        if (arr[i] > max) {
            max = arr[i];
        }
    }
    return max;
}

int main() {
    // Example array - you can modify this as needed
    std::vector<int> numbers = {3, 7, 2, 9, 1, 5, 8, 4, 6, 10, -2, 15, 12};
    
    try {
        // Find the maximum value in the array
        int maxValue = findMaxInArray(numbers);
        
        // Generate a random filename
        std::string fileName = generateRandomFileName();
        
        // Write the maximum value to the file
        std::ofstream outFile(fileName);
        if (outFile.is_open()) {
            outFile << "Maximum value in the array: " << maxValue << std::endl;
            outFile << "Array elements: ";
            for (size_t i = 0; i < numbers.size(); ++i) {
                outFile << numbers[i];
                if (i < numbers.size() - 1) {
                    outFile << ", ";
                }
            }
            outFile << std::endl;
            outFile.close();
            
            std::cout << "Maximum value " << maxValue << " found and saved to " << fileName << std::endl;
        } else {
            std::cerr << "Error: Could not open file " << fileName << " for writing." << std::endl;
            return 1;
        }
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
}