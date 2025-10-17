// Traffic Light Controller using Finite State Machine
// Controls a simple traffic light system with RED, YELLOW, GREEN lights
// for both North-South and East-West directions

module traffic_light_controller (
    input wire clk,           // System clock
    input wire reset,         // System reset
    output reg [2:0] ns_light,  // North-South light: [2]RED, [1]YELLOW, [0]GREEN
    output reg [2:0] ew_light   // East-West light: [2]RED, [1]YELLOW, [0]GREEN
);

// Define states for the traffic light FSM
parameter IDLE = 3'b000,
          NS_GREEN = 3'b001,     // North-South Green, East-West Red
          NS_YELLOW = 3'b010,    // North-South Yellow, East-West Red
          EW_GREEN = 3'b011,     // North-South Red, East-West Green
          EW_YELLOW = 3'b100;    // North-South Red, East-West Yellow

reg [2:0] current_state, next_state;

// Counter for timing control (assuming 1 second per count for demonstration)
reg [23:0] counter;  // 24-bit counter for longer timing periods
parameter NS_GREEN_TIME = 24'd5000000;  // Time for NS green light (5 seconds at 1MHz)
parameter NS_YELLOW_TIME = 24'd2000000; // Time for NS yellow light (2 seconds at 1MHz)
parameter EW_GREEN_TIME = 24'd5000000;  // Time for EW green light (5 seconds at 1MHz)
parameter EW_YELLOW_TIME = 24'd2000000; // Time for EW yellow light (2 seconds at 1MHz)

// State register
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= IDLE;
        counter <= 24'd0;
    end else begin
        current_state <= next_state;
        if (current_state != next_state) begin
            counter <= 24'd0;  // Reset counter when changing states
        end else begin
            counter <= counter + 24'd1;  // Increment counter each clock cycle
        end
    end
end

// Next state logic
always @(*) begin
    case (current_state)
        IDLE: next_state = NS_GREEN;
        
        NS_GREEN: 
            if (counter >= NS_GREEN_TIME)
                next_state = NS_YELLOW;
            else
                next_state = NS_GREEN;
                
        NS_YELLOW:
            if (counter >= NS_YELLOW_TIME)
                next_state = EW_GREEN;
            else
                next_state = NS_YELLOW;
                
        EW_GREEN:
            if (counter >= EW_GREEN_TIME)
                next_state = EW_YELLOW;
            else
                next_state = EW_GREEN;
                
        EW_YELLOW:
            if (counter >= EW_YELLOW_TIME)
                next_state = NS_GREEN;
            else
                next_state = EW_YELLOW;
                
        default: next_state = IDLE;
    endcase
end

// Output logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        ns_light <= 3'b100;  // North-South: RED
        ew_light <= 3'b100;  // East-West: RED
    end else begin
        case (current_state)
            NS_GREEN: begin
                ns_light <= 3'b001;  // North-South: GREEN
                ew_light <= 3'b100;  // East-West: RED
            end
            NS_YELLOW: begin
                ns_light <= 3'b010;  // North-South: YELLOW
                ew_light <= 3'b100;  // East-West: RED
            end
            EW_GREEN: begin
                ns_light <= 3'b100;  // North-South: RED
                ew_light <= 3'b001;  // East-West: GREEN
            end
            EW_YELLOW: begin
                ns_light <= 3'b100;  // North-South: RED
                ew_light <= 3'b010;  // East-West: YELLOW
            end
            default: begin
                ns_light <= 3'b100;  // North-South: RED (safe state)
                ew_light <= 3'b100;  // East-West: RED (safe state)
            end
        endcase
    end
end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period (100MHz clock)
    end
    
    // Initialize and run simulation
    initial begin
        reset = 1;
        #100;
        reset = 0;
        
        // Run simulation for a few cycles to see state transitions
        #50000000;  // Run for 50 million clock cycles (0.5 seconds at 100MHz)
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t ns, State: %b, NS Light: %b (R=%b Y=%b G=%b), EW Light: %b (R=%b Y=%b G=%b)", 
                 $time, uut.current_state, 
                 ns_light, ns_light[2], ns_light[1], ns_light[0],
                 ew_light, ew_light[2], ew_light[1], ew_light[0]);
    end
    
    // Write VCD file for waveform viewing
    initial begin
        $dumpfile("traffic_light_controller.vcd");
        $dumpvars(0, tb_traffic_light_controller);
    end
endmodule