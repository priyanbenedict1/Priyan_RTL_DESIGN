`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.12.2026 20:25:57
// Design Name: 
// Module Name: sub_4bit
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


module sub_4bit(
    input  [3:0] a,
    input  [3:0] b,
    input  wire  bin,
    output [7:0] y,
    output wire  bout
);

    wire b0, b1, b2;

    full_subtractor fs_0(
        .a(a[0]),
        .b(b[0]),
        .bin(bin),
        .d(y[0]),
        .bout(b0)
    );

    full_subtractor fs_1(
        .a(a[1]),
        .b(b[1]),
        .bin(b0),
        .d(y[1]),
        .bout(b1)
    );

    full_subtractor fs_2(
        .a(a[2]),
        .b(b[2]),
        .bin(b1),
        .d(y[2]),
        .bout(b2)
    );

    full_subtractor fs_3(
        .a(a[3]),
        .b(b[3]),
        .bin(b2),
        .d(y[3]),
        .bout(bout)
    );

    assign y[7:4] = 4'b0000;

endmodule