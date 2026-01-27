// Тестовый модуль для D-триггера

module dff_testbench;

    // Входные сигналы
    reg d;
    reg clk;
    reg rst_n;

    // Выходной сигнал
    wire q;

    // Подключение тестируемого модуля D-триггера
    dff uut (
        .d(d),
        .clk(clk),
        .rst_n(rst_n),
        .q(q)
    );

    // Генерация тактового сигнала (период 10 нс)
    always #5 clk = ~clk;

    // Процедура инициализации
    initial begin
        // Инициализация сигналов
        d = 0;
        clk = 0;
        rst_n = 0;

        // Выход из сброса через 15 нс
        #15 rst_n = 1;

        // Подача тестовых данных
        #20 d = 1;      // Установка в 1
        #20 d = 0;      // Очистка в 0
        #20 d = 1;      // Установка в 1 снова
        #20 d = 0;      // Очистка в 0 снова

        // Завершение моделирования
        #20 $display("Test completed successfully");
        #10 $finish;
    end

    // Отслеживание изменений
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            $display("%t: Reset asserted - Q = %b", $time, q);
        end else begin
            $display("%t: CLK=%b D=%b -> Q=%b", $time, clk, d, q);
        end
    end

endmodule