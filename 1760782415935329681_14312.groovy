// Замыкание для фильтрации списка, оставляющее только элементы больше 5
def filterClosure = { item -> item > 5 }

// Пример использования
def numbers = [1, 3, 5, 7, 9, 2, 4, 6, 8, 10]
def filteredNumbers = numbers.findAll(filterClosure)

println "Оригинальный список: $numbers"
println "Отфильтрованный список: $filteredNumbers"