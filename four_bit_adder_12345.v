// 4-bit Adder Verilog Module
module four_bit_adder (
    input [3:0] a,      // 4-bit input A
    input [3:0] b,      // 4-bit input B
    input cin,          // Carry input
    output [3:0] sum,   // 4-bit sum output
    output cout         // Carry output
);

    // Internal wire to hold the 5-bit result (4-bit sum + carry)
    wire [4:0] result;
    
    // Perform the addition: a + b + cin
    assign result = a + b + cin;
    
    // Assign the 4-bit sum and carry out
    assign sum = result[3:0];
    assign cout = result[4];

endmodule