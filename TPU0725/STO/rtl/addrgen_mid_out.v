`timescale 1ns/1ps

module addrgen_mid_out(
//INPUT
//Global signals
    clk,
    rst_n,
//Signals from Main Controller
    matrix_Ccol_i,
    matrix_mode_i,
    mixed_mode_i,
//Signals from Memory Controller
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
    braddr_o,
    bwmode_ping_o,
    bwmode_pong_o,
    mid_res_out_finish_o
);
//INPUT
input clk;
input rst_n;
input matrix_Ccol_i;
input [1:0]matrix_mode_i;
input mixed_mode_i;
input dma_src_ack_i;
input [2:0]current_state_i;
input address_start_i;

//OUTPUT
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
output reg[3:0] braddr_o;
output reg[1:0] bwmode_ping_o;
output reg[1:0] bwmode_pong_o;
output reg mid_res_out_finish_o;

localparam FP32       = 2'b00;
localparam FP16       = 2'b01;
localparam INT8       = 2'b10;
localparam INT4         = 2'b11;
localparam IDLE       = 3'b000;
localparam READ_32BIT = 2'b01;

//wire
wire contditon_C_pp_finish;
wire finish_half_loop;
wire [1:0]C_pp;
wire address_start;

//reg
reg set_zero;
reg en;
reg en_r;
reg mid_res_pingpong;
reg [4:0]en_times;
reg [4:0]en_cnt;

//assign
assign address_start = mixed_mode_i == INT4 ? 1'b0 : address_start_i;
assign contditon_C_pp_finish = en && (en_cnt == en_times);
assign C_pp = matrix_mode_i == FP32 ? (mid_res_pingpong ? 2'b10 : 2'b01) : 2'b11;  

//always
always @(*)
begin
    case(matrix_mode_i)
        FP32: en_times = 5'h8;
        FP16: 
        begin
            if(matrix_Ccol_i) en_times = 5'h8;
            else en_times = 5'h10;
        end
        INT8: en_times = 5'h8;
        default: en_times = 5'h0;
    endcase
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
        en <= 1'b0;
    else if(set_zero || contditon_C_pp_finish)
        en <= 1'b0;
    else if(address_start)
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
        mid_res_pingpong <= 1'b0;
    else if(set_zero)
        mid_res_pingpong <= 1'b0;
    else if(contditon_C_pp_finish)
        mid_res_pingpong <= ~mid_res_pingpong;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        en_cnt <= 5'h0;
    else if(set_zero)
        en_cnt <= 5'h0;
    else if(address_start)
        en_cnt <= 5'h0;
    else if(en)
        en_cnt <= en_cnt + 1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        braddr_o <= 4'h0;
    else if(set_zero)
        braddr_o <= 4'h0;
    else if(address_start)
        braddr_o <= 4'h0;
    else if(en_r)
        case(matrix_mode_i)
            FP32,INT8 : braddr_o <= braddr_o + 1;
            FP16 : braddr_o <= en_cnt[4:1];
            default : braddr_o <= 4'h0;
        endcase
end

/*
always @(posedge clk or negedge rst_n) 
begin
    if (!rst_n) 
        bwmode_o <= 2'b00;
    else if (set_zero || contditon_C_pp_finish)
        bwmode_o <= 2'b00;
    else if (address_start)
        bwmode_o <= READ_32BIT;
end
*/

assign bwmode_ping_o = bce0_o ? READ_32BIT : 2'b0;
assign bwmode_pong_o = bce8_o ? READ_32BIT : 2'b0;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        mid_res_out_finish_o <= 1'b0;
    else if(mid_res_out_finish_o)
        mid_res_out_finish_o <= 1'b0;
    else if(contditon_C_pp_finish)
        mid_res_out_finish_o <= 1'b1;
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
    else if(set_zero || contditon_C_pp_finish || (en_cnt[0] && matrix_mode_i == FP16))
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
    else if(en && C_pp[0])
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
        bce8_o <= 1'b0;
        bce9_o <= 1'b0;
        bce10_o <= 1'b0;
        bce11_o <= 1'b0;
        bce12_o <= 1'b0;
        bce13_o <= 1'b0;
        bce14_o <= 1'b0;
        bce15_o <= 1'b0;
    end
    else if(set_zero || contditon_C_pp_finish || (!en_cnt[0] && matrix_mode_i == FP16))
    begin
        bce8_o <= 1'b0;
        bce9_o <= 1'b0;
        bce10_o <= 1'b0;
        bce11_o <= 1'b0;
        bce12_o <= 1'b0;
        bce13_o <= 1'b0;
        bce14_o <= 1'b0;
        bce15_o <= 1'b0;
    end
    else if(en && C_pp[1])
    begin
        bce8_o <= 1'b1;
        bce9_o <= 1'b1;
        bce10_o <= 1'b1;
        bce11_o <= 1'b1;
        bce12_o <= 1'b1;
        bce13_o <= 1'b1;
        bce14_o <= 1'b1;
        bce15_o <= 1'b1;
    end
end

endmodule