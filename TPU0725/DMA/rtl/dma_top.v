module dma_top (
    input  wire         clk, 
    input  wire         rst_n,

    // main ctrl
    input  wire         start_i,
    input  wire [1:0]   array_i,
    input  wire [1:0]   prec_i,
    input  wire         mix_i,
    input  wire         sparse_i,
    input  wire [31:0]  src1_addr_i,
    input  wire [31:0]  src2_addr_i,
    input  wire [31:0]  src3_addr_i,
    input  wire [31:0]  sparse_addr_i,
    input  wire [31:0]  res_addr_i,
    output reg          res_last_o,

    // sto
    output reg          dma_ack_o,
    output reg          dma_finish_o,
    output reg          res_dma_ack_o,
    output reg          res_dma_finish_o,
    output reg          first_start,//第一次完成源一源二的读操作(给访存)
    output reg          src1_pingpang_sto_o,
    output reg          src2_pingpang_sto_o, 
    output reg          res_pingpang_sto_o,
    output reg  [127:0] sto_mask_o1,
    output reg  [127:0] sto_mask_o2,
    input  wire         sto_ack_i,
    input  wire         sto_finish_i,
    input  wire         res_sto_ack_i,
    input  wire         res_sto_finish_i,
    input  wire         src3_mix_i,

    // port
    output reg          src_trans_start_ff3,
    output reg          res_trans_start,
    output reg [1:0]    src_state,
    output wire         src_dma_trans_valid_o,
    output reg  [1:0]   src1_pingpang_port_o,
    output reg  [1:0]   src2_pingpang_port_o,
    output reg  [1:0]   src3_pingpang_port_o,  
    output reg  [1:0]   res_pingpang_port_o,
    output reg  [15:0]  mask_o,
    output reg  [2:0]   res_trans_cnt,//结果传输次数
    input  wire         src_finish_i,
    input  wire         res_finish_i,
    input  wire [3:0]   sparse_bwaddr_i,


    // AXI4 Interface
    ///////////////////////
    output wire [3:0]   arid, 
    output wire [31:0]  araddr, 
    output wire [7:0]   arlen,
    output wire [2:0]   arsize, 
    output wire [1:0]   arburst, 
    output wire         arvalid,
    input  wire         arready,
    input  wire [3:0]   rid, 
    input  wire [255:0] rdata, 
    input  wire [1:0]   rresp,
    input  wire         rlast, 
    input  wire         rvalid, 
    output wire         rready,

    output wire [3:0]   awid, 
    output wire [31:0]  awaddr, 
    output wire [7:0]   awlen,
    output wire [2:0]   awsize, 
    output wire [1:0]   awburst,
    output wire         awvalid,
    input  wire         awready,
    output wire [255:0] wdata, 
    output wire [31:0]  wstrb, 
    output wire         wlast,
    output wire         wvalid, 
    input wire          wready,

    input  wire [3:0]   bid, 
    input  wire [1:0]   bresp, 
    input  wire         bvalid,
    output wire         bready,
    /////////////////////////

    // fifo
    output wire [255:0] read_data, 
    input  wire [255:0] write_data,
    input  wire         fifo_empty,
    input  wire         axi_wr_finish,
    output wire         fifo_rd_en
);

//////////////////
// parameter define
parameter TRAN_IDLE    = 2'b00; //空闲状态
parameter TRAN_START   = 2'b01; //开始传输状态
parameter TRAN_ING     = 2'b10; //传输中状态
parameter TRAN_WAIT    = 2'b11; //等待状态

///////////////////////
reg [1:0] st_tran;
reg [1:0] st_tran_next;

//regs
reg         start_r;
reg [2:0]   src1_pp_times;//源一乒乓次数
reg [2:0]   src2_pp_times;//源二乒乓次数
reg [2:0]   src3_pp_times;//源三乒乓次数
reg [2:0]   res_pp_times;//结果乒乓次数
reg         sparse_cnt;//稀疏计数器
reg         sparse_tran;//稀疏传输完成标志
reg [2:0]   src1_trans_cnt;//源一传输次数
reg [2:0]   src2_trans_cnt;//源二传输次数
reg [2:0]   src3_trans_cnt;//源三传输次数
reg [2:0]   src1_pp_cnt;//源一乒乓计数器
reg [2:0]   src2_pp_cnt;//源二乒乓计数器
// reg [2:0]   res_trans_cnt;//结果传输次数
reg         sparse_tran_start;//稀疏传输标志
reg         src1_tran_start; //源1传输标志
reg         src2_tran_start; //源2传输标志
reg         src3_tran_start; //源3传输标志
reg         src_trans_start;//源数据开始传输标志
reg         src_trans_start_ff1;//源数据开始传输标志延迟1个周期
reg         src_trans_start_ff2;//源数据开始传输标志延迟2个周期
reg         res_trans_start_ff1;//结果数据开始传输标志延迟1个周期
reg         res_trans_start_ff2;//结果数据开始传输标志延迟2个周期
reg         res_trans_start_ff3;//结果数据开始传输标志延迟3个周期
reg         src3_tran_start_ff1;//源3传输标志延迟1个周期
// reg         src_trans_start;//源数据开始传输标志
// reg         res_trans_start;//结果数据开始传输标志
reg         ready;//与访存完成握手
reg [31:0]  src1_addr;//源一地址
reg [31:0]  src2_addr;//源二地址
reg [31:0]  src3_addr;//源三地址

