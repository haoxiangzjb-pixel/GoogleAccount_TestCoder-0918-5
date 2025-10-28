#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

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
    std::uniform_int_distribution<> dis(10000, 99999);
    
    // 使用时间戳加上随机数来生成唯一文件名
    auto time_now = std::time(nullptr);
    std::string filename = "swap_data_" + std::to_string(time_now) + "_" + std::to_string(dis(gen)) + extension;
    
    return filename;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwappedValuesToFile(T& a, T& b, const std::string& description = "Values") {
    // 先交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFilename(".txt");
    
    // 保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << description << " after swap:\n";
        file << "First value: " << a << "\n";
        file << "Second value: " << b << "\n";
        file.close();
        std::cout << "Swapped values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 示例和测试函数
int main() {
    std::cout << "C++ Template Swap Function with File Saving\n";
    std::cout << "============================================\n\n";
    
    // 测试整数
    int int_a = 10, int_b = 20;
    std::cout << "Before swap (integers): a = " << int_a << ", b = " << int_b << std::endl;
    saveSwappedValuesToFile(int_a, int_b, "Integer values");
    std::cout << "After swap function (integers): a = " << int_a << ", b = " << int_b << "\n\n";
    
    // 测试浮点数
    double double_a = 3.14, double_b = 2.71;
    std::cout << "Before swap (doubles): a = " << double_a << ", b = " << double_b << std::endl;
    saveSwappedValuesToFile(double_a, double_b, "Double values");
    std::cout << "After swap function (doubles): a = " << double_a << ", b = " << double_b << "\n\n";
    
    // 测试字符串
    std::string str_a = "Hello", str_b = "World";
    std::cout << "Before swap (strings): a = " << str_a << ", b = " << str_b << std::endl;
    saveSwappedValuesToFile(str_a, str_b, "String values");
    std::cout << "After swap function (strings): a = " << str_a << ", b = " << str_b << "\n\n";
    
    return 0;
}