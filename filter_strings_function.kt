fun filterStrings(stringList: List<String>, filterCondition: (String) -> Boolean): List<String> {
    return stringList.filter(filterCondition)
}

// Example usage:
fun main() {
    val strings = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Filter strings that have length greater than 5
    val filteredByLength = filterStrings(strings) { it.length > 5 }
    println("Strings with length > 5: $filteredByLength")
    
    // Filter strings that start with 'a' or 'b'
    val filteredByPrefix = filterStrings(strings) { it.startsWith('a') || it.startsWith('b') }
    println("Strings starting with 'a' or 'b': $filteredByPrefix")
    
    // Filter strings that contain the letter 'e'
    val filteredByContent = filterStrings(strings) { it.contains('e') }
    println("Strings containing 'e': $filteredByContent")
}