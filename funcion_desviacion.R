# Función para calcular la desviación estándar
calcular_desviacion <- function(datos) {
  if (is.numeric(datos) && length(datos) > 1) {
    desviacion <- sd(datos)
    return(desviacion)
  } else {
    stop("El vector debe ser numérico y contener al menos dos elementos.")
  }
}

# Ejemplo de uso
datos_ejemplo <- c(10, 12, 8, 15, 9, 11, 13)
resultado <- calcular_desviacion(datos_ejemplo)
cat("La desviación estándar es:", resultado, "\n")