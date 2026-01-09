//FileName: addrgen_src1.v
//Author: Wu Linfeng
//Date: 2025.3.17
//Description: This module is used to generate the address and bce signals for the source1 matrix in the matrix multiplication.
//             The source1 matrix is stored in the Sram. The address is generated based on the matrix mode and the row number of the matrix.
//             The bce signals are used to select the corresponding Sram bank to read the data.
`timescale 1ns/1ps

module addrgen_src1 (
//INPUT
//Global signals
    clk,
    rst_n,
//Signals from Main Controller
    sto_start_i,
    matrix_Arow_i,
    matrix_mode_i,
//Signals from Memory Controller
    A_pingpong_i,
    dma_src_ack_i,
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
    bwmode_ping_o,
    bwmode_pang_o,
    src_pp_finish_o
);
input clk;
input rst_n;
input sto_start_i;
input [5:0]matrix_Arow_i;
input [1:0]matrix_mode_i;
input A_pingpong_i;
input dma_src_ack_i;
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
output reg [1:0]bwmode_ping_o;
output reg [1:0]bwmode_pang_o;
output reg src_pp_finish_o;

localparam FP32        = 2'b00;
localparam FP16        = 2'b01;
localparam INT8        = 2'b10;
localparam INT4        = 2'b11;
localparam IDLE        = 3'b000;
localparam READ_16BIT  = 2'b00;
localparam READ_32BIT  = 2'b01;
localparam READ_64BIT  = 2'b10;
localparam READ_128BIT = 2'b11;
localparam COL_MAX     = 4'b1111;

//wire
wire A_repeat;
wire condition_AddrPlus1;
wire condition_App_finish;

//reg
reg en;
reg en_r;
reg set_zero;
reg [3:0]col_cnt;
reg [15:0]bce_sel;
reg [1:0]bwmode_sel;
reg A_repeat_cnt;

//MAIN CODE
assign A_repeat = (matrix_mode_i == FP32) || (matrix_mode_i == INT8) || (matrix_mode_i == FP16 && !matrix_Arow_i[5]); //FP32 INT8 FP16(8*16) FP16(16*16) reuse
assign condition_AddrPlus1 = en_r && (col_cnt == COL_MAX);  
assign condition_App_finish = en_r && (col_cnt == COL_MAX) && (A_repeat == A_repeat_cnt); 

always @(*)
begin
    case(matrix_mode_i)
        FP32:   bwmode_sel = READ_128BIT;  // FP32 always uses 128-bit read mode
        FP16:   bwmode_sel = matrix_Arow_i[5] ? READ_128BIT : READ_64BIT;  // Select based on matrix row size
        INT8,   // INT8 and INT4 share the same read mode logic
        INT4:   begin
            if (matrix_Arow_i[5])      bwmode_sel = READ_128BIT;
            else if (matrix_Arow_i[4]) bwmode_sel = READ_64BIT;
            else                       bwmode_sel = READ_32BIT;
        end
        default: bwmode_sel = 2'b00; // Default to 16-bit read mode
    endcase
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        bwmode_ping_o <= 2'b00;
    else if(set_zero)
        bwmode_ping_o <= 2'b00;
    else if(sto_start_i || address_start_i)
        bwmode_ping_o <= A_pingpong_i ? 2'b00 : bwmode_sel;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        bwmode_pang_o <= 2'b00;
    else if(set_zero)
        bwmode_pang_o <= 2'b00;
    else if(sto_start_i || address_start_i)
        bwmode_pang_o <= A_pingpong_i ? bwmode_sel : 2'b00;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        en <= 1'b0;
    else if(set_zero || condition_App_finish)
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
        col_cnt <= 4'b0;
    else if(set_zero)
        col_cnt <= 4'b0;
    else if(sto_start_i || address_start_i)
        col_cnt <= 4'b0;
    else if(en_r)
        col_cnt <= col_cnt + 4'b1;
end
 
 always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        A_repeat_cnt <= 1'b0;
    else if(set_zero)
        A_repeat_cnt <= 1'b0;
    else if(sto_start_i || address_start_i)
        A_repeat_cnt <= 1'b0;
    else if(condition_AddrPlus1)
        A_repeat_cnt <= 1'b1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        bce_sel <= 16'b0;
    else if(set_zero)
        bce_sel <= 16'b0;
    else if(sto_start_i || address_start_i)
        bce_sel <= 16'h0001;
    else if(en)
        bce_sel <= {bce_sel[14:0], bce_sel[15]};
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        braddr_o <= 4'b0;
    else if(set_zero)
        braddr_o <= 4'b0;
    else if(sto_start_i || address_start_i)
        braddr_o <= 4'b0;
    else if(condition_AddrPlus1)
        braddr_o <= 4'b1;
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
        bce8_o <= 1'b0;
        bce9_o <= 1'b0;
        bce10_o <= 1'b0;
        bce11_o <= 1'b0;
        bce12_o <= 1'b0;
        bce13_o <= 1'b0;
        bce14_o <= 1'b0;
        bce15_o <= 1'b0;
    end
    else if(set_zero || condition_App_finish)
    begin
        bce0_o <= 1'b0;
        bce1_o <= 1'b0;
        bce2_o <= 1'b0;
        bce3_o <= 1'b0;
        bce4_o <= 1'b0;
        bce5_o <= 1'b0;
        bce6_o <= 1'b0;
        bce7_o <= 1'b0;
        bce8_o <= 1'b0;
        bce9_o <= 1'b0;
        bce10_o <= 1'b0;
        bce11_o <= 1'b0;
        bce12_o <= 1'b0;
        bce13_o <= 1'b0;
        bce14_o <= 1'b0;
        bce15_o <= 1'b0;
    end
    else if(en && !A_pingpong_i)
    begin
        bce0_o <= bce_sel[0];
        bce1_o <= bce_sel[1];
        bce2_o <= bce_sel[2];
        bce3_o <= bce_sel[3];
        bce4_o <= bce_sel[4];
        bce5_o <= bce_sel[5];
        bce6_o <= bce_sel[6];
        bce7_o <= bce_sel[7];
        bce8_o <= bce_sel[8];
        bce9_o <= bce_sel[9];
        bce10_o <= bce_sel[10];
        bce11_o <= bce_sel[11];
        bce12_o <= bce_sel[12];
        bce13_o <= bce_sel[13];
        bce14_o <= bce_sel[14];
        bce15_o <= bce_sel[15];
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
        bce24_o <= 1'b0;
        bce25_o <= 1'b0;
        bce26_o <= 1'b0;
        bce27_o <= 1'b0;
        bce28_o <= 1'b0;
        bce29_o <= 1'b0;
        bce30_o <= 1'b0;
        bce31_o <= 1'b0;
    end
    else if(set_zero || condition_App_finish)
    begin
        bce16_o <= 1'b0;
        bce17_o <= 1'b0;
        bce18_o <= 1'b0;
        bce19_o <= 1'b0;
        bce20_o <= 1'b0;
        bce21_o <= 1'b0;
        bce22_o <= 1'b0;
        bce23_o <= 1'b0;
        bce24_o <= 1'b0;
        bce25_o <= 1'b0;
        bce26_o <= 1'b0;
        bce27_o <= 1'b0;
        bce28_o <= 1'b0;
        bce29_o <= 1'b0;
        bce30_o <= 1'b0;
        bce31_o <= 1'b0;
    end
    else if(en && A_pingpong_i)
    begin
        bce16_o <= bce_sel[0];
        bce17_o <= bce_sel[1];
        bce18_o <= bce_sel[2];
        bce19_o <= bce_sel[3];
        bce20_o <= bce_sel[4];
        bce21_o <= bce_sel[5];
        bce22_o <= bce_sel[6];
        bce23_o <= bce_sel[7];
        bce24_o <= bce_sel[8];
        bce25_o <= bce_sel[9];
        bce26_o <= bce_sel[10];
        bce27_o <= bce_sel[11];
        bce28_o <= bce_sel[12];
        bce29_o <= bce_sel[13];
        bce30_o <= bce_sel[14];
        bce31_o <= bce_sel[15];
    end
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        src_pp_finish_o <= 1'b0;
    else if(set_zero || dma_src_ack_i)
        src_pp_finish_o <= 1'b0;
    else if(condition_App_finish)
        src_pp_finish_o <= 1'b1;
end

endmodule