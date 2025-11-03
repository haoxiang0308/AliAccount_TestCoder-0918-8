/**
 * Classe selada para representar diferentes estados
 */
sealed class Estado {
    object Inicial : Estado()
    object Carregando : Estado()
    data class Sucesso(val dados: String) : Estado()
    data class Erro(val mensagem: String) : Estado()
    object Finalizado : Estado()
}

// Exemplo de uso da classe selada
fun main() {
    val estados = listOf(
        Estado.Inicial,
        Estado.Carregando,
        Estado.Sucesso("Dados carregados com sucesso"),
        Estado.Erro("Ocorreu um erro na operação"),
        Estado.Finalizado
    )
    
    estados.forEach { estado ->
        when (estado) {
            is Estado.Inicial -> println("Estado inicial")
            is Estado.Carregando -> println("Carregando dados...")
            is Estado.Sucesso -> println("Sucesso: ${estado.dados}")
            is Estado.Erro -> println("Erro: ${estado.mensagem}")
            is Estado.Finalizado -> println("Operação finalizada")
        }
    }
}