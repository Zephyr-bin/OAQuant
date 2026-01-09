`timescale 1ns/1ps

module addrgen_src3 (
//INPUT
//Global signals
    clk,
    rst_n,
//Signals from Main Controller
    matrix_Ccol_i,
    matrix_mode_i,
    mixed_mode_i,
//Signals from Memory Controller
    //mid_res_pingpong_i,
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
    bwmode_o
);
//INPUT
input clk;
input rst_n;
input matrix_Ccol_i;
input [1:0]matrix_mode_i;
input mixed_mode_i;
//input mid_res_pingpong_i;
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
output reg[1:0] bwmode_o;

localparam FP32       = 2'b00;
localparam FP16       = 2'b01;
localparam INT8       = 2'b10;
localparam INT4       = 2'b11;
localparam IDLE       = 3'b000;
localparam READ_32BIT = 2'b01;

//wire
wire contditon_C_pp_finish;
wire [1:0]C_pp;

//reg
reg set_zero;
reg en;
reg en_r;
reg mid_res_pingpong;
reg [7:0]bank_sel;
reg [7:0]bce_sel;
reg [4:0]en_times;
reg [4:0]en_cnt;

//assign
assign  contditon_C_pp_finish = en && (en_cnt == en_times);
assign C_pp = (mixed_mode_i && !matrix_Ccol_i) ? 2'b11 : (mid_res_pingpong ? 2'b10 : 2'b01);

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
        INT4: en_times = 5'h10;
        default: en_times = 5'h0;
    endcase
end

always @(*)
begin
    if(mixed_mode_i)
        bank_sel = 8'b11111111;
    else
    case(matrix_mode_i)
        INT4: bank_sel = 8'b00000011;
        FP16,INT8: bank_sel = 8'b00001111;
        FP32: bank_sel = 8'b11111111;
        default: bank_sel = 8'b0;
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
    else if(address_start_i)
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
        bce_sel <= 8'b0;
    else if(set_zero || contditon_C_pp_finish)
        bce_sel <= 8'b0;
    else if(address_start_i)
        bce_sel <= bank_sel;
    else if(en)
        case(matrix_mode_i)
            INT4: bce_sel <= {bce_sel[5:0],bce_sel[7:6]};
            FP16,INT8: bce_sel <= {bce_sel[3:0],bce_sel[7:4]};
            default: bce_sel <= bce_sel;
        endcase
end


always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        en_cnt <= 5'h0;
    else if(set_zero)
        en_cnt <= 5'h0;
    else if(address_start_i)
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
    else if(address_start_i && matrix_mode_i != INT8)   //INT8中间结果区不够会断流水，所以地址不清零
        braddr_o <= 4'h0;
    else if(en_r)
        case(matrix_mode_i)
            FP32: braddr_o <= braddr_o + 1;
            FP16:
            begin
                if(mixed_mode_i && matrix_Ccol_i)
                    braddr_o <= braddr_o + 1;
                else 
                    braddr_o <= en_cnt[4:1];
            end
            INT8: braddr_o <= braddr_o + !en_cnt[0]; //不用en_cnt[4:1]是因为address_start会把en_cnt清零！
            INT4: braddr_o <= {1'b0,en_cnt[4:2]};
        endcase
end

always @(posedge clk or negedge rst_n) 
begin
    if (!rst_n) 
        bwmode_o <= 2'b00;
    else if (set_zero)
        bwmode_o <= 2'b00;
    else if (address_start_i)
        bwmode_o <= READ_32BIT;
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
    else if(set_zero || contditon_C_pp_finish || (C_pp[1] && en_cnt[0]))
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
        bce0_o <= bce_sel[0];
        bce1_o <= bce_sel[1];
        bce2_o <= bce_sel[2];
        bce3_o <= bce_sel[3];
        bce4_o <= bce_sel[4];
        bce5_o <= bce_sel[5];
        bce6_o <= bce_sel[6];
        bce7_o <= bce_sel[7];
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
    else if(set_zero || contditon_C_pp_finish || (C_pp[0] && !en_cnt[0]))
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
        bce8_o <= bce_sel[0];
        bce9_o <= bce_sel[1];
        bce10_o <= bce_sel[2];
        bce11_o <= bce_sel[3];
        bce12_o <= bce_sel[4];
        bce13_o <= bce_sel[5];
        bce14_o <= bce_sel[6];
        bce15_o <= bce_sel[7];
    end
end

endmodule