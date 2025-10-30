package main

import "fmt"

func main() {
	// Crear un slice vacío
	mySlice := []int{}

	// Agregar elementos al slice usando append
	mySlice = append(mySlice, 1)
	mySlice = append(mySlice, 2)
	mySlice = append(mySlice, 3)
	mySlice = append(mySlice, 4, 5, 6) // Agregar múltiples elementos

	// Imprimir el slice resultante
	fmt.Println("Slice después de agregar elementos:", mySlice)
}