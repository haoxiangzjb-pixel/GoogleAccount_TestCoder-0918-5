#!/usr/bin/env groovy

// Variables para la interpolación
def nombre = "Juan"
def edad = 30
def ciudad = "Madrid"
def saldo = 1234.56

// Cadenas interpoladas en Groovy
println "Hola, me llamo ${nombre}"
println "Tengo ${edad} años"
println "Vivo en ${ciudad}"
println "Mi saldo es de ${saldo} euros"

// Interpolación en expresiones más complejas
def resultado = "${nombre} tiene ${edad} años y vive en ${ciudad}"
println resultado

// Interpolación con operaciones
println "El doble de mi edad es ${edad * 2}"
println "En 5 años tendré ${edad + 5} años"

// Interpolación en cadenas multilínea
def mensaje = """
Datos personales:
- Nombre: ${nombre}
- Edad: ${edad}
- Ciudad: ${ciudad}
- Saldo: ${saldo} euros
"""
println mensaje