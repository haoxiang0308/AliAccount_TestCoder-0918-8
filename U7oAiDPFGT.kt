fun filterStrings(stringList: List<String>): List<String> {
    return stringList.filter { it.length > 3 }
}

// Пример использования
fun main() {
    val strings = listOf("hi", "hello", "cat", "kotlin", "a", "world")
    val filteredStrings = filterStrings(strings)
    println("Original: $strings")
    println("Filtered: $filteredStrings")
}