import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 创建HTTP客户端
val httpClient = HttpClient {
    expectSuccess = true
}

// 示例网络请求函数
suspend fun performNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        try {
            println("发起网络请求...")
            // 使用Ktor客户端发起实际的HTTP请求
            val response: HttpResponse = httpClient.get("https://httpbin.org/get") {
                headers.append("User-Agent", "Ktor Client")
            }
            val responseBody = response.bodyAsText()
            println("收到响应")
            responseBody
        } catch (e: Exception) {
            println("网络请求失败: ${e.message}")
            "{'error': '${e.message}', 'timestamp': '${System.currentTimeMillis()}'}"
        }
    }
}

// 生成随机文件名
fun generateRandomFileName(extension: String = "kt"): String {
    val random = Random()
    val fileName = "NetworkResult_${System.currentTimeMillis()}_${random.nextInt(1000)}"
    return "${fileName}.${extension}"
}

// 将内容保存到文件
suspend fun saveToFile(content: String, directory: String = "/workspace"): String {
    return withContext(Dispatchers.IO) {
        val fileName = generateRandomFileName()
        val filePath = "$directory/$fileName"
        File(filePath).writeText(content)
        println("文件已保存到: $filePath")
        filePath
    }
}

// 主函数
fun main() = runBlocking {
    try {
        println("开始网络请求...")
        val result = performNetworkRequest()
        
        println("保存结果到文件...")
        val filePath = saveToFile(result)
        
        println("操作完成！结果已保存到: $filePath")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}