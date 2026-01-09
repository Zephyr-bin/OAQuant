`timescale 1ns/1ps

module tb_systolic_array;

    // =======================================================
    // 1. 参数定义 (必须与 RTL 保持一致)
    // =======================================================
    parameter ROWS       = 32;
    parameter COLS       = 32;
    parameter DATA_WIDTH = 8;
    parameter ACC_WIDTH  = 32;
    
    // =======================================================
    // 2. 信号定义
    // =======================================================
    reg clk;
    reg rst_n;
    
    // 控制信号
    reg load_weight_en;
    reg [4:0] load_row_addr; // log2(32) = 5
    reg [ROWS*DATA_WIDTH-1:0] weight_row_in;
    
    // 数据流信号
    reg [ROWS*DATA_WIDTH-1:0] dut_in_a_flat;
    wire [COLS*ACC_WIDTH-1:0] dut_out_sum_flat;

    // TB 内部存储矩阵 (用于生成激励和对比结果)
    reg signed [DATA_WIDTH-1:0] w_matrix_tb [0:ROWS-1][0:COLS-1];
    reg signed [DATA_WIDTH-1:0] a_matrix_tb [0:ROWS-1][0:COLS-1];
    reg signed [DATA_WIDTH-1:0] current_input_row [0:ROWS-1];
    
    // 黄金模型结果 (软件计算的参考值)
    reg signed [ACC_WIDTH-1:0] golden_sum [0:COLS-1]; // 只存储最终的一行累加和结果用于对比
    // 注意：全尺寸黄金结果矩阵太大，这里我们在仿真最后阶段按列对比

    // =======================================================
    // 3. 实例化 32x32 DUT
    // =======================================================
    systolic_array_32x32 #(
        .ROWS(ROWS),
        .COLS(COLS),
        .DATA_WIDTH(DATA_WIDTH),
        .ACC_WIDTH(ACC_WIDTH)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .load_weight_en(load_weight_en),
        .load_row_addr(load_row_addr),
        .weight_row_in(weight_row_in),
        .in_a_row_flat(dut_in_a_flat),
        .out_sum_col_flat(dut_out_sum_flat)
    );

    // 时钟生成 (10ns 周期)
    always #5 clk = ~clk;

    // 波形导出
    initial begin
        $dumpfile("systolic_32x32.vcd");
        $dumpvars(0, tb_systolic_array);
    end

    // =======================================================
    // 4. 辅助逻辑: 将 current_input_row 数组打包成 flat 信号
    // =======================================================
    integer r, c, k;
    always @(*) begin
        dut_in_a_flat = 0;
        for (r = 0; r < ROWS; r = r + 1) begin
            dut_in_a_flat[(r*DATA_WIDTH) +: DATA_WIDTH] = current_input_row[r];
        end
    end

    // =======================================================
    // 5. 主测试流程
    // =======================================================
    initial begin
        // --- 初始化 ---
        clk = 0;
        rst_n = 0;
        load_weight_en = 0;
        load_row_addr = 0;
        weight_row_in = 0;
        for(r=0; r<ROWS; r=r+1) current_input_row[r] = 0;

        // --- 1. 初始化矩阵数值 ---
        // 为了避免溢出，取模 100 或者更小的数
        $display("[TB] Generating Random Matrices...");
        for(r=0; r<ROWS; r=r+1) begin
            for(c=0; c<COLS; c=c+1) begin
                w_matrix_tb[r][c] = (r + c) % 128; // 简单的测试数据
                a_matrix_tb[r][c] = (r * c) % 128; 
            end
        end

        #20 rst_n = 1;

        // --- 2. 加载权重 (Load Weights) ---
        $display("[TB] Loading Weights into Array...");
        for (r = 0; r < ROWS; r = r + 1) begin
            @(posedge clk);
            load_weight_en = 1;
            load_row_addr = r[4:0];
            
            // 构造这一行的权重数据
            for (c = 0; c < COLS; c = c + 1) begin
                weight_row_in[(c*DATA_WIDTH) +: DATA_WIDTH] = w_matrix_tb[r][c];
            end
            #1; // 等待数据稳定
        end
        
        @(posedge clk);
        load_weight_en = 0; 

        // --- 3. 注入数据 (Streaming Inputs with Skew) ---
        $display("[TB] Streaming Inputs...");
        
        // 总共需要的周期数 = 阵列行数 + 输入数据长度 + 冲刷流水线
        // 输入数据长度为 COLS (实际上我们只输了一方阵，所以也是32)
        // 阶梯状输入，最后一行开始的时间是 t=ROWS-1，结束时间是 t=ROWS-1+COLS
        // 之后还要等数据流到底部，需要额外 ROWS 个周期
        for (k = 0; k < (ROWS + COLS + ROWS + 10); k = k + 1) begin
            @(posedge clk);
            #1; 

            for (r = 0; r < ROWS; r = r + 1) begin
                // Skew 逻辑: 第 r 行的数据在时刻 t = r 开始进入
                // 有效数据窗口: [r, r + COLS)
                if (k >= r && k < r + COLS) begin
                    current_input_row[r] = a_matrix_tb[r][k - r];
                end else begin
                    current_input_row[r] = 0;
                end
            end
        end

        // --- 4. 自动对比结果 (Self-Checking) ---
        $display("[TB] Checking Results...");
        check_results();

        $finish;
    end

   // =======================================================
    // 6. 结果对比任务 (Golden Model)
    // =======================================================
    task check_results;
        integer err_cnt;
        reg signed [ACC_WIDTH-1:0] hw_result;
        reg signed [ACC_WIDTH-1:0] sw_result;
        integer i, j;
        
        // [修复] 将变量声明移到这里
        integer row_sum_a; 
        
        begin
            err_cnt = 0;
            
            for (c = 0; c < COLS; c = c + 1) begin
                sw_result = 0;
                for (r = 0; r < ROWS; r = r + 1) begin
                    // [修复] 这里不要声明，直接使用
                    row_sum_a = 0;
                    
                    for (k = 0; k < COLS; k = k + 1) begin
                        row_sum_a = row_sum_a + a_matrix_tb[r][k];
                    end
                    sw_result = sw_result + (row_sum_a * w_matrix_tb[r][c]);
                end
                
                // 获取硬件结果
                hw_result = dut_out_sum_flat[(c*ACC_WIDTH) +: ACC_WIDTH];
                
                if (sw_result !== hw_result) begin
                    $display("ERROR at Col %0d: HW=%0d, SW=%0d", c, hw_result, sw_result);
                    err_cnt = err_cnt + 1;
                end
            end

            if (err_cnt == 0) begin
                $display("========================================");
                $display("   TEST PASSED: 32x32 Matrix Check OK   ");
                $display("========================================");
            end else begin
                $display("========================================");
                $display("   TEST FAILED: Found %0d Mismatches    ", err_cnt);
                $display("========================================");
            end
        end
    endtask

endmodule