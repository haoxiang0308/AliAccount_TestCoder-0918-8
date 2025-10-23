// Traffic Light Controller using Finite State Machine
// Designed with Verilog

module traffic_light_fsm (
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light,  // North-South lights: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] ew_light   // East-West lights: [2]Red, [1]Yellow, [0]Green
);

    // Define states for the traffic light controller
    parameter IDLE = 3'b000;
    parameter NS_GREEN = 3'b001;      // North-South Green, East-West Red
    parameter NS_YELLOW = 3'b010;     // North-South Yellow, East-West Red
    parameter EW_GREEN = 3'b011;      // North-South Red, East-West Green
    parameter EW_YELLOW = 3'b100;     // North-South Red, East-West Yellow
    
    reg [2:0] current_state, next_state;
    
    // Timer for state duration
    reg [23:0] counter;  // 24-bit counter for timing
    parameter NS_GREEN_TIME = 24'd50000000;  // 50 million clocks (about 1 second with 50MHz)
    parameter NS_YELLOW_TIME = 24'd10000000; // 10 million clocks
    parameter EW_GREEN_TIME = 24'd50000000;  // 50 million clocks
    parameter EW_YELLOW_TIME = 24'd10000000; // 10 million clocks
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            counter <= 24'd0;
        end else begin
            if (current_state == next_state) begin
                // If staying in same state, increment counter
                if (counter < EW_YELLOW_TIME)  // Use max time as upper bound
                    counter <= counter + 1;
                else
                    counter <= 24'd0;  // Reset counter when max reached
            end else begin
                // Changing states, reset counter
                current_state <= next_state;
                counter <= 24'd0;
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: 
                if (reset) next_state = IDLE;
                else next_state = NS_GREEN;
                
            NS_GREEN:
                if (counter >= NS_GREEN_TIME - 1) 
                    next_state = NS_YELLOW;
                else 
                    next_state = NS_GREEN;
                    
            NS_YELLOW:
                if (counter >= NS_YELLOW_TIME - 1) 
                    next_state = EW_GREEN;
                else 
                    next_state = NS_YELLOW;
                    
            EW_GREEN:
                if (counter >= EW_GREEN_TIME - 1) 
                    next_state = EW_YELLOW;
                else 
                    next_state = EW_GREEN;
                    
            EW_YELLOW:
                if (counter >= EW_YELLOW_TIME - 1) 
                    next_state = NS_GREEN;
                else 
                    next_state = EW_YELLOW;
                    
            default: next_state = IDLE;
        endcase
    end
    
    // Output logic - set light values based on current state
    always @(*) begin
        case (current_state)
            IDLE: begin
                ns_light = 3'b100;  // North-South: Red
                ew_light = 3'b100;  // East-West: Red
            end
            NS_GREEN: begin
                ns_light = 3'b001;  // North-South: Green
                ew_light = 3'b100;  // East-West: Red
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // North-South: Yellow
                ew_light = 3'b100;  // East-West: Red
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // North-South: Red
                ew_light = 3'b001;  // East-West: Green
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // North-South: Red
                ew_light = 3'b010;  // East-West: Yellow
            end
            default: begin
                ns_light = 3'b100;  // Default: Red
                ew_light = 3'b100;  // Default: Red
            end
        endcase
    end
    
endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    // Instantiate the traffic light module
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period (100MHz)
    end
    
    // Test sequence
    initial begin
        $display("Time, NS_Light, EW_Light");
        $monitor("%0t, NS=%b, EW=%b", $time, ns_light, ew_light);
        
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for a few cycles to see the state transitions
        #500000000;  // Run for a long time to see multiple cycles
        
        $finish;
    end
    
endmodule