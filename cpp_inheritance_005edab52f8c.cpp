#include <iostream>
#include <string>

// Classe base: Animal
class Animal {
protected:
    std::string nome;
    int idade;

public:
    // Construtor da classe base
    Animal(std::string n, int i) : nome(n), idade(i) {}

    // Método virtual que pode ser sobrescrito
    virtual void fazerSom() {
        std::cout << "O animal está fazendo um som." << std::endl;
    }

    // Método comum a todos os animais
    void informar() {
        std::cout << "Nome: " << nome << ", Idade: " << idade << " anos" << std::endl;
    }

    // Destrutor virtual para garantir limpeza correta em herança
    virtual ~Animal() {
        std::cout << "Destrutor de Animal chamado." << std::endl;
    }
};

// Classe derivada: Cachorro (herda de Animal)
class Cachorro : public Animal {
private:
    std::string raca;

public:
    // Construtor da classe derivada
    Cachorro(std::string n, int i, std::string r) : Animal(n, i), raca(r) {}

    // Sobrescrita do método fazerSom (polimorfismo)
    void fazerSom() override {
        std::cout << "O cachorro está latindo: Au Au!" << std::endl;
    }

    // Método específico da classe Cachorro
    void buscarObjeto() {
        std::cout << nome << " está buscando o objeto!" << std::endl;
    }

    // Destrutor da classe derivada
    ~Cachorro() override {
        std::cout << "Destrutor de Cachorro chamado." << std::endl;
    }
};

// Classe derivada: Gato (também herda de Animal)
class Gato : public Animal {
private:
    bool temBigode;

public:
    // Construtor da classe derivada
    Gato(std::string n, int i, bool b) : Animal(n, i), temBigode(b) {}

    // Sobrescrita do método fazerSom
    void fazerSom() override {
        std::cout << "O gato está miando: Miau!" << std::endl;
    }

    // Método específico da classe Gato
    void arranharMovel() {
        std::cout << nome << " está arranhando o móvel!" << std::endl;
    }

    // Destrutor da classe derivada
    ~Gato() override {
        std::cout << "Destrutor de Gato chamado." << std::endl;
    }
};

int main() {
    // Criando objetos das classes derivadas
    Cachorro rex("Rex", 5, "Labrador");
    Gato garfield("Garfield", 3, true);

    std::cout << "=== Informações dos Animais ===" << std::endl;
    
    // Usando métodos da classe base
    rex.informar();
    rex.fazerSom();      // Chama o método sobrescrito de Cachorro
    rex.buscarObjeto();  // Chama método específico de Cachorro

    std::cout << std::endl;

    garfield.informar();
    garfield.fazerSom();      // Chama o método sobrescrito de Gato
    garfield.arranharMovel(); // Chama método específico de Gato

    std::cout << std::endl;
    std::cout << "=== Polimorfismo com ponteiro da classe base ===" << std::endl;

    // Demonstrando polimorfismo
    Animal* animais[2] = {&rex, &garfield};
    
    for (int i = 0; i < 2; i++) {
        animais[i]->fazerSom();  // Cada animal faz seu próprio som
    }

    return 0;
}
