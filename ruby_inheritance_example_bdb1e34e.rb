class Animal
  def speak
    'Some sound'
  end
end

class Dog < Animal
  def speak
    'Woof!'
  end
end

# Exemplo de uso
animal = Animal.new
dog = Dog.new

puts animal.speak  # Output: Some sound
puts dog.speak     # Output: Woof!
