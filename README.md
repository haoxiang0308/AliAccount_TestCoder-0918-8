# Kotlin协程网络请求示例

本项目演示了如何使用Kotlin协程发起网络请求，并将结果保存到随机命名的.kt文件中。

## 代码说明

`SimpleNetworkRequest.kt` 文件包含了以下功能：

1. 使用Kotlin协程模拟网络请求
2. 使用 `withContext(Dispatchers.IO)` 模拟IO操作
3. 使用 `delay()` 函数模拟网络延迟
4. 将请求结果保存到随机命名的.kt文件中

## 代码结构

```kotlin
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
fun saveToRandomFile(content: String): String {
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
```

## 运行说明

要运行此代码，您需要：

1. 安装Kotlin
2. 添加Kotlin协程依赖
3. 编译并运行代码

使用以下命令安装Kotlin（如果尚未安装）：
```bash
# 使用SDKMAN安装Kotlin
curl -s "https://get.sdkman.io" | bash
source "$HOME/.sdkman/bin/sdkman-init.sh"
sdk install kotlin
```

下载协程库：
```bash
wget https://repo1.maven.org/maven2/org/jetbrains/kotlinx/kotlinx-coroutines-core/1.8.1/kotlinx-coroutines-core-jvm-1.8.1.jar
```

编译并运行：
```bash
kotlinc SimpleNetworkRequest.kt -cp ".:kotlinx-coroutines-core-jvm-1.8.1.jar" -include-runtime -d SimpleNetworkRequest.jar
kotlin -cp ".:kotlinx-coroutines-core-jvm-1.8.1.jar:SimpleNetworkRequest.jar" SimpleNetworkRequestKt
```

## 结果

运行后，程序将生成一个随机命名的.kt文件（格式为 `RandomFile_[UUID].kt`），其中包含网络请求的结果。