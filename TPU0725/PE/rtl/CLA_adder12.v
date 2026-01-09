module CLA_adder12(
    ADD12_A, 
    ADD12_B, 
    ADD12_CIN,
    ADD12_OUT,
    ADD12_COUT  // 12位加法器的最终进位输出
);
    input  [11:0] ADD12_A, ADD12_B;
    input         ADD12_CIN;
    output [11:0] ADD12_OUT;
    output        ADD12_COUT;
    
    // 低8位加法器
    wire [7:0] low_sum;
    wire       low_g, low_p;
    add_8 u_add8 (
        .ADD8_A    (ADD12_A[7:0]),
        .ADD8_B    (ADD12_B[7:0]),
        .ADD8_CIN  (ADD12_CIN),   // 输入进位
        .ADD_OUT   (low_sum),
        .ADD_G     (low_g),
        .ADD_P     (low_p)
    );
    // 计算低段进位
    wire carry_low;
    assign carry_low = low_g | (low_p & ADD12_CIN);
    
    // 高4位加法器
    wire [3:0] hi_sum;
    wire       hi_g4, hi_p4;
    add_4 u_add4 (
        .x   (ADD12_A[11:8]),
        .y   (ADD12_B[11:8]),
        .c0  (carry_low),
        .f   (hi_sum),
        .g4  (hi_g4),
        .p4  (hi_p4)
    );
    
    assign ADD12_OUT  = {hi_sum, low_sum};
    assign ADD12_COUT = hi_g4 | (hi_p4 & carry_low);
    
endmodule