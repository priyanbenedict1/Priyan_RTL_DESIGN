`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 17:13:38
// Design Name: 
// Module Name: transmitter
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


module transmitter(
         input clk,wr_enb,
         [7:0] data_in,
         output reg tx, busy

    );
    
    
           parameter idle_state = 2'b00;
           parameter start_state = 2'b01;
           parameter data_state = 2'b10;
           parameter stop_state = 2'b11;
           
           reg [7:0]data;
           reg [2:0] index ;
           reg [1:0] state = idle_state;
             always@(posedge clk)
               begin
                 if(rst)
                  tx = 1'b1;
                end
              
                              always@(posedge clk)
                              begin 
                                case(state)
                                idle_state:
                                    begin 
                                         if(wr_eb)
                                              begin
                                                state <= start_state;
                                                date <= data_in ;
                                                index <= 3'h0;
                                                end 
                                            else 
                                               state <= idle_state;
                                               end 
                                 start_state:
                                 begin 
                                 if (enb)
                                   begin 
                                   tx <= 1'b0;
                                   state <= data_state;
                                   end
                                   else 
                                   state <= start_state;
                                   end              
endmodule
