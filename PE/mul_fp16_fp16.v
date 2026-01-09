`timescale 1ns / 1ps

module mul_fp16_fp16 (
    input  wire clk,
    input  wire rst_n,
    input  wire [15:0] a_fp16, // 输入 A (权重)
    input  wire [15:0] b_fp16, // 输入 B (激活)
    output reg  [31:0] p_fp32  // 输出 P (FP32 格式，便于累加)
);

    // --- 1. 解包 ---
    wire s_a = a_fp16[15];
    wire [4:0] e_a = a_fp16[14:10];
    wire [9:0] m_a = a_fp16[9:0];

    wire s_b = b_fp16[15];
    wire [4:0] e_b = b_fp16[14:10];
    wire [9:0] m_b = b_fp16[9:0];

    // --- 2. 特殊值检测 ---
    wire is_a_zero = (e_a == 0) && (m_a == 0);
    wire is_b_zero = (e_b == 0) && (m_b == 0);
    wire is_inf_nan = (e_a == 5'h1F) || (e_b == 5'h1F);

    // --- 3. 恢复隐含的 1 (这里简化处理，假设没有非规约数) ---
    wire [10:0] mant_a = {1'b1, m_a};
    wire [10:0] mant_b = {1'b1, m_b};

    // --- 4. 尾数乘法 ---
    // 11-bit * 11-bit = 22-bit
    // 范围: [1.0, 2.0) * [1.0, 2.0) = [1.0, 4.0)
    // 二进制: 1.xx... * 1.yy... = 01.xxxx... (1.0~1.99) 或 10.xxxx... (2.0~3.99)
    wire [21:0] mant_prod = mant_a * mant_b;

    // --- 5. 结果符号 ---
    wire p_sign = s_a ^ s_b;

    // --- 6. 归一化与指数计算 ---
    // 检查乘积最高位 (bit 21)
    // 如果 bit 21 是 1，说明结果 >= 2.0，需要右移 1 位 (指数+1)
    // 如果 bit 21 是 0，说明结果 < 2.0 (但 >= 1.0)，保持 (指数+0)
    
    wire norm_shift = mant_prod[21]; 
    
    // FP32 Exp = (E_a - 15) + (E_b - 15) + 127 + norm_shift
    //          = E_a + E_b + 97 + norm_shift
    wire [8:0] p_exp_temp = {4'b0, e_a} + {4'b0, e_b} + 9'd97 + {8'b0, norm_shift};

    // 尾数截取:
    // 如果 norm_shift=1 (结果在 [2,4)), 有效位从 bit 20 开始
    // 如果 norm_shift=0 (结果在 [1,2)), 有效位从 bit 20 开始 (因为 bit 21 是 0)
    // 实际上，我们需要的尾数是“隐含1”后面的部分。
    // Case 1 (>=2.0): 1x.xxxx... -> 丢掉最高位, 取 [20:0] 填入高位
    // Case 2 (< 2.0): 01.xxxx... -> 丢掉次高位(即bit 20), 取 [19:0] 填入高位? 
    // 让我们更仔细一点：
    // mant_prod 格式是 2位整数.20位小数
    // 如果 mant_prod[21] == 1 (e.g., 10.11...), 归一化后变成 1.011... (Exp+1), 尾数取 mant_prod[20:...]
    // 如果 mant_prod[21] == 0 (e.g., 01.11...), 已经是 1.11... (Exp+0), 尾数取 mant_prod[19:...]
    
    reg [22:0] p_mant_final;
    always @(*) begin
        if (norm_shift) begin
            // 取 bit 20:0，不够 23 位，后面补 2 个 0
            p_mant_final = {mant_prod[20:0], 2'b0};
        end else begin
            // 取 bit 19:0，不够 23 位，后面补 3 个 0
            p_mant_final = {mant_prod[19:0], 3'b0};
        end
    end

    // --- 7. 输出组合逻辑 ---
    reg [31:0] p_fp32_comb;
    always @(*) begin
        if (is_a_zero || is_b_zero) begin
            p_fp32_comb = 32'b0;
        end else if (is_inf_nan) begin
            p_fp32_comb = {p_sign, 8'hFF, 23'b0}; // Inf
        end else begin
            p_fp32_comb = {p_sign, p_exp_temp[7:0], p_mant_final};
        end
    end

    // --- 8. 流水线寄存器 (Output Register) ---
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            p_fp32 <= 32'b0;
        end else begin
            p_fp32 <= p_fp32_comb;
        end
    end

endmodule