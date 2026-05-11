class Animal
  def speak
    "Some generic animal sound"
  end
end

class Dog < Animal
  def speak
    "Woof! Woof!"
  end
end

# Exemplo de uso
animal = Animal.new
dog = Dog.new

puts animal.speak # Saída: Some generic animal sound
puts dog.speak    # Saída: Woof! Woof!
