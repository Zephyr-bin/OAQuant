module MUL_top (
    clk,
    rst_n,
    A_i,
    B_i,
    valid_i,
    mac_start_i,
    mode_i,
    result_o,
    mode_reg_r2,
    mac_start_o,
    valid_o
);


// 输入输出定义
input clk;
input rst_n;
input [31:0] A_i;
input [31:0] B_i;
input valid_i;
input mac_start_i; // 用于控制流水线的开始
input [4:0] mode_i; // 00001: fp32, 00010: fp16, 00100: int8, 01000: bf16, 10000: int4
output reg [63:0] result_o;
output reg [4:0] mode_reg_r2; // 00001: fp32, 00010: fp16, 00100: int8, 01000: bf16, 10000: int4
output reg valid_o;
output reg mac_start_o; // 用于控制流水线的开始
// 第一级流水线：输入寄存
reg [31:0] A_reg, B_reg;
reg [4:0] mode_reg;
reg valid_reg;

// FP32分解
wire A_sign = A_reg[31];
wire B_sign = B_reg[31];
wire [7:0] A_exp = A_reg[30:23];
wire [7:0] B_exp = B_reg[30:23];
wire [22:0] A_frac = A_reg[22:0];
wire [22:0] B_frac = B_reg[22:0];

// FP16分解
wire [4:0] A_exp_fp16_1 = A_reg[30:26];
wire [4:0] B_exp_fp16_1 = B_reg[30:26];
wire [9:0] A_frac_fp16_1 = A_reg[25:16];
wire [9:0] B_frac_fp16_1 = B_reg[25:16];
wire A_sign_fp16 = A_reg[15];
wire B_sign_fp16 = B_reg[15];
wire [4:0] A_exp_fp16 = A_reg[14:10];
wire [4:0] B_exp_fp16 = B_reg[14:10];
wire [9:0] A_frac_fp16 = A_reg[9:0];
wire [9:0] B_frac_fp16 = B_reg[9:0];

// bf16分解
wire [7:0] A_exp_bf16_1 = A_reg[30:23];
wire [7:0] B_exp_bf16_1 = B_reg[30:23];
wire [6:0] A_frac_bf16_1 = A_reg[22:16];
wire [6:0] B_frac_bf16_1 = B_reg[22:16];
wire [7:0] A_exp_bf16 = A_reg[14:7];
wire [7:0] B_exp_bf16 = B_reg[14:7];
wire [6:0] A_frac_bf16 = A_reg[6:0];
wire [6:0] B_frac_bf16 = B_reg[6:0];

// int8/int4 分解
wire [23:0] A_i_low = A_reg[23:0];
wire [23:0] B_i_low = B_reg[23:0];
wire [7:0] A_i_high = A_reg[31:24];
wire [7:0] B_i_high = B_reg[31:24];


// 特殊情况检测   fp32 mode
wire A_is_zero = (A_exp == 8'd0) && (A_frac == 23'd0);
wire B_is_zero = (B_exp == 8'd0) && (B_frac == 23'd0);
wire A_is_inf = (A_exp == 8'hFF) && (A_frac == 23'd0);
wire B_is_inf = (B_exp == 8'hFF) && (B_frac == 23'd0);
wire A_is_nan = (A_exp == 8'hFF) && (A_frac != 23'd0);
wire B_is_nan = (B_exp == 8'hFF) && (B_frac != 23'd0);
wire A_is_denorm = (A_exp == 8'd0) && (A_frac != 23'd0);
wire B_is_denorm = (B_exp == 8'd0) && (B_frac != 23'd0);

//特殊情况检测  fp16 mode
wire A_is_zero_fp16_1 = (A_exp_fp16_1 == 5'd0) && (A_frac_fp16_1 == 10'd0);
wire B_is_zero_fp16_1 = (B_exp_fp16_1 == 5'd0) && (B_frac_fp16_1 == 10'd0);
wire A_is_inf_fp16_1 = (A_exp_fp16_1 == 5'h1F) && (A_frac_fp16_1 == 10'd0);
wire B_is_inf_fp16_1 = (B_exp_fp16_1 == 5'h1F) && (B_frac_fp16_1 == 10'd0);
wire A_is_nan_fp16_1 = (A_exp_fp16_1 == 5'h1F) && (A_frac_fp16_1 != 10'd0);
wire B_is_nan_fp16_1 = (B_exp_fp16_1 == 5'h1F) && (B_frac_fp16_1 != 10'd0);
wire A_is_denorm_fp16_1 = (A_exp_fp16_1 == 5'd0) && (A_frac_fp16_1 != 10'd0);
wire B_is_denorm_fp16_1 = (B_exp_fp16_1 == 5'd0) && (B_frac_fp16_1 != 10'd0);
wire A_is_zero_fp16 = (A_exp_fp16 == 5'd0) && (A_frac_fp16 == 10'd0);
wire B_is_zero_fp16 = (B_exp_fp16 == 5'd0) && (B_frac_fp16 == 10'd0);
wire A_is_inf_fp16 = (A_exp_fp16 == 5'h1F) && (A_frac_fp16 == 10'd0);
wire B_is_inf_fp16 = (B_exp_fp16 == 5'h1F) && (B_frac_fp16 == 10'd0);
wire A_is_nan_fp16 = (A_exp_fp16 == 5'h1F) && (A_frac_fp16 != 10'd0);
wire B_is_nan_fp16 = (B_exp_fp16 == 5'h1F) && (B_frac_fp16 != 10'd0);
wire A_is_denorm_fp16 = (A_exp_fp16 == 5'd0) && (A_frac_fp16 != 10'd0);
wire B_is_denorm_fp16 = (B_exp_fp16 == 5'd0) && (B_frac_fp16 != 10'd0);

