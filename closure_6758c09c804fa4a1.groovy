// Замыкание Groovy для фильтрации списка
def filterClosure = { List list, Closure condition ->
    return list.findAll(condition)
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
def greaterThanFive = filterClosure(numbers) { it > 5 }

println "Исходный список: ${numbers}"
println "Чётные числа: ${evenNumbers}"
println "Числа больше 5: ${greaterThanFive}"
