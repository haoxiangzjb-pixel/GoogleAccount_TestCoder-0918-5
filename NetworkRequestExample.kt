import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import kotlin.system.exitProcess

fun main() = runBlocking {
    println("发起网络请求示例...")
    
    try {
        // 使用协程发起网络请求
        val result = async(Dispatchers.IO) {
            performNetworkRequest("https://httpbin.org/get")
        }
        
        val response = result.await()
        println("响应内容: $response")
        
        // 将响应保存到文件
        val randomFileName = "network_response_${System.currentTimeMillis()}.kt"
        saveToFile(randomFileName, response)
        println("响应已保存到文件: $randomFileName")
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}

suspend fun performNetworkRequest(urlString: String): String = withContext(Dispatchers.IO) {
    try {
        val url = URL(urlString)
        val connection = url.openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.connectTimeout = 5000
        connection.readTimeout = 5000
        
        val responseCode = connection.responseCode
        println("响应状态码: $responseCode")
        
        val response = StringBuilder()
        val reader = BufferedReader(InputStreamReader(connection.inputStream))
        reader.use { it ->
            var line: String?
            while (it.readLine().also { line = it } != null) {
                response.append(line).append("\n")
            }
        }
        
        connection.disconnect()
        response.toString()
    } catch (e: Exception) {
        "网络请求失败: ${e.message}"
    }
}

fun saveToFile(fileName: String, content: String) {
    // 保存响应内容到.kt文件
    val escapedContent = content.replace("\"", "\\\"").replace("\n", "\\n")
    val fileContent = """
        /*
         * 网络请求响应内容
         * 生成时间: ${'$'}{java.util.Date()}
         */
        
        fun getNetworkResponse(): String {
            return "$escapedContent"
        }
        
        fun main() {
            println("网络响应内容:")
            println(getNetworkResponse())
        }
    """.trimIndent()
    
    java.io.File(fileName).writeText(fileContent)
}