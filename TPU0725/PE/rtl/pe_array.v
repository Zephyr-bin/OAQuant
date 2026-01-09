module pe_array (
    input  clk,               // 时钟信号
    input  rst_n,             // 复位信号，低电平有效
    input  valid_i,             // 全局输入有效信号
    input  start_i,           // 全局启动信号
    input  [4:0] mode_i,        // 全局操作模式信号
    input  clear_acc_i,         // 
    input  mac_start_i,

    // 32组乘法器输入
    input  [31:0] A0_i,
    input  [31:0] A1_i,
    input  [31:0] A2_i,
    input  [31:0] A3_i,
    input  [31:0] A4_i,
    input  [31:0] A5_i,
    input  [31:0] A6_i,
    input  [31:0] A7_i,
    input  [31:0] A8_i,
    input  [31:0] A9_i,
    input  [31:0] A10_i,
    input  [31:0] A11_i,
    input  [31:0] A12_i,
    input  [31:0] A13_i,
    input  [31:0] A14_i,
    input  [31:0] A15_i,
    input  [31:0] A16_i,
    input  [31:0] A17_i,
    input  [31:0] A18_i,
    input  [31:0] A19_i,
    input  [31:0] A20_i,
    input  [31:0] A21_i,
    input  [31:0] A22_i,
    input  [31:0] A23_i,
    input  [31:0] A24_i,
    input  [31:0] A25_i,
    input  [31:0] A26_i,
    input  [31:0] A27_i,
    input  [31:0] A28_i,
    input  [31:0] A29_i,
    input  [31:0] A30_i,
    input  [31:0] A31_i,

    input  [31:0] B0_i,
    input  [31:0] B1_i,
    input  [31:0] B2_i,
    input  [31:0] B3_i,
    input  [31:0] B4_i,
    input  [31:0] B5_i,
    input  [31:0] B6_i,
    input  [31:0] B7_i,
    input  [31:0] B8_i,
    input  [31:0] B9_i,
    input  [31:0] B10_i,
    input  [31:0] B11_i,
    input  [31:0] B12_i,
    input  [31:0] B13_i,
    input  [31:0] B14_i,
    input  [31:0] B15_i,
    input  [31:0] B16_i,
    input  [31:0] B17_i,
    input  [31:0] B18_i,
    input  [31:0] B19_i,
    input  [31:0] B20_i,
    input  [31:0] B21_i,
    input  [31:0] B22_i,
    input  [31:0] B23_i,
    input  [31:0] B24_i,
    input  [31:0] B25_i,
    input  [31:0] B26_i,
    input  [31:0] B27_i,
    input  [31:0] B28_i,
    input  [31:0] B29_i,
    input  [31:0] B30_i,
    input  [31:0] B31_i,

    // 32个 mac_top 的累加结果
    output [255:0] result0_o,
    output [255:0] result1_o,
    output [255:0] result2_o,
    output [255:0] result3_o,
    output [255:0] result4_o,
    output [255:0] result5_o,
    output [255:0] result6_o,
    output [255:0] result7_o,
    output [255:0] result8_o,
    output [255:0] result9_o,
    output [255:0] result10_o,
    output [255:0] result11_o,
    output [255:0] result12_o,
    output [255:0] result13_o,
    output [255:0] result14_o,
    output [255:0] result15_o,
    output [255:0] result16_o,
    output [255:0] result17_o,
    output [255:0] result18_o,
    output [255:0] result19_o,
    output [255:0] result20_o,
    output [255:0] result21_o,
    output [255:0] result22_o,
    output [255:0] result23_o,
    output [255:0] result24_o,
    output [255:0] result25_o,
    output [255:0] result26_o,
    output [255:0] result27_o,
    output [255:0] result28_o,
    output [255:0] result29_o,
    output [255:0] result30_o,
    output [255:0] result31_o,

    output valid_o   // 有效信号，仅取第一个 mac_top 的 valid 输出
);

    // 将所有 mac_top 的输出结果用内部数组保存
    wire [255:0] result_array [0:31];
    wire         mac_valid    [0:31];

    // 为方便内部连接，将 32对输入 A/B 封装为数组
    wire [31:0] A_array [0:31];
    wire [31:0] B_array [0:31];

    assign A_array[0]  = A0_i;
    assign A_array[1]  = A1_i;
    assign A_array[2]  = A2_i;
    assign A_array[3]  = A3_i;
    assign A_array[4]  = A4_i;
    assign A_array[5]  = A5_i;
    assign A_array[6]  = A6_i;
    assign A_array[7]  = A7_i;
    assign A_array[8]  = A8_i;
    assign A_array[9]  = A9_i;
    assign A_array[10] = A10_i;
    assign A_array[11] = A11_i;
    assign A_array[12] = A12_i;
    assign A_array[13] = A13_i;
    assign A_array[14] = A14_i;
    assign A_array[15] = A15_i;
    assign A_array[16] = A16_i;
    assign A_array[17] = A17_i;
    assign A_array[18] = A18_i;
    assign A_array[19] = A19_i;
    assign A_array[20] = A20_i;
    assign A_array[21] = A21_i;
    assign A_array[22] = A22_i;
    assign A_array[23] = A23_i;
    assign A_array[24] = A24_i;
    assign A_array[25] = A25_i;
    assign A_array[26] = A26_i;
    assign A_array[27] = A27_i;
    assign A_array[28] = A28_i;
    assign A_array[29] = A29_i;
    assign A_array[30] = A30_i;
    assign A_array[31] = A31_i;

    assign B_array[0]  = B0_i;
    assign B_array[1]  = B1_i;
    assign B_array[2]  = B2_i;
    assign B_array[3]  = B3_i;
    assign B_array[4]  = B4_i;
    assign B_array[5]  = B5_i;
    assign B_array[6]  = B6_i;
    assign B_array[7]  = B7_i;
    assign B_array[8]  = B8_i;
    assign B_array[9]  = B9_i;
    assign B_array[10] = B10_i;
    assign B_array[11] = B11_i;
    assign B_array[12] = B12_i;
    assign B_array[13] = B13_i;
    assign B_array[14] = B14_i;
    assign B_array[15] = B15_i;
    assign B_array[16] = B16_i;
    assign B_array[17] = B17_i;
    assign B_array[18] = B18_i;
    assign B_array[19] = B19_i;
    assign B_array[20] = B20_i;
    assign B_array[21] = B21_i;
    assign B_array[22] = B22_i;
    assign B_array[23] = B23_i;
    assign B_array[24] = B24_i;
    assign B_array[25] = B25_i;
    assign B_array[26] = B26_i;
    assign B_array[27] = B27_i;
    assign B_array[28] = B28_i;
    assign B_array[29] = B29_i;
    assign B_array[30] = B30_i;
    assign B_array[31] = B31_i;

    // 使用 generate 例化 32 个 mac_top 模块，每个模块输出对应 result_array[i]
    genvar i;
    generate
        for(i = 0; i < 32; i = i + 1) begin : mac_gen
            mac_top mac_inst (
                .clk(clk),
                .rst_n(rst_n),
                .A_i(A_array[i]),
                .B_i(B_array[i]),
                .valid_i(valid_i),
                .start_i(start_i),
		.mac_start_i(mac_start_i),
                .mode_i(mode_i),
                .clear_acc_i(clear_acc_i),
                .result_o(result_array[i]),
                .valid_o(mac_valid[i])
            );
        end
    endgenerate

    // valid 信号统一取 mac_top0 的 valid 输出
    assign valid_o = mac_valid[0];

    // 将内部数组 result_array 中各个信号分别赋给不同的外部输出
    assign result0_o  = result_array[0];
    assign result1_o  = result_array[1];
    assign result2_o  = result_array[2];
    assign result3_o  = result_array[3];
    assign result4_o  = result_array[4];
    assign result5_o  = result_array[5];
    assign result6_o  = result_array[6];
    assign result7_o  = result_array[7];
    assign result8_o  = result_array[8];
    assign result9_o  = result_array[9];
    assign result10_o = result_array[10];
    assign result11_o = result_array[11];
    assign result12_o = result_array[12];
    assign result13_o = result_array[13];
    assign result14_o = result_array[14];
    assign result15_o = result_array[15];
    assign result16_o = result_array[16];
    assign result17_o = result_array[17];
    assign result18_o = result_array[18];
    assign result19_o = result_array[19];
    assign result20_o = result_array[20];
    assign result21_o = result_array[21];
    assign result22_o = result_array[22];
    assign result23_o = result_array[23];
    assign result24_o = result_array[24];
    assign result25_o = result_array[25];
    assign result26_o = result_array[26];
    assign result27_o = result_array[27];
    assign result28_o = result_array[28];
    assign result29_o = result_array[29];
    assign result30_o = result_array[30];
    assign result31_o = result_array[31];

endmodule
