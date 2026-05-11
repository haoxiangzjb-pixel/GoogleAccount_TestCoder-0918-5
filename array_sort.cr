# Crear un array con números desordenados
array = [5, 2, 9, 1, 7, 3, 8, 4, 6]

# Ordenar el array
sorted_array = array.sort

# Generar un nombre de archivo aleatorio
random_suffix = Random.new.hex(16)
filename = "array_#{random_suffix}.txt"

# Guardar el array ordenado en el archivo
File.open(filename, "w") do |file|
  sorted_array.each do |element|
    file.puts element
  end
end

puts "Array ordenado guardado en: #{filename}"
puts "Contenido del array: #{sorted_array}"
