`timescale 1ns / 1ps

module addrgen_res(
//Global Signals
    clk,
    rst_n,
//Signals from Main Controller
    matrix_mode_i,
    matrix_Ccol_i,
    mixed_mode_i,
    //res_pingpong_i,
//Signals from FSM
    current_state_i,
    dma_res_ack_i,
//Signals from PE
    pe_finish_i,
    pe_result0_i,
    pe_result1_i,
    pe_result2_i,
    pe_result3_i,
    pe_result4_i,
    pe_result5_i,
    pe_result6_i,
    pe_result7_i,
    pe_result8_i,
    pe_result9_i,
    pe_result10_i,
    pe_result11_i,
    pe_result12_i,
    pe_result13_i,
    pe_result14_i,
    pe_result15_i,

//Signals to SRAM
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
    bwdata0_o,
    bwdata1_o,
    bwdata2_o,
    bwdata3_o,
    bwdata4_o,
    bwdata5_o,
    bwdata6_o,
    bwdata7_o,
    bwdata8_o,
    bwdata9_o,
    bwdata10_o,
    bwdata11_o,
    bwdata12_o,
    bwdata13_o,
    bwdata14_o,
    bwdata15_o,
    bwdata16_o,
    bwdata17_o,
    bwdata18_o,
    bwdata19_o,
    bwdata20_o,
    bwdata21_o,
    bwdata22_o,
    bwdata23_o,
    bwdata24_o,
    bwdata25_o,
    bwdata26_o,
    bwdata27_o,
    bwdata28_o,
    bwdata29_o,
    bwdata30_o,
    bwdata31_o,
    bwaddr_o,
    bwmode_o,
    bwren0_o,
    bwren1_o,
    bwren2_o,
    bwren3_o,
    res_pp_finish_o
);

input clk;
input rst_n;
input [1:0]matrix_mode_i;
input matrix_Ccol_i;
input mixed_mode_i;
//input res_pingpong_i;
input [2:0]current_state_i;
input pe_finish_i;
input dma_res_ack_i;
input [31:0]pe_result0_i;
input [31:0]pe_result1_i;
input [31:0]pe_result2_i;
input [31:0]pe_result3_i;
input [31:0]pe_result4_i;
input [31:0]pe_result5_i;
input [31:0]pe_result6_i;
input [31:0]pe_result7_i;
input [31:0]pe_result8_i;
input [31:0]pe_result9_i;
input [31:0]pe_result10_i;
input [31:0]pe_result11_i;
input [31:0]pe_result12_i;
input [31:0]pe_result13_i;
input [31:0]pe_result14_i;
input [31:0]pe_result15_i;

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
output reg [31:0]bwdata0_o;
output reg [31:0]bwdata1_o;
output reg [31:0]bwdata2_o;
output reg [31:0]bwdata3_o;
output reg [31:0]bwdata4_o;
output reg [31:0]bwdata5_o;
output reg [31:0]bwdata6_o;
output reg [31:0]bwdata7_o;
output reg [31:0]bwdata8_o;
output reg [31:0]bwdata9_o;
output reg [31:0]bwdata10_o;
output reg [31:0]bwdata11_o;
output reg [31:0]bwdata12_o;
output reg [31:0]bwdata13_o;
output reg [31:0]bwdata14_o;
output reg [31:0]bwdata15_o;
output reg [31:0]bwdata16_o;
output reg [31:0]bwdata17_o;
output reg [31:0]bwdata18_o;
output reg [31:0]bwdata19_o;
output reg [31:0]bwdata20_o;
output reg [31:0]bwdata21_o;
output reg [31:0]bwdata22_o;
output reg [31:0]bwdata23_o;
output reg [31:0]bwdata24_o;
output reg [31:0]bwdata25_o;
output reg [31:0]bwdata26_o;
output reg [31:0]bwdata27_o;
output reg [31:0]bwdata28_o;
output reg [31:0]bwdata29_o;
output reg [31:0]bwdata30_o;
output reg [31:0]bwdata31_o;
output reg [3:0]bwaddr_o;
output reg [1:0]bwmode_o;
output reg bwren0_o;
output reg bwren1_o;
output reg bwren2_o;
output reg bwren3_o;
output reg res_pp_finish_o;

localparam FP32        = 2'b00;
localparam FP16        = 2'b01;
localparam INT8        = 2'b10;
localparam INT4        = 2'b11;
localparam IDLE        = 3'b000;
localparam WRITE_32BIT = 2'b01;

//wire
wire condition_res_pp_finish;
wire res_pp;

//reg
reg set_zero;
reg pe_finish_r;
reg [4:0]pe_finish_cnt;
reg [4:0]pe_finish_times;
reg [15:0]bce_sel;
reg [1:0]res_pingpong;

//main code
assign condition_res_pp_finish = pe_finish_r && (pe_finish_cnt == pe_finish_times);
assign res_pp = (matrix_mode_i == FP16 || matrix_mode_i == FP32) ? res_pingpong[0] : (pe_finish_cnt >= 5'h8);

assign bwren0_o = bce0_o || bce4_o;
assign bwren1_o = bce8_o || bce12_o;
assign bwren2_o = bce16_o;
assign bwren3_o = bce24_o;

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
        res_pingpong <= 2'b0;
    else if(set_zero)
        res_pingpong <= 2'b0;
    else if(condition_res_pp_finish)
        res_pingpong <= res_pingpong + 2'b1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        bwmode_o <= 2'b00;
    else if(set_zero)
        bwmode_o <= 2'b00;
    else
        bwmode_o <= WRITE_32BIT;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        bwaddr_o <= 4'b0;
    else if(set_zero || condition_res_pp_finish)
        bwaddr_o <= 4'b0;
    else if(pe_finish_r)
        if(matrix_mode_i == FP16)
            bwaddr_o <= pe_finish_cnt[4:1];
        else
            bwaddr_o <= bwaddr_o + 1'b1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        pe_finish_r <= 1'b0;
    else
        pe_finish_r <= pe_finish_i;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        pe_finish_cnt <= 5'b0;
    else if(set_zero || condition_res_pp_finish)
        pe_finish_cnt <= 5'b0;
    else if(pe_finish_i)
        pe_finish_cnt <= pe_finish_cnt + 1'b1;
end

always @(*)
begin
    case(matrix_mode_i)
        FP32: pe_finish_times = 5'h8;
        FP16: 
        begin
            if(matrix_Ccol_i)
                pe_finish_times = 5'h8;
            else
                pe_finish_times = 5'h10;
        end
        INT8,INT4: pe_finish_times = 5'h10;
    endcase
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        res_pp_finish_o <= 1'b0;
    else if(res_pp_finish_o)
        res_pp_finish_o <= 1'b0;
    else if(condition_res_pp_finish)
        res_pp_finish_o <= 1'b1;
end

always @(*)
begin
    case(matrix_mode_i)
    FP32: 
    begin
        if(!res_pingpong[1])
            bce_sel = 16'h00ff;
        else
            bce_sel = 16'hff00;
    end
    FP16:
    begin
        if(!pe_finish_cnt[0] && !mixed_mode_i)
            bce_sel = 16'h000f;
        else if(pe_finish_cnt[0] && !mixed_mode_i)
            bce_sel = 16'h00f0;
        else if(!pe_finish_cnt[0] && mixed_mode_i)
            bce_sel = 16'h00ff;
        else
            bce_sel = 16'hff00;
    end
    INT8,INT4: bce_sel = 16'hffff;
    default: bce_sel = 16'h0;
    endcase
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        bce0_o  <= 1'b0;
        bce1_o  <= 1'b0;
        bce2_o  <= 1'b0;
        bce3_o  <= 1'b0;
        bce4_o  <= 1'b0;
        bce5_o  <= 1'b0;
        bce6_o  <= 1'b0;
        bce7_o  <= 1'b0;
        bce16_o <= 1'b0;
        bce17_o <= 1'b0;
        bce18_o <= 1'b0;
        bce19_o <= 1'b0;
        bce20_o <= 1'b0;
        bce21_o <= 1'b0;
        bce22_o <= 1'b0;
        bce23_o <= 1'b0;
    end
    else if(!res_pp && pe_finish_i)
    begin
        bce0_o  <= bce_sel[0];
        bce1_o  <= bce_sel[1];
        bce2_o  <= bce_sel[2];
        bce3_o  <= bce_sel[3];
        bce4_o  <= bce_sel[4];
        bce5_o  <= bce_sel[5];
        bce6_o  <= bce_sel[6];
        bce7_o  <= bce_sel[7];
        bce16_o <= bce_sel[8];
        bce17_o <= bce_sel[9];
        bce18_o <= bce_sel[10];
        bce19_o <= bce_sel[11];
        bce20_o <= bce_sel[12];
        bce21_o <= bce_sel[13];
        bce22_o <= bce_sel[14];
        bce23_o <= bce_sel[15];
    end
    else
    begin
        bce0_o  <= 1'b0;
        bce1_o  <= 1'b0;
        bce2_o  <= 1'b0;
        bce3_o  <= 1'b0;
        bce4_o  <= 1'b0;
        bce5_o  <= 1'b0;
        bce6_o  <= 1'b0;
        bce7_o  <= 1'b0;
        bce16_o <= 1'b0;
        bce17_o <= 1'b0;
        bce18_o <= 1'b0;
        bce19_o <= 1'b0;
        bce20_o <= 1'b0;
        bce21_o <= 1'b0;
        bce22_o <= 1'b0;
        bce23_o <= 1'b0;
    end
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        bwdata0_o <= 32'b0;
        bwdata1_o <= 32'b0;
        bwdata2_o <= 32'b0;
        bwdata3_o <= 32'b0;
        bwdata4_o <= 32'b0;
        bwdata5_o <= 32'b0;
        bwdata6_o <= 32'b0;
        bwdata7_o <= 32'b0;
        bwdata16_o <= 32'b0;
        bwdata17_o <= 32'b0;
        bwdata18_o <= 32'b0;
        bwdata19_o <= 32'b0;
        bwdata20_o <= 32'b0;
        bwdata21_o <= 32'b0;
        bwdata22_o <= 32'b0;
        bwdata23_o <= 32'b0;
    end
    else if(pe_finish_i && !res_pp)
    begin
        bwdata0_o <= pe_result0_i;
        bwdata1_o <= pe_result1_i;
        bwdata2_o <= pe_result2_i;
        bwdata3_o <= pe_result3_i;
        bwdata4_o <= pe_result4_i;
        bwdata5_o <= pe_result5_i;
        bwdata6_o <= pe_result6_i;
        bwdata7_o <= pe_result7_i;
        bwdata16_o <= (mixed_mode_i || matrix_mode_i == FP32) ? pe_result0_i : pe_result8_i;
        bwdata17_o <= (mixed_mode_i || matrix_mode_i == FP32) ? pe_result1_i : pe_result9_i;
        bwdata18_o <= (mixed_mode_i || matrix_mode_i == FP32) ? pe_result2_i : pe_result10_i;
        bwdata19_o <= (mixed_mode_i || matrix_mode_i == FP32) ? pe_result3_i : pe_result11_i;
        bwdata20_o <= (mixed_mode_i || matrix_mode_i == FP32) ? pe_result4_i : pe_result12_i;
        bwdata21_o <= (mixed_mode_i || matrix_mode_i == FP32) ? pe_result5_i : pe_result13_i;
        bwdata22_o <= (mixed_mode_i || matrix_mode_i == FP32) ? pe_result6_i : pe_result14_i;
        bwdata23_o <= (mixed_mode_i || matrix_mode_i == FP32) ? pe_result7_i : pe_result15_i;
    end
    else
    begin
        bwdata0_o <= 32'b0;
        bwdata1_o <= 32'b0;
        bwdata2_o <= 32'b0;
        bwdata3_o <= 32'b0;
        bwdata4_o <= 32'b0;
        bwdata5_o <= 32'b0;
        bwdata6_o <= 32'b0;
        bwdata7_o <= 32'b0;
        bwdata16_o <= 32'b0;
        bwdata17_o <= 32'b0;
        bwdata18_o <= 32'b0;
        bwdata19_o <= 32'b0;
        bwdata20_o <= 32'b0;
        bwdata21_o <= 32'b0;
        bwdata22_o <= 32'b0;
        bwdata23_o <= 32'b0;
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
        bce24_o <= 1'b0;
        bce25_o <= 1'b0;
        bce26_o <= 1'b0;
        bce27_o <= 1'b0;
        bce28_o <= 1'b0;
        bce29_o <= 1'b0;
        bce30_o <= 1'b0;
        bce31_o <= 1'b0;
    end
    else if(res_pp && pe_finish_i)
    begin
        bce8_o  <= bce_sel[0];
        bce9_o  <= bce_sel[1];
        bce10_o <= bce_sel[2];
        bce11_o <= bce_sel[3];
        bce12_o <= bce_sel[4];
        bce13_o <= bce_sel[5];
        bce14_o <= bce_sel[6];
        bce15_o <= bce_sel[7];
        bce24_o <= bce_sel[8];
        bce25_o <= bce_sel[9];
        bce26_o <= bce_sel[10];
        bce27_o <= bce_sel[11];
        bce28_o <= bce_sel[12];
        bce29_o <= bce_sel[13];
        bce30_o <= bce_sel[14];
        bce31_o <= bce_sel[15];
    end
    else
    begin
        bce8_o  <= 1'b0;
        bce9_o  <= 1'b0;
        bce10_o <= 1'b0;
        bce11_o <= 1'b0;
        bce12_o <= 1'b0;
        bce13_o <= 1'b0;
        bce14_o <= 1'b0;
        bce15_o <= 1'b0;
        bce24_o <= 1'b0;
        bce25_o <= 1'b0;
        bce26_o <= 1'b0;
        bce27_o <= 1'b0;
        bce28_o <= 1'b0;
        bce29_o <= 1'b0;
        bce30_o <= 1'b0;
        bce31_o <= 1'b0;
    end
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        bwdata8_o  <= 32'b0;
        bwdata9_o  <= 32'b0;
        bwdata10_o <= 32'b0;
        bwdata11_o <= 32'b0;
        bwdata12_o <= 32'b0;
        bwdata13_o <= 32'b0;
        bwdata14_o <= 32'b0;
        bwdata15_o <= 32'b0;
        bwdata24_o <= 32'b0;
        bwdata25_o <= 32'b0;
        bwdata26_o <= 32'b0;
        bwdata27_o <= 32'b0;
        bwdata28_o <= 32'b0;
        bwdata29_o <= 32'b0;
        bwdata30_o <= 32'b0;
        bwdata31_o <= 32'b0;
    end
    else if(pe_finish_i && res_pp)
    begin
        bwdata8_o  <= pe_result0_i;
        bwdata9_o  <= pe_result1_i;
        bwdata10_o <= pe_result2_i;
        bwdata11_o <= pe_result3_i;
        bwdata12_o <= pe_result4_i;
        bwdata13_o <= pe_result5_i;
        bwdata14_o <= pe_result6_i;
        bwdata15_o <= pe_result7_i;
        bwdata24_o <= (mixed_mode_i || matrix_mode_i == FP32) ? pe_result0_i : pe_result8_i;
        bwdata25_o <= (mixed_mode_i || matrix_mode_i == FP32) ? pe_result1_i : pe_result9_i;
        bwdata26_o <= (mixed_mode_i || matrix_mode_i == FP32) ? pe_result2_i : pe_result10_i;
        bwdata27_o <= (mixed_mode_i || matrix_mode_i == FP32) ? pe_result3_i : pe_result11_i;
        bwdata28_o <= (mixed_mode_i || matrix_mode_i == FP32) ? pe_result4_i : pe_result12_i;
        bwdata29_o <= (mixed_mode_i || matrix_mode_i == FP32) ? pe_result5_i : pe_result13_i;
        bwdata30_o <= (mixed_mode_i || matrix_mode_i == FP32) ? pe_result6_i : pe_result14_i;
        bwdata31_o <= (mixed_mode_i || matrix_mode_i == FP32) ? pe_result7_i : pe_result15_i;
    end
    else
    begin
        bwdata8_o  <= 32'b0;
        bwdata9_o  <= 32'b0;
        bwdata10_o <= 32'b0;
        bwdata11_o <= 32'b0;
        bwdata12_o <= 32'b0;
        bwdata13_o <= 32'b0;
        bwdata14_o <= 32'b0;
        bwdata15_o <= 32'b0;
        bwdata24_o <= 32'b0;
        bwdata25_o <= 32'b0;
        bwdata26_o <= 32'b0;
        bwdata27_o <= 32'b0;
        bwdata28_o <= 32'b0;
        bwdata29_o <= 32'b0;
        bwdata30_o <= 32'b0;
        bwdata31_o <= 32'b0;
    end
end
endmodule