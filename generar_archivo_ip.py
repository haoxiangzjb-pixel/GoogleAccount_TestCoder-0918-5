import random
import string

def generar_nombre_aleatorio(prefijo="ip_publica_", longitud=8, sufijo=".txt"):
    """Genera un nombre de archivo aleatorio."""
    caracteres = string.ascii_lowercase + string.digits
    parte_aleatoria = ''.join(random.choice(caracteres) for _ in range(longitud))
    return f"{prefijo}{parte_aleatoria}{sufijo}"

def guardar_ip_en_archivo(nombre_archivo, ip_publica):
    """Guarda la IP pública en el archivo especificado."""
    with open(nombre_archivo, 'w') as archivo:
        archivo.write(ip_publica)
    print(f"IP pública '{ip_publica}' guardada en '{nombre_archivo}'")

# IP pública simulada (en un caso real, esto podría provenir de una variable o recurso)
ip_publica = "192.0.2.1"

# Generar nombre de archivo aleatorio
nombre_archivo = generar_nombre_aleatorio()

# Guardar la IP en el archivo
guardar_ip_en_archivo(nombre_archivo, ip_publica)