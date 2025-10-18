// Testbench for D Flip-Flop
module dff_testbench_7x9k2m4;

  // Declare signals
  reg clk;
  reg reset;
  reg d;
  wire q;
  wire q_bar;

  // Instantiate the D Flip-Flop module (assuming module name is d_flipflop)
  d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );

  // Generate clock signal (10 time units period)
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5 time units (10 time units period)
  end

  // Test stimulus
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Wait for a few clock cycles with reset active
    #15;
    
    // Deactivate reset
    reset = 0;
    
    // Test various input combinations
    d = 0;
    #15;
    
    d = 1;
    #15;
    
    d = 0;
    #15;
    
    d = 1;
    #15;
    
    // Test with reset in the middle
    reset = 1;
    #10;
    reset = 0;
    
    // Continue testing
    d = 1;
    #15;
    
    d = 0;
    #15;
    
    // End simulation
    #20;
    $finish;
  end

  // Monitor signals
  initial begin
    $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end

endmodule