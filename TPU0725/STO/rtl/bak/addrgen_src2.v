//FileName: addrgen_src2.v
//Author: Wu Linfeng
//Date: 2025.3.20
//Description: This module is used to generate the address and bce signals for the source2 matrix in the matrix multiplication.
//             The source2 matrix is stored in the Sram. The address is generated based on the matrix mode and the column number of the matrix.
//             The bce signals are used to select the corresponding Sram bank to read the data.
`timescale 1ns/1ps

module addrgen_src2 (
//INPUT
//Global signals
    clk,
    rst_n,
//Signals from Main Controller
    sto_start_i,
    matrix_Bcol_i,
    matrix_mode_i,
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
    braddr_o,
    bwmode_o
);
input clk;
input rst_n;
input sto_start_i;
input [5:0]matrix_Bcol_i;
input [1:0]matrix_mode_i;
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
output reg [3:0]braddr_o;
output reg [1:0]bwmode_o;

localparam FP32       = 2'b00;
localparam FP16       = 2'b01;
localparam INT8       = 2'b10;
localparam INT4       = 2'b11;
localparam IDLE       = 3'b000;
localparam READ_32BIT = 2'b01;
//wire
wire condition_AddrPlus1;
wire condition_Bpp_finish;

//regs
reg [3:0]bank_num_r;
reg en;
reg en_r;
reg set_zero;
reg [3:0]cnt_Bank_num;
reg [3:0]Brow_cnt;
reg B_loop_cnt;
reg B_loop_times;
reg [7:0]bce_sel;
reg [3:0]bank_num;
reg [7:0]bank_sel;
reg [7:0]bank_sel_next;

//Main Code
assign condition_Bpp_finish = en_r && (Brow_cnt == 4'hf) && B_loop_cnt == B_loop_times;
assign condition_AddrPlus1 = en_r && (cnt_Bank_num == 4'h8);

always @(*)
begin
    case(matrix_mode_i)
        FP32: bank_num = 4'h8;
        FP16: begin
            if(matrix_Bcol_i[3])
                bank_num = 4'h4;
            else
                bank_num = 4'h8;
        end
        INT8: begin
            if(matrix_Bcol_i[5])
                bank_num = 4'h8;
            else if(matrix_Bcol_i[4])
                bank_num = 4'h4;
            else
                bank_num = 4'h2;
        end
        INT4: begin
            if(matrix_Bcol_i[5])
                bank_num = 4'h4;
            else if(matrix_Bcol_i[4])
                bank_num = 4'h2;
            else
                bank_num = 4'h1;
        end
        default: bank_num = 4'b0000;
    endcase
end

always @(*)
begin
    case(bank_num_r)
        4'h1: bank_sel = 8'b00000001;
        4'h2: bank_sel = 8'b00000011;
        4'h4: bank_sel = 8'b00001111;
        4'h8: bank_sel = 8'b11111111;
        default: bank_sel = 8'b00000000;
    endcase
end

always @(*)
begin
    case(bank_num_r)
        4'h1: bank_sel_next = {bce_sel[6:0], bce_sel[7]};
        4'h2: bank_sel_next = {bce_sel[5:0], bce_sel[7:6]};
        4'h4: bank_sel_next = {bce_sel[3:0], bce_sel[7:4]};
        4'h8: bank_sel_next = 8'b11111111;
        default: bank_sel_next = 8'b00000000;
    endcase
end

always @(*)
begin
    case(matrix_mode_i)
        FP32,INT8 : B_loop_times = 1'b1;
        FP16 : 
        begin
            if(matrix_Bcol_i[3])
                B_loop_times = 1'b0;
            else
                B_loop_times = 1'b1;
        end
        INT4 : B_loop_times = 1'b0;
        default : B_loop_times = 1'b0;
    endcase
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        B_loop_cnt <= 1'b0;
    else if(sto_start_i || address_start_i)
        B_loop_cnt <= 1'b0;
    else if(en_r && Brow_cnt == 4'hf)
        B_loop_cnt <= B_loop_cnt + 'b1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        bank_num_r <= 4'b0;
    else
        bank_num_r <= bank_num;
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
        cnt_Bank_num <= 4'b0;
    else if(set_zero)
        cnt_Bank_num <= 4'b0;
    else if(sto_start_i || address_start_i)
        cnt_Bank_num <= bank_num_r;
    else if(cnt_Bank_num == 4'h8)
        cnt_Bank_num <= bank_num_r;
    else if(en_r)
        cnt_Bank_num <= cnt_Bank_num + bank_num_r;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        braddr_o <= 4'b0;
    else if(set_zero)
        braddr_o <= 4'b0;
    else if(sto_start_i || address_start_i || Brow_cnt == 4'hf)
        braddr_o <= 4'b0;
    else if(condition_AddrPlus1)
        braddr_o <= braddr_o + 4'b1;
end    

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        bwmode_o <= 2'b00;
    else if(set_zero)
        bwmode_o <= 2'b00;
    else if(sto_start_i)
        bwmode_o <= READ_32BIT;
end


always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        Brow_cnt <= 4'b0;
    else if(set_zero)
        Brow_cnt <= 4'b0;
    else if(sto_start_i || address_start_i)
        Brow_cnt <= 4'b0;
    else if(en_r)
        Brow_cnt <= Brow_cnt + 4'b1;
end

always @(posedge clk or negedge rst_n)
begin
    if (!rst_n)
        bce_sel <= 8'b0;
    else if(set_zero)
        bce_sel <= 8'b0;
    else if(sto_start_i || address_start_i)
        bce_sel <= bank_sel;
    else if(en)
        bce_sel <= bank_sel_next;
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
    else if(en && !B_pingpong_i)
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
    else if(en && B_pingpong_i)
    begin
        bce8_o  <= bce_sel[0];
        bce9_o  <= bce_sel[1];
        bce10_o <= bce_sel[2];
        bce11_o <= bce_sel[3];
        bce12_o <= bce_sel[4];
        bce13_o <= bce_sel[5];
        bce14_o <= bce_sel[6];
        bce15_o <= bce_sel[7];
    end
end

endmodule