import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.engine.cio.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

fun main() = runBlocking {
    // 创建HTTP客户端
    val client = HttpClient(CIO) {
        engine {
            requestTimeout = 5000
        }
    }

    try {
        // 使用协程发起网络请求
        val response = client.get("https://httpbin.org/json")
        
        println("Response status: ${response.status}")
        val responseBody = response.bodyAsText()
        println("Response body length: ${responseBody.length} characters")
        
        // 生成随机文件名
        val randomFileName = "network_response_${UUID.randomUUID()}.kt"
        val file = File(randomFileName)
        
        // 将响应内容保存到随机命名的.kt文件中
        file.writeText("""
            // 网络请求响应内容
            // 请求时间: ${java.time.LocalDateTime.now()}
            // 响应状态: ${response.status}
            
            val responseContent = ${'$'}T${'$'}T
            $responseBody
            ${'$'}T${'$'}T
        """.trimIndent())
        
        println("Response saved to file: ${file.absolutePath}")
        
    } catch (e: Exception) {
        println("Error during network request: ${e.message}")
        e.printStackTrace()
    } finally {
        client.close()
    }
}