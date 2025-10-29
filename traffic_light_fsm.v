// Traffic Light Controller using Finite State Machine
// This module implements a traffic light controller with 4 states:
// - Red light (30 seconds)
// - Red+Yellow light (5 seconds) 
// - Green light (25 seconds)
// - Yellow light (5 seconds)

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // Reset signal
    output reg [2:0] lights   // 3-bit output: [2] Red, [1] Yellow, [0] Green
);

    // Define states for the traffic light FSM
    parameter RED_STATE = 3'b001;
    parameter RED_YELLOW_STATE = 3'b011;
    parameter GREEN_STATE = 3'b100;
    parameter YELLOW_STATE = 3'b010;
    
    // Counter for timing (assuming 1Hz clock for simplicity)
    reg [5:0] counter;
    reg [2:0] current_state, next_state;
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            counter <= 0;
        end else begin
            if (counter == 0) begin
                current_state <= next_state;
                case (next_state)
                    RED_STATE: counter <= 30;        // 30 seconds red
                    RED_YELLOW_STATE: counter <= 5;  // 5 seconds red-yellow
                    GREEN_STATE: counter <= 25;      // 25 seconds green
                    YELLOW_STATE: counter <= 5;      // 5 seconds yellow
                    default: counter <= 0;
                endcase
            end else begin
                counter <= counter - 1;
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            RED_STATE: next_state = GREEN_STATE;
            GREEN_STATE: next_state = YELLOW_STATE;
            YELLOW_STATE: next_state = RED_STATE;
            RED_YELLOW_STATE: next_state = RED_STATE;
            default: next_state = RED_STATE;
        endcase
    end
    
    // Output logic - determine which lights are on based on current state
    always @(*) begin
        case (current_state)
            RED_STATE: lights = 3'b100;          // Red only
            RED_YELLOW_STATE: lights = 3'b110;   // Red and Yellow
            GREEN_STATE: lights = 3'b001;        // Green only
            YELLOW_STATE: lights = 3'b010;       // Yellow only
            default: lights = 3'b100;            // Default to Red
        endcase
    end
    
endmodule

// Testbench for the traffic light FSM
module traffic_light_tb;
    reg clk;
    reg reset;
    wire [2:0] lights;
    
    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );
    
    // Generate clock signal (1Hz for our example)
    initial begin
        clk = 0;
        forever #500 clk = ~clk;  // Toggle every 500ms (1s period)
    end
    
    // Initialize and run simulation
    initial begin
        // Initialize
        reset = 1;
        #1000;
        reset = 0;
        
        // Run simulation for a while to see state transitions
        #50000;  // Run for 50 seconds
        
        $finish;
    end
    
    // Monitor the signals
    initial begin
        $monitor("Time: %0t | Reset: %b | Lights: %b (R:%b Y:%b G:%b)", 
                 $time, reset, lights, lights[2], lights[1], lights[0]);
    end
    
endmodule