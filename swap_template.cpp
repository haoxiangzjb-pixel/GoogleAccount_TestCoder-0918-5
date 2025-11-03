#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

// 模板函数：交换两个变量的值
template<typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名的函数
std::string generateRandomFileName(const std::string& extension = ".txt") {
    // 使用当前时间作为随机数种子
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    
    // 创建基于时间戳和随机数的文件名
    auto now = std::time(nullptr);
    std::string filename = "swap_" + std::to_string(now) + "_" + std::to_string(dis(gen)) + extension;
    
    return filename;
}

// 将交换操作保存到随机命名的文件中
template<typename T>
void swapAndSave(T& a, T& b, const std::string& variableNameA = "a", const std::string& variableNameB = "b") {
    std::cout << "Before swap: " << variableNameA << " = " << a << ", " << variableNameB << " = " << b << std::endl;
    
    // 执行交换
    swap(a, b);
    
    std::cout << "After swap: " << variableNameA << " = " << a << ", " << variableNameB << " = " << b << std::endl;
    
    // 生成随机文件名
    std::string filename = generateRandomFileName(".txt");
    
    // 将交换结果保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swap Operation Log\n";
        file << "==================\n";
        file << "Variable 1 (" << variableNameA << "): " << a << "\n";
        file << "Variable 2 (" << variableNameB << "): " << b << "\n";
        std::time_t now = std::time(nullptr);
        file << "Swap completed at: " << std::ctime(&now);
        file.close();
        
        std::cout << "Swap operation saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 示例用法
int main() {
    // 测试整数交换
    int x = 10, y = 20;
    std::cout << "Testing integer swap:\n";
    swapAndSave(x, y, "x", "y");
    
    std::cout << "\n";
    
    // 测试浮点数交换
    double a = 3.14, b = 2.71;
    std::cout << "Testing double swap:\n";
    swapAndSave(a, b, "a", "b");
    
    std::cout << "\n";
    
    // 测试字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Testing string swap:\n";
    swapAndSave(str1, str2, "str1", "str2");
    
    return 0;
}