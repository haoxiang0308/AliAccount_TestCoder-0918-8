// Groovy closure for filtering a list - Random filename version
def filterEvenNumbers = { list ->
    return list.findAll { it % 2 == 0 }
}

// Example usage:
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterEvenNumbers(numbers)
println "Original list: ${numbers}"
println "Filtered even numbers: ${evenNumbers}"

// More generic filter closure that accepts a condition
def genericFilter = { list, condition ->
    return list.findAll(condition)
}

// Example of using the generic filter
def greaterThanFive = genericFilter(numbers) { it > 5 }
println "Numbers greater than 5: ${greaterThanFive}"

// Another example with strings
def words = ["apple", "banana", "cherry", "date", "elderberry"]
def longWords = genericFilter(words) { it.length() > 5 }
println "Words with more than 5 characters: ${longWords}"