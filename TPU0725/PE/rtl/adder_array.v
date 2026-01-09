module adder_array(
    input clk,
    input rst_n,
    
    input valid_i,
    input mixed_precision,
    input [31:0] A0_i,
    input [31:0] A1_i,
    input [31:0] A2_i,
    input [31:0] A3_i,
    input [31:0] A4_i,
    input [31:0] A5_i,
    input [31:0] A6_i,
    input [31:0] A7_i,
    input [31:0] A8_i,
    input [31:0] A9_i,
    input [31:0] A10_i,
    input [31:0] A11_i,
    input [31:0] A12_i,
    input [31:0] A13_i,
    input [31:0] A14_i,
    input [31:0] A15_i,
    input [31:0] B0_i,
    input [31:0] B1_i,
    input [31:0] B2_i,
    input [31:0] B3_i,
    input [31:0] B4_i,
    input [31:0] B5_i,
    input [31:0] B6_i,
    input [31:0] B7_i,
    input [31:0] B8_i,
    input [31:0] B9_i,
    input [31:0] B10_i,
    input [31:0] B11_i,
    input [31:0] B12_i,
    input [31:0] B13_i,
    input [31:0] B14_i,
    input [31:0] B15_i,
    input [4:0] mode_i,

    output [31:0] Z0_o,
    output [31:0] Z1_o,
    output [31:0] Z2_o,
    output [31:0] Z3_o,
    output [31:0] Z4_o,
    output [31:0] Z5_o,
    output [31:0] Z6_o,
    output [31:0] Z7_o,
    output [31:0] Z8_o,
    output [31:0] Z9_o,
    output [31:0] Z10_o,
    output [31:0] Z11_o,
    output [31:0] Z12_o,
    output [31:0] Z13_o,
    output [31:0] Z14_o,
    output [31:0] Z15_o,

    output reg valid_o,
    output overflow_o,
    output underflow_o,
    output reg exception_flag,
    output reg [1:0] exception_type
);

    // 内部信号 - 替换二维数组为单独信号
    // 输入寄存器
    reg [31:0] A_reg0, A_reg1, A_reg2, A_reg3, A_reg4, A_reg5, A_reg6, A_reg7;
    reg [31:0] A_reg8, A_reg9, A_reg10, A_reg11, A_reg12, A_reg13, A_reg14, A_reg15;
    reg [31:0] B_reg0, B_reg1, B_reg2, B_reg3, B_reg4, B_reg5, B_reg6, B_reg7;
    reg [31:0] B_reg8, B_reg9, B_reg10, B_reg11, B_reg12, B_reg13, B_reg14, B_reg15;
    
    // 输出寄存器
    reg [31:0] Z_reg0, Z_reg1, Z_reg2, Z_reg3, Z_reg4, Z_reg5, Z_reg6, Z_reg7;
    reg [31:0] Z_reg8, Z_reg9, Z_reg10, Z_reg11, Z_reg12, Z_reg13, Z_reg14, Z_reg15;
    
    // 加法器输出信号
    wire [31:0] adder_output_z0, adder_output_z1, adder_output_z2, adder_output_z3;
    wire [31:0] adder_output_z4, adder_output_z5, adder_output_z6, adder_output_z7;
    wire [63:0] adder_output_z_int0, adder_output_z_int1, adder_output_z_int2, adder_output_z_int3;
    wire [63:0] adder_output_z_int4, adder_output_z_int5, adder_output_z_int6, adder_output_z_int7;
    wire [15:0] adder_output_z_fp16_bf16_0, adder_output_z_fp16_bf16_1, adder_output_z_fp16_bf16_2, adder_output_z_fp16_bf16_3;
    wire [15:0] adder_output_z_fp16_bf16_4, adder_output_z_fp16_bf16_5, adder_output_z_fp16_bf16_6, adder_output_z_fp16_bf16_7;
    
    // 状态信号
    wire adder_overflow0, adder_overflow1, adder_overflow2, adder_overflow3;
    wire adder_overflow4, adder_overflow5, adder_overflow6, adder_overflow7;
    wire adder_underflow0, adder_underflow1, adder_underflow2, adder_underflow3;
    wire adder_underflow4, adder_underflow5, adder_underflow6, adder_underflow7;
    wire overflow_fp16_0, overflow_fp16_1, overflow_fp16_2, overflow_fp16_3;
    wire overflow_fp16_4, overflow_fp16_5, overflow_fp16_6, overflow_fp16_7;
    wire underflow_fp16_0, underflow_fp16_1, underflow_fp16_2, underflow_fp16_3;
    wire underflow_fp16_4, underflow_fp16_5, underflow_fp16_6, underflow_fp16_7;
    wire exception_flag0, exception_flag1, exception_flag2, exception_flag3;
    wire exception_flag4, exception_flag5, exception_flag6, exception_flag7;
    wire [1:0] exception_type0, exception_type1, exception_type2, exception_type3;
    wire [1:0] exception_type4, exception_type5, exception_type6, exception_type7;
    // 状态寄存器
    reg overflow_reg0, overflow_reg1, overflow_reg2, overflow_reg3;
    reg overflow_reg4, overflow_reg5, overflow_reg6, overflow_reg7;
    reg underflow_reg0, underflow_reg1, underflow_reg2, underflow_reg3;
    reg underflow_reg4, underflow_reg5, underflow_reg6, underflow_reg7;
    
    reg [4:0] mode_reg;
    reg mixed_precision_reg;
    reg valid_r1;
    wire mode_int;

    // 输入寄存器
    always @(posedge clk) begin
        if (~rst_n) begin
            A_reg0 <= 32'b0;
            A_reg1 <= 32'b0;
            A_reg2 <= 32'b0;
            A_reg3 <= 32'b0;
            A_reg4 <= 32'b0;
            A_reg5 <= 32'b0;
            A_reg6 <= 32'b0;
            A_reg7 <= 32'b0;
            A_reg8 <= 32'b0;
            A_reg9 <= 32'b0;
            A_reg10 <= 32'b0;
            A_reg11 <= 32'b0;
            A_reg12 <= 32'b0;
            A_reg13 <= 32'b0;
            A_reg14 <= 32'b0;
            A_reg15 <= 32'b0;
            
            B_reg0 <= 32'b0;
            B_reg1 <= 32'b0;
            B_reg2 <= 32'b0;
            B_reg3 <= 32'b0;
            B_reg4 <= 32'b0;
            B_reg5 <= 32'b0;
            B_reg6 <= 32'b0;
            B_reg7 <= 32'b0;
            B_reg8 <= 32'b0;
            B_reg9 <= 32'b0;
            B_reg10 <= 32'b0;
            B_reg11 <= 32'b0;
            B_reg12 <= 32'b0;
            B_reg13 <= 32'b0;
            B_reg14 <= 32'b0;
            B_reg15 <= 32'b0;
            
            mode_reg <= 5'b0;
            mixed_precision_reg <= 1'b0;
        end else if(valid_i) begin
            A_reg0 <= A0_i;
            A_reg1 <= A1_i;
            A_reg2 <= A2_i;
            A_reg3 <= A3_i;
            A_reg4 <= A4_i;
            A_reg5 <= A5_i;
            A_reg6 <= A6_i;
            A_reg7 <= A7_i;
            A_reg8 <= A8_i;
            A_reg9 <= A9_i;
            A_reg10 <= A10_i;
            A_reg11 <= A11_i;
            A_reg12 <= A12_i;
            A_reg13 <= A13_i;
            A_reg14 <= A14_i;
            A_reg15 <= A15_i;

            B_reg0 <= B0_i;
            B_reg1 <= B1_i;
            B_reg2 <= B2_i;
            B_reg3 <= B3_i;
            B_reg4 <= B4_i;
            B_reg5 <= B5_i;
            B_reg6 <= B6_i;
            B_reg7 <= B7_i;
            B_reg8 <= B8_i;
            B_reg9 <= B9_i;
            B_reg10 <= B10_i;
            B_reg11 <= B11_i;
            B_reg12 <= B12_i;
            B_reg13 <= B13_i;
            B_reg14 <= B14_i;
            B_reg15 <= B15_i;

            mode_reg <= mode_i;
            mixed_precision_reg <= mixed_precision;
        end
    end

    // 加法器实例化 - 添加了clk和rst_n接口
    adder_C adder_instance1 (
        .clk            (clk),
        .rst_n          (rst_n),
        .input_a        (A_reg0),
        .input_b        (B_reg0),
        .input_a2       (A_reg1),
        .input_b2       (B_reg1),
        .mode_i         (mode_reg),
        .mixed_precision(mixed_precision_reg),
        .output_z       (adder_output_z0),
        .output_z_int   (adder_output_z_int0),
        .output_z_fp16_bf16(adder_output_z_fp16_bf16_0),
        .overflow       (adder_overflow0),
        .underflow      (adder_underflow0),
        .overflow_fp16  (overflow_fp16_0),
        .underflow_fp16 (underflow_fp16_0),
        .exception_flag (exception_flag0),
        .exception_type (exception_type0)
    );

    adder_C adder_instance2 (
        .clk            (clk),
        .rst_n          (rst_n),
        .input_a        (A_reg2),
        .input_b        (B_reg2),
        .input_a2       (A_reg3),
        .input_b2       (B_reg3),
        .mode_i         (mode_reg),
        .mixed_precision(mixed_precision_reg),
        .output_z       (adder_output_z1),
        .output_z_int   (adder_output_z_int1),
        .output_z_fp16_bf16(adder_output_z_fp16_bf16_1),
        .overflow       (adder_overflow1),
        .underflow      (adder_underflow1),
        .overflow_fp16  (overflow_fp16_1),
        .underflow_fp16 (underflow_fp16_1),
        .exception_flag (exception_flag1),
        .exception_type (exception_type1)
    );

    adder_C adder_instance3 (
        .clk            (clk),
        .rst_n          (rst_n),
        .input_a        (A_reg4),
        .input_b        (B_reg4),
        .input_a2       (A_reg5),
        .input_b2       (B_reg5),
        .mode_i         (mode_reg),
        .mixed_precision(mixed_precision_reg),
        .output_z       (adder_output_z2),
        .output_z_int   (adder_output_z_int2),
        .output_z_fp16_bf16(adder_output_z_fp16_bf16_2),
        .overflow       (adder_overflow2),
        .underflow      (adder_underflow2),
        .overflow_fp16  (overflow_fp16_2),
        .underflow_fp16 (underflow_fp16_2),
        .exception_flag (exception_flag2),
        .exception_type (exception_type2)
    );

    adder_C adder_instance4 (
        .clk            (clk),
        .rst_n          (rst_n),
        .input_a        (A_reg6),
        .input_b        (B_reg6),
        .input_a2       (A_reg7),
        .input_b2       (B_reg7),
        .mode_i         (mode_reg),
        .mixed_precision(mixed_precision_reg),
        .output_z       (adder_output_z3),
        .output_z_int   (adder_output_z_int3),
        .output_z_fp16_bf16(adder_output_z_fp16_bf16_3),
        .overflow       (adder_overflow3),
        .underflow      (adder_underflow3),
        .overflow_fp16  (overflow_fp16_3),
        .underflow_fp16 (underflow_fp16_3),
        .exception_flag (exception_flag3),
        .exception_type (exception_type3)
    );

    adder_C adder_instance5 (
        .clk            (clk),
        .rst_n          (rst_n),
        .input_a        (A_reg8),
        .input_b        (B_reg8),
        .input_a2       (A_reg9),
        .input_b2       (B_reg9),
        .mode_i         (mode_reg),
        .mixed_precision(mixed_precision_reg),
        .output_z       (adder_output_z4),
        .output_z_int   (adder_output_z_int4),
        .output_z_fp16_bf16(adder_output_z_fp16_bf16_4),
        .overflow       (adder_overflow4),
        .underflow      (adder_underflow4),
        .overflow_fp16  (overflow_fp16_4),
        .underflow_fp16 (underflow_fp16_4),
        .exception_flag (exception_flag4),
        .exception_type (exception_type4)
    );

    adder_C adder_instance6 (
        .clk            (clk),
        .rst_n          (rst_n),
        .input_a        (A_reg10),
        .input_b        (B_reg10),
        .input_a2       (A_reg11),
        .input_b2       (B_reg11),
        .mode_i         (mode_reg),
        .mixed_precision(mixed_precision_reg),
        .output_z       (adder_output_z5),
        .output_z_int   (adder_output_z_int5),
        .output_z_fp16_bf16(adder_output_z_fp16_bf16_5),
        .overflow       (adder_overflow5),
        .underflow      (adder_underflow5),
        .overflow_fp16  (overflow_fp16_5),
        .underflow_fp16 (underflow_fp16_5),
        .exception_flag (exception_flag5),
        .exception_type (exception_type5)
    );

    adder_C adder_instance7 (
        .clk            (clk),
        .rst_n          (rst_n),
        .input_a        (A_reg12),
        .input_b        (B_reg12),
        .input_a2       (A_reg13),
        .input_b2       (B_reg13),
        .mode_i         (mode_reg),
        .mixed_precision(mixed_precision_reg),
        .output_z       (adder_output_z6),
        .output_z_int   (adder_output_z_int6),
        .output_z_fp16_bf16(adder_output_z_fp16_bf16_6),
        .overflow       (adder_overflow6),
        .underflow      (adder_underflow6),
        .overflow_fp16  (overflow_fp16_6),
        .underflow_fp16 (underflow_fp16_6),
        .exception_flag (exception_flag6),
        .exception_type (exception_type6)
    );

    adder_C adder_instance8 (
        .clk            (clk),
        .rst_n          (rst_n),
        .input_a        (A_reg14),
        .input_b        (B_reg14),
        .input_a2       (A_reg15),
        .input_b2       (B_reg15),
        .mode_i         (mode_reg),
        .mixed_precision(mixed_precision_reg),
        .output_z       (adder_output_z7),
        .output_z_int   (adder_output_z_int7),
        .output_z_fp16_bf16(adder_output_z_fp16_bf16_7),
        .overflow       (adder_overflow7),
        .underflow      (adder_underflow7),
        .overflow_fp16  (overflow_fp16_7),
        .underflow_fp16 (underflow_fp16_7),
        .exception_flag (exception_flag7),
        .exception_type (exception_type7)
    );
    wire mixed_bf16;
    assign mixed_bf16 = mode_reg[3] ? 1'b0 : mixed_precision;
    assign mode_int = mode_reg[2] | mode_reg[4];
    reg valid_r2;
    reg valid_r3;
    reg valid_r4;

    always @(posedge clk) begin
        if (~rst_n) begin
            valid_r2 <= 1'b0;
            valid_r3 <= 1'b0;
            valid_r4 <= 1'b0;
        end else begin
            valid_r2 <= valid_r1;
            valid_r3 <= valid_r2;
            valid_r4 <= valid_r3;
        end
    end
    // 输出寄存器
    always @(posedge clk) begin
        if (~rst_n) begin
            Z_reg0 <= 32'b0;
            Z_reg1 <= 32'b0;
            Z_reg2 <= 32'b0;
            Z_reg3 <= 32'b0;
            Z_reg4 <= 32'b0;
            Z_reg5 <= 32'b0;
            Z_reg6 <= 32'b0;
            Z_reg7 <= 32'b0;
            Z_reg8 <= 32'b0;
            Z_reg9 <= 32'b0;
            Z_reg10 <= 32'b0;
            Z_reg11 <= 32'b0;
            Z_reg12 <= 32'b0;
            Z_reg13 <= 32'b0;
            Z_reg14 <= 32'b0;
            Z_reg15 <= 32'b0;
            
            overflow_reg0 <= 1'b0;
            overflow_reg1 <= 1'b0;
            overflow_reg2 <= 1'b0;
            overflow_reg3 <= 1'b0;
            overflow_reg4 <= 1'b0;
            overflow_reg5 <= 1'b0;
            overflow_reg6 <= 1'b0;
            overflow_reg7 <= 1'b0;
            
            underflow_reg0 <= 1'b0;
            underflow_reg1 <= 1'b0;
            underflow_reg2 <= 1'b0;
            underflow_reg3 <= 1'b0;
            underflow_reg4 <= 1'b0;
            underflow_reg5 <= 1'b0;
            underflow_reg6 <= 1'b0;
            underflow_reg7 <= 1'b0;
            
            valid_r1 <= 1'b0;
            valid_o <= 1'b0;
            exception_flag <= 1'b0;
            exception_type <= 2'b0;
        end else begin
            overflow_reg0 <= adder_overflow0;
            overflow_reg1 <= adder_overflow1;
            overflow_reg2 <= adder_overflow2;
            overflow_reg3 <= adder_overflow3;
            overflow_reg4 <= adder_overflow4;
            overflow_reg5 <= adder_overflow5;
            overflow_reg6 <= adder_overflow6;
            overflow_reg7 <= adder_overflow7;
            
            underflow_reg0 <= adder_underflow0;
            underflow_reg1 <= adder_underflow1;
            underflow_reg2 <= adder_underflow2;
            underflow_reg3 <= adder_underflow3;
            underflow_reg4 <= adder_underflow4;
            underflow_reg5 <= adder_underflow5;
            underflow_reg6 <= adder_underflow6;
            underflow_reg7 <= adder_underflow7;
            
            Z_reg0 <= mode_int ? adder_output_z_int0[31:0] : mixed_bf16 ? adder_output_z0 : {16'b0,adder_output_z_fp16_bf16_0};
            Z_reg1 <= mode_int ? adder_output_z_int0[63:32] : mixed_bf16 ? adder_output_z1 : {16'b0,adder_output_z_fp16_bf16_1};
            Z_reg2 <= mode_int ? adder_output_z_int1[31:0] : mixed_bf16 ? adder_output_z2 : {16'b0,adder_output_z_fp16_bf16_2};
            Z_reg3 <= mode_int ? adder_output_z_int1[63:32] : mixed_bf16 ? adder_output_z3 : {16'b0,adder_output_z_fp16_bf16_3};
            Z_reg4 <= mode_int ? adder_output_z_int2[31:0] : mixed_bf16 ? adder_output_z4 : {16'b0,adder_output_z_fp16_bf16_4};
            Z_reg5 <= mode_int ? adder_output_z_int2[63:32] : mixed_bf16 ? adder_output_z5 : {16'b0,adder_output_z_fp16_bf16_5};
            Z_reg6 <= mode_int ? adder_output_z_int3[31:0] : mixed_bf16 ? adder_output_z6 : {16'b0,adder_output_z_fp16_bf16_6};
            Z_reg7 <= mode_int ? adder_output_z_int3[63:32] : mixed_bf16 ? adder_output_z7 : {16'b0,adder_output_z_fp16_bf16_7};
            Z_reg8 <= adder_output_z_int4[31:0];
            Z_reg9 <= adder_output_z_int4[63:32];
            Z_reg10 <= adder_output_z_int5[31:0];
            Z_reg11 <= adder_output_z_int5[63:32];
            Z_reg12 <= adder_output_z_int6[31:0];
            Z_reg13 <= adder_output_z_int6[63:32];
            Z_reg14 <= adder_output_z_int7[31:0];
            Z_reg15 <= adder_output_z_int7[63:32];
            
            valid_r1 <= valid_i;
            valid_o <= valid_r4;
            exception_flag <= exception_flag0 | exception_flag1 | exception_flag2 | exception_flag3 |
                              exception_flag4 | exception_flag5 | exception_flag6 | exception_flag7;
            exception_type <= exception_type0 | exception_type1 | exception_type2 | exception_type3 |
                              exception_type4 | exception_type5 | exception_type6 | exception_type7;        
        end
    end

    // 输出赋值
    assign Z0_o = Z_reg0;
    assign Z1_o = Z_reg1;
    assign Z2_o = Z_reg2;
    assign Z3_o = Z_reg3;
    assign Z4_o = Z_reg4;
    assign Z5_o = Z_reg5;
    assign Z6_o = Z_reg6;
    assign Z7_o = Z_reg7;
    assign Z8_o = Z_reg8;
    assign Z9_o = Z_reg9;
    assign Z10_o = Z_reg10;
    assign Z11_o = Z_reg11;
    assign Z12_o = Z_reg12;
    assign Z13_o = Z_reg13;
    assign Z14_o = Z_reg14;
    assign Z15_o = Z_reg15;

    // 状态输出
    assign overflow_o = overflow_reg0 | overflow_reg1 | overflow_reg2 | overflow_reg3 |
                        overflow_reg4 | overflow_reg5 | overflow_reg6 | overflow_reg7;

    assign underflow_o = underflow_reg0 | underflow_reg1 | underflow_reg2 | underflow_reg3 |
                         underflow_reg4 | underflow_reg5 | underflow_reg6 | underflow_reg7;
endmodule
