`timescale 1ns/1ps

module addrgen_mid_in(
//Global signals
    clk,
    rst_n,
//signal from main controller
    matrix_mode_i,
    matrix_Ccol_i,
//signal from fsm
    current_state_i,
    address_start_i,

//signal from pe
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

//signal to sram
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
    bwaddr_o,
    bwmode_ping_o,
    bwmode_pong_o,
    bwren_ping_o,
    bwren_pong_o,
    mid_res_in_finish_o
);
//INPUT
input clk;
input rst_n;
input [1:0]matrix_mode_i;
input matrix_Ccol_i;
input [2:0]current_state_i;
input address_start_i;
input pe_finish_i;
input [127:0]pe_result0_i;
input [127:0]pe_result1_i;
input [127:0]pe_result2_i;
input [127:0]pe_result3_i;
input [127:0]pe_result4_i;
input [127:0]pe_result5_i;
input [127:0]pe_result6_i;
input [127:0]pe_result7_i;
input [127:0]pe_result8_i;
input [127:0]pe_result9_i;
input [127:0]pe_result10_i;
input [127:0]pe_result11_i;
input [127:0]pe_result12_i;
input [127:0]pe_result13_i;
input [127:0]pe_result14_i;
input [127:0]pe_result15_i;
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
output reg [127:0]bwdata0_o;
output reg [127:0]bwdata1_o;
output reg [127:0]bwdata2_o;
output reg [127:0]bwdata3_o;
output reg [127:0]bwdata4_o;
output reg [127:0]bwdata5_o;
output reg [127:0]bwdata6_o;
output reg [127:0]bwdata7_o;
output reg [127:0]bwdata8_o;
output reg [127:0]bwdata9_o;
output reg [127:0]bwdata10_o;
output reg [127:0]bwdata11_o;
output reg [127:0]bwdata12_o;
output reg [127:0]bwdata13_o;
output reg [127:0]bwdata14_o;
output reg [127:0]bwdata15_o;
output reg [3:0]bwaddr_o;
output reg [1:0]bwmode_ping_o;
output reg [1:0]bwmode_pong_o;
output reg bwren_ping_o;
output reg bwren_pong_o;
output reg mid_res_in_finish_o;

localparam FP32         = 2'b00;
localparam FP16         = 2'b01;
localparam INT8         = 2'b10;
localparam INT4         = 2'b11;
localparam IDLE         = 3'b000;
localparam WRITE_128BIT = 2'b11;

//wire
wire condition_mid_respp_finish;
wire [1:0]C_pp;
wire pe_finish;

//reg
reg pe_finish_times;
reg set_zero;
reg pe_finish_cnt;
reg C_pingpong;
reg pe_finish_r;

//MAIN CODE
assign pe_finish = matrix_mode_i == INT4 ? 1'b0 : pe_finish_i;
assign condition_mid_respp_finish = pe_finish_i && (pe_finish_cnt == pe_finish_times);
assign C_pp = (matrix_mode_i == FP16 || matrix_mode_i == INT8) ? 2'b11 : (C_pingpong ? 2'b10 : 2'b01);

always @(*)
begin
    case(matrix_mode_i)
        FP32: pe_finish_times = 1'h1;
        FP16: 
        begin
            if(matrix_Ccol_i) pe_finish_times = 1'h0;
            else pe_finish_times = 1'h1;
        end
        INT8: pe_finish_times = 1'h1;
        //INT4: pe_finish_times = 3'h1;
        default: pe_finish_times = 1'h0;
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
        pe_finish_r <= 1'b0;
    else
        pe_finish_r <= pe_finish;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        C_pingpong <= 1'b0;
    else if(set_zero)
        C_pingpong <= 1'b0;
    else if(condition_mid_respp_finish)
        C_pingpong <= ~C_pingpong;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n) 
        pe_finish_cnt <= 1'h0;
    else if(set_zero || address_start_i)
        pe_finish_cnt <= 1'h0;
    else if(pe_finish) 
        pe_finish_cnt <= ~pe_finish_cnt;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        mid_res_in_finish_o <= 1'b0;
    else if(set_zero)
        mid_res_in_finish_o <= 1'b0;
    else if(address_start_i)
        mid_res_in_finish_o <= 1'b0;
    else if(condition_mid_respp_finish)
        mid_res_in_finish_o <= 1'b1;
end

always @(posedge clk or negedge rst_n) 
begin
    if(!rst_n)
        bwaddr_o <= 4'h0;
    else if(set_zero)
        bwaddr_o <= 4'h0;
    else if(address_start_i)
        bwaddr_o <= 4'h0;
    else if(pe_finish_r)
        bwaddr_o <= bwaddr_o + 4'h1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        bwren_ping_o <= 1'b0;
        bwmode_ping_o <= 2'b0;
    end
    else if(pe_finish && C_pp[0])
    begin
        bwren_ping_o <= 1'b1;
        bwmode_ping_o <= WRITE_128BIT;
    end
    else
    begin
        bwren_ping_o <= 1'b0;
        bwmode_ping_o <= 2'b0;
    end
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        bwren_pong_o <= 1'b0;
        bwmode_pong_o <= 2'b0;
    end
    else if(pe_finish && C_pp[1])
    begin
        bwren_pong_o <= 1'b1;
        bwmode_pong_o <= WRITE_128BIT;
    end
    else
    begin
        bwren_pong_o <= 1'b0;
        bwmode_pong_o <= 2'b0;
    end
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        bwdata0_o <= 128'h0;
        bwdata1_o <= 128'h0;
        bwdata2_o <= 128'h0;
        bwdata3_o <= 128'h0;
        bwdata4_o <= 128'h0;
        bwdata5_o <= 128'h0;
        bwdata6_o <= 128'h0;
        bwdata7_o <= 128'h0;
    end
    else if(pe_finish && C_pp[0])
    begin
        bwdata0_o <= pe_result0_i;
        bwdata1_o <= pe_result1_i;
        bwdata2_o <= pe_result2_i;
        bwdata3_o <= pe_result3_i;
        bwdata4_o <= pe_result4_i;
        bwdata5_o <= pe_result5_i;
        bwdata6_o <= pe_result6_i;
        bwdata7_o <= pe_result7_i;
    end
    else
    begin
        bwdata0_o <= 128'h0;
        bwdata1_o <= 128'h0;
        bwdata2_o <= 128'h0;
        bwdata3_o <= 128'h0;
        bwdata4_o <= 128'h0;
        bwdata5_o <= 128'h0;
        bwdata6_o <= 128'h0;
        bwdata7_o <= 128'h0;
    end
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        bwdata8_o  <= 128'h0;
        bwdata9_o  <= 128'h0;
        bwdata10_o <= 128'h0;
        bwdata11_o <= 128'h0;
        bwdata12_o <= 128'h0;
        bwdata13_o <= 128'h0;
        bwdata14_o <= 128'h0;
        bwdata15_o <= 128'h0;
    end
    else if(pe_finish && C_pp[1])
    begin
        bwdata8_o  <= C_pp[0] ? pe_result8_i : pe_result0_i;
        bwdata9_o  <= C_pp[0] ? pe_result9_i : pe_result1_i;
        bwdata10_o <= C_pp[0] ? pe_result10_i : pe_result2_i;
        bwdata11_o <= C_pp[0] ? pe_result11_i : pe_result3_i;
        bwdata12_o <= C_pp[0] ? pe_result12_i : pe_result4_i;
        bwdata13_o <= C_pp[0] ? pe_result13_i : pe_result5_i;
        bwdata14_o <= C_pp[0] ? pe_result14_i : pe_result6_i;
        bwdata15_o <= C_pp[0] ? pe_result15_i : pe_result7_i;
    end
    else
    begin
        bwdata8_o  <= 128'h0;
        bwdata9_o  <= 128'h0;
        bwdata10_o <= 128'h0;
        bwdata11_o <= 128'h0;
        bwdata12_o <= 128'h0;
        bwdata13_o <= 128'h0;
        bwdata14_o <= 128'h0;
        bwdata15_o <= 128'h0;
    end 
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
    else if(pe_finish && C_pp[0])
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
    else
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
    else if(pe_finish && C_pp[1])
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
    else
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
end
endmodule