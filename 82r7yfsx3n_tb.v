// Testbench for D Flip-Flop
`timescale 1ns/1ps

module d_flipflop_tb;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;

    // Instantiate the D Flip-Flop module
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
        // Initialize
        $display("Starting D Flip-Flop testbench");
        $monitor("Time: %0t ns, D: %b, Q: %b, Q_bar: %b, Reset: %b", $time, d, q, q_bar, reset);
        
        // Initialize signals
        d = 0;
        reset = 1;
        
        // Wait for a few clock cycles with reset
        #15;
        
        // Release reset
        reset = 0;
        #5;
        
        // Test sequence
        d = 1; #10;
        d = 0; #10;
        d = 1; #10;
        d = 0; #10;
        
        // Test with reset
        reset = 1; #10;
        reset = 0; #5;
        d = 1; #10;
        
        // Finish simulation
        #20;
        $display("Testbench completed");
        $finish;
    end

endmodule