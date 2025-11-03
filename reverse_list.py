import random
import string

def reverse_list_and_save(lst):
    """
    Invierte una lista y la guarda en un archivo con nombre aleatorio.
    
    Args:
        lst: Lista a invertir
    
    Returns:
        str: Nombre del archivo donde se guardó la lista invertida
    """
    # Invertir la lista
    reversed_lst = lst[::-1]
    
    # Generar un nombre de archivo aleatorio
    filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.txt'
    
    # Guardar la lista invertida en el archivo
    with open(filename, 'w') as f:
        f.write(str(reversed_lst))
    
    return filename

# Ejemplo de uso
if __name__ == "__main__":
    example_list = [1, 2, 3, 4, 5]
    saved_file = reverse_list_and_save(example_list)
    print(f"Lista original: {example_list}")
    print(f"Lista invertida guardada en: {saved_file}")