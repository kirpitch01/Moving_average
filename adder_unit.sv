`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.07.2026 10:34:08
// Design Name: 
// Module Name: adder_unit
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



module adder_unit
#(
parameter DATA_WIDTH = 16

)

(
input clk,
input signed [DATA_WIDTH-1:0] a,
input signed [DATA_WIDTH-1:0] b,
output  reg  signed [DATA_WIDTH:0] result
    );
    
 always @(posedge clk)   
    begin
    
        result <= a + b;
    
    end
endmodule