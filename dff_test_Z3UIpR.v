`timescale 1ns/1ps

module dff_test;

    // D-триггер с асинхронным сбросом
    reg clk, rst_n, d;
    wire q, q_bar;

    // Instantiate the D flip-flop module
    d_flip_flop uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns period
    end

    // Test stimulus
    initial begin
        // Initialize signals
        d = 0;
        rst_n = 0;

        // Wait for a bit to establish initial conditions
        #10;

        // Release reset
        rst_n = 1;
        #10;

        // Test various input combinations
        $display("Time\tCLK\tRST_N\tD\tQ\tQ_BAR");
        $monitor("%0t\t%b\t%b\t%b\t%b\t%b", $time, clk, rst_n, d, q, q_bar);

        // Test with D = 0
        d = 0;
        #20;

        // Test with D = 1
        d = 1;
        #20;

        // Toggle D at different times
        d = 0;
        #10;
        d = 1;
        #10;
        d = 0;
        #10;

        // Test reset
        rst_n = 0;
        #10;
        rst_n = 1;
        #20;

        // Finish simulation
        #20;
        $finish;
    end

endmodule

// Simple D flip-flop module for testing
module d_flip_flop (
    input clk,
    input rst_n,
    input d,
    output reg q,
    output wire q_bar
);

    assign q_bar = ~q;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            q <= 0;
        else
            q <= d;
    end

endmodule