import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun performNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        println("发起网络请求...")
        // 模拟网络延迟
        delay(1000)
        // 模拟从网络获取的数据
        val response = """
            {
                "status": "success",
                "data": {
                    "message": "Hello from network request!",
                    "timestamp": "${System.currentTimeMillis()}",
                    "userId": ${kotlin.random.Random.nextInt(1000, 9999)}
                }
            }
        """.trimIndent()
        println("收到响应")
        response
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