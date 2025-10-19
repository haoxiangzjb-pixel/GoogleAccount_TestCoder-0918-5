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
bool saveSwapResultToFile(T& a, T& b, const std::string& description = "") {
    // 交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFilename(".txt");
    
    // 打开文件进行写入
    std::ofstream file(filename);
    if (!file.is_open()) {
        std::cerr << "无法创建文件: " << filename << std::endl;
        return false;
    }
    
    // 写入交换后的值
    file << "交换结果:\n";
    if (!description.empty()) {
        file << "描述: " << description << "\n";
    }
    file << "第一个变量: " << a << "\n";
    file << "第二个变量: " << b << "\n";
    
    file.close();
    
    std::cout << "交换结果已保存到文件: " << filename << std::endl;
    return true;
}

int main() {
    // 示例1：整数交换
    int x = 10, y = 20;
    std::cout << "交换前 - x: " << x << ", y: " << y << std::endl;
    saveSwapResultToFile(x, y, "整数交换示例");
    std::cout << "交换后 - x: " << x << ", y: " << y << std::endl << std::endl;
    
    // 示例2：浮点数交换
    double a = 3.14, b = 2.71;
    std::cout << "交换前 - a: " << a << ", b: " << b << std::endl;
    saveSwapResultToFile(a, b, "浮点数交换示例");
    std::cout << "交换后 - a: " << a << ", b: " << b << std::endl << std::endl;
    
    // 示例3：字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "交换前 - str1: " << str1 << ", str2: " << str2 << std::endl;
    saveSwapResultToFile(str1, str2, "字符串交换示例");
    std::cout << "交换后 - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    return 0;
}