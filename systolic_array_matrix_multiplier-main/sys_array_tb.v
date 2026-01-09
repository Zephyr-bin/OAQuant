`timescale 1ns/1ps

module tb_systolic_array;

    reg clk;
    reg rst_n;
    
    // 控制信号
    reg load_weight_en;
    reg [1:0] load_row_addr;
    reg [31:0] weight_row_in;
    
    // 数据流信号
    // 使用 integer 方便赋值，实际传给 DUT 时会截断为 8bit
    integer val; 
    reg signed [7:0] w_matrix_tb [0:3][0:3]; // 权重矩阵
    reg signed [7:0] a_matrix_tb [0:3][0:3]; // 激活(输入)矩阵
    reg signed [7:0] current_input_row [0:3];
    
    reg [31:0]  dut_in_a_flat;
    wire [95:0] dut_out_sum_flat;

    // 观察用信号
    wire signed [23:0] debug_out_col [0:3];
    assign debug_out_col[0] = dut_out_sum_flat[0  +: 24];
    assign debug_out_col[1] = dut_out_sum_flat[24 +: 24];
    assign debug_out_col[2] = dut_out_sum_flat[48 +: 24];
    assign debug_out_col[3] = dut_out_sum_flat[72 +: 24];

    // 实例化 DUT
    systolic_array_4x4 dut (
        .clk(clk),
        .rst_n(rst_n),
        .load_weight_en(load_weight_en),
        .load_row_addr(load_row_addr),
        .weight_row_in(weight_row_in),
        .in_a_row_flat(dut_in_a_flat),
        .out_sum_col_flat(dut_out_sum_flat)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("systolic.vcd");
        $dumpvars(0, tb_systolic_array);
    end

    integer r, c, k;

    // 组合逻辑打包输入数据
    always @(*) begin
        dut_in_a_flat = 0;
        for (r=0; r<4; r=r+1) begin
            dut_in_a_flat[(r*8) +: 8] = current_input_row[r];
        end
    end

    initial begin
        // --- 初始化 ---
        clk = 0;
        rst_n = 0;
        load_weight_en = 0;
        load_row_addr = 0;
        weight_row_in = 0;
        for(r=0; r<4; r=r+1) current_input_row[r] = 0;

        // ============================================
        // 1. 初始化矩阵数值 (全部设为 1~16)
        // ============================================
        for(r=0; r<4; r=r+1) begin
            for(c=0; c<4; c=c+1) begin
                val = r*4 + c + 1;
                w_matrix_tb[r][c] = val; // 权重: 1,2,3...16
                a_matrix_tb[r][c] = val; // 激活: 1,2,3...16
            end
        end

        #20 rst_n = 1;

        // ===============================================
        // 2. 分行加载权重 (Load Weights)
        // ===============================================
        $display("[TB] Loading Weights (1-16)...");
        
        for (r = 0; r < 4; r = r + 1) begin
            @(posedge clk);
            load_weight_en = 1;
            load_row_addr = r; 
            
            // 构造这一行的权重数据
            weight_row_in = 0;
            for (c = 0; c < 4; c = c + 1) begin
                // 直接从 w_matrix_tb 数组里取值
                weight_row_in[(c*8) +: 8] = w_matrix_tb[r][c];
            end
            
            #1; 
            $display("[TB] Loading Row %0d: %h (Dec: %0d, %0d, %0d, %0d)", 
                     r, weight_row_in, 
                     w_matrix_tb[r][3], w_matrix_tb[r][2], w_matrix_tb[r][1], w_matrix_tb[r][0]);
        end
        
        @(posedge clk);
        load_weight_en = 0; 

        // ===============================================
        // 3. 注入数据 (Data Streaming)
        // ===============================================
        $display("[TB] Streaming Inputs (1-16)...");
        
        // 4x4 + skew，跑个 15 周期足够数据流完
        for (k = 0; k < 15; k = k + 1) begin
            @(posedge clk);
            #1; 

            for (r = 0; r < 4; r = r + 1) begin
                // 阶梯输入逻辑 (Skew)
                if (k >= r && k < r + 4) begin
                    current_input_row[r] = a_matrix_tb[r][k - r];
                end else begin
                    current_input_row[r] = 0;
                end
            end
        end

        #50;
        $display("[TB] Done.");
        $finish;
    end

endmodule