// This script generates a Kotlin file with network request code using coroutines
// The generated file will have a random name and .kt extension

import java.io.File
import java.util.Random

fun generateRandomFileName(): String {
    val random = Random()
    val chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    val fileName = StringBuilder()
    
    for (i in 1..10) {
        fileName.append(chars[random.nextInt(chars.length)])
    }
    
    return "/workspace/${'$'}fileName.kt"
}

fun generateNetworkRequestCode(): String {
    return """// Kotlin file with network request using coroutines
// Generated on ${'$'}{java.time.LocalDateTime.now()}

import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

suspend fun makeNetworkRequest(): String {
    return withContext(Dispatchers.IO) {
        try {
            val url = URL("https://httpbin.org/get")
            val connection = url.openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.setRequestProperty("User-Agent", "Kotlin-App/1.0")
            
            val responseCode = connection.responseCode
            println("Response Code: ${'$'}responseCode")
            
            val response = StringBuilder()
            val reader = BufferedReader(InputStreamReader(connection.inputStream))
            var line: String?
            
            while (reader.readLine().also { line = it } != null) {
                response.append(line).append("\\n")
            }
            reader.close()
            
            connection.disconnect()
            response.toString()
        } catch (e: Exception) {
            "Error making network request: ${'$'}{e.message}"
        }
    }
}

fun saveResponseToFile(content: String, filename: String) {
    File(filename).writeText(content)
    println("Network request code saved to: ${'$'}filename")
}

fun main() = runBlocking {
    println("Generating network request code...")
    
    val code = generateNetworkRequestCode()
    val randomFileName = generateRandomFileName()
    
    saveResponseToFile(code, randomFileName)
    
    println("Randomly named file created with network request code: ${'$'}randomFileName")
}

// Helper function to generate the network request code
fun generateNetworkRequestCode(): String {
    return \"\"\"
        import kotlinx.coroutines.*
        import java.io.BufferedReader
        import java.io.InputStreamReader
        import java.net.HttpURLConnection
        import java.net.URL
        
        suspend fun makeNetworkRequest(): String {
            return withContext(Dispatchers.IO) {
                try {
                    val url = URL("https://jsonplaceholder.typicode.com/posts/1")
                    val connection = url.openConnection() as HttpURLConnection
                    connection.requestMethod = "GET"
                    connection.setRequestProperty("User-Agent", "Kotlin-App/1.0")
                    
                    val responseCode = connection.responseCode
                    println("Response Code: ${'$'}responseCode")
                    
                    val response = StringBuilder()
                    val reader = BufferedReader(InputStreamReader(connection.inputStream))
                    var line: String?
                    
                    while (reader.readLine().also { line = it } != null) {
                        response.append(line).append("\\n")
                    }
                    reader.close()
                    
                    connection.disconnect()
                    response.toString()
                } catch (e: Exception) {
                    "Error making network request: ${'$'}{e.message}"
                }
            }
        }
        
        // Example usage
        fun main() = runBlocking {
            val result = makeNetworkRequest()
            println("Response: ${'$'}result")
        }
    \"\"\".trimIndent()
}
"""
}

fun main() {
    val code = generateNetworkRequestCode()
    val randomFileName = generateRandomFileName()
    
    File(randomFileName).writeText(code)
    println("Generated Kotlin file with network request code: ${'$'}randomFileName")
}