`timescale 1ns / 1ps

module mul_int8_fp16_pipe (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        valid_in,
    input  wire signed [7:0]  int8_in,   // INT8 (补码)
    input  wire        [15:0] fp16_in,   // FP16 (IEEE 754)
    output reg         valid_out,
    output reg         [15:0] fp16_out   // FP16 结果
);

    // ==============================================================
    // 变量声明区域 (必须放在 always 块外面)
    // ==============================================================
    
    // --- Stage 1 组合逻辑信号 ---
    wire [7:0]  abs_int8;
    wire [10:0] mant_fp16;
    
    // --- Stage 1 寄存器 ---
    reg        s1_valid;
    reg        s1_res_sign;
    reg [4:0]  s1_exp_original;
    reg [18:0] s1_product;
    reg        s1_is_zero;

    // --- Stage 2 组合逻辑变量 ---
    reg [4:0]        msb_pos;
    reg signed [6:0] exp_calc;
    reg [9:0]        man_out;
    integer          i; // 循环变量必须在模块层声明

    // ==============================================================
    // Stage 1: 预处理与乘法
    // ==============================================================

    // 组合逻辑：计算绝对值和提取尾数
    // int8_in 是 signed，最高位是符号位
    assign abs_int8  = int8_in[7] ? (~int8_in + 1'b1) : int8_in;
    // 恢复 FP16 的隐藏位 (1.xxxx)
    assign mant_fp16 = {1'b1, fp16_in[9:0]};

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            s1_valid        <= 1'b0;
            s1_res_sign     <= 1'b0;
            s1_exp_original <= 5'd0;
            s1_product      <= 19'd0;
            s1_is_zero      <= 1'b0;
        end else begin
            s1_valid <= valid_in;

            if (valid_in) begin
                // 1. 符号计算
                s1_res_sign <= int8_in[7] ^ fp16_in[15];
                
                // 2. 保存原始指数
                s1_exp_original <= fp16_in[14:10];
                
                // 3. 零检测
                s1_is_zero <= (int8_in == 8'd0) || (fp16_in[14:10] == 5'd0);

                // 4. 核心乘法 (DSP)
                // 8-bit * 11-bit -> 19-bit
                s1_product <= abs_int8 * mant_fp16;
            end
        end
    end

    // ==============================================================
    // Stage 2: 归一化与输出打包
    // ==============================================================

    // 组合逻辑：寻找最高有效位 (MSB) 及计算新指数
    // 这里的逻辑基于 Stage 1 的寄存器输出 (s1_product)
    always @(*) begin
        // 1. 寻找 MSB (Priority Encoder)
        msb_pos = 0;
        for (i = 0; i < 19; i = i + 1) begin
            if (s1_product[i]) msb_pos = i[4:0];
        end

        // 2. 指数调整
        // 这里的 10 是因为 FP16 尾数原本有 10 位小数
        exp_calc = {2'b0, s1_exp_original} + (msb_pos - 5'd10);

        // 3. 提取新尾数 (移位归一化)
        if (msb_pos >= 10)
            man_out = s1_product[msb_pos-1 -: 10]; // 这种切片语法 Verilog-2001 支持
        else
            man_out = s1_product << (10 - msb_pos);
    end

    // 时序逻辑：输出寄存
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