`timescale 1ns / 1ps

module tb_mul_int4;

    // Inputs
    reg clk;
    reg rst_n;
    reg valid_in;
    reg signed [3:0] int4_in; // 注意这里是 [3:0]
    reg [15:0] fp16_in;

    // Outputs
    wire valid_out;
    wire [15:0] fp16_out;

    // 实例化 UUT
    mul_int4_fp16_pipe uut (
        .clk(clk),
        .rst_n(rst_n),
        .valid_in(valid_in),
        .int4_in(int4_in),
        .fp16_in(fp16_in),
        .valid_out(valid_out),
        .fp16_out(fp16_out)
    );

    // 时钟生成 (100MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // 波形
    initial begin
        $dumpfile("wave_int4.vcd");
        $dumpvars(0, tb_mul_int4);
    end

    // 驱动任务
    task drive_input;
        input signed [3:0] i4;
        input [15:0] f16;
        begin
            @(posedge clk);
            valid_in <= 1;
            int4_in  <= i4;
            fp16_in  <= f16;
        end
    endtask

    task reset_system;
        begin
            valid_in <= 0;
            int4_in <= 0;
            fp16_in <= 0;
            rst_n <= 1;
            #20; rst_n <= 0; #20; rst_n <= 1; #20;
        end
    endtask

    // 测试流程
    initial begin
        reset_system();
        $display("=== INT4 Sim Start ===");

        // 1. Case: 1 * 1.5 (0x3E00) = 1.5 (0x3E00)
        drive_input(4'd1, 16'h3E00); 

        // 2. Case: 2 * 1.5 = 3.0 (0x4200)
        drive_input(4'd2, 16'h3E00);

        // 3. Case: -2 * 2.0 (0x4000) = -4.0 (0xC400)
        // 4.0 = 1.0 * 2^2. Exp=15+2=17(10001). Sign=1. -> 1_10001_00000..
        drive_input(-4'd2, 16'h4000);

        // 4. Case: -8 (Max Neg) * 1.0 (0x3C00) = -8.0 (0xC800)
        // 8.0 = 1.0 * 2^3. Exp=15+3=18(10010). -> 1_10010_00000..
        drive_input(-4'd8, 16'h3C00);

        // 5. Case: 0 * 1.0 = 0
        drive_input(4'd0, 16'h3C00);
        
        // 6. Case: 7 (Max Pos) * 2.0 = 14.0
        // 14.0 = 1.75 * 8 = 1.11 * 2^3. 
        // Exp=18. Man=11000...
        // Hex predict: 18=10010. 0_10010_1100000000 = 0x4B00
        drive_input(4'd7, 16'h4000);

        // End inputs
        @(posedge clk);
        valid_in <= 0;

        #100;
        $display("=== INT4 Sim End ===");
        $finish;
    end

    // Monitor
    always @(posedge clk) begin
        if (valid_out) begin
            $display("Time %t: Valid Output! Hex Result = %h", $time, fp16_out);
        end
    end

endmodule