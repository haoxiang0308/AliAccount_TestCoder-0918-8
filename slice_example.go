package main

import (
	"fmt"
)

func main() {
	// Crear un slice vacío de enteros
	var numeros []int

	// Agregar elementos al slice usando append
	numeros = append(numeros, 10)
	numeros = append(numeros, 20)
	numeros = append(numeros, 30)
	numeros = append(numeros, 40)
	numeros = append(numeros, 50)

	// Imprimir los elementos del slice
	fmt.Println("Elementos en el slice:")
	for i, num := range numeros {
		fmt.Printf("Índice %d: %d\n", i, num)
	}

	// Mostrar la longitud y capacidad del slice
	fmt.Printf("\nLongitud del slice: %d\n", len(numeros))
	fmt.Printf("Capacidad del slice: %d\n", cap(numeros))

	// Agregar múltiples elementos a la vez
	masNumeros := []int{60, 70, 80}
	numeros = append(numeros, masNumeros...)

	fmt.Println("\nSlice después de agregar más elementos:")
	fmt.Println(numeros)
}