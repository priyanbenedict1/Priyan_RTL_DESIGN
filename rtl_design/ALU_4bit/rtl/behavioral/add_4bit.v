`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.12.2026 20:20:29
// Design Name: 
// Module Name: add_4bit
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


module add_4bit(
    input [3:0] a,
    input [3:0] b,
    input wire cin,
    output [7:0] y,
    output wire c
);

    wire c0, c1, c2;

    full_adder fa_0(
        .a(a[0]),
        .b(b[0]),
        .cin(cin),
        .s(y[0]),
        .c(c0)
    );

    full_adder fa_1(
        .a(a[1]),
        .b(b[1]),
        .cin(c0),
        .s(y[1]),
        .c(c1)
    );

    full_adder fa_2(
        .a(a[2]),
        .b(b[2]),
        .cin(c1),
        .s(y[2]),
        .c(c2)
    );

    full_adder fa_3(
        .a(a[3]),
        .b(b[3]),
        .cin(c2),
        .s(y[3]),
        .c(c)
    );

    assign y[7:4] = 4'b0000;
endmodule