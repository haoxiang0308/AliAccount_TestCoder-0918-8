#include <iostream>
#include <string>

// Base class
class Animal {
protected:
    std::string name;
    int age;

public:
    // Constructor
    Animal(const std::string& n, int a) : name(n), age(a) {
        std::cout << "Animal constructor called for " << name << std::endl;
    }

    // Virtual destructor
    virtual ~Animal() {
        std::cout << "Animal destructor called for " << name << std::endl;
    }

    // Virtual function that can be overridden
    virtual void makeSound() const {
        std::cout << name << " makes a sound." << std::endl;
    }

    // Regular member function
    void eat() const {
        std::cout << name << " is eating." << std::endl;
    }

    // Getter functions
    std::string getName() const { return name; }
    int getAge() const { return age; }
};

// Derived class
class Dog : public Animal {
private:
    std::string breed;

public:
    // Constructor calling base class constructor
    Dog(const std::string& n, int a, const std::string& b) 
        : Animal(n, a), breed(b) {
        std::cout << "Dog constructor called for " << name << std::endl;
    }

    // Destructor
    ~Dog() {
        std::cout << "Dog destructor called for " << name << std::endl;
    }

    // Override the virtual function
    void makeSound() const override {
        std::cout << name << " barks: Woof! Woof!" << std::endl;
    }

    // Additional function specific to Dog
    void wagTail() const {
        std::cout << name << " wags its tail." << std::endl;
    }

    // Getter for breed
    std::string getBreed() const { return breed; }
};

// Another derived class to show multiple inheritance from the same base
class Cat : public Animal {
private:
    bool isIndoor;

public:
    // Constructor calling base class constructor
    Cat(const std::string& n, int a, bool indoor) 
        : Animal(n, a), isIndoor(indoor) {
        std::cout << "Cat constructor called for " << name << std::endl;
    }

    // Destructor
    ~Cat() {
        std::cout << "Cat destructor called for " << name << std::endl;
    }

    // Override the virtual function
    void makeSound() const override {
        std::cout << name << " meows: Meow! Meow!" << std::endl;
    }

    // Additional function specific to Cat
    void purr() const {
        std::cout << name << " purrs contentedly." << std::endl;
    }

    // Getter for isIndoor
    bool getIsIndoor() const { return isIndoor; }
};

// Example usage
int main() {
    std::cout << "Creating a Dog object:" << std::endl;
    Dog dog("Buddy", 3, "Golden Retriever");
    
    std::cout << "\nCreating a Cat object:" << std::endl;
    Cat cat("Whiskers", 2, true);

    std::cout << "\nDemonstrating polymorphism:" << std::endl;
    Animal* animals[] = {&dog, &cat};
    
    for (int i = 0; i < 2; i++) {
        animals[i]->makeSound();  // Calls the appropriate overridden method
        animals[i]->eat();        // Calls the base class method
        std::cout << std::endl;
    }

    // Calling derived class specific methods
    std::cout << "Dog-specific methods:" << std::endl;
    dog.wagTail();
    std::cout << "Breed: " << dog.getBreed() << std::endl;

    std::cout << "\nCat-specific methods:" << std::endl;
    cat.purr();
    std::cout << "Indoor cat: " << (cat.getIsIndoor() ? "Yes" : "No") << std::endl;

    return 0;
}