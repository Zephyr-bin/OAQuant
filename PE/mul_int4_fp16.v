`timescale 1ns / 1ps

module mul_int4_fp16 (
    input  wire clk,        // [新增] 时钟信号
    input  wire rst_n,      // [新增] 复位信号
    input  wire [3:0]  w_int4,
    input  wire [15:0] a_fp16,
    output reg  [31:0] p_fp32
);

    // --- 1. 解包 FP16 ---
    wire s_a;
    wire [4:0] e_a;
    wire [9:0] m_a;
    reg [31:0] p_fp32_comb;
    
    assign s_a = a_fp16[15];
    assign e_a = a_fp16[14:10];
    assign m_a = a_fp16[9:0];

    // 检查 FP16 是否为 0 或非规约数 (Subnormal)
    wire is_a_zero = (e_a == 0) && (m_a == 0);
    wire is_a_inf_nan = (e_a == 5'h1F);

    // 恢复 FP16 的隐含 1 (如果是规约数)
    // 这里的 11-bit 是 (1.xxxx...)
    wire [10:0] mant_a_full = (e_a == 0) ? {1'b0, m_a} : {1'b1, m_a};

    // --- 2. 解包 INT4 ---
    wire s_w;
    wire [3:0] mag_w; // 4-bit 足够容纳 -8 的绝对值 8
    
    assign s_w = w_int4[3]; // 符号位

    // 计算绝对值 (2's complement abs)
    // 如果是负数，取反加一；如果是 -8 (1000)，取反加一变成 1000 (8)，需要 4bit
    assign mag_w = s_w ? (~w_int4 + 1'b1) : {1'b0, w_int4[2:0]};

    wire is_w_zero = (w_int4 == 4'b0000);

    // --- 3. 核心乘法 (尾数 x 整数) ---
    // 11-bit 尾数 x 4-bit 整数 -> 结果最大 15-bit
    wire [14:0] prod_mant_raw;
    assign prod_mant_raw = mant_a_full * mag_w;

    // --- 4. 结果符号位 ---
    wire res_sign = s_a ^ s_w;

    // --- 5. 归一化逻辑 (Normalization) ---
    // prod_mant_raw 可能有前导零，需要左移找到第一个 1，并相应减少指数
    // 结果是 15 位，最高位是 bit 14
    
    reg [3:0] shift_amt;
    always @(*) begin
        if (prod_mant_raw[14]) shift_amt = 0;
        else if (prod_mant_raw[13]) shift_amt = 1;
        else if (prod_mant_raw[12]) shift_amt = 2;
        else if (prod_mant_raw[11]) shift_amt = 3;
        else if (prod_mant_raw[10]) shift_amt = 4;
        else if (prod_mant_raw[9])  shift_amt = 5;
        else if (prod_mant_raw[8])  shift_amt = 6;
        else if (prod_mant_raw[7])  shift_amt = 7;
        else if (prod_mant_raw[6])  shift_amt = 8;
        else if (prod_mant_raw[5])  shift_amt = 9;
        else if (prod_mant_raw[4])  shift_amt = 10;
        else if (prod_mant_raw[3])  shift_amt = 11;
        else if (prod_mant_raw[2])  shift_amt = 12;
        else if (prod_mant_raw[1])  shift_amt = 13;
        else shift_amt = 14; // Should not happen if inputs are non-zero
    end

    wire [14:0] prod_mant_shifted = prod_mant_raw << shift_amt;
    
    // FP32 尾数需要 23 位。我们目前的有效数据在 prod_mant_shifted[14:0]
    // 最高位 [14] 是隐含的 1，丢弃。
    // 接下来的位填入 FP32 尾数高位，低位补零。
    wire [22:0] res_mant_final = {prod_mant_shifted[13:0], 9'b0};

    // --- 6. 指数计算与调整 ---
    // FP16 Bias = 15, FP32 Bias = 127
    // New_Exp = (E_a - 15) + 127 + (Exp_Increase_from_Mult) - (Shift_Amt)
    //         = E_a + 112 + (Bit_Width_Growth) - Shift_Amt
    // 这里我们把 "Bit_Width_Growth" 隐含在 Shift 的基准里处理
    // 原始 mant_a 是 1.x (相当于指数 E_a)
    // 乘法后变成了 xxxx.x
    // 我们假设基准点在 bit 10 (对应 1.0)
    // 最高位如果在 bit 14，说明放大了 2^4 = 16 倍 (近似)
    
    // 更严谨的推导：
    // Value = (1.M_a) * 2^(E_a - 15) * Mag_W
    //       = (mant_a_full / 2^10) * 2^(E_a - 15) * Mag_W
    //       = (prod_mant_raw / 2^10) * 2^(E_a - 15)
    //       = (prod_mant_shifted * 2^(-shift_amt) / 2^10) * 2^(E_a - 15)
    //       = (1.xxxx * 2^14 * 2^(-shift_amt) / 2^10) * 2^(E_a - 15)  <-- 假设 prod_mant_shifted 最高位在 14
    //       = 1.xxxx * 2^(4 - shift_amt + E_a - 15)
    //       = 1.xxxx * 2^(E_a - 11 - shift_amt)
    // 所以真实指数 E_real = E_a - 11 - shift_amt
    // FP32 指数存储值 E_fp32 = E_real + 127 = E_a - 11 - shift_amt + 127 = E_a + 116 - shift_amt
    
    wire [8:0] res_exp_temp = {4'b0, e_a} + 9'd116 - {5'b0, shift_amt};
    
    // --- 7. 输出组装与异常处理 ---
    always @(*) begin
        if (is_a_zero || is_w_zero) begin
            // 结果为 0
            p_fp32_comb = 32'b0;
        end else if (is_a_inf_nan) begin
            // 保持 Inf/NaN (FP32: Exp=255)
            p_fp32_comb = {res_sign, 8'hFF, 23'b0}; // 简化处理，Inf
        end else begin
            // 正常结果
            p_fp32_comb = {res_sign, res_exp_temp[7:0], res_mant_final};
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            p_fp32 <= 32'b0; // 复位清零
        end else begin
            p_fp32 <= p_fp32_comb; // 打一拍：在时钟沿把计算结果存入寄存器
        end
    end

endmodule