// Testbench for D-FlipFlop
`timescale 1ns/1ps

module tb_dff_87d7423172cea3bb;
  
  // Inputs
  reg clk;
  reg reset;
  reg d;
  
  // Outputs
  wire q;
  wire q_bar;
  
  // Instantiate the D-FlipFlop module
  d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Generate clock signal
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10ns period
  end
  
  // Test stimulus
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    reset = 0;
    
    // Test different input values
    #20 d = 1;
    #20 d = 0;
    #20 d = 1;
    #20 d = 0;
    
    // Test with reset
    #10 reset = 1;
    #10 reset = 0;
    d = 1;
    
    // Continue with more tests
    #20 d = 0;
    #20 d = 1;
    
    // End simulation
    #20 $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time=%0t, CLK=%b, RESET=%b, D=%b, Q=%b, Q_bar=%b", $time, clk, reset, d, q, q_bar);
  end
  
endmodule