// Testbench for D Flip-Flop
module testbench_dff;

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
        forever #5 clk = ~clk;  // 10 time units period
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Wait for a few clock cycles with reset active
        #15;
        
        // Deassert reset
        reset = 0;
        
        // Apply test vectors
        #10 d = 1;      // Set D to 1
        #20 d = 0;      // Set D to 0
        #20 d = 1;      // Set D to 1
        #20 d = 0;      // Set D to 0
        
        // Test reset functionality
        #10 reset = 1;  // Assert reset
        #10 reset = 0;  // Deassert reset
        #10 d = 1;      // Set D to 1
        
        // End simulation
        #20 $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_bar: %b", 
                 $time, reset, d, q, q_bar);
    end

endmodule