// This file demonstrates how to make network requests using Kotlin Coroutines
// To run this code, you need to add kotlinx.coroutines dependency to your project
import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import java.util.*

fun generateRandomFileName(): String {
    val random = Random()
    val chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    val fileName = StringBuilder()
    
    for (i in 1..10) {
        fileName.append(chars[random.nextInt(chars.length)])
    }
    
    return "/workspace/${'$'}fileName.kt"
}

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
                response.append(line).append("\n")
            }
            reader.close()
            
            connection.disconnect()
            response.toString()
        } catch (e: Exception) {
            "Error making network request: ${'$'}{e.message}"
        }
    }
}

fun main() = runBlocking {
    println("Making network request using Kotlin coroutines...")
    
    // Make the network request
    val response = makeNetworkRequest()
    
    // Generate a random file name
    val fileName = generateRandomFileName()
    println("Saving response to random file: ${'$'}fileName")
    
    // Save the response to the randomly named .kt file
    writeFile(fileName, response)
    
    println("Response saved successfully to ${'$'}fileName")
    println("\nContent preview:")
    println(response.take(200) + if (response.length > 200) "..." else "")
}

// Extension function to write file
fun writeFile(path: String, content: String) {
    java.io.File(path).writeText(content)
}