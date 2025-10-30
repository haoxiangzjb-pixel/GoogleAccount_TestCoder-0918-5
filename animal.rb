# Classe base (superclasse)
class Animal
  def initialize(nome)
    @nome = nome
  end

  def fazer_som
    "O animal faz um som"
  end

  def apresentar
    "Olá, eu sou #{@nome}"
  end
end

# Classe derivada (subclasse) com herança
class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)  # Chamando o construtor da classe pai
    @raca = raca
  end

  # Sobrescrita do método fazer_som
  def fazer_som
    "O cachorro late: Au au!"
  end

  # Método adicional específico da subclasse
  def mostrar_raca
    "A raça do cachorro é #{@raca}"
  end
end

# Exemplo de uso
cachorro = Cachorro.new("Rex", "Golden Retriever")
puts cachorro.apresentar
puts cachorro.fazer_som
puts cachorro.mostrar_raca