//特殊情况检测  bf16 mode
wire A_is_zero_bf16_1 = (A_exp_bf16_1 == 8'd0) && (A_frac_bf16_1 == 7'd0);
wire B_is_zero_bf16_1 = (B_exp_bf16_1 == 8'd0) && (B_frac_bf16_1 == 7'd0);
wire A_is_inf_bf16_1 = (A_exp_bf16_1 == 8'hFF) && (A_frac_bf16_1 == 7'd0);
wire B_is_inf_bf16_1 = (B_exp_bf16_1 == 8'hFF) && (B_frac_bf16_1 == 7'd0);
wire A_is_nan_bf16_1 = (A_exp_bf16_1 == 8'hFF) && (A_frac_bf16_1 != 7'd0);
wire B_is_nan_bf16_1 = (B_exp_bf16_1 == 8'hFF) && (B_frac_bf16_1 != 7'd0);
wire A_is_denorm_bf16_1 = (A_exp_bf16_1 == 8'd0) && (A_frac_bf16_1 != 7'd0);
wire B_is_denorm_bf16_1 = (B_exp_bf16_1 == 8'd0) && (B_frac_bf16_1 != 7'd0);
wire A_is_zero_bf16 = (A_exp_bf16 == 8'd0) && (A_frac_bf16 == 7'd0);
wire B_is_zero_bf16 = (B_exp_bf16 == 8'd0) && (B_frac_bf16 == 7'd0);
wire A_is_inf_bf16 = (A_exp_bf16 == 8'hFF) && (A_frac_bf16 == 7'd0);
wire B_is_inf_bf16 = (B_exp_bf16 == 8'hFF) && (B_frac_bf16 == 7'd0);
wire A_is_nan_bf16 = (A_exp_bf16 == 8'hFF) && (A_frac_bf16 != 7'd0);
wire B_is_nan_bf16 = (B_exp_bf16 == 8'hFF) && (B_frac_bf16 != 7'd0);
wire A_is_denorm_bf16 = (A_exp_bf16 == 8'd0) && (A_frac_bf16 != 7'd0);
wire B_is_denorm_bf16 = (B_exp_bf16 == 8'd0) && (B_frac_bf16 != 7'd0);

// 符号位计算
wire result_sign = A_sign ^ B_sign;  //fp32,fp16,bf16 mode
wire result_sign_fp16 = A_sign_fp16 ^ B_sign_fp16;  //fp16, bf16 mode

// 尾数准备（添加隐含的1）
wire [23:0] A_mant_fp32 = A_is_denorm ? {1'b0, A_frac} : {1'b1, A_frac};
wire [23:0] B_mant_fp32 = B_is_denorm ? {1'b0, B_frac} : {1'b1, B_frac};

