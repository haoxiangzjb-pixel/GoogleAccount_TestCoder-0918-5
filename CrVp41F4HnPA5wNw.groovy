#!/usr/bin/env groovy

// Variables para la interpolación
def nombre = "Juan"
def apellido = "Pérez"
def edad = 30
def ciudad = "Madrid"

// Usando cadenas interpoladas en Groovy
def mensaje1 = "Hola, me llamo ${nombre} ${apellido} y tengo ${edad} años."
def mensaje2 = "Vivo en la ciudad de ${ciudad}."
def mensaje3 = "${nombre} tiene ${edad} años y vive en ${ciudad}."

println mensaje1
println mensaje2
println mensaje3

// Ejemplo adicional con expresiones
def resultado = "La suma de 5 + 3 es igual a ${5 + 3}"
println resultado

// Ejemplo con una lista
def frutas = ["manzana", "plátano", "naranja"]
def listaFrutas = "Mis frutas favoritas son: ${frutas.join(', ')}"
println listaFrutas