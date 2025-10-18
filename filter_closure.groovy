// Замыкание для фильтрации списка
def filterClosure = { list ->
    return list.findAll { element ->
        // Пример условия: фильтрация элементов больше 5
        element > 5
    }
}

// Пример использования
def numbers = [1, 3, 7, 8, 2, 9, 4, 10]
def filteredNumbers = filterClosure(numbers)
println "Оригинальный список: ${numbers}"
println "Отфильтрованный список (элементы > 5): ${filteredNumbers}"

// Возвращаем замыкание для возможного повторного использования
return filterClosure