wire [10:0] A_mant_fp16_1 = A_is_denorm_fp16_1 ? {1'b0, A_frac_fp16_1} : {1'b1, A_frac_fp16_1};
wire [10:0] B_mant_fp16_1 = B_is_denorm_fp16_1 ? {1'b0, B_frac_fp16_1} : {1'b1, B_frac_fp16_1};
wire [10:0] A_mant_fp16 = A_is_denorm_fp16 ? {1'b0, A_frac_fp16} : {1'b1, A_frac_fp16};
wire [10:0] B_mant_fp16 = B_is_denorm_fp16 ? {1'b0, B_frac_fp16} : {1'b1, B_frac_fp16};
wire [23:0] A_mant_fp16_all = {A_mant_fp16_1,2'b0, A_mant_fp16};
wire [23:0] B_mant_fp16_all = {B_mant_fp16_1,2'b0, B_mant_fp16};

wire [7:0] A_mant_bf16_1 = A_is_denorm_bf16_1 ? {1'b0, A_frac_bf16_1} : {1'b1, A_frac_bf16_1};
wire [7:0] B_mant_bf16_1 = B_is_denorm_bf16_1 ? {1'b0, B_frac_bf16_1} : {1'b1, B_frac_bf16_1};
wire [7:0] A_mant_bf16 = A_is_denorm_bf16 ? {1'b0, A_frac_bf16} : {1'b1, A_frac_bf16};
wire [7:0] B_mant_bf16 = B_is_denorm_bf16 ? {1'b0, B_frac_bf16} : {1'b1, B_frac_bf16};
wire [23:0] A_mant_bf16_all = {8'b0 ,A_mant_bf16_1, A_mant_bf16};
wire [23:0] B_mant_bf16_all = {8'b0 ,B_mant_bf16_1, B_mant_bf16};

reg [23:0] A_mant;
reg [23:0] B_mant;
always @(*)
begin
    case(mode_reg)
        5'b00001: begin
            A_mant = A_mant_fp32;
            B_mant = B_mant_fp32;
        end
        5'b00010: begin
            A_mant = A_mant_fp16_all;
            B_mant = B_mant_fp16_all;
        end
        5'b01000: begin
            A_mant = A_mant_bf16_all;
            B_mant = B_mant_bf16_all;
        end
        5'b00100, 5'b10000: begin
            A_mant = A_i_low;
            B_mant = B_i_low;
        end
        default: begin
            A_mant = 'd0;
            B_mant = 'd0;
        end
    endcase
end

// 尾数乘法器例化
wire [2:0] is_B_normal = {~B_is_denorm_bf16_1, ~B_is_denorm_bf16, ~B_is_denorm};
wire [47:0] mantissa_product;
reg  [47:0] mantissa_product_reg;
mul_24bits mantissa_multiplier(
    .clk(clk),
    .rst_n(rst_n),
    .A_i(A_mant),
    .B_i(B_mant),
    .mode(mode_reg),
    .is_B_normal(is_B_normal),
    .result_o(mantissa_product)
);

// 指数计算
wire [8:0] A_exp_adjusted = A_is_denorm ? 9'd1 : {1'b0, A_exp};
wire [8:0] B_exp_adjusted = B_is_denorm ? 9'd1 : {1'b0, B_exp};
wire [9:0] exp_sum = A_exp_adjusted + B_exp_adjusted - 10'd127;   //fp32 mode
wire [8:0] A_bf16_adjusted1 = A_is_denorm_bf16_1 ? 9'd1 : {1'b0,A_exp_bf16_1};  //bf16 mode high 16bits
wire [8:0] B_bf16_adjusted2 = B_is_denorm_bf16_1 ? 9'd1 : {1'b0,B_exp_bf16_1};  //bf16 mode high 16bits
wire [9:0] exp_sum_bf16_1 = A_bf16_adjusted1 + B_bf16_adjusted2 - 10'd127;  //bf16 mode
wire [8:0] A_bf16_adjusted = A_is_denorm_bf16 ? 9'd1 : {1'b0,A_exp_bf16};  //bf16 mode low 16bits
wire [8:0] B_bf16_adjusted = B_is_denorm_bf16 ? 9'd1 : {1'b0,B_exp_bf16};  //bf16 mode low 16bits
wire [9:0] exp_sum_bf16 = A_bf16_adjusted + B_bf16_adjusted - 10'd127;  //bf16 mode
wire [5:0] A_fp16_adjusted1 = A_is_denorm_fp16_1 ? 6'd1 : {1'b0,A_exp_fp16_1};  //fp16 mode high 16bits
wire [5:0] B_fp16_adjusted1 = B_is_denorm_fp16_1 ? 6'd1 : {1'b0,B_exp_fp16_1};  //fp16 mode high 16bits
wire [9:0] exp_sum_fp16_1 = A_fp16_adjusted1 + B_fp16_adjusted1 + 10'd97;  //fp16 mode
wire [5:0] A_fp16_adjusted = A_is_denorm_fp16 ? 6'd1 : {1'b0,A_exp_fp16};  //fp16 mode low 16bits
wire [5:0] B_fp16_adjusted = B_is_denorm_fp16 ? 6'd1 : {1'b0,B_exp_fp16};  //fp16 mode low 16bits
wire [9:0] exp_sum_fp16 = A_fp16_adjusted + B_fp16_adjusted + 10'd97;  //fp16 mode

// 特殊情况标志
// FP32 特殊情况标志
wire first_stage_special_case = A_is_nan || B_is_nan || 
                               (A_is_zero && B_is_inf) || (A_is_inf && B_is_zero) ||
                               A_is_zero || B_is_zero || (A_is_denorm && B_is_denorm) ||
                               A_is_inf || B_is_inf;

// FP16 上半部分特殊情况标志
wire first_stage_special_case_fp16_1 = A_is_nan_fp16_1 || B_is_nan_fp16_1 ||
                                     A_is_zero_fp16_1 || B_is_zero_fp16_1 ||
                                     A_is_inf_fp16_1 || B_is_inf_fp16_1;

// FP16 下半部分特殊情况标志
wire first_stage_special_case_fp16 = A_is_nan_fp16 || B_is_nan_fp16 || 
                                   A_is_zero_fp16 || B_is_zero_fp16 || 
                                   A_is_inf_fp16 || B_is_inf_fp16;

// BF16 上半部分特殊情况标志
wire first_stage_special_case_bf16_1 = A_is_nan_bf16_1 || B_is_nan_bf16_1 || 
                                     A_is_zero_bf16_1 || B_is_zero_bf16_1 || (A_is_denorm_bf16_1 && B_is_denorm_bf16_1) ||
                                     A_is_inf_bf16_1 || B_is_inf_bf16_1;

// BF16 下半部分特殊情况标志
wire first_stage_special_case_bf16 = A_is_nan_bf16 || B_is_nan_bf16 || 
                                   A_is_zero_bf16 || B_is_zero_bf16 || (A_is_denorm_bf16 && B_is_denorm_bf16) ||
                                   A_is_inf_bf16 || B_is_inf_bf16;

// 第一级特殊情况类型 - FP32
wire [2:0] special_case_type = 
           (A_is_nan || B_is_nan || (A_is_zero && B_is_inf) || (A_is_inf && B_is_zero)) ? 3'd1 : // NaN
           (A_is_zero || B_is_zero || (A_is_denorm && B_is_denorm)) ? 3'd2 : // Zero
           (A_is_inf || B_is_inf) ? 3'd3 : // Inf
           3'd0; // Normal

