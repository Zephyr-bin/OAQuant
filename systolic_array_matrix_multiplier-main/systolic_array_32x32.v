`timescale 1ns/1ps

module systolic_array_32x32 #(
    parameter ROWS       = 32,  // 阵列行数
    parameter COLS       = 32,  // 阵列列数
    parameter DATA_WIDTH = 8,   // 数据/权重位宽
    parameter ACC_WIDTH  = 32   // 累加器位宽
)(
    input wire clk,
    input wire rst_n,
    
    // --- 权重加载接口 ---
    input wire load_weight_en,           // 全局加载使能
    input wire [4:0] load_row_addr,      // 行地址 (0~31), log2(32)=5
    input wire [ROWS*DATA_WIDTH-1:0] weight_row_in, // 32个PE x 8bit = 256位
    
    // --- 数据流接口 ---
    input wire [ROWS*DATA_WIDTH-1:0] in_a_row_flat, // 32行输入 = 256位
    output wire [COLS*ACC_WIDTH-1:0] out_sum_col_flat // 32列输出 = 768位
);

    // =======================================================
    // 1. 内部连线定义 (使用二维数组简化管理)
    // =======================================================
    
    // 水平连线: [行][列+1]
    // h_wire[r][0] 是输入，h_wire[r][c+1] 是 PE(r,c) 的输出
    wire signed [DATA_WIDTH-1:0] h_wire [0:ROWS-1][0:COLS];
    
    // 垂直连线: [行+1][列]
    // v_wire[0][c] 是输入(固定为0)，v_wire[r+1][c] 是 PE(r,c) 的输出
    wire signed [ACC_WIDTH-1:0]  v_wire [0:ROWS][0:COLS-1];

    // 行加载使能信号
    wire [ROWS-1:0] row_load_enable;

    // =======================================================
    // 2. 接口解包与默认值连接
    // =======================================================
    
    genvar r, c;
    generate
        // --- A. 生成行加载使能 (地址译码) ---
        for (r = 0; r < ROWS; r = r + 1) begin : gen_row_ctrl
            assign row_load_enable[r] = load_weight_en && (load_row_addr == r[4:0]);
        end

        // --- B. 连接左侧输入数据 (解包) ---
        for (r = 0; r < ROWS; r = r + 1) begin : gen_input_map
            // in_a_row_flat 的低位对应第0行
            assign h_wire[r][0] = in_a_row_flat[(r * DATA_WIDTH) +: DATA_WIDTH];
        end

        // --- C. 连接顶部输入 Partial Sum (固定接0) ---
        for (c = 0; c < COLS; c = c + 1) begin : gen_zero_map
            assign v_wire[0][c] = {ACC_WIDTH{1'b0}};
        end

        // --- D. 连接底部输出数据 (打包) ---
        for (c = 0; c < COLS; c = c + 1) begin : gen_output_map
            // out_sum_col_flat 的低位对应第0列
            assign out_sum_col_flat[(c * ACC_WIDTH) +: ACC_WIDTH] = v_wire[ROWS][c];
        end
    endgenerate

    // =======================================================
    // 3. PE 阵列例化 (使用 generate 自动生成 32x32 结构)
    // 
    // =======================================================
    generate
        for (r = 0; r < ROWS; r = r + 1) begin : ROW_LOOP
            for (c = 0; c < COLS; c = c + 1) begin : COL_LOOP
                
                mac_pe u_pe (
                    .clk            (clk),
                    .rst_n          (rst_n),
                    
                    // 权重加载控制
                    .load_weight_en (row_load_enable[r]),
                    // 权重切片: 取出对应列的 8bit 权重
                    .weight_in      (weight_row_in[(c * DATA_WIDTH) +: DATA_WIDTH]),
                    
                    // 水平数据流
                    .in_a           (h_wire[r][c]),   // 来自左侧
                    .out_a          (h_wire[r][c+1]), // 传给右侧
                    
                    // 垂直累加流
                    .in_sum         (v_wire[r][c]),   // 来自上方
                    .out_sum        (v_wire[r+1][c])  // 传给下方
                );
                
            end
        end
    endgenerate

endmodule