module CLA_adder20(
    ADD20_A, 
    ADD20_B, 
    ADD20_CIN,
    ADD20_OUT,
    ADD20_COUT  // 20位加法器的最终进位输出
);
    input  [19:0] ADD20_A, ADD20_B;
    input         ADD20_CIN;
    output [19:0] ADD20_OUT;
    output        ADD20_COUT;
    
    // 低16位加法器
    wire [15:0] low_sum;
    wire        low_g, low_p;
    add_16 u_add16 (
        .ADD16_A   (ADD20_A[15:0]),
        .ADD16_B   (ADD20_B[15:0]),
        .ADD16_CIN (ADD20_CIN),
        .ADD_OUT   (low_sum),
        .ADD_G     (low_g),
        .ADD_P     (low_p)
    );
    // 计算低段进位（整个16位块的进位）
    wire carry_low;
    assign carry_low = low_g | (low_p & ADD20_CIN);
    
    // 高4位加法器
    wire [3:0] hi_sum;
    wire       hi_g4, hi_p4;
    add_4 u_add4_inst (
        .x   (ADD20_A[19:16]),
        .y   (ADD20_B[19:16]),
        .c0  (carry_low),
        .f   (hi_sum),
        .g4  (hi_g4),
        .p4  (hi_p4)
    );
    
    assign ADD20_OUT  = {hi_sum, low_sum};
    assign ADD20_COUT = hi_g4 | (hi_p4 & carry_low);
    
endmodule