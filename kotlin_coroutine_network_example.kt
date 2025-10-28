/*
 * Kotlin协程网络请求示例
 * 
 * 要运行此示例，您需要：
 * 1. 安装Kotlin和Gradle
 * 2. 确保build.gradle.kts文件包含以下依赖：
 * 
 * dependencies {
 *     implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.6.4")
 *     implementation("io.ktor:ktor-client-core:2.3.0")
 *     implementation("io.ktor:ktor-client-cio:2.3.0")
 *     implementation("io.ktor:ktor-client-content-negotiation:2.3.0")
 *     implementation("io.ktor:ktor-serialization-kotlinx-json:2.3.0")
 * }
 */

import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.engine.cio.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

// 主函数 - 使用协程发起网络请求
fun main() = runBlocking {
    // 创建HTTP客户端
    val client = HttpClient(CIO) {
        engine {
            requestTimeout = 5000
        }
    }

    try {
        // 使用协程发起网络请求
        println("发起网络请求到 https://httpbin.org/json...")
        val response = client.get("https://httpbin.org/json")
        
        println("Response status: ${response.status}")
        val responseBody = response.bodyAsText()
        println("Response body length: ${responseBody.length} characters")
        
        // 生成随机文件名 (UUID确保唯一性)
        val randomFileName = "network_response_${UUID.randomUUID()}.kt"
        val file = File(randomFileName)
        
        // 将响应内容保存到随机命名的.kt文件中
        file.writeText("""
            /*
             * 网络请求响应内容
             * 生成时间: ${java.time.LocalDateTime.now()}
             * 原始响应状态: ${response.status}
             * 原始响应长度: ${responseBody.length} 字符
             */
            
            object NetworkResponse {
                const val statusCode = "${response.status}"
                const val responseTime = "${java.time.LocalDateTime.now()}"
                
                val content = ${'$'}T${'$'}T
                $responseBody
                ${'$'}T${'$'}T
            }
        """.trimIndent())
        
        println("响应已保存到文件: ${file.absolutePath}")
        println("随机生成的文件名: $randomFileName")
        
    } catch (e: Exception) {
        println("网络请求过程中发生错误: ${e.message}")
        e.printStackTrace()
    } finally {
        client.close()
    }
}

/*
 * 使用说明:
 * 
 * 1. 创建项目结构:
 *    mkdir -p src/main/kotlin
 * 
 * 2. 将此代码保存为 src/main/kotlin/Main.kt
 * 
 * 3. 创建 build.gradle.kts 文件 (如上所示)
 * 
 * 4. 运行项目:
 *    ./gradlew run (Linux/Mac)
 *    gradlew.bat run (Windows)
 * 
 * 此代码将:
 * - 使用Kotlin协程发起HTTP GET请求
 * - 接收响应数据
 * - 生成一个随机命名的.kt文件
 * - 将响应数据保存到该文件中
 */