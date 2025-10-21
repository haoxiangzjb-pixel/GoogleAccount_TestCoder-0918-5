fun filterStrings(list: List<String>, predicate: (String) -> Boolean): List<String> {
    return list.filter(predicate)
}

// Пример использования
fun main() {
    val strings = listOf("hello", "world", "kotlin", "programming", "code")
    val filtered = filterStrings(strings) { it.length > 5 }
    println("Filtered strings: $filtered")
    
    val startsWithK = filterStrings(strings) { it.startsWith("k", ignoreCase = true) }
    println("Strings starting with 'k': $startsWithK")
}