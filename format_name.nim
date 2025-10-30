import std/strutils
import std/random
import std/os

# Función para generar un nombre de archivo aleatorio
proc generateRandomFilename(): string =
  let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
  var filename = ""
  for i in 0..9:  # Genera un nombre de 10 caracteres
    filename.add(chars[rand(chars.high)])
  filename.add(".txt")
  return filename

# Función para formatear un nombre completo
proc formatFullName(firstName, lastName: string): string =
  # Eliminar espacios en blanco al inicio y final, y capitalizar
  let formattedFirstName = firstName.strip.capitalizeAscii
  let formattedLastName = lastName.strip.capitalizeAscii
  return formattedFirstName & " " & formattedLastName

proc main() =
  # Nombre completo de ejemplo
  let firstName = " juan "
  let lastName = " pÉREZ "
  
  # Formatear el nombre completo
  let fullName = formatFullName(firstName, lastName)
  echo "Nombre formateado: ", fullName
  
  # Generar nombre de archivo aleatorio
  let filename = generateRandomFilename()
  echo "Nombre del archivo: ", filename
  
  # Guardar el nombre formateado en el archivo
  writeFile(filename, fullName)
  echo "Nombre guardado en el archivo: ", getCurrentDir() / filename

main()