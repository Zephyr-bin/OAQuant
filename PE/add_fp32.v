`timescale 1ns / 1ps

module add_fp32 (
    input  wire clk,
    input  wire rst_n,
    input  wire [31:0] a,
    input  wire [31:0] b,
    output reg  [31:0] sum
);

    // =========================================================
    // Stage 1: 解包、比大小、交换
    // =========================================================
    reg s1_sign_a, s1_sign_b;
    reg [7:0] s1_exp_a, s1_exp_b;
    reg [23:0] s1_mant_a, s1_mant_b; // 1.xxx (24 bits)
    reg [7:0] s1_diff;
    
    wire [7:0] exp_a = a[30:23];
    wire [7:0] exp_b = b[30:23];
    // 恢复隐含的 1
    wire [23:0] mant_a = (exp_a == 0) ? {1'b0, a[22:0]} : {1'b1, a[22:0]};
    wire [23:0] mant_b = (exp_b == 0) ? {1'b0, b[22:0]} : {1'b1, b[22:0]};
    
    // 比较绝对值
    wire a_gt_b = (a[30:0] > b[30:0]);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            s1_sign_a <= 0; s1_sign_b <= 0;
            s1_exp_a <= 0;  s1_exp_b <= 0;
            s1_mant_a <= 0; s1_mant_b <= 0;
            s1_diff <= 0;
        end else begin
            if (a_gt_b) begin
                s1_sign_a <= a[31];      s1_sign_b <= b[31];
                s1_exp_a  <= exp_a;      s1_exp_b  <= exp_b;
                s1_mant_a <= mant_a;     s1_mant_b <= mant_b;
                s1_diff   <= exp_a - exp_b;
            end else begin
                s1_sign_a <= b[31];      s1_sign_b <= a[31];
                s1_exp_a  <= exp_b;      s1_exp_b  <= exp_a;
                s1_mant_a <= mant_b;     s1_mant_b <= mant_a;
                s1_diff   <= exp_b - exp_a;
            end
        end
    end

    // =========================================================
    // Stage 2: 严格对齐、移位、加减
    // =========================================================
    reg s2_sign_out;
    reg [7:0] s2_exp_out;
    reg [27:0] s2_sum; 
    // 格式定义: [27:0]
    // bit 27: 溢出位 (Carry) -> 值 2.0
    // bit 26: 隐含位 (Hidden 1) -> 值 1.0
    // bit 25~3: 小数位 (23 bits)
    // bit 2~0: 保护位 (Guard bits)

    // 将 24位 尾数 (1.xxx) 映射到上述格式
    // s1_mant_a (24b) -> 对应 bit 23~0 (值 1.0 ~ 2^-23)
    // 我们需要把 bit 23 (MSB 1.0) 放到 bit 26
    // 所以左移 3 位
    wire [27:0] mant_a_aligned = {1'b0, s1_mant_a, 3'b0}; 
    
    // mant_b 也要先对齐到同样的位置，然后再右移 diff
    // 原始: {1'b0, s1_mant_b, 3'b0}
    // 扩展到 55 位以防止移位丢失
    wire [55:0] mant_b_shifter = {1'b0, s1_mant_a, 3'b0, 28'b0}; // BUG ALERT: 这里写错了变量名，下一行修正
    wire [55:0] mant_b_pre_shift = {1'b0, s1_mant_b, 3'b0, 28'b0}; // 正确变量
    
    wire [55:0] mant_b_shifted_full = mant_b_pre_shift >> s1_diff;
    wire [27:0] mant_b_aligned_shifted = mant_b_shifted_full[55:28];

    wire do_sub = s1_sign_a ^ s1_sign_b;
    reg [27:0] temp_shifted;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            s2_sign_out <= 0; s2_exp_out <= 0; s2_sum <= 0;
        end else begin
            s2_sign_out <= s1_sign_a;
            s2_exp_out  <= s1_exp_a;
            
            if (do_sub)
                s2_sum <= mant_a_aligned - mant_b_aligned_shifted;
            else
                s2_sum <= mant_a_aligned + mant_b_aligned_shifted;
        end
    end

    // =========================================================
    // Stage 3: 前导零检测 (LZC) & 规格化
    // =========================================================
    reg [4:0] lzc;
    // 目标: 找到第一个 '1' 的位置，并将其移到 bit 26 (1.0)
    always @(*) begin
        if (s2_sum[27])      lzc = 0; // 溢出 (>= 2.0). 实际需要右移1，这里标记为0，后面特判
        else if (s2_sum[26]) lzc = 0; // 正常 (1.0 ~ 1.99). 不需要移位
        else if (s2_sum[25]) lzc = 1; // 0.1xxx -> 左移1
        else if (s2_sum[24]) lzc = 2;
        else if (s2_sum[23]) lzc = 3;
        else if (s2_sum[22]) lzc = 4;
        else if (s2_sum[21]) lzc = 5;
        else if (s2_sum[20]) lzc = 6;
        else if (s2_sum[19]) lzc = 7;
        else if (s2_sum[18]) lzc = 8;
        else if (s2_sum[17]) lzc = 9;
        else if (s2_sum[16]) lzc = 10;
        else if (s2_sum[15]) lzc = 11;
        else if (s2_sum[14]) lzc = 12;
        else if (s2_sum[13]) lzc = 13;
        else if (s2_sum[12]) lzc = 14;
        else if (s2_sum[11]) lzc = 15;
        else if (s2_sum[10]) lzc = 16;
        else if (s2_sum[9])  lzc = 17;
        else if (s2_sum[8])  lzc = 18;
        else if (s2_sum[7])  lzc = 19;
        else if (s2_sum[6])  lzc = 20;
        else if (s2_sum[5])  lzc = 21;
        else if (s2_sum[4])  lzc = 22;
        else if (s2_sum[3])  lzc = 23;
        else if (s2_sum[2])  lzc = 24;
        else if (s2_sum[1])  lzc = 25;
        else if (s2_sum[0])  lzc = 26;
        else lzc = 27; // 全0
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sum <= 0;
        end else begin
            if (s2_sum == 0) begin
                sum <= 32'b0;
            end else if (s2_sum[27]) begin
                // 溢出 (Bit 27=1 意味着 >= 2.0，因为我们上面定义了Bit 27是溢出位)
                // 修正：在 mant_a_aligned 定义里，Bit 26 是 1.0。
                // 那么 1.0 + 1.0 = 2.0 (Bit 27 为 1)。
                // 此时需要右移 1 位，指数 + 1。
                // 尾数取 [26:4]
                sum <= {s2_sign_out, s2_exp_out + 8'd1, s2_sum[26:4]};
            end else if (s2_sum[26]) begin
                // 正常 (1.0 <= x < 2.0)
                // Bit 26 是 1。
                // 尾数取 [25:3]
                sum <= {s2_sign_out, s2_exp_out, s2_sum[25:3]};
            end else begin
                // 下溢 (x < 1.0)
                // 需要左移 lzc 位
                if (s2_exp_out > lzc) begin
                    // 构造移位后的结果
                    // 假设 lzc=1 (0.1xxx)，左移1后变成 1.xxx (Bit 26 为 1)
                    // 先移位: temp = s2_sum << lzc
                    // 然后取 [25:3]
                    // (s2_sum << lzc) >> 3
                    // 注意 Verilog 动态移位写法
                    temp_shifted = s2_sum << lzc;
                    sum <= {s2_sign_out, s2_exp_out - lzc, temp_shifted[25:3]};
                end else begin
                    // 指数不够减，变成非规约数或0
                    sum <= {s2_sign_out, 8'b0, s2_sum[25:3]};
                end
            end
        end
    end

endmodule