`timescale 1ns / 1ps

module tb_add_fp32;

    reg clk;
    reg rst_n;
    reg [31:0] a, b;
    wire [31:0] sum;

    add_fp32 uut (
        .clk(clk),
        .rst_n(rst_n),
        .a(a),
        .b(b),
        .sum(sum)
    );

    // 10ns 周期
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("wave_add.vcd");
        $dumpvars(0, tb_add_fp32);

        rst_n = 0; a = 0; b = 0;
        #20;
        @(posedge clk); #1;
        rst_n = 1;

        $display("Time | A (Hex) | B (Hex) | Sum (Hex) | Expected Note");
        
        // --- Case 1: 1.0 + 2.0 = 3.0 ---
        // 1.0 = 3F800000, 2.0 = 40000000, 3.0 = 40400000
        a = 32'h3F800000; b = 32'h40000000;
        @(posedge clk); #1; // Input cycle

        // --- Case 2: 3.0 - 1.0 = 2.0 ---
        // -1.0 = BF800000
        a = 32'h40400000; b = 32'hBF800000;
        @(posedge clk); #1; 

        // --- Case 3: 0.5 + 0.25 = 0.75 ---
        // 0.5 = 3F000000, 0.25 = 3E800000, 0.75 = 3F400000
        a = 32'h3F000000; b = 32'h3E800000;
        @(posedge clk); #1;

        // 等待流水线输出 (Latency = 3)
        // Check Case 1 Result at Cycle 3+1
        @(posedge clk); #1; 
        $display("%4t | %h | %h | %h | Case 1 Output (Exp: 40400000)", $time, a, b, sum);

        // Check Case 2
        @(posedge clk); #1;
        $display("%4t | %h | %h | %h | Case 2 Output (Exp: 40000000)", $time, a, b, sum);

        // Check Case 3
        @(posedge clk); #1;
        $display("%4t | %h | %h | %h | Case 3 Output (Exp: 3F400000)", $time, a, b, sum);

        $finish;
    end

endmodule