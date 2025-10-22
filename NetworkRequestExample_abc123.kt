import kotlinx.coroutines.*
import java.io.IOException
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.http.HttpResponse
import java.net.URI
import com.google.gson.Gson

// 数据类用于解析API响应
data class Post(val userId: Int, val id: Int, val title: String, val body: String)

// 使用Kotlin协程发起网络请求的示例
suspend fun fetchNetworkData(): String = withContext(Dispatchers.IO) {
    try {
        val client = HttpClient.newHttpClient()
        val request = HttpRequest.newBuilder()
            .uri(URI("https://jsonplaceholder.typicode.com/posts/1"))
            .GET()
            .build()

        val response = client.send(request, HttpResponse.BodyHandlers.ofString())
        response.body()
    } catch (e: IOException) {
        "Error: ${e.message}"
    } catch (e: InterruptedException) {
        Thread.currentThread().interrupt()
        "Error: ${e.message}"
    }
}

// 解析网络响应的函数
suspend fun fetchAndParsePost(): Post? = withContext(Dispatchers.Default) {
    val jsonString = fetchNetworkData()
    try {
        Gson().fromJson(jsonString, Post::class.java)
    } catch (e: Exception) {
        println("Error parsing JSON: ${e.message}")
        null
    }
}

// 主函数演示协程网络请求
fun main() = runBlocking {
    println("开始发起网络请求...")
    
    // 使用async并发发起多个请求
    val deferredResponse = async { fetchNetworkData() }
    val deferredPost = async { fetchAndParsePost() }
    
    // 等待结果
    val response = deferredResponse.await()
    val post = deferredPost.await()
    
    println("原始响应: $response")
    println("解析后的帖子:")
    post?.let {
        println("用户ID: ${it.userId}")
        println("ID: ${it.id}")
        println("标题: ${it.title}")
        println("内容: ${it.body}")
    }
    
    println("网络请求完成!")
}