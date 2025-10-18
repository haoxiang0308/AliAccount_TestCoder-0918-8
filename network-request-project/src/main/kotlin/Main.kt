package networkrequest

import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchNetworkData(url: String): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        "Response from $url at ${Date()}"
    }
}

// 主函数演示协程网络请求
suspend fun performNetworkRequest() {
    val response = fetchNetworkData("https://api.example.com/data")
    println(response)
    return response
}

// 保存内容到随机命名的.kt文件
fun saveToRandomFile(content: String) {
    val randomName = "RandomFile_${UUID.randomUUID()}.kt"
    val file = File(randomName)
    file.writeText(content)
    println("Saved content to: $randomName")
    return randomName
}

fun main() = runBlocking {
    println("Starting network request...")
    
    // 执行网络请求
    val result = performNetworkRequest()
    
    // 创建包含结果的Kotlin代码
    val codeContent = """
        // Generated file with network request result
        package generated
        
        fun getNetworkResult(): String {
            return "$result"
        }
        
        fun main() {
            println(getNetworkResult())
        }
    """.trimIndent()
    
    // 保存到随机命名的.kt文件
    val fileName = saveToRandomFile(codeContent)
    
    println("Completed! Generated file: $fileName")
}