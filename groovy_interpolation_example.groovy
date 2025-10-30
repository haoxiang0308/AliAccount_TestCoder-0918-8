#!/usr/bin/env groovy

// Variables para la interpolación
def name = "Juan"
def age = 30
def city = "Madrid"
def hobby = "leer"

// Ejemplos de cadenas interpoladas en Groovy
println "Hola, me llamo ${name} y tengo ${age} años."
println "Vivo en ${city} y me gusta ${hobby}."
println "${name} tiene ${age} años y disfruta ${hobby} en ${city}."
println "Hoy es un buen día para ${hobby}, ¿no crees ${name}?"

// Ejemplo con expresiones
def birthYear = 2025 - age
println "${name} nació aproximadamente en ${birthYear}."

// Ejemplo con colecciones
def favoriteFoods = ["pizza", "sushi", "pasta"]
println "A ${name} le gustan ${favoriteFoods.join(', ')}."