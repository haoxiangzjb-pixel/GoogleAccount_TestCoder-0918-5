import strutils, random, times

# Inicializar el generador de números aleatorios
randomize()

# Cadenas de ejemplo para nombre completo
let firstName = "juan"
let lastName = "pérez"

# Formatear el nombre completo (capitalizar primera letra de cada nombre)
let formattedFirstName = capitalizeAscii(firstName)
let formattedLastName = capitalizeAscii(lastName)
let fullName = formattedFirstName & " " & formattedLastName

echo "Nombre formateado: " & fullName

# Generar un nombre de archivo aleatorio
let timestamp = $getTime().toUnix()
let randomNum = rand(1000..9999)
let fileName = "nombre_" & timestamp & "_" & $randomNum & ".txt"

# Guardar el nombre formateado en el archivo
let filePath = "/workspace/" & fileName
writeFile(filePath, fullName)

echo "Archivo guardado como: " & fileName