// 第一级特殊情况类型 - FP16上半部分
wire [2:0] special_case_type_fp16_1 = 
           (A_is_nan_fp16_1 || B_is_nan_fp16_1) ? 3'd1 : // NaN
           (A_is_zero_fp16_1 || B_is_zero_fp16_1) ? 3'd2 : // Zero
           (A_is_inf_fp16_1 || B_is_inf_fp16_1) ? 3'd3 : // Inf
           3'd0; // Normal

// 第一级特殊情况类型 - FP16下半部分
wire [2:0] special_case_type_fp16 = 
           (A_is_nan_fp16 || B_is_nan_fp16) ? 3'd1 : // NaN
           (A_is_zero_fp16 || B_is_zero_fp16) ? 3'd2 : // Zero
           (A_is_inf_fp16 || B_is_inf_fp16) ? 3'd3 : // Inf
           3'd0; // Normal

// 第一级特殊情况类型 - BF16上半部分
wire [2:0] special_case_type_bf16_1 = 
           (A_is_nan_bf16_1 || B_is_nan_bf16_1) ? 3'd1 : // NaN
           (A_is_zero_bf16_1 || B_is_zero_bf16_1 || (A_is_denorm_bf16_1 && B_is_denorm_bf16_1)) ? 3'd2 : // Zero
           (A_is_inf_bf16_1 || B_is_inf_bf16_1) ? 3'd3 : // Inf
           3'd0; // Normal

// 第一级特殊情况类型 - BF16下半部分
wire [2:0] special_case_type_bf16 = 
           (A_is_nan_bf16 || B_is_nan_bf16) ? 3'd1 : // NaN
           (A_is_zero_bf16 || B_is_zero_bf16 || (A_is_denorm_bf16 && B_is_denorm_bf16)) ? 3'd2 : // Zero
           (A_is_inf_bf16 || B_is_inf_bf16) ? 3'd3 : // Inf
           3'd0; // Normal

// 第二级流水线：乘法和指数加法结果寄存
reg [9:0] exp_sum_pipe, exp_sum_bf16_1_pipe, exp_sum_bf16_pipe;
reg [9:0] exp_sum_fp16_1_pipe, exp_sum_fp16_pipe;
reg result_sign_pipe, result_sign_16bit_low_pipe;
reg first_stage_special_case_pipe;
reg [2:0] special_case_type_pipe;
reg [4:0] mode_reg_pipe;
reg valid_mul_pipe;
reg first_stage_special_case_fp16_1_pipe;
reg [2:0] special_case_type_fp16_1_pipe;
reg first_stage_special_case_fp16_pipe;
reg [2:0] special_case_type_fp16_pipe;
reg first_stage_special_case_bf16_1_pipe;
reg [2:0] special_case_type_bf16_1_pipe;
reg first_stage_special_case_bf16_pipe;
reg [2:0] special_case_type_bf16_pipe;
reg [15:0] int_high8bits_pipe;
reg mac_start;
// int8/int4 multiplication
wire [15:0] int8_4_result;
reg mac_start_r1;
// 添加流水线寄存器逻辑
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        exp_sum_pipe <= 10'd0;
        exp_sum_bf16_1_pipe <= 10'd0;
        exp_sum_bf16_pipe <= 10'd0;
        exp_sum_fp16_1_pipe <= 10'd0;
        exp_sum_fp16_pipe <= 10'd0;
        result_sign_pipe <= 1'b0;
        result_sign_16bit_low_pipe <= 1'b0;
        valid_mul_pipe <= 1'b0;
        first_stage_special_case_pipe <= 1'b0;
        special_case_type_pipe <= 3'd0;
        first_stage_special_case_fp16_1_pipe <= 1'b0;
        special_case_type_fp16_1_pipe <= 3'd0;
        first_stage_special_case_fp16_pipe <= 1'b0;
        special_case_type_fp16_pipe <= 3'd0;
        first_stage_special_case_bf16_1_pipe <= 1'b0;
        special_case_type_bf16_1_pipe <= 3'd0;
        first_stage_special_case_bf16_pipe <= 1'b0;
        special_case_type_bf16_pipe <= 3'd0;
        mode_reg_pipe <= 5'd0;
        int_high8bits_pipe <= 16'd0;
        mac_start_r1 <= 1'b0;
    end else begin
        exp_sum_pipe <= exp_sum;
        exp_sum_bf16_1_pipe <= exp_sum_bf16_1;
        exp_sum_bf16_pipe <= exp_sum_bf16;
        exp_sum_fp16_1_pipe <= exp_sum_fp16_1;
        exp_sum_fp16_pipe <= exp_sum_fp16;
        result_sign_pipe <= result_sign;
        result_sign_16bit_low_pipe <= result_sign_fp16;
        valid_mul_pipe <= valid_reg;
        first_stage_special_case_pipe <= first_stage_special_case;
        special_case_type_pipe <= special_case_type;
        first_stage_special_case_fp16_1_pipe <= first_stage_special_case_fp16_1;
        special_case_type_fp16_1_pipe <= special_case_type_fp16_1;
        first_stage_special_case_fp16_pipe <= first_stage_special_case_fp16;
        special_case_type_fp16_pipe <= special_case_type_fp16;
        first_stage_special_case_bf16_1_pipe <= first_stage_special_case_bf16_1;
        special_case_type_bf16_1_pipe <= special_case_type_bf16_1;
        first_stage_special_case_bf16_pipe <= first_stage_special_case_bf16;
        special_case_type_bf16_pipe <= special_case_type_bf16;
        mode_reg_pipe <= mode_reg;
        int_high8bits_pipe <= int8_4_result;
        mac_start_r1 <= mac_start; // 用于控制流水线的开始
    end
