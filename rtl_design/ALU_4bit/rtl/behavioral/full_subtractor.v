`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.12.2026 20:24:16
// Design Name: 
// Module Name: full_subtractor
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


module full_subtractor(
    input wire a,
    input wire b,
    input wire bin,
    output wire d,
    output wire bout
);

    assign d    = a ^ b ^ bin;
    assign bout = (~a & b) | (b & bin) | (~a & bin);

endmodule