`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.12.2026 20:32:03
// Design Name: 
// Module Name: and_4bit
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module and_4bit(
    input  [3:0] a,
    input  [3:0] b,
    output [7:0] y
);

    assign y =  a & b;

endmodule

