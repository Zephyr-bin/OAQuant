`timescale 1ns / 1ps

module tb_mul_int8;

    // Inputs
    reg clk;
    reg rst_n;
    reg valid_in;
    reg signed [7:0] int8_in;
    reg [15:0] fp16_in;

    // Outputs
    wire valid_out;
    wire [15:0] fp16_out;

    // 实例化被测模块
    // 确保这里的模块名 mul_int8_fp16_pipe 与你的 RTL 文件里的 module 名一致
    mul_int8_fp16_pipe uut (
        .clk(clk),
        .rst_n(rst_n),
        .valid_in(valid_in),
        .int8_in(int8_in),
        .fp16_in(fp16_in),
        .valid_out(valid_out),
        .fp16_out(fp16_out)
    );

    // 时钟生成 (10ns 周期 -> 100MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // 波形输出 (GTKWave)
    initial begin
        $dumpfile("wave_out.vcd");
        $dumpvars(0, tb_mul_int8);
    end

    // 测试任务封装
    task drive_input;
        input signed [7:0] i8;
        input [15:0] f16;
        begin
            @(posedge clk);
            valid_in <= 1;
            int8_in  <= i8;
            fp16_in  <= f16;
        end
    endtask

    task reset_system;
        begin
            valid_in <= 0;
            int8_in <= 0;
            fp16_in <= 0;
            rst_n <= 1;
            #20;
            rst_n <= 0;
            #20;
            rst_n <= 1;
            #20;
        end
    endtask

    // 主测试流程
    initial begin
        reset_system();

        $display("=== Sim Start ===");

        // 1. Case: 1 * 1.5 (0x3E00) = 1.5 (0x3E00)
        drive_input(8'd1, 16'h3E00); 

        // 2. Case: 2 * 1.5 (0x3E00) = 3.0 (0x4200)
        drive_input(8'd2, 16'h3E00);

        // 3. Case: -10 * 2.0 (0x4000) = -20.0 (0xC980)
        drive_input(-8'd10, 16'h4000);

        // 4. Case: 0 * 1.0 = 0
        drive_input(8'd0, 16'h3C00);
        
        // 5. Case: 127 * 1.0 (0x3C00) = 127.0
        // 1.0 = 2^(15-15) * 1.0
        // 127 = 1.984375 * 2^6. Exp = 15+6=21(10101). Man = 0.984375
        drive_input(8'd127, 16'h3C00);

        // 停止输入
        @(posedge clk);
        valid_in <= 0;

        // 等待流水线输出 (至少2个周期)
        #100;
        $display("=== Sim End ===");
        $finish;
    end

    // 简单监控 (修正后：不再访问内部信号，只看接口)
    always @(posedge clk) begin
        if (valid_out) begin
            $display("Time %t: Valid Output! Hex Result = %h", $time, fp16_out);
        end
    end

endmodule