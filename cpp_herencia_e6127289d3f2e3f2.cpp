#include <iostream>
#include <string>

// Classe base
class Animal {
protected:
    std::string nome;
    int idade;

public:
    // Construtor
    Animal(std::string n, int i) : nome(n), idade(i) {
        std::cout << "Animal '" << nome << "' foi criado." << std::endl;
    }

    // Destrutor virtual (importante para polimorfismo)
    virtual ~Animal() {
        std::cout << "Animal '" << nome << "' foi destruído." << std::endl;
    }

    // Método virtual que pode ser sobrescrito
    virtual void fazerSom() const {
        std::cout << nome << " faz um som genérico." << std::endl;
    }

    // Método para informar dados do animal
    void informar() const {
        std::cout << "Nome: " << nome << ", Idade: " << idade << " anos" << std::endl;
    }

    // Getter para o nome
    std::string getNome() const {
        return nome;
    }
};

// Classe derivada de Animal
class Cachorro : public Animal {
private:
    std::string raca;

public:
    // Construtor da classe derivada
    Cachorro(std::string n, int i, std::string r) : Animal(n, i), raca(r) {
        std::cout << "Cachorro '" << nome << "' da raça " << raca << " foi criado." << std::endl;
    }

    // Destrutor
    ~Cachorro() override {
        std::cout << "Cachorro '" << nome << "' foi destruído." << std::endl;
    }

    // Sobrescrita do método fazerSom
    void fazerSom() const override {
        std::cout << nome << " late: Au Au!" << std::endl;
    }

    // Método específico da classe Cachorro
    void buscarObjeto() const {
        std::cout << nome << " está buscando o objeto!" << std::endl;
    }
};

// Outra classe derivada de Animal
class Gato : public Animal {
private:
    bool temBigode;

public:
    // Construtor da classe derivada
    Gato(std::string n, int i, bool bigode) : Animal(n, i), temBigode(bigode) {
        std::cout << "Gato '" << nome << "' foi criado." << std::endl;
    }

    // Destrutor
    ~Gato() override {
        std::cout << "Gato '" << nome << "' foi destruído." << std::endl;
    }

    // Sobrescrita do método fazerSom
    void fazerSom() const override {
        std::cout << nome << " mia: Miau!" << std::endl;
    }

    // Método específico da classe Gato
    void arranharMovel() const {
        std::cout << nome << " está arranhando o móvel!" << std::endl;
    }
};

int main() {
    std::cout << "=== Demonstração de Herança em C++ ===" << std::endl << std::endl;

    // Criando objetos
    Animal* animais[3];
    
    animais[0] = new Cachorro("Rex", 3, "Pastor Alemão");
    animais[1] = new Gato("Felix", 2, true);
    animais[2] = new Cachorro("Luna", 1, "Golden Retriever");

    std::cout << std::endl << "=== Informações dos Animais ===" << std::endl;
    
    // Usando polimorfismo
    for (int i = 0; i < 3; i++) {
        animais[i]->informar();
        animais[i]->fazerSom();
        
        // Downcast para acessar métodos específicos
        if (Cachorro* cachorro = dynamic_cast<Cachorro*>(animais[i])) {
            cachorro->buscarObjeto();
        } else if (Gato* gato = dynamic_cast<Gato*>(animais[i])) {
            gato->arranharMovel();
        }
        std::cout << std::endl;
    }

    // Limpando memória (chama os destrutores corretamente)
    std::cout << "=== Limpando memória ===" << std::endl;
    for (int i = 0; i < 3; i++) {
        delete animais[i];
    }

    return 0;
}
