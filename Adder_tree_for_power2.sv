`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.07.2026 10:37:26
// Design Name: 
// Module Name: Adder_tree_for_power2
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

module Adder_tree_for_power2
#(
parameter data_width = 16,
parameter N = 16


)

(
    input clk,
    input [data_width-1:0] data_in,
    input valid_in,
    input signed [data_width-1:0]  shift_res [N-1:0],
    output [data_width - 1  + add_stages:0]data_out
    );
    assign data_out = stage[add_stages-1][0];
    localparam add_stages = $clog2(N);
//    reg [data_width-1:0] shift_res [N-1:0];
//    (* dont_touch = "true" *)  reg [data_width-1:0] summ [add_stages-1:0][N-2:0];
    integer shift =0;
    
//    (* dont_touch = "true" *)  reg  [data_width-1:0] delay_reg [N-2:0];
//    (* dont_touch = "true" *)  reg  [data_width-1:0] shift_reg [N-1:0];
//    (* dont_touch = "true" *)  wire  [data_width-1:0] value [N-1:0];    
    
     reg  [data_width-1:0] delay_reg [N-2:0];
     reg  [data_width-1:0] shift_reg [N-1:0];
     wire  [data_width-1:0] value [N-1:0];
//    integer k = 0;
    int u = 0;
//    int j;   
//    int g;  
    
    initial begin
        for (u =0 ; u < N-1; u = u +1)
            begin
                if (u < N-1)
                delay_reg[u] = {data_width{1'b0}};
            end
    
        end

     wire signed [data_width + add_stages:0] stage [add_stages-1:0][N-1:0];
    
    integer number_delay;
    
    always @(posedge clk)
        begin
            for (number_delay = 0; number_delay < N-1; number_delay  = number_delay +1)
                begin
                    if (number_delay == 0)
                        begin
                            delay_reg[number_delay] <= data_in;
                        end
                    else 
                        begin
                                delay_reg[number_delay] <= delay_reg[number_delay -1];
                                
                        end    
                
                end    
        
        
        end

    genvar i;
    generate
    
        for (i = 0; i < N/2; i = i + 1) 
        begin : stage0
            (* dont_touch = "true" *) adder_unit #(
                .DATA_WIDTH(data_width)
            ) adder_inst (
                .clk(clk),
                .a(value[i*2]),
                .b(value[i*2+1]),
                .result(stage[0][i][data_width +1 :0])
            );
        end
        
        
        
    endgenerate

   genvar j, g;
    generate
        for (j = 1; j < add_stages; j = j + 1) begin : stage_gen
            for (g = 0; g < (N >> (j+1)); g = g + 1) begin : adder_gen
//                (* dont_touch = "true" *) adder #(
                 adder_unit #(
                    .DATA_WIDTH(data_width + j)
                ) adder_inst (
                    .clk(clk),
                    .a(stage[j-1][g*2][data_width + j - 1  : 0]),
                    .b(stage[j-1][g*2+1][data_width + j - 1 : 0]),
                    .result(stage[j][g][data_width + j : 0])
                );
            end
        end
    endgenerate       


    
    genvar num_of_tap;
        generate
            for (num_of_tap = 0; num_of_tap < N; num_of_tap = num_of_tap + 1) 
                begin 
                    if (num_of_tap == 0)
                        assign value[num_of_tap]  = data_in;
                    else 
                        assign value[num_of_tap] = delay_reg[num_of_tap - 1];
                
                
                end
        endgenerate       
endmodule
