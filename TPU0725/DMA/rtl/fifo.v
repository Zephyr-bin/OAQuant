module fifo #(
    parameter DATA_WIDTH = 256
)(
    input                   clk,
    input                   rst_n,
    input                   wr_en,
    input                   rd_en,
    input  [DATA_WIDTH-1:0] din,
    output [DATA_WIDTH-1:0] dout,
    output                  empty,
    output                  axi_wr_finish,
    output                  en_port
);
    wire      full;
    reg [DATA_WIDTH-1:0] mem [0:7];  // 存储阵列
    reg [2:0] wr_ptr;
    reg [2:0] rd_ptr;
    reg [3:0] count;       // 数据计数器（支持 full 判断）
    integer i;
    initial begin
        for(i = 0; i < 8; i = i+1)
            mem[i] = 256'd0;
    end

    assign axi_wr_finish = (count == 1) && !wr_en && rd_en;
    assign full = (count == 4'd8);
    assign empty = (count == 0);
    assign dout  = mem[rd_ptr];
    assign en_port = (count <= 4'd3) ? 1'b1 : 1'b0; // 控制端口使能



    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            wr_ptr <= 0;
            rd_ptr <= 0;
            count  <= 0;
        end else begin
            // 写入操作
            if (wr_en && !full) begin
                mem[wr_ptr] <= din;
                wr_ptr <= wr_ptr + 1;
            end

            // 读取操作
            if (rd_en && !empty) begin
                rd_ptr <= rd_ptr + 1;
            end

            // 计数器更新逻辑
            case ({wr_en && !full, rd_en && !empty})
                2'b10: count <= count + 1;  // 只写
                2'b01: count <= count - 1;  // 只读
                default: count <= count;   // 同时读写或都不操作
            endcase
        end
    end

endmodule
