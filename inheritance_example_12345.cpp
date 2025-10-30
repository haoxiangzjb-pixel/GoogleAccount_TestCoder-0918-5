#include <iostream>
#include <string>

// Base class
class Animal {
protected:
    std::string name;
    int age;

public:
    // Constructor
    Animal(std::string n, int a) : name(n), age(a) {
        std::cout << "Animal constructor called for " << name << std::endl;
    }

    // Virtual function to be overridden
    virtual void makeSound() {
        std::cout << name << " makes a sound." << std::endl;
    }

    // Base class method
    void eat() {
        std::cout << name << " is eating." << std::endl;
    }

    // Destructor
    virtual ~Animal() {
        std::cout << "Animal destructor called for " << name << std::endl;
    }
};

// Derived class
class Dog : public Animal {
private:
    std::string breed;

public:
    // Constructor calling base class constructor
    Dog(std::string n, int a, std::string b) : Animal(n, a), breed(b) {
        std::cout << "Dog constructor called for " << name << std::endl;
    }

    // Override the base class method
    void makeSound() override {
        std::cout << name << " the " << breed << " barks: Woof! Woof!" << std::endl;
    }

    // Additional method specific to Dog
    void wagTail() {
        std::cout << name << " wags tail." << std::endl;
    }

    // Destructor
    ~Dog() {
        std::cout << "Dog destructor called for " << name << std::endl;
    }
};

// Another derived class to demonstrate polymorphism
class Cat : public Animal {
private:
    std::string color;

public:
    // Constructor calling base class constructor
    Cat(std::string n, int a, std::string c) : Animal(n, a), color(c) {
        std::cout << "Cat constructor called for " << name << std::endl;
    }

    // Override the base class method
    void makeSound() override {
        std::cout << name << " the " << color << " cat meows: Meow! Meow!" << std::endl;
    }

    // Additional method specific to Cat
    void purr() {
        std::cout << name << " purrs contentedly." << std::endl;
    }

    // Destructor
    ~Cat() {
        std::cout << "Cat destructor called for " << name << std::endl;
    }
};

int main() {
    std::cout << "=== Creating base class object ===" << std::endl;
    Animal* animal = new Animal("Generic Animal", 5);
    animal->makeSound();
    animal->eat();

    std::cout << "\n=== Creating derived class objects ===" << std::endl;
    
    Dog* dog = new Dog("Buddy", 3, "Golden Retriever");
    dog->makeSound();  // Calls overridden method
    dog->eat();        // Calls inherited method
    dog->wagTail();    // Calls derived class method

    std::cout << "\n";
    
    Cat* cat = new Cat("Whiskers", 2, "Orange");
    cat->makeSound();  // Calls overridden method
    cat->eat();        // Calls inherited method
    cat->purr();       // Calls derived class method

    std::cout << "\n=== Demonstrating polymorphism ===" << std::endl;
    Animal* animals[] = {new Dog("Max", 4, "Labrador"), new Cat("Luna", 1, "Black")};
    
    for (int i = 0; i < 2; i++) {
        animals[i]->makeSound();  // Calls appropriate overridden method
        animals[i]->eat();        // Calls inherited method
    }

    std::cout << "\n=== Cleaning up memory ===" << std::endl;
    delete animal;
    delete dog;
    delete cat;
    delete animals[0];
    delete animals[1];

    return 0;
}