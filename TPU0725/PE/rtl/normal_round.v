module normal_round(
    input  wire        clk,              // 添加时钟输入
    input  wire        rst_n,            // 添加复位输入
    input  wire [47:0] matassia_result,  // 48位尾数乘积（保证非0）
    input  wire [19:0] exp_sum_mode_divided, // 指数求和结果
    input  wire [4:0]  mode_i,           // 5位模式选择信号
    output reg  [22:0] final_mantissa,   // 规格化并舍入后的23位尾数
    output reg  [7:0]  final_exp,        // 8位最终指数
    output reg         overflow,         // 上溢标志
    output             underflow,        // 下溢标志
    output reg  [22:0] matassia_result_fp16_1, // 23位尾数乘积（保证非0）
    output reg  [22:0] matassia_result_fp16,   // 23位尾数乘积（保证非0）
    output reg  [22:0] matassia_result_bf16_1, // 23位尾数乘积（保证非0）
    output reg  [22:0] matassia_result_bf16,   // 23位尾数乘积（保证非0）
    output reg  [9:0]  norm_exp_fp16_1,  
    output reg  [9:0]  norm_exp_fp16,  
    output reg  [9:0]  norm_exp_bf16_1,  
    output reg  [9:0]  norm_exp_bf16,
    output             underflow_fp16_1,
    output             underflow_fp16,
    output             underflow_bf16_1,
    output             underflow_bf16,
    output             overflow_fp16_1,
    output             overflow_fp16,
    output             overflow_bf16_1,
    output             overflow_bf16  
);

  // 参数定义
  parameter [9:0] MAX_NORM_EXP_INT = 10'd254; // 内部规格化指数上限
  parameter [7:0] INF_EXP          = 8'd255;  // IEEE-754中无穷大的指数
  parameter [9:0] MIN_NORM_EXP_INT = 10'd1;   // 内部规格化指数下限

  // 第一级流水线阶段变量 - 规格化计算
  reg [47:0] norm_result_stage1;
  reg [9:0]  norm_exp_stage1;
  reg [22:0] matassia_result_fp16_1_stage1;
  reg [22:0] matassia_result_fp16_stage1;
  reg [22:0] matassia_result_bf16_1_stage1;
  reg [22:0] matassia_result_bf16_stage1;
  reg [9:0]  norm_exp_fp16_1_stage1;
  reg [9:0]  norm_exp_fp16_stage1;
  reg [9:0]  norm_exp_bf16_1_stage1;
  reg [9:0]  norm_exp_bf16_stage1;
  reg [9:0]  exp_sum_stage1;
  reg [9:0]  exp_sum_fp16_1_stage1;
  reg [9:0]  exp_sum_fp16_stage1;
  reg [9:0]  exp_sum_bf16_1_stage1;
  
  // 流水线寄存器
  reg [47:0] norm_result;
  reg [9:0]  norm_exp;
  reg [22:0] matassia_result_fp16_1_reg;
  reg [22:0] matassia_result_fp16_reg;
  reg [22:0] matassia_result_bf16_1_reg;
  reg [22:0] matassia_result_bf16_reg;
  reg [9:0]  norm_exp_fp16_1_reg;
  reg [9:0]  norm_exp_fp16_reg;
  reg [9:0]  norm_exp_bf16_1_reg;
  reg [9:0]  norm_exp_bf16_reg;
  reg [9:0]  exp_sum_reg;
  reg [9:0]  exp_sum_fp16_1_reg;
  reg [9:0]  exp_sum_fp16_reg;
  reg [9:0]  exp_sum_bf16_1_reg;

  // 现有变量定义
  reg [5:0]  clz_sub;
  wire [9:0] exp_sum = exp_sum_mode_divided[9:0]; //fp32, bf16
  wire [9:0] exp_sum_bf16_1 = exp_sum_mode_divided[19:10]; //bf16
  wire [9:0] exp_sum_fp16_1 = exp_sum_mode_divided[19:10]; //fp16
  wire [9:0] exp_sum_fp16 = exp_sum_mode_divided[9:0]; //fp16
  
  // 例化前导零检测模块
  wire [4:0] clz_count1, clz_count2;
  wire [5:0] clz_count;
  wire       is_zero1;
  
  reg [45:0] front_zero_detect1;
  always @(*) begin
    case(mode_i)
        5'b00001: front_zero_detect1 = matassia_result[45:0];
        5'b00010: front_zero_detect1 = {matassia_result[44:24],2'b11, matassia_result[20:0],2'b11};
        5'b01000: front_zero_detect1 = {matassia_result[30:16], 8'hFF, matassia_result[14:0],8'hFF};
        default: front_zero_detect1 = 46'b0;
    endcase
  end
  
  lzd lzd_inst1 (
    .in(front_zero_detect1[45:23]),  // 输入需要检测的数据
    .count(clz_count1),              // 输出前导零数量
    .full_zero(is_zero1)             // 全零指示信号
  );

  lzd lzd_inst2 (
    .in({front_zero_detect1[22:0]}), // 输入需要检测的数据
    .count(clz_count2),              // 输出前导零数量
    .full_zero()                     // 全零指示信号
  );
  
  assign clz_count = is_zero1 ? clz_count2 + 12'd12 : clz_count1;
  wire [4:0] clz_count_fp16_1 = clz_count1;
  wire [4:0] clz_count_fp16 = clz_count2;
  wire [4:0] clz_count_bf16_1 = clz_count1;
  wire [4:0] clz_count_bf16 = clz_count2;

  // 第一级流水线阶段 - 规格化计算
  // normalize for fp32
  always @(*) begin
    if(matassia_result[47]) begin
      norm_result_stage1 = matassia_result >> 1;
      norm_exp_stage1 = exp_sum + 10'd1;
    end 
    else if(matassia_result[46]) begin
      norm_result_stage1 = matassia_result;
      norm_exp_stage1 = exp_sum;
    end 
    else begin
      norm_result_stage1 = matassia_result[45:0] << clz_count;
      norm_exp_stage1 = exp_sum - clz_count;
    end

    // 保存原始指数用于后续计算
    exp_sum_stage1 = exp_sum;
    exp_sum_fp16_1_stage1 = exp_sum_fp16_1;
    exp_sum_fp16_stage1 = exp_sum_fp16;
    exp_sum_bf16_1_stage1 = exp_sum_bf16_1;
  end

  // normalize for fp16_1
  always @(*) begin
    if(matassia_result[45]) begin
      matassia_result_fp16_1_stage1 = {matassia_result[44:24] >> 1'b1, 3'b0};
      norm_exp_fp16_1_stage1 = exp_sum_fp16_1 + 10'd1;
    end 
    else if(matassia_result[44]) begin
      matassia_result_fp16_1_stage1 = {matassia_result[43:24], 3'b0};
      norm_exp_fp16_1_stage1 = exp_sum_fp16_1;
    end 
    else begin
      matassia_result_fp16_1_stage1 = {matassia_result[43:24] << clz_count_fp16_1, 3'b0};
      norm_exp_fp16_1_stage1 = exp_sum_fp16_1 - clz_count_fp16_1;
    end
  end

  // normalize for fp16
  always @(*) begin
    if(matassia_result[21]) begin
      matassia_result_fp16_stage1 = {matassia_result[20:0] >> 1'b1, 3'b0};
      norm_exp_fp16_stage1 = exp_sum_fp16 + 10'd1;
    end 
    else if(matassia_result[20]) begin
      matassia_result_fp16_stage1 = {matassia_result[19:0], 3'b0};
      norm_exp_fp16_stage1 = exp_sum_fp16;
    end 
    else begin
      matassia_result_fp16_stage1 = {matassia_result[19:0] << clz_count_fp16, 3'b0};
      norm_exp_fp16_stage1 = exp_sum_fp16 - clz_count_fp16;
    end
  end

  // normalize for bf16_1
  always @(*) begin
    if(matassia_result[31]) begin
      matassia_result_bf16_1_stage1 = {{matassia_result[30:16], 1'b0} >> 1'b1, 8'b0};
      norm_exp_bf16_1_stage1 = exp_sum_bf16_1 + 10'd1;
    end 
    else if(matassia_result[30]) begin
      matassia_result_bf16_1_stage1 = {matassia_result[29:16], 9'b0};
      norm_exp_bf16_1_stage1 = exp_sum_bf16_1;
    end 
    else begin
      matassia_result_bf16_1_stage1 = {matassia_result[29:16] << clz_count_bf16_1, 9'b0};
      norm_exp_bf16_1_stage1 = exp_sum_bf16_1 - clz_count_bf16_1;
    end
  end

  // normalize for bf16
  always @(*) begin
    if(matassia_result[15]) begin
      matassia_result_bf16_stage1 = {{matassia_result[14:0], 1'b0} >> 1'b1, 8'b0};
      norm_exp_bf16_stage1 = exp_sum + 10'd1;
    end 
    else if(matassia_result[14]) begin
      matassia_result_bf16_stage1 = {matassia_result[13:0], 9'b0};
      norm_exp_bf16_stage1 = exp_sum;
    end 
    else begin
      matassia_result_bf16_stage1 = {matassia_result[13:0] << clz_count_bf16, 9'b0};
      norm_exp_bf16_stage1 = exp_sum - clz_count_bf16;
    end
  end

  // 流水线寄存器
  always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
      // 复位所有流水线寄存器
      norm_result <= 48'b0;
      norm_exp <= 10'b0;
      matassia_result_fp16_1_reg <= 23'b0;
      matassia_result_fp16_reg <= 23'b0;
      matassia_result_bf16_1_reg <= 23'b0;
      matassia_result_bf16_reg <= 23'b0;
      norm_exp_fp16_1_reg <= 10'b0;
      norm_exp_fp16_reg <= 10'b0;
      norm_exp_bf16_1_reg <= 10'b0;
      norm_exp_bf16_reg <= 10'b0;
      exp_sum_reg <= 10'b0;
      exp_sum_fp16_1_reg <= 10'b0;
      exp_sum_fp16_reg <= 10'b0;
      exp_sum_bf16_1_reg <= 10'b0;
      
      // 复位输出寄存器
     /* matassia_result_fp16_1 <= 23'b0;
      matassia_result_fp16 <= 23'b0;
      matassia_result_bf16_1 <= 23'b0;
      matassia_result_bf16 <= 23'b0;
      norm_exp_fp16_1 <= 10'b0;
      norm_exp_fp16 <= 10'b0;
      norm_exp_bf16_1 <= 10'b0;
      norm_exp_bf16 <= 10'b0;*/
    end else begin
      // 第一阶段的计算结果保存到寄存器
      norm_result <= norm_result_stage1;
      norm_exp <= norm_exp_stage1;
      matassia_result_fp16_1_reg <= matassia_result_fp16_1_stage1;
      matassia_result_fp16_reg <= matassia_result_fp16_stage1;
      matassia_result_bf16_1_reg <= matassia_result_bf16_1_stage1;
      matassia_result_bf16_reg <= matassia_result_bf16_stage1;
      norm_exp_fp16_1_reg <= norm_exp_fp16_1_stage1;
      norm_exp_fp16_reg <= norm_exp_fp16_stage1;
      norm_exp_bf16_1_reg <= norm_exp_bf16_1_stage1;
      norm_exp_bf16_reg <= norm_exp_bf16_stage1;
      exp_sum_reg <= exp_sum_stage1;
      exp_sum_fp16_1_reg <= exp_sum_fp16_1_stage1;
      exp_sum_fp16_reg <= exp_sum_fp16_stage1;
      exp_sum_bf16_1_reg <= exp_sum_bf16_1_stage1;
      
      // 更新输出寄存器
     /* matassia_result_fp16_1 <= matassia_result_fp16_1_reg;
      matassia_result_fp16 <= matassia_result_fp16_reg;
      matassia_result_bf16_1 <= matassia_result_bf16_1_reg;
      matassia_result_bf16 <= matassia_result_bf16_reg;
      norm_exp_fp16_1 <= norm_exp_fp16_1_reg;
      norm_exp_fp16 <= norm_exp_fp16_reg;
      norm_exp_bf16_1 <= norm_exp_bf16_1_reg;
      norm_exp_bf16 <= norm_exp_bf16_reg;*/
    end
  end
  always @(*)
  begin
      matassia_result_fp16_1 = matassia_result_fp16_1_reg;
      matassia_result_fp16 = matassia_result_fp16_reg;
      matassia_result_bf16_1 = matassia_result_bf16_1_reg;
      matassia_result_bf16 = matassia_result_bf16_reg;
      norm_exp_fp16_1 = norm_exp_fp16_1_reg;
      norm_exp_fp16 = norm_exp_fp16_reg;
      norm_exp_bf16_1 = norm_exp_bf16_1_reg;
      norm_exp_bf16 = norm_exp_bf16_reg;
  end
  // 使用流水线寄存器中的值进行第二阶段计算
  // 溢出/下溢检测使用寄存器中的值
  assign underflow_bf16_1 = norm_exp_bf16_1_reg[9];
  assign underflow_bf16 = norm_exp_bf16_reg[9];
  assign underflow_fp16_1 = norm_exp_fp16_1_reg[9];
  assign underflow_fp16 = norm_exp_fp16_reg[9];
  assign overflow_bf16_1 = (norm_exp_bf16_1_reg[9]==0) && (norm_exp_bf16_1_reg[8:0] > MAX_NORM_EXP_INT);
  assign overflow_bf16 = (norm_exp_bf16_reg[9]==0) && (norm_exp_bf16_reg[8:0] > MAX_NORM_EXP_INT);
  assign overflow_fp16_1 = (norm_exp_fp16_1_reg[9]==0) && (norm_exp_fp16_1_reg[8:0] > MAX_NORM_EXP_INT);
  assign overflow_fp16 = (norm_exp_fp16_reg[9]==0) && (norm_exp_fp16_reg[8:0] > MAX_NORM_EXP_INT);

  // 第二阶段 - 舍入和最终结果生成
  // round to even, only fp32 need to round
  wire [22:0] main;
  wire        guard, round, sticky;
  assign main   = (norm_exp==0) ? norm_result[46:24] : norm_result[45:23];
  assign guard  = (norm_exp==0) ? norm_result[23] : norm_result[22];
  assign round  = (norm_exp==0) ? norm_result[20] : norm_result[21];
  assign sticky = (norm_exp==0) ? |norm_result[19:17] : |norm_result[20:18];

  wire round_inc;
  assign round_inc = guard && (round || sticky || main[0]);

  wire [23:0] pre_round;
  assign pre_round = {1'b0, main};
  wire [23:0] rounded;
  assign rounded = pre_round + round_inc;
  wire rounding_overflow;
  assign rounding_overflow = rounded[23];

  wire [9:0] raw_exp;
  assign raw_exp = rounding_overflow ? (norm_exp + 10'd1) : norm_exp;

  //subnormal result processing
  wire [9:0] sub_exp;
  wire subnormal_flag;
  wire [5:0] sub_shift;
  assign sub_shift = (-raw_exp[5:0]);
  assign subnormal_flag = (raw_exp[9] & (-raw_exp[5:0]) < 5'd24) ? 1'b1 : 1'b0;
  assign sub_exp = subnormal_flag ? 10'd0 : raw_exp;
  wire [23:0] sub_mantissa;
  assign sub_mantissa = subnormal_flag ?  (rounded >> 1'b1) >> sub_shift : rounded;
  
  //before normalization and rounding，the input is subnormal
  wire [9:0] sub_exp1;
  wire [22:0] sub_mantissa1;
  wire subnormal_flag1;
  wire [5:0] sub_shift1;
  assign sub_shift1 = (-exp_sum_reg[5:0]);
  assign subnormal_flag1 = (exp_sum_reg[9] & (-exp_sum_reg[5:0]) < 5'd24) ? 1'b1 : 1'b0;
  assign sub_exp1 = subnormal_flag1 ? 10'd0 : exp_sum_reg;
  assign sub_mantissa1 = subnormal_flag1 ?  (norm_result[47:25] >> 1'b1) >> sub_shift1 : 23'b0;

  wire [9:0] final_exp_temp;
  wire [22:0] final_mantissa_temp;
  assign final_exp_temp = exp_sum_reg[9] ? sub_exp1 : sub_exp;
  assign final_mantissa_temp = exp_sum_reg[9] ? sub_mantissa1 : rounding_overflow ? sub_mantissa[23:1] : sub_mantissa[22:0];

  assign underflow = final_exp_temp[9];
  
  // 修改下溢处理部分
  always @(*) begin
    if((final_exp_temp[9]==0) && (final_exp_temp[8:0] > MAX_NORM_EXP_INT)) begin
      // 上溢处理保持不变
      final_exp      = INF_EXP;
      final_mantissa = 23'd0;
      overflow       = 1'b1;
    end 
    else begin
      // 正常情况处理保持不变
      final_exp      = final_exp_temp[7:0];
      final_mantissa = final_mantissa_temp;
      overflow       = 1'b0;
    end
  end
endmodule
