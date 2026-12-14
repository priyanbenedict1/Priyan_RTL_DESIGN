`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.12.2026 20:46:42
// Design Name: 
// Module Name: alu_4bit_top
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


module alu_4bit_top(
    input  [3:0] a,
    input  [3:0] b,
    input  wire  cin,
    input  wire  bin,
    input  [2:0] opcode,
    output reg [7:0] y,
    output reg       carry,
    output reg       borrow
);

    wire [7:0] add_y, sub_y, mul_y, and_y, or_y, xor_y;
    wire       add_c, sub_bout;

    add_4bit u_add (
        .a   (a),
        .b   (b),
        .cin (cin),
        .y   (add_y),
        .c   (add_c)
    );

    sub_4bit u_sub (
        .a    (a),
        .b    (b),
        .bin  (bin),
        .y    (sub_y),
        .bout (sub_bout)
    );

    mul_4bit u_mul (
        .a (a),
        .b (b),
        .y (mul_y)
    );

    and_4bit u_and (
        .a (a),
        .b (b),
        .y (and_y)
    );

    or_4bit u_or (
        .a (a),
        .b (b),
        .y (or_y)
    );

    xor_4bit u_xor (
        .a (a),
        .b (b),
        .y (xor_y)
    );

    always @(*) begin
        y  = 8'd0;
        carry  = 1'b0;
        borrow = 1'b0;

        case (opcode)
            3'b000: begin
                y = add_y;
                carry = add_c;
            end
            3'b001: begin
                y = sub_y;
                borrow = sub_bout;
            end
            3'b010: y = mul_y;
            3'b011: y = and_y;
            3'b100: y = or_y;
            3'b101: y = xor_y;
            default: y = 8'd0;
        endcase
    end

endmodule