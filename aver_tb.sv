`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.07.2026 10:17:06
// Design Name: 
// Module Name: aver_tb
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


module aver_tb(

    );
    
    reg clk = 0;
    reg [15:0] shift_res [7:0];
    integer k;
    initial begin
    
    for (k = 0; k < 8; k = k+1 )
    shift_res[k] = -16'd32700;
    
   
    forever #4
    clk = ~clk;
    
    end 
Averaging_FIR aver
(
    .clk(clk),
    .data_in(16'd32767)
//    .shift_res(shift_res)
    );
endmodule
