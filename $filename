// Замыкание Groovy для фильтрации списка
def filterClosure = { list, condition ->
    return list.findAll(condition)
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
println "Четные числа: ${evenNumbers}"

def greaterThanFive = filterClosure(numbers) { it > 5 }
println "Числа больше 5: ${greaterThanFive}"

// Также можно использовать для фильтрации строк
def words = ["apple", "banana", "cherry", "date"]
def longWords = filterClosure(words) { it.length() > 5 }
println "Слова длиннее 5 символов: ${longWords}"
