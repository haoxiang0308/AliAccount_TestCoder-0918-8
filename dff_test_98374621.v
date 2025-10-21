// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_test;
    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;
    
    // Instantiate the D Flip-Flop module
    // Note: This assumes you have a D flip-flop module named 'dff'
    // If your module has a different name, replace 'dff' with the correct name
    dff uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clock every 5 time units (10 time units period)
    end
    
    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Wait for a few clock cycles with reset active
        #20;
        
        // Deassert reset
        reset = 0;
        
        // Apply test vectors
        #10;
        d = 1;      // Set D to 1
        #20;
        d = 0;      // Set D to 0
        #20;
        d = 1;      // Set D to 1 again
        #20;
        d = 0;      // Set D to 0 again
        #20;
        
        // Test with reset
        reset = 1;  // Assert reset
        #15;
        reset = 0;  // Deassert reset
        d = 1;      // Set D to 1
        #20;
        
        // Finish simulation
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
                 $time, clk, reset, d, q, q_bar);
    end
endmodule