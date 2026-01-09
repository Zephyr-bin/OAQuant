`timescale 1ns/1ps

module sto_fsm(
    clk,
    rst_n,
    sto_valid_i,
    sto_start_i,
    sparse_mode_i,
    mixed_mode_i,
    dma_src_ack_i,
    dma_src_finish_i,
    dma_res_ack_i,
    dma_res_finish_i,
    matrix_mode_i,
    matrix_Bcol_i,
    src_pp_finish_i,
    mid_res_in_finish_i,
    mid_res_out_finish_i,
    res_pp_finish_i,
    current_state_mul_o,
    current_state_add_o,
    address_start_mul_o,
    address_start_add_o,
    sto_src_ack_o,
    sto_src_finish_o,
    sto_res_ack_o,
    sto_res_finish_o
);
input clk;
input rst_n;
input sto_valid_i;
input sto_start_i;
input sparse_mode_i;
input mixed_mode_i;
input dma_src_ack_i;
input dma_src_finish_i;
input dma_res_ack_i;
input dma_res_finish_i;
input [1:0] matrix_mode_i;
input [5:0] matrix_Bcol_i;
input src_pp_finish_i;
input mid_res_in_finish_i;
input mid_res_out_finish_i;
input res_pp_finish_i;
output reg [2:0] current_state_mul_o;
output reg [2:0] current_state_add_o;
output reg address_start_mul_o;
output reg address_start_add_o;
output reg sto_src_ack_o;
output wire sto_src_finish_o;
output reg sto_res_ack_o;
output reg sto_res_finish_o;

localparam IDLE       = 3'b000;
localparam READY      = 3'b001;
localparam CAL        = 3'b010;
localparam WAIT       = 3'b011;
localparam FINISH     = 3'b111;
localparam FP32       = 2'b00;
localparam FP16       = 2'b01;
localparam INT8       = 2'b10;
localparam INT4       = 2'b11;

wire src_finish;
wire res_finish;

reg [2:0] pp_times;
reg [2:0] src_pp_cnt;
reg [2:0] res_pp_cnt;
reg [2:0] next_state_mul;
reg [2:0] next_state_add;
reg [1:0] sto_res_finish_r;
reg mid_res_out_finish_r;
reg sparse_ack_cnt;
reg src_pp_finish_r;
reg [1:0] res_ack_cnt;
reg src3_ready;
reg dma_res_ack_r;

assign src_finish = src_pp_cnt == pp_times; //稀疏模式下，部分维度下乘法只需要2次乒乓
assign res_finish = res_pp_cnt == (sparse_mode_i ? 3'h4 : pp_times);

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        current_state_add_o <= 3'b0;
        current_state_mul_o <= 3'b0;
    end
    else if(!sto_valid_i)
    begin
        current_state_add_o <= IDLE;
        current_state_mul_o <= IDLE;
    end
    else
    begin
        current_state_add_o <= next_state_add;
        current_state_mul_o <= next_state_mul;
    end
end

always @(*)
begin
    case(current_state_mul_o)
    IDLE:
    begin
        if(sto_valid_i)
            next_state_mul = READY;
        else
            next_state_mul = IDLE;
    end
    READY:
    begin
        if(sto_valid_i && sto_start_i)
            next_state_mul = CAL;
        else if(sto_valid_i)
            next_state_mul = READY;
        else
            next_state_mul = IDLE;
    end
    CAL:
    begin
        if(sto_valid_i && src_pp_finish_i)
            next_state_mul = WAIT;
        else if(sto_valid_i)
            next_state_mul = CAL;
        else
            next_state_mul = IDLE;
    end
    WAIT:
    begin
        if(sto_valid_i && src_finish)
            next_state_mul = FINISH;
        else if(sto_valid_i && dma_src_ack_i)
            next_state_mul = CAL;
        else if(sto_valid_i)
            next_state_mul = WAIT;
        else 
            next_state_mul = IDLE;
    end
    FINISH:
    begin
        if(sto_valid_i)
            next_state_mul = FINISH;
        else
            next_state_mul = IDLE;
    end
    default:
        next_state_mul = IDLE;
    endcase 
end

always @(*)
begin
    case(current_state_add_o)
    IDLE:
    begin
        if(sto_valid_i)
            next_state_add = WAIT;
        else
            next_state_add = IDLE;
    end
    READY:
    begin
        if(sto_valid_i && address_start_add_o)
            next_state_add = CAL;
        else if(sto_valid_i)
            next_state_add = READY;
        else
            next_state_add = IDLE;
    end
    CAL:
    begin
        if(sto_valid_i && mid_res_out_finish_i)
            next_state_add = WAIT;
        else if(sto_valid_i)
            next_state_add = CAL;
        else
            next_state_add = IDLE;
    end
    WAIT:
    begin
        if(sto_valid_i && res_finish)
            next_state_add = FINISH;
        else if(sto_valid_i && src3_ready)
            next_state_add = READY;
        else if(sto_valid_i)
            next_state_add = WAIT;
        else
            next_state_add = IDLE;
    end
    FINISH:
    begin  
        if(sto_valid_i)
            next_state_add = FINISH;
        else
            next_state_add = IDLE;
    end
    default: next_state_add = IDLE;
    endcase
end

always @(*)
begin
    if(!sparse_mode_i)
    begin
        case(matrix_mode_i)
        FP32:   pp_times = 3'h4;
        FP16:   pp_times = matrix_Bcol_i[3] ? 3'h4 : 3'h2;
        INT8,INT4:  pp_times = 3'h1;
        default : pp_times = 3'h0;
        endcase
    end
    else
    begin
        if(matrix_Bcol_i == 'h8)
            pp_times = 4;
        else
            pp_times = 2;
    end
end    

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n) begin
        src_pp_finish_r <= 1'b0;
        dma_res_ack_r <= 1'b0;
    end
    else begin
        src_pp_finish_r <= src_pp_finish_i;
        dma_res_ack_r <= dma_res_ack_i;
    end
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        src3_ready <= 1'b0;
    else if(current_state_add_o == IDLE || address_start_add_o)
        src3_ready <= 1'b0;
    else if(dma_src_finish_i)
        src3_ready <= 1'b1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        src_pp_cnt <= 3'b0;
    else if(current_state_mul_o == IDLE)
        src_pp_cnt <= 3'b0;
    else if(src_pp_finish_i && !src_pp_finish_r)
        src_pp_cnt <= src_pp_cnt + 1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        res_pp_cnt <= 3'b0;
    else if(current_state_add_o == IDLE)
        res_pp_cnt <= 3'b0;
    else if(mid_res_out_finish_i)
        res_pp_cnt <= res_pp_cnt + 1;
end

//稀疏模式下，第一次用乘法源数据出数完成代表src finish；之后需要用加法出数完成与dma握手，因为dma后面只搬运加法源数据
assign sto_src_finish_o = (sparse_mode_i && matrix_Bcol_i != 6'h8 && sparse_ack_cnt) ? mid_res_out_finish_r : src_pp_finish_i;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        mid_res_out_finish_r <= 1'b0;
    else if(current_state_add_o == IDLE)
        mid_res_out_finish_r <= 1'b0;
    else if(dma_src_ack_i)
        mid_res_out_finish_r <= 1'b0;
    else if(mid_res_out_finish_i)
        mid_res_out_finish_r <= 1'b1;
end

//当且仅当稀疏模式下且非m32n8k16模式时，第二次的src_ack握手需要由加法出数finish信号触发
always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        sparse_ack_cnt <= 1'b0;
    else if(current_state_add_o == IDLE)
        sparse_ack_cnt <= 1'b0;
    else if(dma_src_ack_i)
        sparse_ack_cnt <= 1'b1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        sto_src_ack_o <= 1'b0;
    else if(dma_src_ack_i)
        sto_src_ack_o <= 1'b0;
    else if(dma_src_finish_i && sto_src_finish_o)
        sto_src_ack_o <= 1'b1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        sto_res_finish_r <= 2'b0;
    else if(current_state_add_o == IDLE)
        sto_res_finish_r <= 2'b0;
    else
        case({res_pp_finish_i, dma_res_ack_i})
        2'b01: sto_res_finish_r <= sto_res_finish_r - 2'b1;
        2'b10: sto_res_finish_r <= sto_res_finish_r + 2'b1;
        default: sto_res_finish_r <= sto_res_finish_r;
        endcase
end

assign sto_res_finish_o = !dma_res_ack_r && sto_res_finish_r != 2'b0;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        sto_res_ack_o <= 1'b0;
    else if(dma_res_ack_i)
        sto_res_ack_o <= 1'b0;
    else if(dma_res_finish_i && sto_res_finish_o)
        sto_res_ack_o <= 1'b1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        address_start_mul_o <= 1'b0;
    else if(address_start_mul_o || (sparse_mode_i && matrix_Bcol_i != 6'h8 && sparse_ack_cnt))
        address_start_mul_o <= 1'b0;
    else if(dma_src_ack_i && (src_pp_cnt != pp_times))
        address_start_mul_o <= 1'b1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        address_start_add_o <= 1'b0;
    else if(address_start_add_o)
        address_start_add_o <= 1'b0;
    else if(mid_res_in_finish_i && (current_state_add_o == READY || matrix_mode_i == INT8))
        address_start_add_o <= 1'b1;
end
endmodule