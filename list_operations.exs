# Crear una lista de números del 1 al 20
lista = Enum.to_list(1..20)
IO.puts("Lista original: #{inspect(lista)}")

# Filtrar los números pares
pares = Enum.filter(lista, fn x -> rem(x, 2) == 0 end)
IO.puts("Números pares: #{inspect(pares)}")

# Mapear los números pares a sus cuadrados
cuadrados = Enum.map(pares, fn x -> x * x end)
IO.puts("Cuadrados de los pares: #{inspect(cuadrados)}")

# Generar un nombre de archivo aleatorio
nombre_aleatorio = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
nombre_archivo = "resultado_#{nombre_aleatorio}.txt"

# Guardar el resultado en el archivo
contenido = """
Lista original: #{inspect(lista)}
Números pares (filtrado): #{inspect(pares)}
Cuadrados de los pares (mapeo): #{inspect(cuadrados)}
"""

File.write!(nombre_archivo, contenido)
IO.puts("\nResultado guardado en: #{nombre_archivo}")
