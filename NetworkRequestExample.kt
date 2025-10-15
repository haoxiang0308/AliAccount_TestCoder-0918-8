import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import kotlin.system.exitProcess

/**
 * 使用Kotlin协程发起网络请求的示例
 */
class NetworkRequestWithCoroutines {
    
    /**
     * 使用协程发起GET请求
     */
    suspend fun performNetworkRequest(url: String): String = withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.setRequestProperty("User-Agent", "Kotlin Coroutines App")
            
            val responseCode = connection.responseCode
            println("发送GET请求到: $url")
            println("响应码: $responseCode")
            
            if (responseCode == HttpURLConnection.HTTP_OK) {
                val inputStream = connection.inputStream
                val reader = BufferedReader(InputStreamReader(inputStream))
                val response = reader.readText()
                reader.close()
                
                response
            } else {
                "请求失败，响应码: $responseCode"
            }
        } catch (e: Exception) {
            "网络请求失败: ${e.message}"
        }
    }
    
    /**
     * 执行多个并发请求的示例
     */
    suspend fun performMultipleRequests() {
        println("开始执行多个并发网络请求...")
        
        val urls = listOf(
            "https://httpbin.org/get",
            "https://jsonplaceholder.typicode.com/posts/1",
            "https://api.github.com/users/octocat"
        )
        
        // 使用async并发执行多个请求
        val deferredResults = urls.map { url ->
            async { performNetworkRequest(url) }
        }
        
        // 等待所有请求完成
        val results = deferredResults.awaitAll()
        
        results.forEachIndexed { index, result ->
            println("\n请求 ${index + 1} 结果:")
            println(result.substring(0, minOf(result.length, 200)) + if (result.length > 200) "..." else "")
        }
    }
}

/**
 * 主函数
 */
fun main() = runBlocking {
    val networkExample = NetworkRequestWithCoroutines()
    
    try {
        // 执行单个请求示例
        println("=== 单个网络请求示例 ===")
        val result = networkExample.performNetworkRequest("https://httpbin.org/get")
        println("单个请求结果 (前200字符):")
        println(result.substring(0, minOf(result.length, 200)) + if (result.length > 200) "..." else "")
        
        println("\n" + "=".repeat(50))
        
        // 执行多个并发请求示例
        println("=== 多个并发网络请求示例 ===")
        networkExample.performMultipleRequests()
        
    } catch (e: Exception) {
        println("执行过程中发生错误: ${e.message}")
        e.printStackTrace()
    }
    
    println("\n所有网络请求完成!")
}