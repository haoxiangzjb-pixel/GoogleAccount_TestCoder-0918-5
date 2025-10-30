#include <iostream>
#include <string>

// Base class
class Animal {
protected:
    std::string name;
    int age;

public:
    // Constructor
    Animal(std::string animalName, int animalAge) : name(animalName), age(animalAge) {}

    // Virtual function to be overridden by derived classes
    virtual void makeSound() {
        std::cout << name << " makes a sound." << std::endl;
    }

    // Function to display animal info
    void displayInfo() {
        std::cout << "Name: " << name << ", Age: " << age << " years" << std::endl;
    }

    // Virtual destructor
    virtual ~Animal() {
        std::cout << name << " the animal is being destroyed." << std::endl;
    }
};

// Derived class
class Dog : public Animal {
private:
    std::string breed;

public:
    // Constructor for derived class
    Dog(std::string animalName, int animalAge, std::string dogBreed) 
        : Animal(animalName, animalAge), breed(dogBreed) {}

    // Override the makeSound function
    void makeSound() override {
        std::cout << name << " the dog barks: Woof! Woof!" << std::endl;
    }

    // Additional function specific to Dog class
    void showBreed() {
        std::cout << name << " is a " << breed << " breed." << std::endl;
    }

    // Destructor for derived class
    ~Dog() {
        std::cout << name << " the dog is being destroyed." << std::endl;
    }
};

int main() {
    // Create an instance of the derived class
    Dog myDog("Buddy", 3, "Golden Retriever");

    // Call functions from base class
    myDog.displayInfo();

    // Call overridden function from derived class
    myDog.makeSound();

    // Call function specific to derived class
    myDog.showBreed();

    return 0;
}