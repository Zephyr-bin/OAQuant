`timescale 1ns / 1ps

module mul_int4_fp16_pipe (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        valid_in,
    input  wire signed [3:0]  int4_in,   // INT4 (补码, -8 ~ 7)
    input  wire        [15:0] fp16_in,   // FP16 (IEEE 754)
    output reg         valid_out,
    output reg         [15:0] fp16_out   // FP16 结果
);

    // ==============================================================
    // 变量声明区域 (兼容 iverilog)
    // ==============================================================
    
    // --- Stage 1 组合逻辑信号 ---
    wire [3:0]  abs_int4;
    wire [10:0] mant_fp16;
    
    // --- Stage 1 寄存器 ---
    reg        s1_valid;
    reg        s1_res_sign;
    reg [4:0]  s1_exp_original;
    reg [14:0] s1_product;      // 4-bit * 11-bit -> 15-bit
    reg        s1_is_zero;

    // --- Stage 2 组合逻辑变量 ---
    reg [3:0]        msb_pos;   // 15位数据，MSB位置只需要4位宽
    reg signed [6:0] exp_calc;
    reg [9:0]        man_out;
    integer          i; 

    // ==============================================================
    // Stage 1: 预处理与乘法
    // ==============================================================

    // 组合逻辑：计算绝对值
    // int4_in: -8 (1000) -> abs: 8 (1000). 4位足够
    assign abs_int4  = int4_in[3] ? (~int4_in + 1'b1) : int4_in;
    
    // 恢复 FP16 的隐藏位 (1.xxxx)
    assign mant_fp16 = {1'b1, fp16_in[9:0]};

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            s1_valid        <= 1'b0;
            s1_res_sign     <= 1'b0;
            s1_exp_original <= 5'd0;
            s1_product      <= 15'd0;
            s1_is_zero      <= 1'b0;
        end else begin
            s1_valid <= valid_in;

            if (valid_in) begin
                // 1. 符号计算
                s1_res_sign <= int4_in[3] ^ fp16_in[15];
                
                // 2. 保存原始指数
                s1_exp_original <= fp16_in[14:10];
                
                // 3. 零检测 (int4=0 或 fp16=0)
                s1_is_zero <= (int4_in == 4'd0) || (fp16_in[14:10] == 5'd0);

                // 4. 核心乘法
                // 4-bit * 11-bit -> 15-bit
                // 这里的逻辑很简单，综合器通常会用 LUT 实现
                s1_product <= abs_int4 * mant_fp16;
            end
        end
    end

    // ==============================================================
    // Stage 2: 归一化与输出打包
    // ==============================================================

    always @(*) begin
        // 1. 寻找 MSB (Priority Encoder)
        // s1_product 最大是 8 * ~2048 = 16384 (bit 14)
        msb_pos = 0;
        for (i = 0; i < 15; i = i + 1) begin
            if (s1_product[i]) msb_pos = i[3:0];
        end

        // 2. 指数调整
        // 原始 Mantissa 小数点在 bit 10
        // Exp_New = Exp_Old + (MSB_Pos - 10)
        exp_calc = {2'b0, s1_exp_original} + (msb_pos - 4'd10);

        // 3. 提取新尾数 (移位归一化)
        if (msb_pos >= 10)
            man_out = s1_product[msb_pos-1 -: 10];
        else
            man_out = s1_product << (10 - msb_pos);
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            valid_out <= 1'b0;
            fp16_out  <= 16'd0;
        end else begin
            valid_out <= s1_valid;

            if (s1_valid) begin
                if (s1_is_zero) begin
                    fp16_out <= 16'd0; 
                end else if (exp_calc >= 31) begin
                    // 溢出 -> Infinity
                    fp16_out <= {s1_res_sign, 5'h1F, 10'd0};
                end else if (exp_calc <= 0) begin
                    // 下溢 -> Zero
                    fp16_out <= {s1_res_sign, 5'd0, 10'd0};
                end else begin
                    // 正常结果
                    fp16_out <= {s1_res_sign, exp_calc[4:0], man_out};
                end
            end
        end
    end

endmodule