end

reg [47:0] product_reg;
reg [9:0] exp_sum_reg;
reg [9:0] exp_sum_bf16_1_reg, exp_sum_bf16_reg;
reg [9:0] exp_sum_fp16_1_reg, exp_sum_fp16_reg;

reg result_sign_reg;
reg result_sign_16bit_low_reg;
reg valid_pipe_reg;
reg first_stage_special_case_reg;
reg [2:0] special_case_type_reg;                                       
reg [4:0] mode_reg_r1;

reg [47:0] product_reg_r;
reg [9:0] exp_sum_reg_r;
reg [9:0] exp_sum_bf16_1_reg_r, exp_sum_bf16_reg_r;
reg [9:0] exp_sum_fp16_1_reg_r, exp_sum_fp16_reg_r;

reg first_stage_special_case_fp16_1_reg;
reg [2:0] special_case_type_fp16_1_reg;
reg first_stage_special_case_fp16_reg;
reg [2:0] special_case_type_fp16_reg;
reg first_stage_special_case_bf16_1_reg;
reg [2:0] special_case_type_bf16_1_reg;
reg first_stage_special_case_bf16_reg;
reg [2:0] special_case_type_bf16_reg;   

reg first_stage_special_case_fp16_1_reg_r;
reg [2:0] special_case_type_fp16_1_reg_r;
reg first_stage_special_case_fp16_reg_r;
reg [2:0] special_case_type_fp16_reg_r;
reg first_stage_special_case_bf16_1_reg_r;
reg [2:0] special_case_type_bf16_1_reg_r;
reg first_stage_special_case_bf16_reg_r;
reg [2:0] special_case_type_bf16_reg_r;   

reg result_sign_reg_r;
reg result_sign_16bit_low_reg_r;
reg valid_pipe_reg_r;
reg first_stage_special_case_reg_r;
reg [2:0] special_case_type_reg_r;                                       
reg [4:0] mode_reg_r1_r;
reg [4:0] mode_reg_r2_r;
reg mac_start_r2;
// 例化normal_round.v模块
wire [22:0] nr_final_mantissa;
wire [7:0]  nr_final_exp;
wire        nr_overflow;
wire        nr_underflow;
reg [19:0] exp_sum_mode_divided;
always @(*)
begin
    case(mode_reg_r1)
        5'b00001: exp_sum_mode_divided = {10'b0, exp_sum_reg};
        5'b00010: exp_sum_mode_divided = {exp_sum_fp16_1_reg, exp_sum_fp16_reg};
        5'b01000: exp_sum_mode_divided = {exp_sum_bf16_1_reg, exp_sum_bf16_reg};
        default: exp_sum_mode_divided = 'd0;
    endcase
end

// Wire declarations for the additional outputs from normal_round
wire [22:0] matassia_result_fp16_1;
wire [22:0] matassia_result_fp16;
wire [22:0] matassia_result_bf16_1;
wire [22:0] matassia_result_bf16;
wire [9:0] norm_exp_fp16_1;
wire [9:0] norm_exp_fp16;
wire [9:0] norm_exp_bf16_1;
wire [9:0] norm_exp_bf16;
wire underflow_fp16_1;
wire underflow_fp16;
wire underflow_bf16_1;
wire underflow_bf16;
wire overflow_fp16_1;
wire overflow_fp16;
wire overflow_bf16_1;
wire overflow_bf16;

normal_round normalizer_rounder(
    .clk(clk),
    .rst_n(rst_n),
    .matassia_result(product_reg),        // 使用寄存的乘积结果
    .exp_sum_mode_divided(exp_sum_mode_divided),                // 使用寄存的指数和
    .mode_i(mode_reg_r1),                 // 使用寄存的模式
    .final_mantissa(nr_final_mantissa),
    .final_exp(nr_final_exp),
    .overflow(nr_overflow),
    .underflow(nr_underflow),
    .matassia_result_fp16_1(matassia_result_fp16_1),
    .matassia_result_fp16(matassia_result_fp16),
    .matassia_result_bf16_1(matassia_result_bf16_1),
    .matassia_result_bf16(matassia_result_bf16),
    .norm_exp_fp16_1(norm_exp_fp16_1),
    .norm_exp_fp16(norm_exp_fp16),
    .norm_exp_bf16_1(norm_exp_bf16_1),
    .norm_exp_bf16(norm_exp_bf16),
    .underflow_fp16_1(underflow_fp16_1),
    .underflow_fp16(underflow_fp16),
    .underflow_bf16_1(underflow_bf16_1),
    .underflow_bf16(underflow_bf16),
    .overflow_fp16_1(overflow_fp16_1),
    .overflow_fp16(overflow_fp16),
    .overflow_bf16_1(overflow_bf16_1),
    .overflow_bf16(overflow_bf16)
);


