// Traffic Light Controller using Finite State Machine
module traffic_light_fsm (
    input wire clk,
    input wire reset,
    output reg red_light,
    output reg yellow_light,
    output reg green_light
);

    // Define states for the traffic light
    parameter RED    = 2'b00;
    parameter GREEN  = 2'b01;
    parameter YELLOW = 2'b10;
    
    // Internal state register
    reg [1:0] current_state, next_state;
    
    // Counter for timing control
    reg [23:0] counter;  // 24-bit counter for longer timing periods
    parameter RED_TIME    = 24'd5000000;  // Time for red light (adjust as needed)
    parameter GREEN_TIME  = 24'd3000000;  // Time for green light
    parameter YELLOW_TIME = 24'd1000000;  // Time for yellow light
    
    // State register: update state on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= RED;
        else
            current_state <= next_state;
    end
    
    // Counter: increment every clock cycle, reset when state changes
    always @(posedge clk or posedge reset) begin
        if (reset)
            counter <= 24'b0;
        else if (current_state != next_state)
            counter <= 24'b0;
        else
            counter <= counter + 1'b1;
    end
    
    // Next state logic: determine next state based on current state and timer
    always @(*) begin
        case (current_state)
            RED: begin
                if (counter >= RED_TIME)
                    next_state = GREEN;
                else
                    next_state = RED;
            end
            
            GREEN: begin
                if (counter >= GREEN_TIME)
                    next_state = YELLOW;
                else
                    next_state = GREEN;
            end
            
            YELLOW: begin
                if (counter >= YELLOW_TIME)
                    next_state = RED;
                else
                    next_state = YELLOW;
            end
            
            default: next_state = RED;
        endcase
    end
    
    // Output logic: set light outputs based on current state
    always @(*) begin
        case (current_state)
            RED: begin
                red_light = 1'b1;
                yellow_light = 1'b0;
                green_light = 1'b0;
            end
            
            GREEN: begin
                red_light = 1'b0;
                yellow_light = 1'b0;
                green_light = 1'b1;
            end
            
            YELLOW: begin
                red_light = 1'b0;
                yellow_light = 1'b1;
                green_light = 1'b0;
            end
            
            default: begin
                red_light = 1'b1;
                yellow_light = 1'b0;
                green_light = 1'b0;
            end
        endcase
    end
    
endmodule

// Testbench for the traffic light controller
module traffic_light_tb;
    reg clk;
    reg reset;
    wire red_light, yellow_light, green_light;
    
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .red_light(red_light),
        .yellow_light(yellow_light),
        .green_light(green_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end
    
    // Test sequence
    initial begin
        reset = 1;
        #20;
        reset = 0;
        
        // Run for a few cycles to observe state transitions
        #50000000;  // Run for a long time to see multiple cycles
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | State: Red=%b, Yellow=%b, Green=%b", 
                 $time, red_light, yellow_light, green_light);
    end
    
endmodule