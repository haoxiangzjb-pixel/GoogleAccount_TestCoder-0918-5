#include <iostream>
#include <string>

// Classe Base
class Animal {
protected:
    std::string nome;
    int idade;

public:
    Animal(const std::string& n, int i) : nome(n), idade(i) {}

    void fazerSom() {
        std::cout << nome << " está fazendo um som.\n";
    }

    void exibirInfo() {
        std::cout << "Nome: " << nome << ", Idade: " << idade << "\n";
    }
};

// Classe Derivada
class Cachorro : public Animal {
private:
    std::string raca;

public:
    Cachorro(const std::string& n, int i, const std::string& r) 
        : Animal(n, i), raca(r) {}

    void fazerSom() {
        std::cout << nome << " (cachorro da raça " << raca << ") está latindo: Au au!\n";
    }

    void correr() {
        std::cout << nome << " está correndo!\n";
    }
};

int main() {
    // Objeto da classe base
    Animal generic("Animal Genérico", 3);
    generic.exibirInfo();
    generic.fazerSom();

    std::cout << "\n---\n\n";

    // Objeto da classe derivada
    Cachorro dog("Rex", 5, "Pastor Alemão");
    dog.exibirInfo();
    dog.fazerSom();
    dog.correr();

    return 0;
}
