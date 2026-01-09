module mac_top (
    input clk,                // 时钟信号
    input rst_n,              // 复位信号，低电平有效
    input [31:0] A_i,         // 第一个乘数
    input [31:0] B_i,         // 第二个乘数
    input valid_i,            // 输入有效信号
    input mac_start_i,
    input start_i,           // 启动信号
    input [4:0] mode_i,       // 操作模式: 00001:fp32, 00010:fp16, 00100:int8, 01000:bf16, 10000:int4
    input clear_acc_i,          // 清除累加器信号
    output [255:0] result_o,  // MAC结果输出
    output valid_o            // 输出有效信号
);

    // 内部信号定义
    wire [63:0] mul_result;   // 乘法器结果
    wire mul_valid;           // 乘法结果有效
    
    // 寄存器定义
    reg [255:0] acc_results;  // 累加结果寄存 (最多8个32位结果)
    reg acc_valid;            // 累加结果有效信号
    wire [4:0] mode_pipe;      // 流水线中的模式
    wire mac_start_mul_o; 
    // 第一级到第三级：乘法计算 (使用MUL_top)
    MUL_top multiplier (
        .clk(clk),
        .rst_n(rst_n),
        .A_i(A_i),
        .B_i(B_i),
        .valid_i(valid_i),
        .mode_i(mode_i),
        .mac_start_i(mac_start_i),
        .result_o(mul_result),
        .mode_reg_r2(mode_pipe),
        .mac_start_o(mac_start_mul_o),
        .valid_o(mul_valid)
    );
    // 第四级：累加器计算
    // 基础加法器 - 用于处理主要的累加操作
    reg  [63:0] mul_res;
    wire [31:0] add_result1, add_result_int1;
    wire [31:0] add_result2, add_result_int2;
    wire [19:0] add_result3;
    wire [19:0] add_result4;
    wire [11:0] add_result5;
    wire [11:0] add_result6;
    wire overflow1, underflow1;
    wire overflow2, underflow2;
    reg [3:0]counter;
    reg en_counter1;
    reg clear_acc, clear_acc_reg;  // Register to track clear_acc signal
    reg clear_acc_r1, clear_acc_r2, clear_acc_r3;  // Registers to track clear_acc signal
    reg addition_valid1;
    wire addition_valid_o;

    always @(posedge clk or negedge rst_n)
    begin
        if(~rst_n)
        begin
            en_counter1 <= 1'b0;
        end
        else if(start_i || (addition_valid1 && ~clear_acc_reg))
        begin
            en_counter1 <= 1'b0;
        end
        else if(clear_acc)
        begin
            en_counter1 <= 1'b1;	
        end
    end
    always @(posedge clk or negedge rst_n)
    begin
        if(~rst_n)
        begin
            counter <= 4'b0;  // 清零计数器
        end
        else if (clear_acc) begin
            counter <= 4'b0;  // 重置计数器
        end
        else if (en_counter1)
        begin
            counter <= counter + 1'b1;  // 计数器递增
        end
    end

    always @(*)
    begin
      case(mode_pipe)
        5'b00100: mul_res = {{16{mul_result[31]}},mul_result[31:16],{16{mul_result[15]}},mul_result[15:0]}; // int8
        5'b10000: mul_res = {{4{mul_result[31]}},mul_result[31:24],{12{mul_result[23]}},mul_result[23:16],{4{mul_result[15]}},mul_result[15:8],{12{mul_result[7]}},mul_result[7:0]}; // int4
        default:  mul_res = mul_result; // 默认值
      endcase
    end

    wire [31:0] input_b1, input_b2;
    assign input_b1 = mode_pipe[4] ? {acc_results[43:32],acc_results[19:0]} : acc_results[31:0]; // 选择当前累加值
    assign input_b2 = mode_pipe[4] ? {acc_results[107:96],acc_results[83:64]} : acc_results[63:32]; // 选择当前累加值
    adder_fp32 adder1 (
        .clk(clk),
        .rst_n(rst_n),
        .input_a(mul_res[31:0]),   // 乘法结果低32位
        .input_b(input_b1),  // 当前累加值
        .mode_i(mode_pipe),
        .output_z(add_result1),
        .output_z_int(add_result_int1),
    	.valid_i(1'b1),
	.valid_o(),
        .overflow(overflow1),
        .underflow(underflow1)
    );
    adder_fp32 adder2 (
        .clk(clk),
        .rst_n(rst_n),        
        .input_a(mul_res[63:32]),  
        .input_b(input_b2),  // 当前累加值
        .mode_i(mode_pipe),
        .output_z(add_result2),
    	.valid_i(1'b1),
	.valid_o(),
        .output_z_int(add_result_int2),
        .overflow(overflow2),
        .underflow(underflow2)
    );
    wire [19:0] input_b3;
    assign input_b3 = mode_pipe[4] ? acc_results[147:128] : acc_results[83:64]; // 选择当前累加值
    CLA_adder20 adder3 (
        .ADD20_A   (({{4{mul_result[47]}},mul_result[47:32]} & {20{mode_pipe[2]}}) | ({{12{mul_result[39]}},mul_result[39:32]} & {20{mode_pipe[4]}})),
        .ADD20_B   (input_b3),
        .ADD20_CIN (1'b0),
        .ADD20_OUT (add_result3),
        .ADD20_COUT()
    );
    wire [19:0] input_b4;
    assign input_b4 = mode_pipe[4] ? acc_results[179:160] : acc_results[115:96]; // 选择当前累加值
    CLA_adder20 adder4 (
        .ADD20_A   ({{{4{mul_result[63]}},mul_result[63:48]} & {20{mode_pipe[2]}}} | ({{{12{mul_result[47]}}, mul_result[47:40]} & {20{mode_pipe[4]}}})),
        .ADD20_B   (input_b4),
        .ADD20_CIN (1'b0),
        .ADD20_OUT (add_result4),
        .ADD20_COUT()
    );    
    CLA_adder12 adder5 (
        .ADD12_A   ({{4{mul_result[55]}},mul_result[55:48]}),
        .ADD12_B   (acc_results[203:192]),
        .ADD12_CIN (1'b0),
        .ADD12_OUT (add_result5),
        .ADD12_COUT()
    );
    CLA_adder12 adder6 (
        .ADD12_A   ({{4{mul_result[63]}},mul_result[63:56]}),
        .ADD12_B   (acc_results[235:224]),
        .ADD12_CIN (1'b0),
        .ADD12_OUT (add_result6),
        .ADD12_COUT()
    );    
    // Register to track clear_acc signal
    always @(posedge clk or negedge rst_n)
    begin
        if(~rst_n)
        begin
            clear_acc_r1 <= 1'b0;  // Clear the tracking register
            clear_acc_r2 <= 1'b0;  // Clear the tracking register
	        clear_acc_r3 <= 1'b0;
            clear_acc    <= 1'b0;  // Clear the tracking register
            clear_acc_reg <= 1'b0;  // Clear the tracking register
        end
        else
        begin
            clear_acc_r1 <= clear_acc_i;  // Register clear_acc signal
            clear_acc_r2 <= clear_acc_r1;  // Register clear_acc signal
	        clear_acc_r3 <= clear_acc_r2;
            clear_acc    <= clear_acc_r3;  // Register clear_acc signal
            clear_acc_reg <= clear_acc;  // Register clear_acc signal
        end
    end
/*
    reg [127:0] int8_case;
    always @(*)
    begin
	case(counter & {4{en_counter1}})
	    4'h0:int8_case = 128'b0;
	    4'h1,4'h2,4'h3:int8_case = {{12{add_result4[19]}},add_result4, {12{add_result3[19]}},add_result3,64'b0};
	    default:int8_case = {{12{add_result4[19]}},add_result4, {12{add_result3[19]}},add_result3,add_result_int2,add_result_int1}; // int8
	endcase
    end
*/
    // Accumulator results register update
    always @(posedge clk or negedge rst_n)
    begin
        if(~rst_n)
        begin
            acc_results <= 256'b0;  // Clear accumulator
        end
	else if(start_i || ~(mul_valid | mode_pipe[4])) 
	begin
	    acc_results <= 256'b0;
	end
	else if((counter < 4'd4) && en_counter1)
	begin
	    //acc_results[63:0] <= 'd0;
	    if(counter == 4'd0)
	    	acc_results[127:0] <= 'b0;
	    else 
	        acc_results[127:0] <= {{12{add_result4[19]}},add_result4, {12{add_result3[19]}},add_result3,64'b0};
	end
        else 
        begin
            //if ((clear_acc_reg) & (~mode_pipe[4]))
            //begin
            //    case(mode_pipe)
            //        5'b00100: acc_results <= {128'b0,{16{mul_result[63]}},mul_result[63:48],{16{mul_result[47]}},mul_result[47:32],{16{mul_result[31]}},mul_result[31:16],{16{mul_result[15]}},mul_result[15:0]}; // int8
            //        5'b10000: acc_results <= { {{24{mul_result[63]}}, mul_result[63:56]}, {{24{mul_result[55]}}, mul_result[55:48]}, {{24{mul_result[47]}}, mul_result[47:40]}, {{24{mul_result[39]}}, mul_result[39:32]}, {{24{mul_result[31]}}, mul_result[31:24]}, {{24{mul_result[23]}}, mul_result[23:16]}, {{24{mul_result[15]}}, mul_result[15:8]}, {{24{mul_result[7]}}, mul_result[7:0]} }; // int4
            //        default:  acc_results <= {128'b0,mul_result}; // 默认值
            //    endcase
            //end
            if (mul_valid)       // Multiplication result valid
            begin
                // Accumulator update logic
                case(mode_pipe)
                    5'b00100: acc_results[127:0] <= {{12{add_result4[19]}},add_result4, {12{add_result3[19]}},add_result3,add_result_int2,add_result_int1}; // int8
                    5'b10000: acc_results[127:0] <= {{20{add_result_int2[31]}},add_result_int2[31:20],{20{add_result_int2[11]}},add_result_int2[11:0],{20{add_result_int1[31]}},add_result_int1[31:20],{20{add_result_int1[11]}},add_result_int1[11:0]}; // int4
                    default:  acc_results[127:0] <= {64'b0,add_result2, add_result1}; // 默认值
                endcase
                acc_results[255:128] <= {{20{add_result6[11]}},add_result6,{20{add_result5[11]}},add_result5,{20{add_result4[11]}},add_result4[11:0],{20{add_result3[11]}},add_result3[11:0]};    
            end
        end
    end
    reg [63:0] counter15;
    reg [63:0] counter16;
    reg [63:0] counter17;
    wire [31:0] addtion_adder_result1;
    wire [31:0] addtion_adder_result2;
    wire [31:0] addtion_adder_result_int1;
    wire [31:0] addtion_adder_result_int2;
    reg [63:0] fp32_result_1;
    reg [63:0] fp32_result_2;

    always @(*)
    begin
	 case(mode_pipe)
                    5'b00100: fp32_result_1 = {add_result_int2,add_result_int1}; // int8
                    5'b10000: fp32_result_1 = {add_result_int2[31:20],{8{add_result_int2[11]}},add_result_int2[11:0],add_result_int1[31:20],{8{add_result_int1[11]}},add_result_int1[11:0]}; // int4
                    default:  fp32_result_1 = {add_result2, add_result1}; // 默认值
                endcase
    end
    always @(*)
    begin
	 case(mode_pipe)
                    5'b00100: fp32_result_2 = {addtion_adder_result_int2,addtion_adder_result_int1}; // int8
                    5'b10000: fp32_result_2 = {addtion_adder_result_int2[31:20],{8{addtion_adder_result_int2[11]}},addtion_adder_result_int2[11:0],addtion_adder_result_int1[31:20],{8{addtion_adder_result_int1[11]}},addtion_adder_result_int1[11:0]};
                    default:  fp32_result_2 = {addtion_adder_result2, addtion_adder_result1}; // 默认值
                endcase
    end


    always @(posedge clk or negedge rst_n) begin
        if(~rst_n) begin
            counter15 <= 'b0; 
        end
        //else if(counter==4'd8) begin
        //    counter15 <= 0;  // Increment counter
        //end
        else if ((counter==4'd0 && en_counter1) || counter==4'd2) begin
            counter15 <= fp32_result_1; 
        end
        else if(counter == 4'd5)
        begin
            counter15 <= fp32_result_2;
        end
    end
    always @(posedge clk or negedge rst_n) begin
        if(~rst_n) begin
            counter16 <= 'b0; 
        end
        //else if(counter==4'd8) begin
        //    counter16 <= 0;  // Increment counter
        //end
        else if (counter==4'd1 || counter==4'd3) begin
            counter16 <=  fp32_result_1; 
        end
        else if (counter==4'd7) begin
            counter16 <= fp32_result_2; 
	    end
    end
reg addition_valid1;
wire addition_valid_o;
    always @(posedge clk or negedge rst_n) begin
        if(~rst_n) begin
            addition_valid1 <= 'b0; 
        end
        else if(addition_valid1) begin
            addition_valid1 <= 0;  // Increment counter
        end
        else if (counter == 4'd7) begin
            addition_valid1 <=  1'b1; 
        end
    end
 
    adder_fp32 adder_addtion1 (
        .clk(clk),
        .rst_n(rst_n),
        .input_a(counter15[31:0]),   // 乘法结果低32位
        .input_b(counter16[31:0]),  // 当前累加值
        .mode_i(mode_pipe),
    	.valid_i(addition_valid1),
	.valid_o(addition_valid_o),
        .output_z(addtion_adder_result1),
        .output_z_int(addtion_adder_result_int1),
        .overflow(),
        .underflow()
    );
    adder_fp32 adder_addtion2 (
        .clk(clk),
        .rst_n(rst_n),        
        .input_a(counter15[63:32]),  
        .input_b(counter16[63:32]),  // 当前累加值
        .mode_i(mode_pipe),
    	.valid_i(1'b1),
	.valid_o(),
        .output_z(addtion_adder_result2),
        .output_z_int(addtion_adder_result_int2),
        .overflow(),
        .underflow()
    );
    reg [255:0] result_reg;

    always @(posedge clk or negedge rst_n)
    begin
        if(~rst_n)
        begin
            result_reg <= 256'b0;  // Clear result register
        end
        else if (start_i)
        begin
            result_reg <= 256'b0;  // Reset result register
        end
        else if (counter==4'd0 && en_counter1)
        begin
            if(mode_pipe[2])
                result_reg[127:64] <= {{12{add_result4[19]}},add_result4, {12{add_result3[19]}},add_result3};
            result_reg[255:128] <= {{20{add_result6[11]}},add_result6,{20{add_result5[11]}},add_result5,{20{add_result4[11]}},add_result4[11:0],{20{add_result3[11]}},add_result3[11:0]};
        end
        else if (addition_valid_o)
        begin
            case(mode_pipe)
                5'b00100: result_reg[63:0] <= {addtion_adder_result_int2,addtion_adder_result_int1}; // int8
                5'b10000: result_reg[127:0] <=  {{20{addtion_adder_result_int2[31]}},addtion_adder_result_int2[31:20],
            {20{addtion_adder_result_int2[11]}},addtion_adder_result_int2[11:0],{20{addtion_adder_result_int1[31]}},
            addtion_adder_result_int1[31:20],{20{addtion_adder_result_int1[11]}},addtion_adder_result_int1[11:0]}; // int4
                default:  result_reg[63:0] <= {addtion_adder_result2,addtion_adder_result1}; // 默认值
            endcase
        end
        else if (counter==4'd15)
        begin
            result_reg <= 0;
        end
    end
    reg mul_valid_r1;
    reg mul_valid_r2;
    reg mul_valid_r3;
    reg mul_valid_r4;
    reg mul_valid_r5;
    reg mul_valid_r6;
    reg mul_valid_r7;
    always @(posedge clk or negedge rst_n)
    begin
	if(~rst_n)
        begin
	     mul_valid_r1 <= 1'b0;
	     mul_valid_r2 <= 1'b0;
	     mul_valid_r3 <= 1'b0;
	     mul_valid_r4 <= 1'b0;
	     mul_valid_r5 <= 1'b0;
	     mul_valid_r6 <= 1'b0;
	     mul_valid_r7 <= 1'b0;
	end
	else 
	begin
        mul_valid_r1 <= mul_valid;
        mul_valid_r2 <= mul_valid_r1;
        mul_valid_r3 <= mul_valid_r2;
        mul_valid_r4 <= mul_valid_r3;
        mul_valid_r5 <= mul_valid_r4;
        mul_valid_r6 <= mul_valid_r5;
        mul_valid_r7 <= mul_valid_r6;
	end
    end
    always @(posedge clk or negedge rst_n)
    begin
        if(~rst_n)
        begin
            acc_valid <= 1'b0;      // Clear valid signal
        end
        else if (start_i || acc_valid) begin
            acc_valid <= 1'b0;  // Clear valid signal one cycle after clear_acc
        end
        else if(addition_valid_o) begin
            acc_valid <= 1'b1;      // Set valid signal
        end
    end
    // 输出赋值
    assign result_o = result_reg;
    assign valid_o = acc_valid;
    
endmodule
