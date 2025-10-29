fun filterStringsStartingWithA(inputList: List<String>): List<String> {
    return inputList.filter { it.startsWith('A') }
}

fun main() {
    val testList = listOf("Apple", "Banana", "Avocado", "Cherry", "Apricot", "Blueberry")
    val filteredList = filterStringsStartingWithA(testList)
    println("Original list: $testList")
    println("Filtered list (starting with 'A'): $filteredList")
}