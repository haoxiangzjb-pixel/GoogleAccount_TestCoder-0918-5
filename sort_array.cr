# Crear un array de números
array = [5, 2, 9, 1, 7, 3, 8, 4, 6]

puts "Array original: #{array}"

# Ordenar el array
sorted_array = array.sort

puts "Array ordenado: #{sorted_array}"

# Generar un nombre de archivo aleatorio
random_name = Random.new.hex(8)
filename = "array_#{random_name}.txt"

# Guardar el array ordenado en el archivo
File.write(filename, sorted_array.join("\n"))

puts "Array guardado en: #{filename}"
