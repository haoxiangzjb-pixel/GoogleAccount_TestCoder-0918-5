#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

std::string generateRandomFileName() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::string fileName = "result_";
    
    // Use current time as seed
    std::srand(static_cast<unsigned int>(std::time(0)));
    
    // Generate 10 random characters
    for (int i = 0; i < 10; ++i) {
        fileName += charset[std::rand() % charset.length()];
    }
    
    fileName += ".txt";
    return fileName;
}

int main() {
    // Define an array of integers
    std::vector<int> arr = {3, 7, 2, 9, 1, 8, 4, 6, 5};
    
    // Find the maximum element
    int maxElement = *std::max_element(arr.begin(), arr.end());
    
    // Generate a random file name
    std::string fileName = generateRandomFileName();
    
    // Write the maximum element to the file
    std::ofstream outFile(fileName);
    if (outFile.is_open()) {
        outFile << "Maximum number in the array: " << maxElement << std::endl;
        outFile.close();
        std::cout << "Maximum number " << maxElement << " has been written to file: " << fileName << std::endl;
    } else {
        std::cerr << "Unable to create file: " << fileName << std::endl;
        return 1;
    }
    
    return 0;
}