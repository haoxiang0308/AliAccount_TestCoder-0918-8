fun filterStrings(inputList: List<String>): List<String> {
    return inputList.filter { it.length > 3 }
}

fun main() {
    val strings = listOf("a", "bb", "ccc", "dddd", "eeeee")
    val filtered = filterStrings(strings)
    println(filtered) // Выведет: [dddd, eeeee]
}