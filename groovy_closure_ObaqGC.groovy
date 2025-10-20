def filterClosure = { list -> list.findAll { it > 5 } }

// Пример использования
def numbers = [1, 3, 7, 2, 9, 4, 8, 6]
def filteredNumbers = filterClosure(numbers)
println 'Original list: ' + numbers
println 'Filtered list (items > 5): ' + filteredNumbers
