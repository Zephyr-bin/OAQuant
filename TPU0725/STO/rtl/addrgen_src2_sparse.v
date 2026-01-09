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
    matrix_Bcol_i,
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
    braddr0_o,
    braddr1_o,
    braddr2_o,
    braddr3_o,
    bwmode_o
);
input clk;
input rst_n;
input sto_start_i;
input [5:0]matrix_Bcol_i; //矩阵B的列数
input B_pingpong_i;
input [2:0]current_state_i;
input address_start_i;

output bce0_o;
output bce1_o;
output bce2_o;
output bce3_o;
output bce4_o;
output bce5_o;
output bce6_o;
output bce7_o;
output bce8_o;
output bce9_o;
output bce10_o;
output bce11_o;
output bce12_o;
output bce13_o;
output bce14_o;
output bce15_o;
output bce16_o;
output bce17_o;
output bce18_o;
output bce19_o;
output bce20_o;
output bce21_o;
output bce22_o;
output bce23_o;
output bce24_o;
output bce25_o;
output bce26_o;
output bce27_o;
output bce28_o;
output bce29_o;
output bce30_o;
output bce31_o;
output reg [3:0]braddr0_o;
output reg [3:0]braddr1_o;
output reg [3:0]braddr2_o;
output reg [3:0]braddr3_o;
output  [1:0]bwmode_o;

localparam FP32       = 2'b00;
localparam FP16       = 2'b01;
localparam INT8       = 2'b10;
localparam INT4       = 2'b11;
localparam IDLE       = 3'b000;
localparam READ_32BIT = 2'b01;
//wire
wire condition_Bpp_finish;
wire condition_B_finish;
wire B_repeat_times;

//regs
reg en;
reg en_r;
reg set_zero;
reg [3:0]braddr;
reg [2:0]Brow_cnt;
reg B_loop_cnt;
reg B_repeat_cnt;
reg [1:0]block_sel;     //稀疏模式下,一次乒乓可能要计算多块B矩阵，该信号用来指示当前B矩阵块的编号

//Main Code
assign condition_B_finish = en_r && (Brow_cnt == 3'h7) && B_loop_cnt == 1'b1;
assign B_repeat_times = matrix_Bcol_i == 6'h8 ? 1'b0 : 1'b1;
assign condition_Bpp_finish = en_r && (Brow_cnt == 3'h7) && B_loop_cnt == 1'b1 && B_repeat_cnt == B_repeat_times;
assign bwmode_o = en ? READ_32BIT : 2'b0;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        B_loop_cnt <= 1'b0;
    else if(set_zero)
        B_loop_cnt <= 1'b0;
    else if(condition_B_finish)
        B_loop_cnt <= 1'b0;
    else if(en_r && Brow_cnt == 3'h7)
        B_loop_cnt <= B_loop_cnt + 'b1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        B_repeat_cnt <= 1'b0;
    else if(set_zero)
        B_repeat_cnt <= 1'b0;
    else if(condition_Bpp_finish)
        B_repeat_cnt <= 1'b0;
    else if(condition_B_finish)
        B_repeat_cnt <= 1'b1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        block_sel <= 2'b0;
    else if(set_zero || sto_start_i || (address_start_i && matrix_Bcol_i != 6'd32)) //当m8n32k16时，B矩阵分为4块所以需要计数到4；当m16n16k16时，B矩阵分为2块，首先计算第一块，B_finish后计算另一块矩阵，当下一次乒乓开始时，变换的是A矩阵，B矩阵还是同样的两块，所以计算器要清零；m32n8k16时同理。
        block_sel <= 2'b0;
    else if(condition_B_finish)
        block_sel <= block_sel + 2'b1;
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
        braddr <= 4'b0;
    else if(set_zero)
        braddr <= 4'b0;
    else if(sto_start_i || address_start_i || Brow_cnt == 3'h7)
        braddr <= 4'b0;
    else if(en_r && en)
        braddr <= braddr + 4'b1;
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

//bce信号生成
assign {bce0_o, bce1_o, bce2_o, bce3_o, bce4_o, bce5_o, bce6_o, bce7_o} = (en && en_r && !B_pingpong_i && block_sel == 2'b00) ? 
    {8{1'b1}} :  
    {8{1'b0}};   
assign {bce8_o, bce9_o, bce10_o, bce11_o, bce12_o, bce13_o, bce14_o, bce15_o} = (en && en_r && !B_pingpong_i && block_sel == 2'b01) ? 
    {8{1'b1}} :  
    {8{1'b0}};   
assign {bce16_o, bce17_o, bce18_o, bce19_o, bce20_o, bce21_o, bce22_o, bce23_o} = (en && en_r && B_pingpong_i && block_sel == 2'b10) ? 
    {8{1'b1}} : 
    {8{1'b0}};  
assign {bce24_o, bce25_o, bce26_o, bce27_o, bce28_o, bce29_o, bce30_o, bce31_o} = (en && en_r && B_pingpong_i && block_sel == 2'b11) ? 
    {8{1'b1}} :  
    {8{1'b0}};   

assign braddr0_o = bce0_o ? braddr : 4'b0;
assign braddr1_o = bce8_o ? braddr : 4'b0;
assign braddr2_o = bce16_o ? braddr : 4'b0;
assign braddr3_o = bce24_o ? braddr : 4'b0;
endmodule