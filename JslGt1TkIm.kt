/**
 * Classe selada para representar diferentes estados
 */
sealed class Estado {
    object Carregando : Estado()
    object Sucesso : Estado()
    object Erro : Estado()
    data class Dados(val mensagem: String) : Estado()
}

// Exemplo de uso da classe selada
fun main() {
    val estado: Estado = Estado.Carregando
    
    when (estado) {
        is Estado.Carregando -> println("Estado: Carregando...")
        is Estado.Sucesso -> println("Estado: Operação bem sucedida!")
        is Estado.Erro -> println("Estado: Ocorreu um erro!")
        is Estado.Dados -> println("Estado: Dados - ${estado.mensagem}")
    }
}