// Instantiate one mul_int8_4 module
mul_int8_4 #(8) u_mul_int8_4(
    .A_i(A_i_high),
    .B_i(B_i_high),
    .mode_i(mode_reg[2]), // 1 for int8, 0 for int4
    .result_o(int8_4_result)
);
// 第一级流水线：输入寄存
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        A_reg <= 32'd0;
        B_reg <= 32'd0;
        mode_reg <= 5'd0;
        valid_reg <= 1'b0;
        mac_start <= 1'b0; // 初始化mac_start
    end else begin
	    mode_reg <= mode_i;
        mac_start <= mac_start_i; // 更新mac_start信号
        if (valid_i) begin
            A_reg <= A_i;
            B_reg <= B_i;
           // mode_reg <= mode_i;
            valid_reg <= 1'b1;
        end
        else begin
            valid_reg <= 1'b0;
        end
    end
end

// 第二级流水线：乘法和指数计算结果寄存
reg [15:0] int_high8bits_res;
reg [15:0] int_high8bits_res_r;
// 修改第二级流水线：使用新增的流水线中的信号
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        product_reg <= 48'd0;
        exp_sum_reg <= 10'd0;
        exp_sum_bf16_1_reg <= 10'd0;
        exp_sum_bf16_reg <= 10'd0;
        exp_sum_fp16_1_reg <= 'd0;
        exp_sum_fp16_reg <= 'd0;
        result_sign_reg <= 1'b0;
        result_sign_16bit_low_reg <= 1'b0;
        valid_pipe_reg <= 1'b0;
        first_stage_special_case_reg <= 1'b0;
        special_case_type_reg <= 3'd0;

        first_stage_special_case_fp16_1_reg <= 1'b0;
        special_case_type_fp16_1_reg <= 3'd0;
        first_stage_special_case_fp16_reg <= 1'b0;
        special_case_type_fp16_reg <= 3'd0;
        first_stage_special_case_bf16_1_reg <= 1'b0;
        special_case_type_bf16_1_reg <= 3'd0;
        first_stage_special_case_bf16_reg <= 1'b0;
        special_case_type_bf16_reg <= 3'd0;

        mode_reg_r1 <= 5'd0;
        mode_reg_r2 <= 5'd0;
        int_high8bits_res <= 16'd0;

        mac_start_r2 <= 1'b0; 
    end else begin
        // 使用mantissa_product和同步寄存的信号
        product_reg <= mantissa_product;
        exp_sum_reg <= exp_sum_pipe;
        exp_sum_bf16_1_reg <= exp_sum_bf16_1_pipe;
        exp_sum_bf16_reg <= exp_sum_bf16_pipe;
        exp_sum_fp16_1_reg <= exp_sum_fp16_1_pipe;
        exp_sum_fp16_reg <= exp_sum_fp16_pipe;
        result_sign_reg <= result_sign_pipe;
        result_sign_16bit_low_reg <= result_sign_16bit_low_pipe;
        valid_pipe_reg <= valid_mul_pipe;
        first_stage_special_case_reg <= first_stage_special_case_pipe;
        special_case_type_reg <= special_case_type_pipe;

        first_stage_special_case_fp16_1_reg <= first_stage_special_case_fp16_1_pipe;
        special_case_type_fp16_1_reg <= special_case_type_fp16_1_pipe;
        first_stage_special_case_fp16_reg <= first_stage_special_case_fp16_pipe;
        special_case_type_fp16_reg <= special_case_type_fp16_pipe;
        
        first_stage_special_case_bf16_1_reg <= first_stage_special_case_bf16_1_pipe;
        special_case_type_bf16_1_reg <= special_case_type_bf16_1_pipe;
        first_stage_special_case_bf16_reg <= first_stage_special_case_bf16_pipe;
        special_case_type_bf16_reg <= special_case_type_bf16_pipe;
        
        mode_reg_r1 <= mode_reg_pipe;
        mode_reg_r2 <= mode_reg_r1;
        int_high8bits_res <= int_high8bits_pipe;
        mac_start_r2 <= mac_start_r1; // 用于控制流水线的开始
    end
end
// always @(posedge clk or negedge rst_n) begin
//     if (!rst_n) begin
//         product_reg <= 48'd0;
//         exp_sum_reg <= 10'd0;
//         exp_sum_bf16_1_reg <= 10'd0;
//         exp_sum_bf16_reg <= 10'd0;
//         exp_sum_fp16_1_reg <= 'd0;
//         exp_sum_fp16_reg <= 'd0;
//         result_sign_reg <= 1'b0;
//         result_sign_16bit_low_reg <= 1'b0;
//         valid_pipe_reg <= 1'b0;
//         first_stage_special_case_reg <= 1'b0;
//         special_case_type_reg <= 3'd0;

//         first_stage_special_case_fp16_1_reg <= 1'b0;
//         special_case_type_fp16_1_reg <= 3'd0;
//         first_stage_special_case_fp16_reg <= 1'b0;
//         special_case_type_fp16_reg <= 3'd0;
//         first_stage_special_case_bf16_1_reg <= 1'b0;
//         special_case_type_bf16_1_reg <= 3'd0;
//         first_stage_special_case_bf16_reg <= 1'b0;
//         special_case_type_bf16_reg <= 3'd0;

