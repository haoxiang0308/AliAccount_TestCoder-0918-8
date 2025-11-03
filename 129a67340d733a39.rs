// Definindo um enum para representar o estado de um processo
#[derive(Debug)]
enum EstadoProcesso {
    Novo,
    Executando,
    Espera,
    Terminado,
}

// Definindo um enum para representar um resultado de operação
#[derive(Debug)]
enum Resultado<T> {
    Sucesso(T),
    Erro(String),
}

// Função que demonstra o uso de match com diferentes enums
fn processar_estado(estado: EstadoProcesso) {
    match estado {
        EstadoProcesso::Novo => println!("O processo está na fase inicial"),
        EstadoProcesso::Executando => println!("O processo está em execução"),
        EstadoProcesso::Espera => println!("O processo está aguardando recursos"),
        EstadoProcesso::Terminado => println!("O processo foi concluído"),
    }
}

// Função que demonstra pattern matching com Resultado
fn mostrar_resultado<T: std::fmt::Debug>(resultado: Resultado<T>) {
    match resultado {
        Resultado::Sucesso(valor) => println!("Operação bem-sucedida com valor: {:?}", valor),
        Resultado::Erro(mensagem) => println!("Ocorreu um erro: {}", mensagem),
    }
}

fn main() {
    // Exemplos de uso do enum EstadoProcesso
    let processo1 = EstadoProcesso::Novo;
    let processo2 = EstadoProcesso::Executando;
    let processo3 = EstadoProcesso::Terminado;
    
    println!("Demonstração de match com enum EstadoProcesso:");
    processar_estado(processo1);
    processar_estado(processo2);
    processar_estado(processo3);
    
    println!("\nDemonstração de match com enum Resultado:");
    let sucesso = Resultado::Sucesso(42);
    let erro = Resultado::Erro(String::from("Falha na operação"));
    
    mostrar_resultado(sucesso);
    mostrar_resultado(erro);
}