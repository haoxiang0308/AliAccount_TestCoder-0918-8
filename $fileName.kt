// Kotlin file with network request using coroutines
// Generated on ${java.time.LocalDateTime.now()}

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
            println("Response Code: $responseCode")
            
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
            "Error making network request: ${e.message}"
        }
    }
}

// Example usage
fun main() = runBlocking {
    val result = makeNetworkRequest()
    println("Response: $result")
}