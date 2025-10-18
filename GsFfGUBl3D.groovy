#!/usr/bin/env groovy

// Define a sample list
def items = ['apple', 'banana', 'cherry', 'date', 'elderberry']

// Iterate over the list and print each item
items.each { item ->
    println item
}

// Alternative iteration methods:
println "\nUsing for loop:"
for (item in items) {
    println item
}

println "\nUsing traditional for loop:"
for (int i = 0; i < items.size(); i++) {
    println items[i]
}
