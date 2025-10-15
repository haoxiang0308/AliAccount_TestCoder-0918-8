// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
  
  // D Flip-Flop inputs and outputs
  reg D, CLK, RST;
  wire Q, Q_bar;
  
  // Instantiate the D Flip-Flop module
  // Note: This assumes the DFF module is named 'dff' with inputs D, CLK, RST and outputs Q, Q_bar
  dff uut (
    .D(D),
    .CLK(CLK),
    .RST(RST),
    .Q(Q),
    .Q_bar(Q_bar)
  );
  
  // Clock generation - 10ns period
  initial begin
    CLK = 0;
    forever #5 CLK = ~CLK;  // Toggle clock every 5ns (10ns period)
  end
  
  // Test stimulus
  initial begin
    // Initialize signals
    D = 0;
    RST = 1;  // Reset active high
    
    // Wait for a bit before starting tests
    #10;
    
    // Release reset
    RST = 0;
    #15;
    
    // Test 1: Apply D=1 and wait for next clock edge
    D = 1;
    #10;
    
    // Test 2: Apply D=0 and wait for next clock edge
    D = 0;
    #10;
    
    // Test 3: Apply D=1 again
    D = 1;
    #10;
    
    // Test 4: Apply reset
    RST = 1;
    #8;
    
    // Release reset again
    RST = 0;
    #7;
    
    // Final test
    D = 0;
    #10;
    
    // End simulation
    $display("Simulation completed at time %t", $time);
    $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time=%t, D=%b, CLK=%b, RST=%b, Q=%b, Q_bar=%b", $time, D, CLK, RST, Q, Q_bar);
  end
  
endmodule