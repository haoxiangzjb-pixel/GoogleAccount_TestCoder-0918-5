#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// C++模板函数用于交换两个变量的值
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
    std::uniform_int_distribution<> dis(0, 255);
    
    std::stringstream ss;
    ss << "random_file_";
    
    // 生成一个8位的十六进制随机数作为文件名的一部分
    for(int i = 0; i < 8; i++) {
        ss << std::hex << dis(gen);
    }
    ss << extension;
    
    return ss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwappedValuesToFile(T& a, T& b, const std::string& prefix = "") {
    // 先交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFilename(".txt");
    
    // 创建并写入文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swapped values:\n";
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        if (!prefix.empty()) {
            file << "Prefix: " << prefix << "\n";
        }
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

int main() {
    // 示例：使用整数
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    saveSwappedValuesToFile(x, y, "integer_example");
    std::cout << "After swap - x: " << x << ", y: " << y << std::endl;
    
    std::cout << std::endl;
    
    // 示例：使用字符串
    std::string str1 = "Hello";
    std::string str2 = "World";
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    saveSwappedValuesToFile(str1, str2, "string_example");
    std::cout << "After swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    std::cout << std::endl;
    
    // 示例：使用浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap - a: " << a << ", b: " << b << std::endl;
    saveSwappedValuesToFile(a, b, "double_example");
    std::cout << "After swap - a: " << a << ", b: " << b << std::endl;
    
    return 0;
}