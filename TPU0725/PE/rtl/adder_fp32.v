module adder_fp32(
    input [31:0] input_a,
    input [31:0] input_b,
    input [4:0] mode_i,   //00001:fp32 , 00010:fp16 , 00100:int8 , 01000:bf16 , 10000:int4
    input clk,           // 添加时钟信号
    input rst_n,         // 添加复位信号
    input valid_i,
    output [31:0] output_z,   //fp32,fp16,bf16
    output [31:0] output_z_int,//int8,int4
    output overflow,
    output reg valid_o,
    output underflow
    // output overflow_int
);

    // 解包
    wire a_s = input_a[31];
    wire [7:0] a_e_raw = input_a[30:23];
    wire [22:0] a_m_raw = input_a[22:0];
    wire b_s = input_b[31];
    wire [7:0] b_e_raw = input_b[30:23];
    wire [22:0] b_m_raw = input_b[22:0];

    // 特殊情况检测 - 仅检测NaN和无穷大
    wire a_is_nan = (a_e_raw == 8'hFF) && (a_m_raw != 0);
    wire b_is_nan = (b_e_raw == 8'hFF) && (b_m_raw != 0);
    wire a_is_inf = (a_e_raw == 8'hFF) && (a_m_raw == 0);
    wire b_is_inf = (b_e_raw == 8'hFF) && (b_m_raw == 0);
    wire a_is_denorm = (a_e_raw == 0) && (a_m_raw != 0);
    wire b_is_denorm = (b_e_raw == 0) && (b_m_raw != 0);
    wire a_is_zero = (a_e_raw == 0) && (a_m_raw == 0);
    wire b_is_zero = (b_e_raw == 0) && (b_m_raw == 0);

    // 特殊情况类型 - 简化为只处理NaN和无穷大
    wire [1:0] special_case_type = 
               (a_is_nan || b_is_nan || (a_is_inf && b_is_inf && (a_s != b_s))) ? 2'd1 : // NaN
               (a_is_inf || b_is_inf) ? 2'd2 : // Inf
               (a_is_zero && b_is_zero) ? 2'd3 :
               2'd0; // Normal

    // 特殊情况输出
    wire [31:0] nan_out = {1'b1, 8'hFF, 1'b1, 22'h3FFFFF}; 
    wire [31:0] inf_out_a = {a_s, 8'hFF, 23'b0};
    wire [31:0] inf_out_b = {b_s, 8'hFF, 23'b0};
    wire [31:0] zero_out = {(a_s & b_s), 31'b0};

    // 正常处理：指数和尾数 - 统一处理规格化数、非规格化数和零
    wire [8:0] a_e_adjusted = a_is_denorm ? 9'd1 : {1'b0, a_e_raw};
    wire [8:0] b_e_adjusted = b_is_denorm ? 9'd1 : {1'b0, b_e_raw};
    wire [9:0] a_e = {1'b0, a_e_adjusted}; 
    wire [9:0] b_e = {1'b0, b_e_adjusted}; 
    
    // 将所有数统一处理
    wire [30:0] a_m = a_is_denorm ? {1'b0, a_m_raw, 7'b0} : {1'b1, a_m_raw, 7'b0};
    wire [30:0] b_m = b_is_denorm ? {1'b0, b_m_raw, 7'b0} : {1'b1, b_m_raw, 7'b0};

    // 对齐计算（但不进行实际移位）
    wire [11:0] diff_tmp;
    wire [11:0] a_e_tmp = {2'b0, a_e};
    wire [11:0] b_e_tmp = {2'b0, b_e};

    CLA_adder12 adder_diff (
        .ADD12_A   (a_e_tmp),
        .ADD12_B   (~b_e_tmp),
        .ADD12_CIN (1'b1),
        .ADD12_OUT (diff_tmp),
        .ADD12_COUT ()
    );
    wire [9:0] diff = diff_tmp[9:0];
    
    // Extend diff to 12 bits for CLA_adder12 operation
    wire [11:0] diff_extended = {2'b00, diff};
    // Compute two's complement of diff: ~diff_extended + 1 using CLA_adder12
    wire [11:0] diff_twos;
    CLA_adder12 diff_twos_inst (
        .ADD12_A(~diff_extended),
        .ADD12_B(12'b0), 
        .ADD12_CIN(1'b1),
        .ADD12_OUT(diff_twos),
        .ADD12_COUT()
    );

    // 在第一级流水线前执行尾数对齐
    wire [30:0] a_m_aligned = (diff[9]) ? (a_m >> diff_twos[9:0]) : a_m;
    wire [30:0] b_m_aligned = (!diff[9]) ? (b_m >> diff) : b_m;

    // ================== 第一级流水线寄存器 ==================
    // 在指数差值计算后、尾数对齐前插入流水线寄存器
    reg [30:0] a_m_reg, b_m_reg;
    reg [30:0] a_m_aligned_reg, b_m_aligned_reg; // 添加对齐后尾数的寄存器
    reg [31:0] input_a_reg, input_b_reg;
    reg [4:0] mode_i_reg;
    reg a_s_reg, b_s_reg;
    reg [9:0] diff_reg, a_e_reg, b_e_reg;
    reg [11:0] diff_twos_reg;
    reg [1:0] special_case_type_reg;
    reg [31:0] nan_out_reg, inf_out_a_reg, inf_out_b_reg;
    reg a_is_inf_reg, b_is_inf_reg;
    reg valid_r1,valid_r2,valid_o; 
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            a_m_reg <= 31'd0;
            b_m_reg <= 31'd0;
            a_m_aligned_reg <= 31'd0;
            b_m_aligned_reg <= 31'd0;
            input_a_reg <= 32'd0;
            input_b_reg <= 32'd0;
            mode_i_reg <= 5'd0;
            a_s_reg <= 1'b0;
            b_s_reg <= 1'b0;
            diff_reg <= 10'd0;
            diff_twos_reg <= 12'd0;
            a_e_reg <= 10'd0;
            b_e_reg <= 10'd0;
            special_case_type_reg <= 2'd0;
            nan_out_reg <= 32'd0;
            inf_out_a_reg <= 32'd0;
            inf_out_b_reg <= 32'd0;
            a_is_inf_reg <= 1'b0;
            b_is_inf_reg <= 1'b0;
	    valid_r1 <= 1'b0;
	    valid_r2 <= 1'b0;
	    valid_o  <= 1'b0;
        end else begin
            a_m_reg <= a_m;
            b_m_reg <= b_m;
            a_m_aligned_reg <= a_m_aligned;
            b_m_aligned_reg <= b_m_aligned;
            input_a_reg <= input_a;
            input_b_reg <= input_b;
            mode_i_reg <= mode_i;
            a_s_reg <= a_s;
            b_s_reg <= b_s;
            diff_reg <= diff;
            diff_twos_reg <= diff_twos;
            a_e_reg <= a_e;
            b_e_reg <= b_e;
            special_case_type_reg <= special_case_type;
            nan_out_reg <= nan_out;
            inf_out_a_reg <= inf_out_a;
            inf_out_b_reg <= inf_out_b;
            a_is_inf_reg <= a_is_inf;
            b_is_inf_reg <= b_is_inf;
	    valid_r1 <= valid_i;
	    valid_r2 <= valid_r1;
	    valid_o  <= valid_r2;
        end
    end

    // ================== 第一级流水线后的逻辑 ==================
    // 尾数加法 - 使用寄存的对齐尾数
    wire is_add = (a_s_reg == b_s_reg);  // 判断是加法还是减法
    wire a_larger = (a_m_aligned_reg >= b_m_aligned_reg);
    wire [30:0] larger = a_larger ? a_m_aligned_reg : b_m_aligned_reg;
    wire [30:0] smaller = a_larger ? b_m_aligned_reg : a_m_aligned_reg;

    // 确定实际操作数
    wire [31:0] op_a = {1'b0, larger};
    wire [31:0] op_b;
    wire cin_bit;
    wire g_low, p_low;

    // 减法时对减数取反，并设置进位输入为1
    assign op_b = is_add ? {1'b0, smaller} : {1'b1, ~smaller};
    assign cin_bit = !is_add;  // 加法时为0，减法时为1（补码加法）

    wire cin_high = g_low | (p_low & cin_bit);

    // 使用加法器实现加减法
    wire [31:0] sum_add;   
    wire is_int = (mode_i_reg[2] | mode_i_reg[4]);  // 使用寄存的mode_i
    wire [19:0] A_1i = is_int ? input_a_reg[19:0] : op_a[19:0];
    wire [19:0] B_1i = is_int ? input_b_reg[19:0] : op_b[19:0];
    wire [11:0] A_2i = is_int ? input_a_reg[31:20] : op_a[31:20];
    wire [11:0] B_2i = is_int ? input_b_reg[31:20] : op_b[31:20];
    wire cin = is_int ? 1'b0 : cin_bit;
    wire cout_low;
    wire overflow_int;
    
    // 使用级联的CLA加法器
    CLA_adder20 adder_low (
        .ADD20_A   (A_1i),
        .ADD20_B   (B_1i),
        .ADD20_CIN (cin),
        .ADD20_OUT (sum_add[19:0]),
        .ADD20_COUT(cout_low)
    );
    CLA_adder12 adder_high (
        .ADD12_A   (A_2i),
        .ADD12_B   (B_2i),
        .ADD12_CIN (cout_low & (~mode_i_reg[4])),  // 使用寄存的mode_i
        .ADD12_OUT (sum_add[31:20]),
        .ADD12_COUT(overflow_int)
    );

    // ================== 第二级流水线寄存器 ==================
    // 在加法完成后插入流水线寄存器
    reg [31:0] sum_add_reg2;
    reg [31:0] input_a_reg2, input_b_reg2;
    reg [4:0] mode_i_reg2;
    reg a_s_reg2, b_s_reg2;
    reg [9:0] diff_reg2, a_e_reg2, b_e_reg2;
    reg [1:0] special_case_type_reg2;
    reg [31:0] nan_out_reg2, inf_out_a_reg2, inf_out_b_reg2;
    reg a_is_inf_reg2, b_is_inf_reg2;
    reg is_add_reg2, a_larger_reg2;
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sum_add_reg2 <= 32'd0;
            input_a_reg2 <= 32'd0;
            input_b_reg2 <= 32'd0;
            mode_i_reg2 <= 5'd0;
            a_s_reg2 <= 1'b0;
            b_s_reg2 <= 1'b0;
            diff_reg2 <= 10'd0;
            a_e_reg2 <= 10'd0;
            b_e_reg2 <= 10'd0;
            special_case_type_reg2 <= 2'd0;
            nan_out_reg2 <= 32'd0;
            inf_out_a_reg2 <= 32'd0;
            inf_out_b_reg2 <= 32'd0;
            a_is_inf_reg2 <= 1'b0;
            b_is_inf_reg2 <= 1'b0;
            is_add_reg2 <= 1'b0;
            a_larger_reg2 <= 1'b0;
        end else begin
            sum_add_reg2 <= sum_add;
            input_a_reg2 <= input_a_reg;
            input_b_reg2 <= input_b_reg;
            mode_i_reg2 <= mode_i_reg;
            a_s_reg2 <= a_s_reg;
            b_s_reg2 <= b_s_reg;
            diff_reg2 <= diff_reg;
            a_e_reg2 <= a_e_reg;
            b_e_reg2 <= b_e_reg;
            special_case_type_reg2 <= special_case_type_reg;
            nan_out_reg2 <= nan_out_reg;
            inf_out_a_reg2 <= inf_out_a_reg;
            inf_out_b_reg2 <= inf_out_b_reg;
            a_is_inf_reg2 <= a_is_inf_reg;
            b_is_inf_reg2 <= b_is_inf_reg;
            is_add_reg2 <= is_add;
            a_larger_reg2 <= a_larger;
        end
    end

    // ================== 第二级流水线后的逻辑 ==================
    // 组合最终结果
    reg [31:0] int_res;
    assign output_z_int = int_res;
    wire [31:0] sum = sum_add_reg2;
    wire z_s = (a_s_reg2 == b_s_reg2) ? a_s_reg2 : (a_larger_reg2 ? a_s_reg2 : b_s_reg2);

    // 规格化
    wire carry = sum[31];
    wire [31:0] sum_shifted = sum >> carry;
    wire [9:0] z_e_pre = (diff_reg2[9] ? b_e_reg2 : a_e_reg2) + carry;

    // 前导零检测和规格化 - 无条件处理
    wire [4:0] lz; 
    lzd_27bits lzd_inst (.in(sum_shifted[30:0]), .count(lz));
    wire [31:0] z_m_normalized = sum_shifted << lz;
    wire [9:0] z_e_normalized = z_e_pre - lz;
    wire add_result_is_zero = (z_e_normalized == 0) || z_e_normalized[9];
    wire [22:0] main_mant = add_result_is_zero ? z_m_normalized[30:8] : z_m_normalized[29:7];
    
    // ================== 第三级流水线寄存器 ==================
    reg z_s_reg3;
    reg [31:0] z_m_normalized_reg3;
    reg [9:0] z_e_normalized_reg3;
    reg add_result_is_zero_reg3;
    reg [22:0] main_mant_reg3;
    reg [1:0] special_case_type_reg3;
    reg [31:0] nan_out_reg3, inf_out_a_reg3, inf_out_b_reg3;
    reg a_is_inf_reg3;
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            z_s_reg3 <= 1'b0;
            z_m_normalized_reg3 <= 32'd0;
            z_e_normalized_reg3 <= 10'd0;
            add_result_is_zero_reg3 <= 1'b0;
            main_mant_reg3 <= 23'd0;
            special_case_type_reg3 <= 2'd0;
            nan_out_reg3 <= 32'd0;
            inf_out_a_reg3 <= 32'd0;
            inf_out_b_reg3 <= 32'd0;
            a_is_inf_reg3 <= 1'b0;
            int_res <= 32'd0;
        end else begin
            z_s_reg3 <= z_s;
            z_m_normalized_reg3 <= z_m_normalized;
            z_e_normalized_reg3 <= z_e_normalized;
            add_result_is_zero_reg3 <= add_result_is_zero;
            main_mant_reg3 <= main_mant;
            special_case_type_reg3 <= special_case_type_reg2;
            nan_out_reg3 <= nan_out_reg2;
            inf_out_a_reg3 <= inf_out_a_reg2;
            inf_out_b_reg3 <= inf_out_b_reg2;
            a_is_inf_reg3 <= a_is_inf_reg2;
            int_res <= sum_add_reg2;
        end
    end
    
    // ================== 第三级流水线后的逻辑 ==================
    // 舍入 - 使用第三级寄存器
    wire guard = z_m_normalized_reg3[6];
    wire round_bit = z_m_normalized_reg3[5];
    wire sticky = |z_m_normalized_reg3[4:0];
    wire round_up = guard && (round_bit || sticky || z_m_normalized_reg3[7]);
    wire [23:0] z_m_rounded = main_mant_reg3 + round_up;
    wire [9:0] z_e_final = z_e_normalized_reg3 + (z_m_rounded[23] ? 1 : 0);
   
    // 检测上溢和下溢
    assign underflow = z_e_final[9]; 
    assign overflow = (z_e_final[9] == 0) && (z_e_final[8:0] > 254);

    // 处理最终结果
    wire [22:0] z_m_final = z_m_rounded[22:0];
    
    // 特殊处理非规格化数
    wire [31:0] denorm_out = {z_s_reg3, 8'h0, z_m_normalized_reg3[30:8] >> (-z_e_final)};
    
    // 打包正常结果
    wire [31:0] normal_out = underflow ? denorm_out : 
                            overflow ? {z_s_reg3, 8'hFF, 23'b0} : 
                            {z_s_reg3, z_e_final[7:0], z_m_final};

    // 输出选择 - 使用第三级寄存的特殊情况信号
    assign output_z = (special_case_type_reg3 == 2'd1) ? nan_out_reg3 :
                      (special_case_type_reg3 == 2'd2) ? (a_is_inf_reg3 ? inf_out_a_reg3 : inf_out_b_reg3) :
                      (special_case_type_reg3 == 2'd3) ? 32'h00000000:
                      normal_out;

endmodule
