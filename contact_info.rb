#!/usr/bin/env ruby

# Crear un hash con información de contacto
contact_info = {
  nombre: "Juan Pérez",
  correo: "juan.perez@example.com",
  telefono: "555-1234",
  direccion: "Calle Falsa 123, Ciudad"
}

# Generar un nombre de archivo aleatorio
random_filename = "contact_#{rand(1000000)}.txt"

# Guardar el hash en el archivo
File.open(random_filename, 'w') do |file|
  file.write("Información de Contacto:\n")
  contact_info.each do |key, value|
    file.write("#{key}: #{value}\n")
  end
end

puts "Información de contacto guardada en: #{random_filename}"