#include <iostream>
#include <string>
#include <random>

// 模板函数：交换两个变量的值
template <typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFilename(const std::string& extension = ".cpp") {
    const char charset[] = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";
    const size_t filenameLength = 10;
    
    static std::random_device rd;
    static std::mt19937 generator(rd());
    std::uniform_int_distribution<> distribution(0, sizeof(charset) - 2);
    
    std::string filename;
    for (size_t i = 0; i < filenameLength; ++i) {
        filename += charset[distribution(generator)];
    }
    
    return filename + extension;
}

int main() {
    // 测试整数交换
    int x = 10, y = 20;
    std::cout << "交换前: x = " << x << ", y = " << y << std::endl;
    swap(x, y);
    std::cout << "交换后: x = " << x << ", y = " << y << std::endl;
    
    // 测试浮点数交换
    double a = 3.14, b = 2.71;
    std::cout << "\n交换前: a = " << a << ", b = " << b << std::endl;
    swap(a, b);
    std::cout << "交换后: a = " << a << ", b = " << b << std::endl;
    
    // 测试字符串交换
    std::string s1 = "Hello", s2 = "World";
    std::cout << "\n交换前: s1 = " << s1 << ", s2 = " << s2 << std::endl;
    swap(s1, s2);
    std::cout << "交换后: s1 = " << s1 << ", s2 = " << s2 << std::endl;
    
    // 生成随机文件名并保存代码
    std::string randomFilename = generateRandomFilename(".cpp");
    std::cout << "\n随机生成的文件名: " << randomFilename << std::endl;
    
    // 创建并写入文件
    std::ofstream file(randomFilename);
    if (file.is_open()) {
        file << "#include <iostream>\n\n";
        file << "// 模板函数：交换两个变量的值\ntemplate <typename T>\nvoid swap(T& a, T& b) {\n    T temp = a;\n    a = b;\n    b = temp;\n}\n\nint main() {\n    int x = 10, y = 20;\n    std::cout << \"交换前: x = \" << x << \", y = \" << y << std::endl;\n    swap(x, y);\n    std::cout << \"交换后: x = \" << x << \", y = \" << y << std::endl;\n    return 0;\n}\n";
        file.close();
        std::cout << "代码已保存到文件: " << randomFilename << std::endl;
    } else {
        std::cerr << "无法创建文件!" << std::endl;
        return 1;
    }
    
    return 0;
}