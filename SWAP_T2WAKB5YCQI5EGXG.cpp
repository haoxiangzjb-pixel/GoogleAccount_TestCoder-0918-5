#include <iostream>

template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

int main() {
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    swapValues(x, y);
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;
    
    double dx = 3.14, dy = 2.71;
    std::cout << "Before swap: dx = " << dx << ", dy = " << dy << std::endl;
    swapValues(dx, dy);
    std::cout << "After swap: dx = " << dx << ", dy = " << dy << std::endl;
    
    return 0;
}
