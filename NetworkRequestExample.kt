import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

class NetworkRequestExample {
    suspend fun fetchDataFromApi(): String = withContext(Dispatchers.IO) {
        try {
            val url = URL("https://jsonplaceholder.typicode.com/posts/1")
            val connection = url.openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.setRequestProperty("Content-Type", "application/json")

            val response = StringBuilder()
            val reader = BufferedReader(InputStreamReader(connection.inputStream))
            var line: String?
            
            while (reader.readLine().also { line = it } != null) {
                response.append(line)
            }
            reader.close()
            
            connection.disconnect()
            response.toString()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }

    suspend fun performNetworkRequest() {
        println("发起网络请求...")
        val result = fetchDataFromApi()
        println("响应结果: $result")
    }
}

// 示例用法
fun main() = runBlocking {
    val example = NetworkRequestExample()
    example.performNetworkRequest()
}