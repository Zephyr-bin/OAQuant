module adder_C(
    input [31:0] input_a,
    input [31:0] input_b,
    input [31:0] input_a2,
    input [31:0] input_b2,
    input [4:0] mode_i,   //00001:fp32 , 00010:fp16 , 00100:int8 , 01000:bf16 , 10000:int4
    input mixed_precision, // 1: mixed precision, 0: normal precision, 叫做32bit模式比较好
    input clk,           // 添加时钟信号
    input rst_n,         // 添加复位信号
    output [31:0] output_z,   //fp32,fp16,bf16
    output [63:0] output_z_int,//int8,int4
    output reg [15:0] output_z_fp16_bf16, //fp16(~mixed_precision),bf16
    output overflow,
    output underflow,
    output overflow_fp16,
    output underflow_fp16,
    output reg exception_flag, // 1: exception, 0: normal
    output reg [1:0] exception_type // 00: normal, 01: NaN, 10: Inf, 11: denorm
    // output overflow_int
);

    //input_a为源3，mixed_precision = 1时，为fp32，否则为fp16
    wire [7:0] fp16_exp_a;
    wire [22:0] fp16_mantissa_a;
    wire [31:0] op_a_tmp;

    assign fp16_exp_a = (mixed_precision) ? input_a[30:23] : {3'b0,input_a[30:26]};
    assign fp16_mantissa_a = (mixed_precision) ? input_a[22:0] : input_a[25:3];
    assign op_a_tmp = {input_a[31], fp16_exp_a, fp16_mantissa_a};

    //mixed_precision = 1时，input_b fp32转换为fp16
    wire [7:0] fp16_exp_b;
    wire [22:0] fp16_mantissa_b;
    wire [31:0] op_b_tmp;

    wire [15:0] fp16_b;
    wire fp16_b_is_nan;
    wire fp16_b_is_inf;
    wire fp16_b_is_denorm;

    mixed_process mixed_precision_inst(  
        .fp32(input_b),
        .fp16(fp16_b),
        .is_nan(fp16_b_is_nan),
        .is_inf(fp16_b_is_inf),
        .is_denorm(fp16_b_is_denorm)
    );

    assign fp16_exp_b = (mixed_precision) ? input_b[30:23] : {3'b0,fp16_b[14:10]};
    assign fp16_mantissa_b = (mixed_precision) ? input_b[22:0] : {fp16_b[9:0],13'b0};
    assign op_b_tmp = {input_b[31], fp16_exp_b, fp16_mantissa_b};
    // 解包
    wire a_s = op_a_tmp[31];
    wire [7:0] a_e_raw = op_a_tmp[30:23];
    wire [22:0] a_m_raw = op_a_tmp[22:0];
    wire b_s = op_b_tmp[31];
    wire [7:0] b_e_raw = op_b_tmp[30:23];
    wire [22:0] b_m_raw = op_b_tmp[22:0];

    // fp16 普通模式 特殊情况检测 - 仅检测NaN和无穷大
    wire fp16_a_is_nan = (input_a[30:26] == 5'h1F) && (input_a[25:16] != 0);
    wire fp16_a_inf = (input_a[30:26] == 5'h1F) && (input_a[25:16] == 0);
    wire fp16_a_is_denorm = (input_a[30:26] == 5'h0) && (input_a[25:16] != 0);
    wire a_is_nan = (a_e_raw == 8'hFF) && (a_m_raw != 0);
    wire b_is_nan = (b_e_raw == 8'hFF) && (b_m_raw != 0);
    wire a_is_inf = (a_e_raw == 8'hFF) && (a_m_raw == 0);
    wire b_is_inf = (b_e_raw == 8'hFF) && (b_m_raw == 0);
    wire a_is_denorm_t = (a_e_raw == 0) && (a_m_raw != 0);
    wire a_is_denorm = mixed_precision ? a_is_denorm_t : fp16_a_is_denorm;
    wire b_is_denorm_t = (b_e_raw == 0) && (b_m_raw != 0);
    wire b_is_denorm = mixed_precision ? b_is_denorm_t : fp16_b_is_denorm;

    // 特殊情况类型 - 简化为只处理NaN和无穷大
    wire [1:0] special_case_type = 
               (a_is_nan || b_is_nan || (a_is_inf && b_is_inf && (a_s != b_s))) ? 2'd1 : // NaN
               (a_is_inf || b_is_inf) ? 2'd2 : // Inf
               2'd0; // Normal
    wire [1:0] special_case_type_fp16 = 
               (fp16_a_is_nan || fp16_b_is_nan || (fp16_a_inf && fp16_b_is_inf && (a_s != b_s))) ? 2'd1 : // NaN
               (fp16_a_inf || fp16_b_is_inf) ? 2'd2 : // Inf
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

    // 对齐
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
    
    wire [11:0] diff_extended = {2'b00, diff};

    wire [11:0] diff_twos;
    CLA_adder12 diff_twos_inst (
        .ADD12_A(~diff_extended),
        .ADD12_B(12'b0), 
        .ADD12_CIN(1'b1),
        .ADD12_OUT(diff_twos),
        .ADD12_COUT()
    );
    wire [30:0] a_m_aligned = (diff[9]) ? (a_m >> diff_twos[9:0]) : a_m;
    wire [30:0] b_m_aligned = (!diff[9]) ? (b_m >> diff) : b_m;

    // ================== 第一级流水线寄存器 ==================
    // 在对齐后但在加减法判断前插入流水线寄存器
    reg [30:0] a_m_aligned_reg, b_m_aligned_reg;
    reg [31:0] input_a_reg, input_b_reg;
    reg [31:0] input_a2_reg, input_b2_reg;
    reg [4:0] mode_i_reg;
    reg mixed_precision_reg;
    reg a_s_reg, b_s_reg;
    reg [9:0] diff_reg, a_e_reg, b_e_reg;
    reg [1:0] special_case_type_reg, special_case_type_fp16_reg;
    reg [31:0] nan_out_reg, inf_out_a_reg, inf_out_b_reg;
    reg a_is_inf_reg, b_is_inf_reg;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            a_m_aligned_reg <= 31'd0;
            b_m_aligned_reg <= 31'd0;
            input_a_reg <= 32'd0;
            input_b_reg <= 32'd0;
            input_a2_reg <= 32'd0;
            input_b2_reg <= 32'd0;
            mode_i_reg <= 5'd0;
            mixed_precision_reg <= 1'b0;
            a_s_reg <= 1'b0;
            b_s_reg <= 1'b0;
            diff_reg <= 10'd0;
            a_e_reg <= 10'd0;
            b_e_reg <= 10'd0;
            special_case_type_reg <= 2'd0;
            special_case_type_fp16_reg <= 2'd0;
            nan_out_reg <= 32'd0;
            inf_out_a_reg <= 32'd0;
            inf_out_b_reg <= 32'd0;
            a_is_inf_reg <= 1'b0;
            b_is_inf_reg <= 1'b0;
        end else begin
            a_m_aligned_reg <= a_m_aligned;
            b_m_aligned_reg <= b_m_aligned;
            input_a_reg <= input_a;
            input_b_reg <= input_b;
            input_a2_reg <= input_a2;
            input_b2_reg <= input_b2;
            mode_i_reg <= mode_i;
            mixed_precision_reg <= mixed_precision;
            a_s_reg <= a_s;
            b_s_reg <= b_s;
            diff_reg <= diff;
            a_e_reg <= a_e;
            b_e_reg <= b_e;
            special_case_type_reg <= special_case_type;
            special_case_type_fp16_reg <= special_case_type_fp16;
            nan_out_reg <= nan_out;
            inf_out_a_reg <= inf_out_a;
            inf_out_b_reg <= inf_out_b;
            a_is_inf_reg <= a_is_inf;
            b_is_inf_reg <= b_is_inf;
        end
    end
    
    // ================== 第一级流水线后的逻辑 ==================
    // 尾数加法 - 使用寄存的值
    wire is_add = (a_s_reg == b_s_reg);  // 判断是加法还是减法
    wire a_larger = (a_m_aligned_reg >= b_m_aligned_reg);
    wire [30:0] larger = a_larger ? a_m_aligned_reg : b_m_aligned_reg;
    wire [30:0] smaller = a_larger ? b_m_aligned_reg : a_m_aligned_reg;

    // 确定实际操作数
    wire [31:0] op_a = {1'b0, larger};
    wire [31:0] op_b;
    wire cin_bit;

    // 减法时对减数取反，并设置进位输入为1
    assign op_b = is_add ? {1'b0, smaller} : {1'b1, ~smaller};
    assign cin_bit = !is_add;  // 加法时为0，减法时为1（补码加法）

    // 使用加法器实现加减法
    wire [39:0] sum_add;   
   
    wire is_int = (mode_i_reg[2] | mode_i_reg[4]);
    wire [19:0] A_1i = is_int ? input_a_reg[19:0] : op_a[19:0];
    wire [19:0] B_1i = is_int ? input_b_reg[19:0] : op_b[19:0];
    wire [19:0] A_2i = is_int ? input_a2_reg[19:0] : {8'b0, op_a[31:20]};
    wire [19:0] B_2i = is_int ? input_b2_reg[19:0] : {8'b0, op_b[31:20]};
    wire cin = is_int ? 1'b0 : cin_bit;
    wire cout_low;
    wire cout_high;
    
    // 使用级联的CLA加法器
    CLA_adder20 adder_low (
        .ADD20_A   (A_1i),
        .ADD20_B   (B_1i),
        .ADD20_CIN (cin),
        .ADD20_OUT (sum_add[19:0]),
        .ADD20_COUT(cout_low)
    );
    CLA_adder20 adder_2 (
        .ADD20_A   (A_2i),
        .ADD20_B   (B_2i),
        .ADD20_CIN (cout_low & (~is_int)),
        .ADD20_OUT (sum_add[39:20]),
        .ADD20_COUT(cout_high)
    );

    wire sign_extend1;
    assign sign_extend1 = (A_1i[19] ^ B_1i[19]) ? sum_add[19] : cout_low;
    wire sign_extend2;
    assign sign_extend2 = (A_2i[19] ^ B_2i[19]) ? sum_add[39] : cout_high;
 
    wire [63:0] output_z_int_wire = {{11{sum_add[39]}}, sign_extend2, sum_add[39:20], {11{sum_add[19]}}, sign_extend1, sum_add[19:0]};

    // ================== 第二级流水线寄存器 ==================
    // 在加法完成后插入流水线寄存器
    reg [39:0] sum_add_reg2;
    reg [63:0] output_z_int_reg2;
    reg [31:0] input_a_reg2, input_b_reg2;
    reg [31:0] input_a2_reg2, input_b2_reg2;
    reg [4:0] mode_i_reg2;
    reg mixed_precision_reg2;
    reg a_s_reg2, b_s_reg2;
    reg [9:0] diff_reg2, a_e_reg2, b_e_reg2;
    reg [1:0] special_case_type_reg2, special_case_type_fp16_reg2;
    reg [31:0] nan_out_reg2, inf_out_a_reg2, inf_out_b_reg2;
    reg a_is_inf_reg2, b_is_inf_reg2;
    reg is_add_reg2, a_larger_reg2;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sum_add_reg2 <= 40'd0;
            output_z_int_reg2 <= 64'd0;
            input_a_reg2 <= 32'd0;
            input_b_reg2 <= 32'd0;
            input_a2_reg2 <= 32'd0;
            input_b2_reg2 <= 32'd0;
            mode_i_reg2 <= 5'd0;
            mixed_precision_reg2 <= 1'b0;
            a_s_reg2 <= 1'b0;
            b_s_reg2 <= 1'b0;
            diff_reg2 <= 10'd0;
            a_e_reg2 <= 10'd0;
            b_e_reg2 <= 10'd0;
            special_case_type_reg2 <= 2'd0;
            special_case_type_fp16_reg2 <= 2'd0;
            nan_out_reg2 <= 32'd0;
            inf_out_a_reg2 <= 32'd0;
            inf_out_b_reg2 <= 32'd0;
            a_is_inf_reg2 <= 1'b0;
            b_is_inf_reg2 <= 1'b0;
            is_add_reg2 <= 1'b0;
            a_larger_reg2 <= 1'b0;
        end else begin
            sum_add_reg2 <= sum_add;
            output_z_int_reg2 <= output_z_int_wire;
            input_a_reg2 <= input_a_reg;
            input_b_reg2 <= input_b_reg;
            input_a2_reg2 <= input_a2_reg;
            input_b2_reg2 <= input_b2_reg;
            mode_i_reg2 <= mode_i_reg;
            mixed_precision_reg2 <= mixed_precision_reg;
            a_s_reg2 <= a_s_reg;
            b_s_reg2 <= b_s_reg;
            diff_reg2 <= diff_reg;
            a_e_reg2 <= a_e_reg;
            b_e_reg2 <= b_e_reg;
            special_case_type_reg2 <= special_case_type_reg;
            special_case_type_fp16_reg2 <= special_case_type_fp16_reg;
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
    // 规格化处理 - 使用第二级流水线寄存器的值
    wire [31:0] sum = sum_add_reg2[31:0];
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
    // 在规格化完成后插入流水线寄存器
    reg [63:0] output_z_int_reg3;
    reg z_s_reg3;
    reg [31:0] z_m_normalized_reg3;
    reg [9:0] z_e_normalized_reg3;
    reg add_result_is_zero_reg3;
    reg [22:0] main_mant_reg3;
    reg [1:0] special_case_type_reg3, special_case_type_fp16_reg3;
    reg [31:0] nan_out_reg3, inf_out_a_reg3, inf_out_b_reg3;
    reg a_is_inf_reg3, b_is_inf_reg3;
    reg mixed_precision_reg3;
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            output_z_int_reg3 <= 64'd0;
            z_s_reg3 <= 1'b0;
            z_m_normalized_reg3 <= 32'd0;
            z_e_normalized_reg3 <= 10'd0;
            add_result_is_zero_reg3 <= 1'b0;
            main_mant_reg3 <= 23'd0;
            special_case_type_reg3 <= 2'd0;
            special_case_type_fp16_reg3 <= 2'd0;
            nan_out_reg3 <= 32'd0;
            inf_out_a_reg3 <= 32'd0;
            inf_out_b_reg3 <= 32'd0;
            a_is_inf_reg3 <= 1'b0;
            b_is_inf_reg3 <= 1'b0;
            mixed_precision_reg3 <= 1'b0;
        end else begin
            output_z_int_reg3 <= output_z_int_reg2;
            z_s_reg3 <= z_s;
            z_m_normalized_reg3 <= z_m_normalized;
            z_e_normalized_reg3 <= z_e_normalized;
            add_result_is_zero_reg3 <= add_result_is_zero;
            main_mant_reg3 <= main_mant;
            special_case_type_reg3 <= special_case_type_reg2;
            special_case_type_fp16_reg3 <= special_case_type_fp16_reg2;
            nan_out_reg3 <= nan_out_reg2;
            inf_out_a_reg3 <= inf_out_a_reg2;
            inf_out_b_reg3 <= inf_out_b_reg2;
            a_is_inf_reg3 <= a_is_inf_reg2;
            b_is_inf_reg3 <= b_is_inf_reg2;
            mixed_precision_reg3 <= mixed_precision_reg2;
        end
    end

    // 将整数输出连接到第三级寄存器
    assign output_z_int = output_z_int_reg3;

    // ================== 第三级流水线后的逻辑 ==================
    // 舍入 - 使用第三级寄存器中的值
    wire guard = z_m_normalized_reg3[6];
    wire round_bit = z_m_normalized_reg3[5];
    wire sticky = |z_m_normalized_reg3[4:0];
    wire round_up = guard && (round_bit || sticky || z_m_normalized_reg3[7]);
    wire [23:0] z_m_rounded = main_mant_reg3 + round_up;
    wire [9:0] z_e_final = z_e_normalized_reg3 + (z_m_rounded[23] ? 1 : 0);

    //fp16 mode normalize and rounding - 使用第三级寄存器中的值
    wire fp16_round_bit = main_mant_reg3[12];  // 舍入位
    wire fp16_sticky_bit = |main_mant_reg3[11:0];  // 粘性位
    wire fp16_carry = fp16_round_bit & (fp16_sticky_bit | main_mant_reg3[13]);  // 最近偶数舍入

    wire [10:0] mant_fp16_temp = main_mant_reg3[22:13] + fp16_carry;  // 11位以检测溢出
    wire mant_fp16_overflow = mant_fp16_temp[10];  // 检查是否溢出
    wire [9:0] mant_fp16 = mant_fp16_temp[9:0];
    wire [9:0] exp_fp16 = z_e_normalized_reg3 + mant_fp16_overflow;
    wire [15:0] fp16_denorm_out = {z_s_reg3, 5'h0, mant_fp16_temp[9:0] >> (-exp_fp16)};  // 非规格化数处理
    wire [15:0] fp16_normal_out = {z_s_reg3, exp_fp16[4:0], mant_fp16};

    //bf16 mode normalize and rounding - 使用第三级寄存器中的值
    wire bf16_round_bit = main_mant_reg3[15];  // 舍入位
    wire bf16_sticky_bit = |main_mant_reg3[14:0];  // 粘性位
    wire bf16_carry = bf16_round_bit & (bf16_sticky_bit | main_mant_reg3[16]);  // 最近偶数舍入

    wire [7:0] mant_bf16_temp = main_mant_reg3[22:16] + bf16_carry;  // 8位以检测溢出
    wire mant_overflow = mant_bf16_temp[7];  // 检查是否溢出
    wire [6:0] mant_bf16 = mant_bf16_temp[6:0];
    wire [9:0] exp_bf16 = mant_overflow ? (z_e_normalized_reg3 + 1'b1) : z_e_normalized_reg3;

    wire [15:0] bf16_denorm_out = {z_s_reg3, 8'h0, mant_bf16_temp[6:0] >> (-exp_bf16)};  // 非规格化数处理
    wire [15:0] bf16_normal_out = {z_s_reg3, exp_bf16[7:0], mant_bf16};
    
    // 检测上溢和下溢
    assign underflow = z_e_final[9]; 
    assign overflow = (z_e_final[9] == 0) && (z_e_final[8:0] > 254);

    assign overflow_fp16 = (z_e_final[6] == 0) && (z_e_final[5:0] > 30);
    assign underflow_fp16 = z_e_final[6];

    wire [15:0] fp16_out = underflow_fp16 ? fp16_denorm_out : 
                            overflow_fp16 ? {z_s_reg3, 5'h1F, 10'b0} : 
                            fp16_normal_out;
    // 处理最终结果
    wire [22:0] z_m_final = z_m_rounded[22:0];
    
    // 特殊处理非规格化数
    wire [31:0] denorm_out = {z_s_reg3, 8'h0, z_m_normalized_reg3[30:8] >> (-z_e_final)};
    
    // 打包正常结果
    wire [31:0] normal_out = underflow ? denorm_out : 
                            overflow ? {z_s_reg3, 8'hFF, 23'b0} : 
                            {z_s_reg3, z_e_final[7:0], z_m_final};

    //bf16 mode
    wire [15:0] bf16_out = underflow ? bf16_denorm_out : 
                            overflow ? {z_s_reg3, 8'hFF, 7'b0} : 
                            bf16_normal_out;
                        
    // 选择输出 - 使用第三级寄存器中的值
    always @(*) begin
        if(!mixed_precision_reg3)
        begin
            case(special_case_type_fp16_reg3)
                2'd0: output_z_fp16_bf16 = fp16_out;
                2'd1: output_z_fp16_bf16 = {1'b1, 5'h1F, 10'h3ff}; // NaN
                2'd2: output_z_fp16_bf16 = {z_s_reg3, 5'h1F, 10'b0}; // Inf
                default: output_z_fp16_bf16 = fp16_out;
            endcase
        end
        else 
        begin
            case(special_case_type_reg3)
                2'd0: output_z_fp16_bf16 = bf16_out;
                2'd1: output_z_fp16_bf16 = {1'b1, 8'hFF, 7'h7f}; // NaN
                2'd2: output_z_fp16_bf16 = {z_s_reg3, 8'hFF, 7'b0}; // Inf
                default: output_z_fp16_bf16 = bf16_out;
            endcase    
        end
    end

    // 输出最终结果 - 使用第三级寄存器中的值
    assign output_z = (special_case_type_reg3 == 2'd1) ? nan_out_reg3 :
                      (special_case_type_reg3 == 2'd2) ? (a_is_inf_reg3 ? inf_out_a_reg3 : inf_out_b_reg3) :
                      normal_out;

    // 处理异常情况 - 使用第三级寄存器中的值
    wire [1:0] exception_mode;
    assign exception_mode = ((mode_i_reg2 == 5'b00001) || (mode_i_reg2 == 5'b01000) ||  (!mixed_precision_reg3 && (mode_i_reg2 == 5'b00010)))? 2'd1 : 
                            (mode_i_reg2 == 5'b00010) ? 2'd2 : 
                            2'd0;
    always @(*) begin
       case(exception_mode)
            2'b01:
                begin
                    exception_flag = (special_case_type_reg3 != 2'd0) || overflow;
                    exception_type = (special_case_type_reg3 == 2'd1) ? 2'd2 : 
                                     ((special_case_type_reg3 == 2'd2)|| overflow) ? 2'd1 : 
                                     2'd0;
                end
            2'b10:
                begin
                    exception_flag = (special_case_type_fp16_reg3 != 2'd0) || overflow_fp16;
                    exception_type = (special_case_type_fp16_reg3 == 2'd1) ? 2'd2 : 
                                     ((special_case_type_fp16_reg3 == 2'd2)|| overflow_fp16) ? 2'd1 : 
                                     2'd0;
                end
            default:
                begin
                    exception_flag = 1'b0;
                    exception_type = 2'd0;
                end
        endcase
    end
endmodule