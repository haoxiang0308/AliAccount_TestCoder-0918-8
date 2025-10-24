/**
 * Функция для фильтрации списка строк по заданному предикату
 * @param strings Список строк для фильтрации
 * @param predicate Функция-предикат для определения, какие строки оставить
 * @return Отфильтрованный список строк
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter { predicate(it) }
}

// Пример использования
fun main() {
    val originalList = listOf("hello", "world", "kotlin", "programming", "filter")
    
    // Фильтруем строки, оставляя только те, что длиннее 5 символов
    val filteredList = filterStrings(originalList) { it.length > 5 }
    println("Оригинальный список: $originalList")
    println("Отфильтрованный список (длина > 5): $filteredList")
    
    // Фильтруем строки, оставляя только те, что начинаются с 'k'
    val filteredByK = filterStrings(originalList) { it.startsWith('k') }
    println("Отфильтрованный список (начинается с 'k'): $filteredByK")
}