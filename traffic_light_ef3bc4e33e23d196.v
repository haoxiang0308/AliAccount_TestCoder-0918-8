// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with RED, YELLOW, GREEN lights
// for both North-South and East-West directions

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // System reset
    output reg [2:0] ns_light,  // North-South light: [2]=RED, [1]=YELLOW, [0]=GREEN
    output reg [2:0] ew_light   // East-West light: [2]=RED, [1]=YELLOW, [0]=GREEN
);

    // Define states for the traffic light FSM
    parameter IDLE = 3'b000,
              NS_GREEN = 3'b001,    // North-South Green, East-West Red
              NS_YELLOW = 3'b010,   // North-South Yellow, East-West Red
              EW_GREEN = 3'b011,    // North-South Red, East-West Green
              EW_YELLOW = 3'b100;   // North-South Red, East-West Yellow

    reg [2:0] current_state, next_state;

    // Clock divider to slow down the FSM transitions
    // Assuming a 50MHz clock, we'll divide it to get appropriate timing
    reg [23:0] counter;
    reg tick;  // Signal that indicates when to advance to next state

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            counter <= 24'd0;
        end else begin
            if (counter == 24'd25000000)  // For 50MHz clock: 25M cycles = 0.5 seconds
                counter <= 24'd0;
            else
                counter <= counter + 1'b1;
        end
    end

    // Generate tick signal every 0.5 seconds
    always @(posedge clk or posedge reset) begin
        if (reset)
            tick <= 1'b0;
        else if (counter == 24'd24999999)  // One cycle before reset
            tick <= 1'b1;
        else
            tick <= 1'b0;
    end

    // Sequential logic for state transition
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end

    // Combinational logic for next state
    always @(*) begin
        case (current_state)
            IDLE: next_state = NS_GREEN;
            NS_GREEN: 
                if (tick) next_state = NS_YELLOW;
                else next_state = NS_GREEN;
            NS_YELLOW:
                if (tick) next_state = EW_GREEN;
                else next_state = NS_YELLOW;
            EW_GREEN:
                if (tick) next_state = EW_YELLOW;
                else next_state = EW_GREEN;
            EW_YELLOW:
                if (tick) next_state = NS_GREEN;
                else next_state = EW_YELLOW;
            default: next_state = IDLE;
        endcase
    end

    // Output logic - determine light states based on current state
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
                    ns_light <= 3'b100;  // North-South: RED
                    ew_light <= 3'b100;  // East-West: RED
                end
            endcase
        end
    end

endmodule

// Testbench for the traffic light controller
module traffic_light_tb;
    reg clk, reset;
    wire [2:0] ns_light, ew_light;
    
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    initial begin
        clk = 0;
        forever #10 clk = ~clk;  // 20ns period, 50MHz clock
    end
    
    initial begin
        reset = 1;
        #100;
        reset = 0;
        
        // Run simulation for several cycles to observe the traffic light sequence
        #10000;
        $finish;
    end
    
    // Monitor the outputs
    initial begin
        $monitor("Time: %0t ns | NS Light: %b (R=%b, Y=%b, G=%b) | EW Light: %b (R=%b, Y=%b, G=%b)", 
                 $time, 
                 ns_light, ns_light[2], ns_light[1], ns_light[0],
                 ew_light, ew_light[2], ew_light[1], ew_light[0]);
    end
endmodule