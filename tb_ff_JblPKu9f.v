module tb_flip_flop;

    // Declaração de sinais
    reg clk;
    reg rst_n;
    reg d;
    wire q;
    wire q_n;

    // Instanciação do DUT (Device Under Test) - Flip-Flop com reset assíncrono
    d_flip_flop uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q),
        .q_n(q_n)
    );

    // Geração do clock (período de 20 unidades de tempo)
    initial begin
        clk = 0;
        forever #10 clk = ~clk;
    end

    // Sequência de teste
    initial begin
        // Inicialização
        $display("Iniciando simulação do Flip-Flop");
        
        // Reset ativo
        rst_n = 0;
        d = 0;
        #30;
        
        // Libera o reset
        rst_n = 1;
        
        // Teste 1: Escrever 1
        d = 1;
        #20;
        
        // Teste 2: Manter 1
        d = 1;
        #20;
        
        // Teste 3: Escrever 0
        d = 0;
        #20;
        
        // Teste 4: Manter 0
        d = 0;
        #20;
        
        // Teste 5: Alternar rapidamente
        d = 1;
        #20;
        d = 0;
        #20;
        d = 1;
        #20;
        
        $display("Simulação concluída");
        $finish;
    end

    // Monitoramento da saída
    initial begin
        $monitor("Tempo=%0t | rst_n=%b | d=%b | q=%b | q_n=%b", $time, rst_n, d, q, q_n);
    end

endmodule

// Módulo do Flip-Flop para referência (caso não exista separado)
module d_flip_flop(
    input wire clk,
    input wire rst_n,
    input wire d,
    output reg q,
    output wire q_n
);

    assign q_n = ~q;

    always @(posedge clk or negedge rst_n) begin
        if (rst_n == 0)
            q <= 1'b0;
        else
            q <= d;
    end

endmodule
