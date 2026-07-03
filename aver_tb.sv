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
    wire [15:0] shifted_out;
    wire [19:0] out;
    wire [18:0]reconstr = 16'd0;
    reg [15:0] data_in = 16'd0;
    reg [15:0] data_gen [255:0];
    reg [7:0]cnt = 8'd0; 
    assign shifted_out = out[19:4];
    assign reconstr = {shifted_out, 3'd0};
    integer k;
  
    initial begin
        for ( k = 0; k < 256; k = k +1 )
            begin
                data_gen[k] =  ( 0.5*$sin(0.125*k) + 0.5*$sin(4*k) )* 2**15;
            
            end
   
    forever #4
    clk = ~clk;
    
    end 

    initial begin
    
        forever 
        begin
        data_in = data_gen[cnt];
        cnt = cnt +1;
        @(posedge clk);
        end
    end


Adder_tree_for_power2 adder_tree
(
    .clk(clk),
//    .data_in(16'd32768),
    .data_in(data_in),
    .data_out(out)
//    .shift_res(shift_res)
    );
endmodule
