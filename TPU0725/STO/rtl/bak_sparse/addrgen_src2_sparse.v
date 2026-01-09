//FileName: addrgen_src2.v
//Author: Wu Linfeng
//Date: 2025.3.20
//Description: This module is used to generate the address and bce signals for the source2 matrix in the matrix multiplication.
//             The source2 matrix is stored in the Sram. The address is generated based on the matrix mode and the column number of the matrix.
//             The bce signals are used to select the corresponding Sram bank to read the data.
`timescale 1ns/1ps

module addrgen_src2_sparse (
//INPUT
//Global signals
    clk,
    rst_n,
//Signals from Main Controller
    sto_start_i,
//Signals from Memory Controller
    B_pingpong_i,
//Signals from fsm
    current_state_i,
    address_start_i,
//OUTPUT
//Signals to Sram
    bce0_o,
    bce1_o,
    bce2_o,
    bce3_o,
    bce4_o,
    bce5_o,
    bce6_o,
    bce7_o,
    bce8_o,
    bce9_o,
    bce10_o,
    bce11_o,
    bce12_o,
    bce13_o,
    bce14_o,
    bce15_o,
    bce16_o,
    bce17_o,
    bce18_o,
    bce19_o,
    bce20_o,
    bce21_o,
    bce22_o,
    bce23_o,
    bce24_o,
    bce25_o,
    bce26_o,
    bce27_o,
    bce28_o,
    bce29_o,
    bce30_o,
    bce31_o,
    braddr_o,
    bwmode_o
);
input clk;
input rst_n;
input sto_start_i;
input B_pingpong_i;
input [2:0]current_state_i;
input address_start_i;

output reg bce0_o;
output reg bce1_o;
output reg bce2_o;
output reg bce3_o;
output reg bce4_o;
output reg bce5_o;
output reg bce6_o;
output reg bce7_o;
output reg bce8_o;
output reg bce9_o;
output reg bce10_o;
output reg bce11_o;
output reg bce12_o;
output reg bce13_o;
output reg bce14_o;
output reg bce15_o;
output reg bce16_o;
output reg bce17_o;
output reg bce18_o;
output reg bce19_o;
output reg bce20_o;
output reg bce21_o;
output reg bce22_o;
output reg bce23_o;
output reg bce24_o;
output reg bce25_o;
output reg bce26_o;
output reg bce27_o;
output reg bce28_o;
output reg bce29_o;
output reg bce30_o;
output reg bce31_o;
output reg [3:0]braddr_o;
output  [1:0]bwmode_o;

localparam FP32       = 2'b00;
localparam FP16       = 2'b01;
localparam INT8       = 2'b10;
localparam INT4       = 2'b11;
localparam IDLE       = 3'b000;
localparam READ_32BIT = 2'b01;
//wire
wire condition_Bpp_finish;

//regs
reg en;
reg en_r;
reg set_zero;
reg [2:0]Brow_cnt;
reg B_loop_cnt;
reg [1:0]start_cnt;

//Main Code
assign condition_Bpp_finish = en_r && (Brow_cnt == 3'h7) && B_loop_cnt == 1'b1;
assign bwmode_o = en ? READ_32BIT : 2'b0;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        start_cnt <= 2'b0;
    else if(set_zero)
        start_cnt <= 2'b0;
    else if(sto_start_i || address_start_i)
        start_cnt <= start_cnt + 2'b1;
end  

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        B_loop_cnt <= 1'b0;
    else if(sto_start_i || address_start_i)
        B_loop_cnt <= 1'b0;
    else if(en_r && Brow_cnt == 3'h7)
        B_loop_cnt <= B_loop_cnt + 'b1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        en <= 1'b0;
    else if(set_zero || condition_Bpp_finish)
        en <= 1'b0;
    else if(sto_start_i || address_start_i)
        en <= 1'b1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        en_r <= 1'b0;
    else
        en_r <= en;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        set_zero <= 1'b0;
    else if(current_state_i == IDLE)
        set_zero <= 1'b1;
    else
        set_zero <= 1'b0;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        braddr_o <= 4'b0;
    else if(set_zero)
        braddr_o <= 4'b0;
    else if(sto_start_i || address_start_i || Brow_cnt == 3'h7)
        braddr_o <= 4'b0;
    else if(en_r)
        braddr_o <= braddr_o + 4'b1;
end    

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        Brow_cnt <= 3'b0;
    else if(set_zero)
        Brow_cnt <= 3'b0;
    else if(sto_start_i || address_start_i)
        Brow_cnt <= 3'b0;
    else if(en_r)
        Brow_cnt <= Brow_cnt + 3'b1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        bce0_o <= 1'b0;
        bce1_o <= 1'b0;
        bce2_o <= 1'b0;
        bce3_o <= 1'b0;
        bce4_o <= 1'b0;
        bce5_o <= 1'b0;
        bce6_o <= 1'b0;
        bce7_o <= 1'b0;
    end
    else if(set_zero || condition_Bpp_finish)
    begin
        bce0_o <= 1'b0;
        bce1_o <= 1'b0;
        bce2_o <= 1'b0;
        bce3_o <= 1'b0;
        bce4_o <= 1'b0;
        bce5_o <= 1'b0;
        bce6_o <= 1'b0;
        bce7_o <= 1'b0;
    end
    else if(en && !B_pingpong_i && start_cnt == 2'b01)
    begin
        bce0_o <= 1'b1;
        bce1_o <= 1'b1;
        bce2_o <= 1'b1;
        bce3_o <= 1'b1;
        bce4_o <= 1'b1;
        bce5_o <= 1'b1;
        bce6_o <= 1'b1;
        bce7_o <= 1'b1;
    end
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        bce8_o  <= 1'b0;
        bce9_o  <= 1'b0;
        bce10_o <= 1'b0;
        bce11_o <= 1'b0;
        bce12_o <= 1'b0;
        bce13_o <= 1'b0;
        bce14_o <= 1'b0;
        bce15_o <= 1'b0;
    end
    else if(set_zero || condition_Bpp_finish)
    begin
        bce8_o  <= 1'b0;
        bce9_o  <= 1'b0;
        bce10_o <= 1'b0;
        bce11_o <= 1'b0;
        bce12_o <= 1'b0;
        bce13_o <= 1'b0;
        bce14_o <= 1'b0;
        bce15_o <= 1'b0;
    end
    else if(en && !B_pingpong_i && start_cnt == 2'b10)
    begin
        bce8_o  <= 1'b1;
        bce9_o  <= 1'b1;
        bce10_o <= 1'b1;
        bce11_o <= 1'b1;
        bce12_o <= 1'b1;
        bce13_o <= 1'b1;
        bce14_o <= 1'b1;
        bce15_o <= 1'b1;
    end
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        bce16_o <= 1'b0;
        bce17_o <= 1'b0;
        bce18_o <= 1'b0;
        bce19_o <= 1'b0;
        bce20_o <= 1'b0;
        bce21_o <= 1'b0;
        bce22_o <= 1'b0;
        bce23_o <= 1'b0;
    end
    else if(set_zero || condition_Bpp_finish)
    begin
        bce16_o <= 1'b0;
        bce17_o <= 1'b0;
        bce18_o <= 1'b0;
        bce19_o <= 1'b0;
        bce20_o <= 1'b0;
        bce21_o <= 1'b0;
        bce22_o <= 1'b0;
        bce23_o <= 1'b0;
    end
    else if(en && B_pingpong_i && start_cnt == 2'b11)
    begin
        bce16_o <= 1'b1;
        bce17_o <= 1'b1;
        bce18_o <= 1'b1;
        bce19_o <= 1'b1;
        bce20_o <= 1'b1;
        bce21_o <= 1'b1;
        bce22_o <= 1'b1;
        bce23_o <= 1'b1;
    end
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        bce24_o <= 1'b0;
        bce25_o <= 1'b0;
        bce26_o <= 1'b0;
        bce27_o <= 1'b0;
        bce28_o <= 1'b0;
        bce29_o <= 1'b0;
        bce30_o <= 1'b0;
        bce31_o <= 1'b0;
    end
    else if(set_zero || condition_Bpp_finish)
    begin
        bce24_o <= 1'b0;
        bce25_o <= 1'b0;
        bce26_o <= 1'b0;
        bce27_o <= 1'b0;
        bce28_o <= 1'b0;
        bce29_o <= 1'b0;
        bce30_o <= 1'b0;
        bce31_o <= 1'b0;
    end
    else if(en && B_pingpong_i && start_cnt == 2'b00)
    begin
        bce24_o <= 1'b1;
        bce25_o <= 1'b1;
        bce26_o <= 1'b1;
        bce27_o <= 1'b1;
        bce28_o <= 1'b1;
        bce29_o <= 1'b1;
        bce30_o <= 1'b1;
        bce31_o <= 1'b1;
    end
end

endmodule