//         mode_reg_r1 <= 5'd0;
//         mode_reg_r2 <= 5'd0;
//         int_high8bits_res <= 16'd0;
//     end else begin
//         product_reg <= mantissa_product;
//         exp_sum_reg <= exp_sum;
//         exp_sum_bf16_1_reg <= exp_sum_bf16_1;
//         exp_sum_bf16_reg <= exp_sum_bf16;
//         exp_sum_fp16_1_reg <= exp_sum_fp16_1;
//         exp_sum_fp16_reg <= exp_sum_fp16;
//         result_sign_reg <= result_sign;
//         result_sign_16bit_low_reg <= result_sign_fp16;
//         valid_pipe_reg <= valid_reg;
//         first_stage_special_case_reg <= first_stage_special_case;
//         special_case_type_reg <= special_case_type;
//         // FP16特殊情况标志寄存
//         first_stage_special_case_fp16_1_reg <= first_stage_special_case_fp16_1;
//         special_case_type_fp16_1_reg <= special_case_type_fp16_1;
//         first_stage_special_case_fp16_reg <= first_stage_special_case_fp16;
//         special_case_type_fp16_reg <= special_case_type_fp16;
        
//         // BF16特殊情况标志寄存
//         first_stage_special_case_bf16_1_reg <= first_stage_special_case_bf16_1;
//         special_case_type_bf16_1_reg <= special_case_type_bf16_1;
//         first_stage_special_case_bf16_reg <= first_stage_special_case_bf16;
//         special_case_type_bf16_reg <= special_case_type_bf16;
        
//         mode_reg_r1 <= mode_reg;
//         mode_reg_r2 <= mode_reg_r1;
//         int_high8bits_res <= int8_4_result;
//     end
// end
reg mac_start_r3;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        product_reg_r <= 48'd0;
        exp_sum_reg_r <= 10'd0;
        exp_sum_bf16_1_reg_r <= 10'd0;
        exp_sum_bf16_reg_r <= 10'd0;
        exp_sum_fp16_1_reg_r <= 'd0;
        exp_sum_fp16_reg_r <= 'd0;
        result_sign_reg_r <= 1'b0;
        result_sign_16bit_low_reg_r <= 1'b0;
        valid_pipe_reg_r <= 1'b0;
        first_stage_special_case_reg_r <= 1'b0;
        special_case_type_reg_r <= 3'd0;
        mode_reg_r1_r <= 5'd0;
        mode_reg_r2_r <= 5'd0;
        int_high8bits_res_r <= 16'd0;
        first_stage_special_case_fp16_1_reg_r <= 1'b0;
        special_case_type_fp16_1_reg_r <= 3'd0;
        first_stage_special_case_fp16_reg_r <= 1'b0;
        special_case_type_fp16_reg_r <= 3'd0;
        first_stage_special_case_bf16_1_reg_r <= 1'b0;
        special_case_type_bf16_1_reg_r <= 3'd0;
        first_stage_special_case_bf16_reg_r <= 1'b0;
        special_case_type_bf16_reg_r <= 3'd0;
        mac_start_r3 <= 1'b0; // 用于控制流水线的开始
    end else begin
        product_reg_r <= product_reg;
        exp_sum_reg_r <= exp_sum_reg;
        exp_sum_bf16_1_reg_r <= exp_sum_bf16_1_reg;
        exp_sum_bf16_reg_r <= exp_sum_bf16_reg;
        exp_sum_fp16_1_reg_r <= exp_sum_fp16_1_reg;
        exp_sum_fp16_reg_r <= exp_sum_fp16_reg;
        result_sign_reg_r <= result_sign_reg;
        result_sign_16bit_low_reg_r <= result_sign_16bit_low_reg;
        valid_pipe_reg_r <= valid_pipe_reg;
        first_stage_special_case_reg_r <= first_stage_special_case_reg;
        special_case_type_reg_r <= special_case_type_reg;
        mode_reg_r1_r <= mode_reg_r1;
        mode_reg_r2_r <= mode_reg_r2;
        int_high8bits_res_r <= int_high8bits_res;

        first_stage_special_case_fp16_1_reg_r <= first_stage_special_case_fp16_1_reg;
        special_case_type_fp16_1_reg_r <= special_case_type_fp16_1_reg;
        first_stage_special_case_fp16_reg_r <= first_stage_special_case_fp16_reg;
        special_case_type_fp16_reg_r <= special_case_type_fp16_reg;
        
        // BF16特殊情况标志寄存
        first_stage_special_case_bf16_1_reg_r <= first_stage_special_case_bf16_1_reg;
        special_case_type_bf16_1_reg_r <= special_case_type_bf16_1_reg;
        first_stage_special_case_bf16_reg_r <= first_stage_special_case_bf16_reg;
        special_case_type_bf16_reg_r <= special_case_type_bf16_reg;

        mac_start_r3 <= mac_start_r2; // 用于控制流水线的开始
    end
