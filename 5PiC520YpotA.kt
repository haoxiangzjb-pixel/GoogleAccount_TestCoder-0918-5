/**
 * Filters a list of strings based on a given condition
 * @param stringList The list of strings to filter
 * @param filterCondition A lambda function that determines if an element should be included
 * @return A new list containing only elements that match the filter condition
 */
fun filterStrings(stringList: List<String>, filterCondition: (String) -> Boolean): List<String> {
    return stringList.filter(filterCondition)
}

// Alternative implementation with multiple filter options
fun filterStringsByCriteria(
    stringList: List<String>, 
    minLength: Int = 0,
    maxLength: Int = Int.MAX_VALUE,
    startsWith: String? = null,
    endsWith: String? = null,
    contains: String? = null
): List<String> {
    return stringList.filter { str ->
        str.length >= minLength &&
        str.length <= maxLength &&
        (startsWith == null || str.startsWith(startsWith)) &&
        (endsWith == null || str.endsWith(endsWith)) &&
        (contains == null || str.contains(contains))
    }
}

// Example usage:
fun main() {
    val fruits = listOf("apple", "apricot", "banana", "cherry", "date", "elderberry", "fig", "grape")
    
    // Using the basic filter function
    val longFruits = filterStrings(fruits) { it.length > 5 }
    println("Fruits with more than 5 characters: $longFruits")
    
    // Using the criteria-based filter function
    val aFruits = filterStringsByCriteria(
        stringList = fruits,
        startsWith = "a",
        minLength = 5
    )
    println("Fruits starting with 'a' and length >= 5: $aFruits")
    
    // Filter strings containing specific substring
    val eFruits = filterStringsByCriteria(
        stringList = fruits,
        contains = "e"
    )
    println("Fruits containing 'e': $eFruits")
}