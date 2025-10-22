fun filterStrings(stringList: List<String>): List<String> {
    return stringList.filter { it.isNotEmpty() && it.length > 3 }
}

fun main() {
    val testList = listOf("hello", "", "hi", "world", "a", "test", "")
    val filtered = filterStrings(testList)
    println("Original: $testList")
    println("Filtered: $filtered")
}