end

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        result_o <= 64'd0;
        valid_o <= 1'b0;
        mac_start_o <= 1'b0; // 初始化mac_start_o
    end 
    else begin
        valid_o <= valid_pipe_reg_r;
        mac_start_o <= mac_start_r3; // 将mac_start_r3赋值给mac_start_o
        if (valid_pipe_reg_r) begin
            case(mode_reg_r1_r)
            5'b00001:
            begin
            // 特殊情况处理
            if (first_stage_special_case_reg_r) begin
                case (special_case_type_reg_r)
                    3'd1: result_o[31:0] <= {1'b1, 8'hFF, 23'h400000}; // NaN
                    3'd2: result_o[31:0] <= {result_sign_reg_r, 31'd0};  // Zero
                    3'd3: result_o[31:0] <= {result_sign_reg_r, 8'hFF, 23'd0}; // Inf
                    default: result_o[31:0] <= 32'd0;
                endcase
            end else if (nr_overflow) begin
                // 溢出，返回无穷大
                result_o[31:0] <= {result_sign_reg_r, 8'hFF, 23'd0};
            end else if (nr_underflow) begin
                // 下溢，返回带符号的零
                result_o[31:0] <= {result_sign_reg_r, 31'd0};
            end else begin
                // 正常情况，组装最终结果
                result_o[31:0] <= {result_sign_reg_r, nr_final_exp, nr_final_mantissa};
            end
            end
            5'b00010:
            begin
            // 特殊情况处理
            if (first_stage_special_case_fp16_1_reg_r) begin
                case (special_case_type_fp16_1_reg_r)
                    3'd1: result_o[63:32] <= {1'b1, 8'hFF, 23'h400000}; // NaN
                    3'd2: result_o[63:32] <= {result_sign_reg, 31'd0};  // Zero
                    3'd3: result_o[63:32] <= {result_sign_reg, 8'hFF, 23'd0}; // Inf
                    default: result_o[63:32] <= 32'd0;
                endcase
            end else if (overflow_fp16_1) begin
                // 溢出，返回无穷大
                result_o[63:32] <= {result_sign_reg_r, 8'hFF, 23'd0};
            end else if (underflow_fp16_1) begin
                // 下溢，返回带符号的零
                result_o[63:32] <= {result_sign_reg_r, 31'd0};
            end else begin
                // 正常情况，组装最终结果
                result_o[63:32] <= {result_sign_reg_r, norm_exp_fp16_1[7:0], matassia_result_fp16_1};
            end
            if(first_stage_special_case_fp16_reg_r) begin
                case(special_case_type_fp16_reg_r)
                    3'd1: result_o[31:0] <= {1'b1, 8'hFF, 23'h400000}; // NaN
                    3'd2: result_o[31:0] <= {result_sign_16bit_low_reg_r, 31'd0};  // Zero
                    3'd3: result_o[31:0] <= {result_sign_16bit_low_reg_r, 8'hFF, 23'd0}; // Inf
                    default: result_o[31:0] <= 32'd0;
                endcase
            end else if (overflow_fp16) begin
                // 溢出，返回无穷大
                result_o[31:0] <= {result_sign_16bit_low_reg_r, 8'hFF, 23'd0};
            end else if (underflow_fp16) begin
                // 下溢，返回带符号的零
                result_o[31:0] <= {result_sign_16bit_low_reg_r, 31'd0};
            end else begin
                // 正常情况，组装最终结果
                result_o[31:0] <= {result_sign_16bit_low_reg_r, norm_exp_fp16[7:0], matassia_result_fp16};
            end
            end
            5'b00100:
            begin
                result_o <= {int_high8bits_res_r,product_reg_r};
            end
            5'b01000:
            begin
            // 特殊情况处理
            if (first_stage_special_case_bf16_1_reg_r) begin
                case (special_case_type_bf16_1_reg_r)
                    3'd1: result_o[63:32] <= {1'b1, 8'hFF, 23'h400000}; // NaN
                    3'd2: result_o[63:32] <= {result_sign_reg_r, 31'd0};  // Zero
                    3'd3: result_o[63:32] <= {result_sign_reg_r, 8'hFF, 23'd0}; // Inf
                    default: result_o[63:32] <= 32'd0;
                endcase
            end else if (overflow_bf16_1) begin
                // 溢出，返回无穷大
                result_o[63:32] <= {result_sign_reg_r, 8'hFF, 23'd0};
            end else if (underflow_bf16_1) begin
                // 下溢，返回带符号的零
                result_o[63:32] <= {result_sign_reg_r, 31'd0};
            end else begin
                // 正常情况，组装最终结果
                result_o[63:32] <= {result_sign_reg_r, norm_exp_bf16_1[7:0], matassia_result_bf16_1};
            end
            if(first_stage_special_case_bf16_reg_r) begin
                case(special_case_type_bf16_reg_r)
                    3'd1: result_o[31:0] <= {1'b1, 8'hFF, 23'h400000}; // NaN
                    3'd2: result_o[31:0] <= {result_sign_16bit_low_reg_r, 31'd0};  // Zero
                    3'd3: result_o[31:0] <= {result_sign_16bit_low_reg_r, 8'hFF, 23'd0}; // Inf
                    default: result_o[31:0] <= 32'd0;
                endcase
            end else if (overflow_bf16) begin
                // 溢出，返回无穷大
                result_o[31:0] <= {result_sign_16bit_low_reg_r, 8'hFF, 23'd0};
            end else if (underflow_bf16) begin
                // 下溢，返回带符号的零
                result_o[31:0] <= {result_sign_16bit_low_reg_r, 31'd0};
            end else begin
                // 正常情况，组装最终结果
                result_o[31:0] <= {result_sign_16bit_low_reg_r, norm_exp_bf16[7:0], matassia_result_bf16};
            end
            end
            5'b10000:
            begin
                result_o <= {int_high8bits_res_r,product_reg_r};
            end
            default: result_o <= 64'd0;
            endcase
        end
        else if(~mode_reg_r1_r[4])begin
            result_o <= 64'd0;
        end
    end
end

endmodule
