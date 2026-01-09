//FileName: addrgen_src1_sparse.v
//Author: Wu Linfeng
//Date: 2025.6.11
//Description: 
`timescale 1ns/1ps

module addrgen_src1_sparse (
//INPUT
//Global signals
    clk, 
    rst_n,
//Signals from Main Controller
    sto_start_i,    //首次乒乓乘法计算启动信号
    matrix_Arow_i,  //矩阵A的行数
//Signals from Memory Controller
    A_pingpong_i,   //A矩阵的乒乓模式
    dma_src_ack_i,  //DMA源端口的ack握手信号
//Signals from fsm
    current_state_i,    //乘法当前状态，用于清零寄存器
    address_start_i,    //乘法乒乓启动信号

//OUTPUT
//Signals to Sram
//SRAM bank control signals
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
    src_pp_finish_o //乘法乒乓出数结束信号
);
input clk;
input rst_n;
input sto_start_i;
input [5:0]matrix_Arow_i;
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
localparam COL_MAX     = 2'b11;

//wire
wire condition_AddrPlus1;
wire condition_App_finish;
wire A_repeat_times;
wire condition_A_finish;

//reg
reg en;
reg en_r;
reg en_2cycle; //每2拍使能一次
reg AddrPlus1_r; //地址加1寄存器
reg A_finish_r; //A矩阵计算完成寄存器
reg App_finish_r; //当前乒乓乘法计算完成寄存器
reg set_zero;
reg [1:0]col_cnt;
reg [15:0]bce_sel;
reg A_row_cnt;
reg A_repeat_cnt; 

//MAIN CODE
assign condition_AddrPlus1 = en_2cycle && (col_cnt == COL_MAX);  //当遍历完A矩阵的16列后，地址加1
assign A_repeat_times = (matrix_Arow_i == 6'd32) ? 1'b00 : 1'b1; //当A矩阵行数为32时，表示A矩阵只需要遍历一次，否则需要遍历两次
assign condition_A_finish = en_2cycle && (col_cnt == COL_MAX) && A_row_cnt; //当遍历完A矩阵的16列后，且A矩阵行也遍历完成，表示A矩阵乘法计算完成
assign condition_App_finish = en_2cycle && (col_cnt == COL_MAX) && A_row_cnt && A_repeat_cnt == A_repeat_times;   //当遍历完A矩阵的16列后，且A矩阵行也遍历完成，且A矩阵循环遍历完毕后，表示当前乒乓乘法计算完成

//当访存控制器读操作时，选择对应读模式，否则置零
always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        bwmode_ping_o <= 2'b00;
    else if(set_zero)
        bwmode_ping_o <= 2'b00;
    else if(sto_start_i || address_start_i)
        bwmode_ping_o <= A_pingpong_i ? 2'b00 : READ_128BIT;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        bwmode_pang_o <= 2'b00;
    else if(set_zero)
        bwmode_pang_o <= 2'b00;
    else if(sto_start_i || address_start_i)
        bwmode_pang_o <= A_pingpong_i ? READ_128BIT : 2'b00;
end

//start后的使能信号，A遍历完成后使能信号清零
always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        en <= 1'b0;
    else if(set_zero || App_finish_r)
        en <= 1'b0;
    else if(sto_start_i || address_start_i)
        en <= 1'b1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        en_2cycle <= 1'b0;
    else if(App_finish_r)
        en_2cycle <= 1'b0; 
    else if(en)
        en_2cycle <= ~en_2cycle; //每2拍使能一次
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n) begin
        AddrPlus1_r <= 1'b0;
        A_finish_r <= 1'b0;
        App_finish_r <= 1'b0;
    end
    else begin
        AddrPlus1_r <= condition_AddrPlus1; 
        A_finish_r <= condition_A_finish;
        App_finish_r <= condition_App_finish;
    end
end

//当当前状态为IDLE时，清零寄存器
always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        set_zero <= 1'b0;
    else if(current_state_i == IDLE)
        set_zero <= 1'b1;
    else
        set_zero <= 1'b0;
end

//列计数器，每2拍加1，8拍后（4次加一）表示遍历完了A矩阵的16列
always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        col_cnt <= 2'b0;
    else if(set_zero)
        col_cnt <= 2'b0;
    else if(sto_start_i || address_start_i)
        col_cnt <= 2'b0;
    else if(en_2cycle)
        col_cnt <= col_cnt + 2'h1;
end

//A矩阵列遍历次数计数器
 always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        A_row_cnt <= 1'b0;
    else if(set_zero)
        A_row_cnt <= 1'b0;
    else if(A_finish_r)
        A_row_cnt <= 1'b0;
    else if(AddrPlus1_r)
        A_row_cnt <= 1'b1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        A_repeat_cnt <= 1'b0;
    else if(set_zero || condition_App_finish)
        A_repeat_cnt <= 1'b0;
    else if(condition_A_finish)
        A_repeat_cnt <= 1'b1; //当A矩阵行遍历完成
end

//源1每次只选通4个bank，依次循环选通，bce_sel信号作为bank选通信号
always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        bce_sel <= 16'b0;
    else if(set_zero)
        bce_sel <= 16'b0;
    else if(sto_start_i || address_start_i)
        bce_sel <= 16'h000f;
    else if(en_2cycle)
        bce_sel <= {bce_sel[11:0], bce_sel[15:12]};
end

//读地址信号，当遍历完16列后，地址加1
always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        braddr_o <= 4'b0;
    else if(set_zero)
        braddr_o <= 4'b0;
    else if(sto_start_i || address_start_i || A_finish_r)
        braddr_o <= 4'b0;
    else if(AddrPlus1_r)
        braddr_o <= 4'b1;
end

//bce信号输出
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
    else if(set_zero || App_finish_r)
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
    else if(set_zero || App_finish_r)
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

//乘法乒乓出数结束信号，表示当前乒乓乘法计算完成
always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        src_pp_finish_o <= 1'b0;
    else if(set_zero || dma_src_ack_i)
        src_pp_finish_o <= 1'b0;
    else if(App_finish_r)
        src_pp_finish_o <= 1'b1;
end

endmodule