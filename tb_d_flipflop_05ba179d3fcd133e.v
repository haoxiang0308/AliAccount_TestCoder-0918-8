// Testbench for D Flip-Flop
`timescale 1ns/1ps

module tb_d_flipflop;

    // Testbench signals
    reg clk;
    reg reset;
    reg d;
    wire q;
    wire q_bar;

    // Instantiate the D flip-flop
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Reset the flip-flop
        #10;
        reset = 0;
        
        // Test different input combinations
        #10;
        d = 1;
        #10;
        d = 0;
        #10;
        d = 1;
        #10;
        d = 0;
        #10;
        
        // Test reset again
        reset = 1;
        #10;
        reset = 0;
        #10;
        
        // More input changes
        d = 1;
        #10;
        d = 0;
        #10;
        
        // Finish simulation
        $display("Simulation completed");
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_Bar: %b", 
                 $time, reset, d, q, q_bar);
    end

endmodule