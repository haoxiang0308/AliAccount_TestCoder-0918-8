// Traffic Light Controller using Finite State Machine
// Designed for a 4-way intersection with pedestrian crossing

module traffic_light_fsm (
    input wire clk,
    input wire reset,
    input wire pedestrian_request,
    output reg [2:0] ns_light,  // North-South lights: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] ew_light   // East-West lights: [2]Red, [1]Yellow, [0]Green
);

    // Define states for the traffic light FSM
    typedef enum logic [2:0] {
        NS_GREEN  = 3'b000,  // North-South Green, East-West Red
        NS_YELLOW = 3'b001,  // North-South Yellow, East-West Red
        EW_GREEN  = 3'b010,  // East-West Green, North-South Red
        EW_YELLOW = 3'b011,  // East-West Yellow, North-South Red
        PED_WAIT  = 3'b100   // Pedestrian crossing time (both Red)
    } state_t;

    state_t current_state, next_state;

    // Counter for timing control
    reg [23:0] counter;  // 24-bit counter for timing
    parameter NS_GREEN_TIME = 24'd5000000;   // 5 seconds at 1MHz
    parameter YELLOW_TIME   = 24'd2000000;   // 2 seconds at 1MHz
    parameter EW_GREEN_TIME = 24'd5000000;   // 5 seconds at 1MHz
    parameter PED_TIME      = 24'd3000000;   // 3 seconds for pedestrian

    // State register
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
            counter <= 24'd0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                counter <= 24'd0;  // Reset counter when changing states
            end else begin
                counter <= counter + 24'd1;  // Increment counter
            end
        end
    end

    // Next state logic
    always_comb begin
        case (current_state)
            NS_GREEN: begin
                if (pedestrian_request || counter >= NS_GREEN_TIME) 
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            end
            
            NS_YELLOW: begin
                if (counter >= YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            end
            
            EW_GREEN: begin
                if (pedestrian_request || counter >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            end
            
            EW_YELLOW: begin
                if (counter >= YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
            end
            
            PED_WAIT: begin
                if (counter >= PED_TIME)
                    next_state = (current_state == NS_GREEN || current_state == NS_YELLOW) ? EW_GREEN : NS_GREEN;
                else
                    next_state = PED_WAIT;
            end
            
            default: next_state = NS_GREEN;
        endcase
    end

    // Output logic - set the light states based on the current state
    always_comb begin
        case (current_state)
            NS_GREEN: begin
                ns_light = 3'b001;  // Green ON
                ew_light = 3'b100;  // Red ON
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // Yellow ON
                ew_light = 3'b100;  // Red ON
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // Red ON
                ew_light = 3'b001;  // Green ON
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // Red ON
                ew_light = 3'b010;  // Yellow ON
            end
            PED_WAIT: begin
                ns_light = 3'b100;  // Red ON
                ew_light = 3'b100;  // Red ON
            end
            default: begin
                ns_light = 3'b100;  // Default: Red
                ew_light = 3'b100;  // Default: Red
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module traffic_light_tb;
    reg clk;
    reg reset;
    reg pedestrian_request;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    // Instantiate the traffic light module
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .pedestrian_request(pedestrian_request),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period = 100MHz for simulation
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        pedestrian_request = 0;
        #20;
        reset = 0;
        
        // Normal operation - let it run through a few cycles
        #15000000;  // Run for ~15 seconds
        
        // Test pedestrian request during NS_GREEN
        #1000000;
        pedestrian_request = 1;
        #100000;
        pedestrian_request = 0;
        
        #15000000;  // Continue simulation
        
        // End simulation
        #1000000;
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | NS Lights: %b (R=%b,Y=%b,G=%b) | EW Lights: %b (R=%b,Y=%b,G=%b) | State: %s",
                 $time,
                 ns_light, ns_light[2], ns_light[1], ns_light[0],
                 ew_light, ew_light[2], ew_light[1], ew_light[0],
                 uut.current_state.name());
    end
endmodule