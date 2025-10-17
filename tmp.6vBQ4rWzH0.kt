/**
 * Функция для фильтрации списка строк по заданному критерию
 * @param strings Список строк для фильтрации
 * @param filterCriteria Критерий фильтрации - строка, которую должны содержать отфильтрованные строки
 * @return Отфильтрованный список строк
 */
fun filterStrings(strings: List<String>, filterCriteria: String): List<String> {
    return strings.filter { it.contains(filterCriteria, ignoreCase = true) }
}

// Пример использования
fun main() {
    val stringList = listOf("Hello", "World", "Kotlin", "Programming", "hello world")
    val filtered = filterStrings(stringList, "hello")
    println("Отфильтрованные строки: $filtered")
}