reg         src_outstanding;//源数据是否有outstanding
reg [3:0]   src_out_times;//源数据outstanding次数
reg [31:0]  src_out_size_bytes;//源数据单次outstanding大小
reg [31:0]  read_addr;//读地址
reg         axi_read_start;//读启动信号
reg [7:0]   read_len;//读长度

reg         res_outstanding;//结果数据是否有outstanding
reg [3:0]   res_out_times;//结果数据outstanding次数
reg [31:0]  res_out_size_bytes;//结果数据单次outstanding大小
reg [31:0]  write_addr;//写地址
reg [7:0]   write_len;//写长度

reg         res_sto_finish_r;
reg         res_sto_finish_start_r;

reg [511:0] sparse_mask;//稀疏掩码

//wires
wire read_done;
wire write_done;
wire both_pp;//乒乓区同时传输


assign both_pp = mix_i && (prec_i == 2'd1) && ((array_i == 2'd0) || (array_i == 2'd1));


always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        start_r <= 1'b0;
    end else begin
        start_r <= start_i;
    end
end

// 乒乓次数配置
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        src1_pp_times <= 3'd0;
        src2_pp_times <= 3'd0;
        src3_pp_times <= 3'd0;
        res_pp_times  <= 3'd0;
    end else if(start_r) begin
        if(prec_i == 2'd0) begin
            if(array_i == 2'd0) begin
                src1_pp_times <= 3'd1;
                if(sparse_i) begin
                    src2_pp_times <= 3'd2;
                end else begin
                    src2_pp_times <= 3'd4;
                end
                src3_pp_times <= 3'd4;
                res_pp_times  <= 3'd4;
            end else if(array_i == 2'd1) begin
                src1_pp_times <= 3'd2;
                if(sparse_i) begin
                    src2_pp_times <= 3'd1;
                end else begin
                    src2_pp_times <= 3'd2;
                end
                src3_pp_times <= 3'd4;
                res_pp_times  <= 3'd4;
            end else if(array_i == 2'd2) begin
                src1_pp_times <= 3'd4;
                src2_pp_times <= 3'd1;
                src3_pp_times <= 3'd4;
                res_pp_times  <= 3'd4;
            end
        end else if(prec_i == 2'd1) begin
            if(array_i == 2'd0) begin
                src1_pp_times <= 3'd1;
                src2_pp_times <= 3'd2;
                src3_pp_times <= 3'd2;
                res_pp_times  <= 3'd2;
            end else if(array_i == 2'd1) begin
                src1_pp_times <= 3'd2;
                src2_pp_times <= 3'd1;
                src3_pp_times <= 3'd2;
                res_pp_times  <= 3'd2;
            end else if(array_i == 2'd2) begin
                src1_pp_times <= 3'd4;
                src2_pp_times <= 3'd1;
                src3_pp_times <= 3'd4;
                res_pp_times  <= 3'd4;
            end
        end else if(prec_i == 2'd2 | prec_i == 2'd3) begin
            src1_pp_times <= 3'd1;
            src2_pp_times <= 3'd1;
            src3_pp_times <= 3'd1;
            res_pp_times  <= 3'd1;
        end
    end
end

//src_trans_start
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        st_tran <= TRAN_IDLE;
    end else begin
        st_tran <= st_tran_next;
    end
end

// DMA状态机
always @(*) begin
    case(st_tran) 
        TRAN_IDLE: begin
            if(start_i) begin
                st_tran_next = TRAN_START;
            end else begin
                st_tran_next = TRAN_IDLE;
            end
        end
        TRAN_START: begin
            st_tran_next = TRAN_ING;
        end
        TRAN_ING: begin
            if((src1_trans_cnt == src1_pp_times) && (src2_trans_cnt == src2_pp_times) && (src3_trans_cnt == src3_pp_times) && read_done) begin
                st_tran_next = TRAN_IDLE;
            end else begin
                if(read_done) begin
                    if(src3_tran_start) begin
                        if(ready) begin
                            st_tran_next = TRAN_START;
                        end else begin
                            st_tran_next = TRAN_WAIT;
                        end
                    end else begin
                        st_tran_next = TRAN_START;
                    end
                end else begin
                    st_tran_next = TRAN_ING;
                end
            end
        end
        TRAN_WAIT: begin
            if(ready) begin
                st_tran_next = TRAN_START;
            end else begin
                st_tran_next = TRAN_WAIT;
            end
        end
        default: begin
            st_tran_next = TRAN_IDLE;
        end
    endcase
end

// 源数据传输启动配置
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        src_trans_start <= 1'b0;
        sparse_tran <= 1'b0;
        src1_trans_cnt <= 3'd0;
        src2_trans_cnt <= 3'd0;
        src3_trans_cnt <= 3'd0;
        src1_tran_start <= 1'b0;
        src2_tran_start <= 1'b0;
        src3_tran_start <= 1'b0;
        src1_pingpang_port_o <= 2'b00;
        src2_pingpang_port_o <= 2'b00;
        src3_pingpang_port_o <= 2'b00;
        src_state       <= 2'b00;
    end else begin
        case(st_tran)
            TRAN_IDLE: begin
                src_trans_start <= 1'b0;
                sparse_tran <= 1'b0;
                src1_trans_cnt <= 3'd0;
                src2_trans_cnt <= 3'd0;
                src3_trans_cnt <= 3'd0;
                src1_tran_start <= 1'b0;
                src2_tran_start <= 1'b0;
                src3_tran_start <= 1'b0;
                src1_pingpang_port_o <= 2'b00;
                src2_pingpang_port_o <= 2'b00;
                src3_pingpang_port_o <= 2'b00;
                src_state       <= 2'b00;
            end
            TRAN_START: begin
                src_trans_start <= 1'b1;
                if(sparse_i && !sparse_tran) begin
                    sparse_tran <= 1'b1;
                    sparse_tran_start <= 1'b1;
                    src_state       <= 2'b00;
                end else if(src1_trans_cnt == 3'd0) begin
                    src1_trans_cnt <= 3'd1;
                    src1_tran_start <= 1'b1;
                    sparse_tran_start <= 1'b0;
                    src1_pingpang_port_o <= 2'b01;
                    src_state       <= 2'b01;
                end else begin
                    if(src2_trans_cnt == 3'd0) begin
                        src2_trans_cnt <= 3'd1;
                        src2_tran_start <= 1'b1;
                        src2_pingpang_port_o <= 2'b01;
                        src1_tran_start <= 1'b0;
                        src_state       <= 2'b10;
                    end else if((src1_trans_cnt == 3'd1) && (src2_trans_cnt == 3'd1)) begin
                        if(src1_trans_cnt != src1_pp_times) begin
                            src1_trans_cnt <= 3'd2;
                            src1_tran_start <= 1'b1;
                            src1_pingpang_port_o <= 2'b10;
                            src2_tran_start <= 1'b0;
                            src_state       <= 2'b01;
                        end else begin
                            if(src2_trans_cnt != src2_pp_times) begin
                                src2_trans_cnt <= 3'd2;
                                src2_pingpang_port_o <= 2'b10;
                                src_state       <= 2'b10;
                            end else begin
                                src3_trans_cnt <= 3'd1;
                                src3_tran_start <= 1'b1;
                                src3_pingpang_port_o <= both_pp ? 2'b11 : 2'b01;
                                src2_tran_start <= 1'b0;
                                src_state       <= 2'b11;
                            end
                        end
                    end else begin
                        if(src3_tran_start) begin
                            if(src1_trans_cnt != src1_pp_times) begin
                                src1_trans_cnt <= src1_trans_cnt + 3'd1;
                                src1_tran_start <= 1'b1;
                                src1_pingpang_port_o <= ~src1_pingpang_port_o;
                                src3_tran_start <= 1'b0;
                                src_state       <= 2'b01;
                            end else begin
                                if(src2_trans_cnt != src2_pp_times) begin
                                    src2_trans_cnt <= src2_trans_cnt + 3'd1;
                                    src2_tran_start <= 1'b1;
                                    src2_pingpang_port_o <= ~src2_pingpang_port_o;
                                    src3_tran_start <= 1'b0;
                                    src_state       <= 2'b10;
                                end else begin
                                    src3_trans_cnt <= src3_trans_cnt + 3'd1;
                                    src3_pingpang_port_o <= both_pp ? 2'b11 : ~src3_pingpang_port_o;
                                end
                            end
                        end else begin
                            src3_trans_cnt <= src3_trans_cnt + 3'd1;
                            src3_tran_start <= 1'b1;
                            if(src3_pingpang_port_o == 2'b00) begin
                                src3_pingpang_port_o <= both_pp ? 2'b11 : 2'b01;
                            end else begin
                                src3_pingpang_port_o <= ~src3_pingpang_port_o;
                            end
                            src1_tran_start <= 1'b0;
                            src2_tran_start <= 1'b0;
                            src_state       <= 2'b11;
                        end
                    end
                end
            end
            TRAN_ING: src_trans_start <= 1'b0;
        endcase
    end
end

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        src3_tran_start_ff1 <= 1'b0;
    end else begin
        src3_tran_start_ff1 <= src3_tran_start;
    end
end

// 第一次传输数据完成给访存的信号
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        first_start <= 1'b0;
    end else if (first_start) begin
        first_start <= 1'b0;
    end else if((src1_trans_cnt == 3'd1) && (src2_trans_cnt == 3'd1) && (src3_trans_cnt == 3'd0) && src_finish_i) begin
        first_start <= 1'b1;
    end
end

// 和访存握手
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        dma_ack_o <= 1'b0;
        dma_finish_o <= 1'b0;
    end else if (src_finish_i && src3_tran_start) begin
        dma_finish_o <= 1'b1;
    end else if(sto_ack_i) begin
        dma_ack_o <= 1'b0;
        dma_finish_o <= 1'b0;
    end else if (dma_finish_o) begin
        dma_ack_o <= sto_finish_i;
    end
end

// ready信号的生成
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        ready <= 1'b0;
    end else if ((sto_ack_i && (~mix_i || (mix_i && (array_i == 2'd2)))) || (src3_mix_i && mix_i)) begin
        ready <= 1'b1;
    end else if (src_trans_start && src3_tran_start_ff1) begin
        ready <= 1'b0;
    end
end

//axi_read_start信号的生成
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        axi_read_start <= 1'b0;
    end else if(src_trans_start) begin
        axi_read_start <= 1'b1;
    end else if(axi_read_start) begin
        axi_read_start <= 1'b0;
    end
end

// 源数据传输参数配置
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        src_outstanding <= 1'b0;
        src_out_times   <= 4'd0;
        read_len    <= 8'd0;
    end else if (src_trans_start) begin
        if(sparse_tran_start) begin
            src_outstanding <= 1'b0;
            src_out_times   <= 4'd0;
            if(array_i == 2'd0) begin
                read_len <= 8'd1;
            end else begin
                read_len <= 8'd0;
            end
        end else if(src1_tran_start) begin
            src_outstanding <= 1'b0;
            src_out_times   <= 4'b0;
            if((prec_i == 2'd0) || ((prec_i == 2'd2) && (array_i == 2'd2))) begin
                read_len <= 8'd15;
            end else if((prec_i == 2'd1) || ((prec_i == 2'd2) && (array_i == 2'd1)) || ((prec_i == 2'd3) && (array_i == 2'd2))) begin
                read_len <= 8'd7;
            end else if(((prec_i == 2'd2) && (array_i == 2'd0)) || ((prec_i == 2'd3) && (array_i == 2'd1))) begin
                read_len <= 8'd3;
            end else if((prec_i == 2'd3) && (array_i == 2'd0)) begin
                read_len <= 8'd1;
            end
        end else if(src2_tran_start) begin
            if(((prec_i == 2'd0) && ((array_i == 2'd0) || ((array_i == 2'd1) && !sparse_i))) || ((prec_i == 2'd1) && (array_i == 2'd0))) begin
                src_outstanding <= 1'b1;
                src_out_times   <= 4'd15;
                read_len    <= 8'd0;
            end else begin
                src_outstanding <= 1'b0;
                src_out_times   <= 4'd0;
                if(((prec_i == 2'd0) && (((array_i == 2'd1) && sparse_i) || ((array_i == 2'd2) && !sparse_i))) || ((prec_i == 2'd1) && (array_i == 2'd1)) || ((prec_i == 2'd2) && (array_i == 2'd0))) begin
                    read_len <= 8'd15;
                end else if(((prec_i == 2'd0) && (array_i == 2'd2) && sparse_i) || ((prec_i == 2'd1) && (array_i == 2'd2)) || ((prec_i == 2'd2) && (array_i == 2'd1)) || ((prec_i == 2'd3) && (array_i == 2'd0))) begin
                    read_len <= 8'd7;
                end else if(((prec_i == 2'd2) && (array_i == 2'd2)) || ((prec_i == 2'd3) && (array_i == 2'd1))) begin
                    read_len <= 8'd3;
                end else if((prec_i == 2'd3) && (array_i == 2'd2)) begin
                    read_len <= 8'd1;
                end
            end
        end else if(src3_tran_start) begin
            if(((prec_i == 2'd0) && ((array_i == 2'd0) || (array_i == 2'd1))) || ((prec_i == 2'd1) && (array_i == 2'd0) && !mix_i)) begin
                src_outstanding <= 1'b1;
                src_out_times   <= 4'd7;
                read_len    <= 8'd0;
            end else if((prec_i == 2'd1) && (array_i == 2'd0) && mix_i) begin
                src_outstanding <= 1'b1;
                src_out_times   <= 4'd7;
                read_len    <= 8'd1;
            end else begin
                src_outstanding <= 1'b0;
                src_out_times   <= 4'd0;
                if(((prec_i == 2'd0) && (array_i == 2'd2)) || ((prec_i == 2'd1) && (((array_i == 2'd1) && !mix_i) || ((array_i == 2'd2) && mix_i))) || (prec_i == 2'd2)) begin
                    read_len <= 8'd7;
                end else if(((prec_i == 2'd1) && (array_i == 2'd2) && !mix_i) || (prec_i == 2'd3)) begin
                    read_len <= 8'd3;
                end else if((prec_i == 2'd1) && (array_i == 2'd1) && mix_i) begin
                    read_len <= 8'd15;
                end
            end
        end
    end
end

// 读总线地址配置
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        read_addr <= 32'd0;
        src1_addr <= 32'd0;
        src3_addr <= 32'd0;
    end else if(src_trans_start) begin
        if(sparse_tran_start) begin
            read_addr <= sparse_addr_i;
        end else if(src1_tran_start && (src1_trans_cnt == 3'd1)) begin
            read_addr <= src1_addr_i;
            src1_addr <= src1_addr_i;
        end else if(src2_tran_start && (src2_trans_cnt == 3'd1)) begin
            read_addr <= src2_addr_i;
            src2_addr <= src2_addr_i;
        end else if(src3_tran_start && (src3_trans_cnt == 3'd1)) begin
            read_addr <= src3_addr_i;
            src3_addr <= src3_addr_i;
        end else begin
            if(src1_tran_start) begin
                if(prec_i == 2'd0) begin
                    read_addr <= src1_addr + 32'd512;
                    src1_addr <= src1_addr + 32'd512;
                end else if(prec_i == 2'd1) begin
                    read_addr <= src1_addr + 32'd256;
                    src1_addr <= src1_addr + 32'd256;
                end 
            end else if(src2_tran_start) begin
                read_addr <= src2_addr + 32'd32;
                src2_addr <= src2_addr + 32'd32;
            end else if(src3_tran_start) begin
                if(((prec_i == 2'd0) && (array_i == 2'd0)) || ((prec_i == 2'd1) && (array_i == 2'd0) && !mix_i)) begin
                    read_addr <= src3_addr + 32'd32;
                    src3_addr <= src3_addr + 32'd32;
                end else if((prec_i == 2'd1) && (array_i == 2'd0) && mix_i) begin
                    read_addr <= src3_addr + 32'd64;
                    src3_addr <= src3_addr + 32'd64;
		        end else if((prec_i == 2'd0) && (array_i == 2'd1)) begin
		            if(src3_trans_cnt == 3'd3) begin
                        if(!sparse_i) begin
		                    read_addr <= src3_addr - 32'd480;
                            src3_addr <= src3_addr - 32'd480;
                        end else begin
                            read_addr <= src3_addr + 32'd480;
                            src3_addr <= src3_addr + 32'd480;
                        end
		            end else begin
                        if(!sparse_i) begin
		                    read_addr <= src3_addr + 32'd512;
                            src3_addr <= src3_addr + 32'd512;
                        end else begin
                            read_addr <= src3_addr + 32'd32;
                            src3_addr <= src3_addr + 32'd32;
                        end
                    end
                end else if(((prec_i == 2'd0) && (array_i == 2'd2)) || ((prec_i == 2'd1) && (((array_i == 2'd1) && !mix_i)) || ((array_i == 2'd2) && mix_i))) begin
                    read_addr <= src3_addr + 32'd256;
                    src3_addr <= src3_addr + 32'd256;
                end else if((prec_i == 2'd1) && (array_i == 2'd2) && !mix_i) begin
                    read_addr <= src3_addr + 32'd128;
                    src3_addr <= src3_addr + 32'd128;
                end else if((prec_i == 2'd1) && (array_i == 2'd1) && mix_i) begin
                    read_addr <= src3_addr + 32'd512;
                    src3_addr <= src3_addr + 32'd512;
                end
            end
        end
    end
end

// 源数据outstanding跳地址配置
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        src_out_size_bytes <= 32'd0;
    end else if(src_trans_start) begin
        if(src2_tran_start) begin
            if((prec_i == 2'd0) && (array_i == 2'd0) && !sparse_i) begin
                src_out_size_bytes <= 32'd128;
            end else if(((prec_i == 2'd0) && (((array_i == 2'd1) && !sparse_i) || ((array_i == 2'd0) && sparse_i)))|| ((prec_i == 2'd1) && (array_i == 2'd0))) begin
                src_out_size_bytes <= 32'd64;
            end
        end else if(src3_tran_start) begin
            if(((prec_i == 2'd0) && (array_i == 2'd0)) || ((prec_i == 2'd1) && (array_i == 2'd0) && mix_i)) begin
                src_out_size_bytes <= 32'd128;
            end else if(((prec_i == 2'd0) && (array_i == 2'd1)) || ((prec_i == 2'd1) && (array_i == 2'd0) && !mix_i)) begin
                src_out_size_bytes <= 32'd64;
            end
        end
    end
end


//////////////////////////
// write mod
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
	    res_sto_finish_r <= 1'b0;
    end else begin
        res_sto_finish_r <= res_sto_finish_i;
    end
end

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
	    res_sto_finish_start_r <= 1'b0;
    end else if(res_sto_finish_r) begin
        res_sto_finish_start_r <= 1'b0;
    end else if(!res_sto_finish_r && res_sto_finish_i) begin
        res_sto_finish_start_r <= 1'b1;
    end
end

// 结果数据传输启动配置
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        res_trans_start <= 1'b0;
        res_trans_cnt   <= 3'd0;
    end else if(res_trans_start) begin
        res_trans_start <= 1'b0;
    end else if(res_sto_finish_start_r) begin
        res_trans_start <= 1'b1;
        res_trans_cnt   <= res_trans_cnt + 3'd1;
    end
end

// 结果数据搬运完成信号的生成
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        res_last_o <= 1'b0;
    end else if(write_done && (res_trans_cnt == res_pp_times)) begin
        res_last_o <= 1'b1;
    end else if(res_last_o) begin
        res_last_o <= 1'b0;
    end
end

// 结果数据DMA握手信号的生成
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        res_dma_ack_o <= 1'b0;
        res_dma_finish_o <= 1'b0;
    end else if(res_finish_i && (res_trans_cnt != res_pp_times)) begin
        res_dma_finish_o <= 1'b1;
    end else if(res_sto_ack_i) begin
        res_dma_ack_o <= 1'b0;
        res_dma_finish_o <= 1'b0;
    end else if (res_dma_finish_o) begin
        res_dma_ack_o <= res_sto_finish_i;
    end
end

// 结果数据乒乓信号的生成
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        res_pingpang_port_o <= 2'b00;
	    res_pingpang_sto_o <= 1'b0;
    end else if(res_trans_start) begin
	    res_pingpang_sto_o <= ~res_pingpang_sto_o;
        if((prec_i == 2'd2) || (prec_i == 2'd3)) begin
            res_pingpang_port_o <= 2'b11;
        end else begin
            if(res_trans_cnt == 3'd1) begin
                res_pingpang_port_o <= 2'b01;
            end else begin
                res_pingpang_port_o <= ~res_pingpang_port_o;
            end
        end
    end
end

// 结果数据传输参数配置
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        res_outstanding <= 1'b0;
        res_out_times   <= 4'd0;
        write_len       <= 8'd0;
    end else if(res_trans_start) begin
        if(((prec_i == 2'd0) && ((array_i == 2'd0) || (array_i == 2'd1))) || ((prec_i == 2'd1) && (array_i == 2'd0) && !mix_i)) begin
            res_outstanding <= 1'b1;
            res_out_times   <= 4'd7;
            write_len    <= 8'd0;
        end else if((prec_i == 2'd1) && (array_i == 2'd0) && mix_i) begin
            res_outstanding <= 1'b1;
            res_out_times   <= 4'd7;
            write_len    <= 8'd1;
        end else begin
            res_outstanding <= 1'b0;
            res_out_times   <= 4'd0;
            if(((prec_i == 2'd0) && (array_i == 2'd2)) || ((prec_i == 2'd1) && (((array_i == 2'd1) && !mix_i) || ((array_i == 2'd2) && mix_i)))) begin
                write_len <= 8'd7;
            end else if(((prec_i == 2'd1) && (array_i == 2'd2) && !mix_i)) begin
                write_len <= 8'd3;
            end else if((prec_i == 2'd1) && (array_i == 2'd1) && mix_i) begin
                write_len <= 8'd15;
            end else if((prec_i == 2'd2) || (prec_i == 2'd3)) begin
                write_len <= 8'd31;
            end
        end
    end
end

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        res_out_size_bytes <= 32'd0;
    end else if(((prec_i == 2'd0) && (array_i == 2'd0)) || ((prec_i == 2'd1) && (array_i == 2'd0) && mix_i)) begin
        res_out_size_bytes <= 32'd128;
    end else if(((prec_i == 2'd0) && (array_i == 2'd1)) || ((prec_i == 2'd1) && (array_i == 2'd0) && !mix_i)) begin
        res_out_size_bytes <= 32'd64;
    end
end

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        write_addr <= 32'd0;
    end else if(res_trans_start) begin
        if(res_trans_cnt == 3'd1) begin
            write_addr <= res_addr_i;
        end else begin
            if(((prec_i == 2'd0) && (array_i == 2'd0)) || ((prec_i == 2'd1) && (array_i == 2'd0) && !mix_i)) begin
                write_addr <= write_addr + 32'd32;
            end else if((prec_i == 2'd1) && (array_i == 2'd0) && mix_i) begin
                write_addr <= write_addr + 32'd64;
            end else if((prec_i == 2'd0) && (array_i == 2'd1)) begin
                if(res_trans_cnt == 3'd3) begin
                    if(!sparse_i) begin
                        write_addr <= write_addr - 32'd480;
                    end else begin
                        write_addr <= write_addr + 32'd480;
                    end
                end else begin
                    if(!sparse_i) begin
                        write_addr <= write_addr + 32'd512;
                    end else begin
                        write_addr <= write_addr + 32'd32;
                    end
                end
            end else if(((prec_i == 2'd0) && (array_i == 2'd2)) || ((prec_i == 2'd1) && (((array_i == 2'd1) && !mix_i)) || ((array_i == 2'd2) && mix_i))) begin
                write_addr <= write_addr + 32'd256;
            end else if((prec_i == 2'd1) && (array_i == 2'd2) && !mix_i) begin
                write_addr <= write_addr + 32'd128;
            end else if((prec_i == 2'd1) && (array_i == 2'd1) && mix_i) begin
                write_addr <= write_addr + 32'd512;
            end
        end
    end
end

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        src_trans_start_ff1 <= 1'b0;
        src_trans_start_ff2 <= 1'b0;
        src_trans_start_ff3 <= 1'b0;
    end else begin
        src_trans_start_ff1 <= src_trans_start;
        src_trans_start_ff2 <= src_trans_start_ff1;
        src_trans_start_ff3 <= src_trans_start_ff2;
    end 
end

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        res_trans_start_ff1 <= 1'b0;
        res_trans_start_ff2 <= 1'b0;
        res_trans_start_ff3 <= 1'b0;
    end else begin
        res_trans_start_ff1 <= res_trans_start;
        res_trans_start_ff2 <= res_trans_start_ff1;
        res_trans_start_ff3 <= res_trans_start_ff2;
    end 
end

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        src1_pingpang_sto_o <= 1'b0;
        src2_pingpang_sto_o <= 1'b0;
        src1_pp_cnt         <= 3'b0;
        src2_pp_cnt         <= 3'b0;
        sto_mask_o1         <= 128'b0;
        sto_mask_o2         <= 128'b0;
    end else if(first_start) begin
        src1_pp_cnt <= 3'd1;
        src2_pp_cnt <= 3'd1;
        if(sparse_i) begin
            if(array_i == 2'b0) begin
                sto_mask_o1 <= {sparse_mask[487:480], sparse_mask[455:448], sparse_mask[423:416], sparse_mask[391:384], sparse_mask[359:352], sparse_mask[327:320], sparse_mask[295:288], sparse_mask[263:256], sparse_mask[231:224], sparse_mask[199:192], sparse_mask[167:160], sparse_mask[135:128], sparse_mask[103:96], sparse_mask[71:64], sparse_mask[39:32], sparse_mask[7:0]};
                sto_mask_o2 <= {sparse_mask[495:488], sparse_mask[463:456], sparse_mask[431:424], sparse_mask[399:392], sparse_mask[367:360], sparse_mask[335:328], sparse_mask[303:296], sparse_mask[271:264], sparse_mask[239:232], sparse_mask[207:200], sparse_mask[175:168], sparse_mask[143:136], sparse_mask[111:104], sparse_mask[79:72], sparse_mask[47:40], sparse_mask[15:8]};
            end else if(array_i == 2'd1) begin
                sto_mask_o1 <= {sparse_mask[247:240], sparse_mask[231:224], sparse_mask[215:208], sparse_mask[199:192], sparse_mask[183:176], sparse_mask[167:160], sparse_mask[151:144], sparse_mask[135:128], sparse_mask[119:112], sparse_mask[103:96], sparse_mask[87:80], sparse_mask[71:64], sparse_mask[55:48], sparse_mask[39:32], sparse_mask[23:16], sparse_mask[7:0]};
                sto_mask_o2 <= {sparse_mask[255:248], sparse_mask[239:232], sparse_mask[223:216], sparse_mask[207:200], sparse_mask[191:184], sparse_mask[175:168], sparse_mask[159:152], sparse_mask[143:136], sparse_mask[127:120], sparse_mask[111:104], sparse_mask[95:88], sparse_mask[79:72], sparse_mask[63:56], sparse_mask[47:40], sparse_mask[31:24], sparse_mask[15:8]};
            end else if(array_i == 2'd2) begin
                sto_mask_o1 <= sparse_mask[127:0];
                sto_mask_o2 <= 128'b0;
            end
        end else begin
            sto_mask_o1 <= 128'b0;
            sto_mask_o2 <= 128'b0;
        end
    end else if(sto_ack_i) begin
        if(src1_pp_cnt != src1_pp_times) begin
            src1_pp_cnt <= src1_pp_cnt + 3'd1;
            src1_pingpang_sto_o <= ~src1_pingpang_sto_o;
        end else begin
            if(src2_pp_cnt != src2_pp_times) begin
                src2_pp_cnt <= src2_pp_cnt + 3'd1;
                src2_pingpang_sto_o <= ~src2_pingpang_sto_o;
                if(sparse_i) begin
                    sto_mask_o1 <= {sparse_mask[503:496], sparse_mask[471:464], sparse_mask[439:432], sparse_mask[407:400], sparse_mask[375:368], sparse_mask[343:336], sparse_mask[311:304], sparse_mask[279:272], sparse_mask[247:240], sparse_mask[215:208], sparse_mask[183:176], sparse_mask[151:144], sparse_mask[119:112], sparse_mask[87:80], sparse_mask[55:48], sparse_mask[23:16]};
                    sto_mask_o2 <= {sparse_mask[511:504], sparse_mask[479:472], sparse_mask[447:440], sparse_mask[415:408], sparse_mask[383:376], sparse_mask[351:344], sparse_mask[319:312], sparse_mask[287:280], sparse_mask[255:248], sparse_mask[223:216], sparse_mask[191:184], sparse_mask[159:152], sparse_mask[127:120], sparse_mask[95:88], sparse_mask[63:56], sparse_mask[31:24]};
                end else begin
                    sto_mask_o1 <= 128'b0;
                    sto_mask_o2 <= 128'b0;
                end
            end
            if((src1_pp_times == 3'd2) && (src2_pp_times == 3'd2)) begin
                src1_pingpang_sto_o <= ~src1_pingpang_sto_o;
            end
        end
    end
end

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        sparse_mask <= 512'd0;
        sparse_cnt  <= 1'd0;
    end else if(sparse_tran_start) begin
        if(src_dma_trans_valid_o && !sparse_cnt) begin
            sparse_mask <= {256'd0, read_data};
            sparse_cnt <= 1'b1;
        end else if(src_dma_trans_valid_o && sparse_cnt) begin
            sparse_mask <= {read_data, sparse_mask[255:0]};
        end else begin
            sparse_mask <= sparse_mask;
        end
    end
end

always @(*) begin
    if(src2_tran_start && sparse_i) begin
        if(src2_trans_cnt == 3'd1) begin
            if(src_dma_trans_valid_o) begin
                if(array_i == 2'b0) begin
                    case(sparse_bwaddr_i) 
                        4'd0: mask_o = sparse_mask[15:0];
                        4'd1: mask_o = sparse_mask[47:32];
                        4'd2: mask_o = sparse_mask[79:64];
                        4'd3: mask_o = sparse_mask[111:96];
                        4'd4: mask_o = sparse_mask[143:128];
                        4'd5: mask_o = sparse_mask[175:160];
                        4'd6: mask_o = sparse_mask[207:192];
                        4'd7: mask_o = sparse_mask[239:224];
                        4'd8: mask_o = sparse_mask[271:256];
                        4'd9: mask_o = sparse_mask[303:288];
                        4'd10: mask_o = sparse_mask[335:320];
                        4'd11: mask_o = sparse_mask[367:352];
                        4'd12: mask_o = sparse_mask[399:384];
                        4'd13: mask_o = sparse_mask[431:416];
                        4'd14: mask_o = sparse_mask[463:448];
                        4'd15: mask_o = sparse_mask[495:480];
                        default: mask_o = 16'd0;
                    endcase
                end else begin
                    case(sparse_bwaddr_i) 
                        4'd0: mask_o = sparse_mask[15:0];
                        4'd1: mask_o = sparse_mask[31:16];
                        4'd2: mask_o = sparse_mask[47:32];
                        4'd3: mask_o = sparse_mask[63:48];
                        4'd4: mask_o = sparse_mask[79:64];
                        4'd5: mask_o = sparse_mask[95:80];
                        4'd6: mask_o = sparse_mask[111:96];
                        4'd7: mask_o = sparse_mask[127:112];
                        4'd8: mask_o = sparse_mask[143:128];
                        4'd9: mask_o = sparse_mask[159:144];
                        4'd10: mask_o = sparse_mask[175:160];
                        4'd11: mask_o = sparse_mask[191:176];
                        4'd12: mask_o = sparse_mask[207:192];
                        4'd13: mask_o = sparse_mask[223:208];
                        4'd14: mask_o = sparse_mask[239:224];
                        4'd15: mask_o = sparse_mask[255:240];
                        default: mask_o = 16'd0;
                    endcase
                end
            end else begin
                mask_o = 16'd0;
            end
        end else if(src2_trans_cnt == 3'd2) begin
            if(src_dma_trans_valid_o) begin
                case(sparse_bwaddr_i) 
                    4'd0: mask_o = sparse_mask[31:16];
                    4'd1: mask_o = sparse_mask[63:48];
                    4'd2: mask_o = sparse_mask[95:80];
                    4'd3: mask_o = sparse_mask[127:112];
                    4'd4: mask_o = sparse_mask[159:144];
                    4'd5: mask_o = sparse_mask[191:176];
                    4'd6: mask_o = sparse_mask[223:208];
                    4'd7: mask_o = sparse_mask[255:240];
                    4'd8: mask_o = sparse_mask[287:272];
                    4'd9: mask_o = sparse_mask[319:304];
                    4'd10: mask_o = sparse_mask[351:336];
                    4'd11: mask_o = sparse_mask[383:368];
                    4'd12: mask_o = sparse_mask[415:400];
                    4'd13: mask_o = sparse_mask[447:432];
                    4'd14: mask_o = sparse_mask[479:464];
                    4'd15: mask_o = sparse_mask[511:496];
                    default: mask_o = 16'd0;
                endcase
            end else begin
                mask_o = 16'd0;
            end
        end else begin
            mask_o = 16'd0;
        end
    end else begin
        mask_o = 16'd0;
    end
end

// 实例化 axi4_master 模块
axi4_master u_axi4_master (
    .clk                    (clk),
    .rst_n                  (rst_n),

    .arid                   (arid),
    .araddr                 (araddr),
    .arlen                  (arlen),
    .arsize                 (arsize),
    .arburst                (arburst),
    .arvalid                (arvalid),
    .arready                (arready),
    .rid                    (rid),
    .rdata                  (rdata),
    .rresp                  (rresp),
    .rlast                  (rlast),
    .rvalid                 (rvalid),
    .rready                 (rready),

    .awid                   (awid),
    .awaddr                 (awaddr),
    .awlen                  (awlen),
    .awsize                 (awsize),
    .awburst                (awburst),
    .awvalid                (awvalid),
    .awready                (awready),
    .wdata                  (wdata),
    .wstrb                  (wstrb),
    .wlast                  (wlast),
    .wvalid                 (wvalid),
    .wready                 (wready),

    .bid                    (bid),
    .bresp                  (bresp),
    .bvalid                 (bvalid),
    .bready                 (bready),

    .read_data              (read_data),
    .src_dma_trans_valid_o  (src_dma_trans_valid_o),
    .read_addr              (read_addr),
    .axi_read_start         (src_trans_start_ff1),
    .rd_outstanding         (src_outstanding),
    .rd_out_times           (src_out_times),
    .read_len               (read_len),
    .rd_out_size_bytes      (src_out_size_bytes),
    .read_done              (read_done),

    .wr_outstanding         (res_outstanding),
    .wr_out_times           (res_out_times),
    .wr_out_size_bytes      (res_out_size_bytes),
    .write_addr             (write_addr),
    .axi_write_start        (res_trans_start_ff3),
    .write_len              (write_len),
    .write_data             (write_data),
    .fifo_empty             (fifo_empty),
    .axi_wr_finish          (axi_wr_finish),
    .wnext                  (fifo_rd_en),
    .write_done             (write_done)
);


endmodule
