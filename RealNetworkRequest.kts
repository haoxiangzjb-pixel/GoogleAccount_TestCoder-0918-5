#!/usr/bin/env kotlin

// 使用Kotlin协程发起真实网络请求的示例脚本
// 这个脚本演示了如何使用协程异步处理真实网络请求并保存结果到随机命名的.kt文件

import kotlinx.coroutines.*
import java.net.URL
import java.net.HttpURLConnection

// 发起真实的网络请求函数
suspend fun performNetworkRequest(url: String): String = withContext(Dispatchers.IO) {
    try {
        val connection = URL(url).openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.connectTimeout = 5000
        connection.readTimeout = 5000
        
        val responseCode = connection.responseCode
        println("响应状态码: $responseCode")
        
        if (responseCode == HttpURLConnection.HTTP_OK) {
            connection.inputStream.bufferedReader().use { it.readText() }
        } else {
            "HTTP请求失败，状态码: $responseCode"
        }
    } catch (e: Exception) {
        "网络请求失败: ${e.message}"
    }
}

// 保存响应到随机命名的.kt文件
fun saveResponseToFile(response: String) {
    val fileName = "network_response_${System.currentTimeMillis()}.kt"
    val escapedResponse = response.replace("\"", "\\\"").replace("\n", "\\n")
    
    val fileContent = """/*
 * 网络请求响应内容
 * 生成时间: ${'$'}{java.util.Date()}
 */

fun getNetworkResponse(): String {
    return "$escapedResponse"
}

fun main() {
    println("网络响应内容:")
    println(getNetworkResponse())
}
"""
    
    java.io.File(fileName).writeText(fileContent)
    println("响应已保存到文件: $fileName")
}

// 主函数
println("开始演示Kotlin协程真实网络请求...")

runBlocking {
    val url = "https://httpbin.org/get"
    println("发起网络请求到: $url")
    
    // 使用协程发起异步网络请求
    val deferredResponse = async { 
        performNetworkRequest(url) 
    }
    
    try {
        val response = deferredResponse.await()
        println("收到响应 (前200个字符):")
        println(response.take(200) + if (response.length > 200) "..." else "")
        
        // 保存响应到随机命名的.kt文件
        saveResponseToFile(response)
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}

println("演示完成！")