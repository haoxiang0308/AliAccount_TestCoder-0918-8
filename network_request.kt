import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun makeNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络请求延迟
        delay(1000)
        
        // 模拟获取的数据
        val data = """
            {
                "status": "success",
                "data": {
                    "message": "Hello from network request!",
                    "timestamp": "${System.currentTimeMillis()}",
                    "random_number": ${Random().nextInt(1000)}
                }
            }
        """.trimIndent()
        
        data
    }
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val random = Random()
    val fileName = "response_${System.currentTimeMillis()}_${random.nextInt(10000)}.kt"
    return fileName
}

// 保存数据到随机命名的.kt文件
suspend fun saveDataToFile(data: String) {
    val fileName = generateRandomFileName()
    val file = File(fileName)
    
    withContext(Dispatchers.IO) {
        file.writeText(data)
        println("数据已保存到文件: $fileName")
    }
}

// 主函数
fun main() = runBlocking {
    println("开始发起网络请求...")
    
    try {
        // 发起网络请求
        val response = makeNetworkRequest()
        println("网络请求完成，收到数据:")
        println(response)
        
        // 保存数据到随机命名的.kt文件
        saveDataToFile(response)
        
        println("程序执行完成!")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}