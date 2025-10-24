fun filterStrings(stringList: List<String>, filterCondition: (String) -> Boolean): List<String> {
    return stringList.filter(filterCondition)
}

// Example usage:
fun main() {
    val strings = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Filter strings that start with 'a'
    val filtered = filterStrings(strings) { it.startsWith('a') }
    println("Strings starting with 'a': $filtered")
    
    // Filter strings with length greater than 5
    val longStrings = filterStrings(strings) { it.length > 5 }
    println("Strings with length > 5: $longStrings")
}