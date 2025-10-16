#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <chrono>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    // 使用当前时间作为种子
    auto seed = std::chrono::high_resolution_clock::now().time_since_epoch().count();
    std::mt19937 generator(seed);
    
    // 生成随机数
    std::uniform_int_distribution<int> distribution(100000, 999999);
    int randomNum = distribution(generator);
    
    return "swap_output_" + std::to_string(randomNum) + extension;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwapToFile(T& a, T& b, const std::string& filename) {
    // 先交换值
    swapValues(a, b);
    
    // 保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "Value a: " << a << "\n";
        file << "Value b: " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

// 重载版本，允许先交换再保存，而不直接在函数内交换
template<typename T>
void saveValuesToFile(const T& a, const T& b, const std::string& filename) {
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Current values:\n";
        file << "Value a: " << a << "\n";
        file << "Value b: " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

int main() {
    // 示例：交换整数
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    
    std::string filename1 = generateRandomFileName(".txt");
    saveValuesToFile(x, y, filename1); // 保存交换前的值
    
    swapValues(x, y); // 执行交换
    std::cout << "After swap - x: " << x << ", y: " << y << std::endl;
    
    std::string filename2 = generateRandomFileName(".txt");
    saveValuesToFile(x, y, filename2); // 保存交换后的值
    
    // 示例：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "\nBefore swap - a: " << a << ", b: " << b << std::endl;
    
    swapValues(a, b);
    std::cout << "After swap - a: " << a << ", b: " << b << std::endl;
    
    std::string filename3 = generateRandomFileName(".txt");
    saveValuesToFile(a, b, filename3); // 保存交换后的浮点数值
    
    // 示例：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "\nBefore swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    swapValues(str1, str2);
    std::cout << "After swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    std::string filename4 = generateRandomFileName(".txt");
    saveValuesToFile(str1, str2, filename4); // 保存交换后的字符串值
    
    return 0;
}