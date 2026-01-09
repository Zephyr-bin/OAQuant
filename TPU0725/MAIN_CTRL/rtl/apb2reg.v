module apb2reg #(
    parameter ADDR_WIDTH = 8, // APB 地址总线宽度 (需要 >= 5)
    parameter WRITES_PER_GROUP = 6 // 每组配置需要的写入次数
) (
    // APB3 接口
    input                       pclk,
    input                       presetn,
    input      [ADDR_WIDTH-1:0] paddr,
    input                       psel,
    input                       penable,
    input                       pwrite,
    input      [31:0]           pwdata,
    // input      [3:0]            pstrb,     // 包含但为简化起见忽略
    output reg [31:0]           prdata,    // 需要存在，但固定为 0
    output reg                  pready,    // 受状态机和组状态控制
    output                      pslverr,   // 固定为低

    // TPU 核接口
    input                       tpu_clear_config_req, // 来自 TPU 的清除配置请求

    // 配置输出 (至 TPU 核)
    output     [2:0]            cfg_precision,
    output     [1:0]            cfg_matrix_dim,
    output                      cfg_start,      // 启动信号需等到其余配置信息加载完成后才有效
    output                      cfg_mixed_precision,
    output     [31:0]           cfg_addr_a,
    output     [31:0]           cfg_addr_b,
    output     [31:0]           cfg_addr_c,
    output     [31:0]           cfg_addr_mask,
    output                      cfg_is_sparse,
    output     [31:0]           cfg_addr_out
);

    //--------------------------------------------------------------------------
    // 局部参数 - 地址解码, FSM, 组状态
    //--------------------------------------------------------------------------
    localparam REG_SEL_BITS = 5; // 需要 5 bits 对应偏移 0x00 到 0x14
    localparam REG_CTRL_OFFSET     = 5'h00;
    localparam REG_ADDR_A_OFFSET   = 5'h04;
    localparam REG_ADDR_B_OFFSET   = 5'h08;
    localparam REG_ADDR_C_OFFSET   = 5'h0C;
    localparam REG_ADDR_OUT_OFFSET = 5'h10;
    localparam REG_ADDR_MASK_OFFSET= 5'h14;
    // APB FSM 状态编码
    localparam [1:0] APB_IDLE   = 2'b00;
    localparam [1:0] APB_SETUP  = 2'b01;
    localparam [1:0] APB_ACCESS = 2'b10;

    // 配置组加载状态
    localparam CONFIG_GROUP_EMPTY = 1'b0;
    localparam CONFIG_GROUP_LOADED= 1'b1;

    // 写计数器位宽 (能表示 0 到 WRITES_PER_GROUP)
    localparam COUNT_WIDTH = $clog2(WRITES_PER_GROUP + 1);

    // 检查 ADDR_WIDTH
    initial begin
        if (ADDR_WIDTH < REG_SEL_BITS) begin
            $error("ADDR_WIDTH 参数必须 >= %0d", REG_SEL_BITS);
            $finish;
        end
    end

    //--------------------------------------------------------------------------
    // 内部寄存器 - 配置存储
    //--------------------------------------------------------------------------
    reg [2:0]  reg_cfg_precision;
    reg [1:0]  reg_cfg_matrix_dim;
    reg        reg_cfg_start;
    reg        reg_cfg_mixed_precision;
    reg [31:0] reg_cfg_addr_a;
    reg [31:0] reg_cfg_addr_b;
    reg [31:0] reg_cfg_addr_c;
    reg [31:0] reg_cfg_addr_mask;
    reg [31:0] reg_cfg_addr_out;
    reg [0:0] reg_cfg_is_sparse;
    //--------------------------------------------------------------------------
    // 内部信号和状态机
    //--------------------------------------------------------------------------
    reg        clear_req_dly;          // 寄存后的清除请求信号
    reg        group_loaded_flag;      // 标记整个配置组是否已加载
    reg [COUNT_WIDTH-1:0] write_count;// 当前组写入计数器
    reg [1:0]  current_state, next_state; // FSM 状态寄存器

    wire       addr_match;             // 地址匹配信号
    wire [REG_SEL_BITS-1:0] selected_addr_offset; // 用于选择寄存器的地址偏移
    wire       perform_write;          // 实际执行写入操作的信号

    //--------------------------------------------------------------------------
    // 地址解码
    //--------------------------------------------------------------------------
    assign selected_addr_offset = paddr[REG_SEL_BITS-1:0];

    assign addr_match = (selected_addr_offset == REG_CTRL_OFFSET)     ||
                        (selected_addr_offset == REG_ADDR_A_OFFSET)   ||
                        (selected_addr_offset == REG_ADDR_B_OFFSET)   ||
                        (selected_addr_offset == REG_ADDR_C_OFFSET)   ||
                        (selected_addr_offset == REG_ADDR_MASK_OFFSET)||
                        (selected_addr_offset == REG_ADDR_OUT_OFFSET);

    //--------------------------------------------------------------------------
    // APB FSM 状态转换逻辑 (Combinational)
    //--------------------------------------------------------------------------
    always @(*) begin
        // Default assignments
        next_state = current_state; // Keep current state by default
        pready     = 1'b0;         // pready is low by default

        case (current_state)
            APB_IDLE: begin
                if (psel) begin
                    next_state = APB_SETUP;
                end else begin
                    next_state = APB_IDLE;
                end
            end
            APB_SETUP: begin
                if (penable) begin
                    next_state = APB_ACCESS;
                end else begin
                    next_state = APB_IDLE;
                end
            end
            APB_ACCESS: begin
                // In ACCESS state, pready depends on group_loaded_flag
                if (group_loaded_flag == CONFIG_GROUP_EMPTY) begin
                    // Group not yet fully loaded, ready to accept write
                    pready = 1'b1;
                    // Transaction finishes (pready is high), go back to IDLE
                    next_state = APB_IDLE;
                end else begin // group_loaded_flag == CONFIG_GROUP_LOADED
                    // Group is full, stall the bus (pready remains low)
                    pready = 1'b0;
                    // Stay in ACCESS state until config group is cleared
                    if (!psel) begin // Allow exit if deselected
                       next_state = APB_IDLE;
                       pready = 1'b0;
                    end else begin
                       next_state = APB_ACCESS; // Stay stalled
                    end
                end
            end
            default: next_state = APB_IDLE;
        endcase

        // Override: If not selected, always force back to IDLE
        if (!psel) begin
            next_state = APB_IDLE;
            pready = 1'b0;
        end
    end

    //--------------------------------------------------------------------------
    // APB FSM 状态寄存器 (Sequential)
    //--------------------------------------------------------------------------
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            current_state <= APB_IDLE;
        end else begin
            current_state <= next_state;
        end
    end

    //--------------------------------------------------------------------------
    // PREADY 和 PSLVERR 输出
    //--------------------------------------------------------------------------
    // pready is assigned combinatorially in the FSM logic above.
    assign pslverr = 1'b0; // 固定为低

    // PRDATA 逻辑 (固定为 0)
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            prdata <= 32'b0;
        end else begin
             prdata <= 32'b0; // Always drive 0
        end
    end

    //--------------------------------------------------------------------------
    // 配置加载标志位, 写计数器 和 清除逻辑
    //--------------------------------------------------------------------------
    // 寄存（延迟一拍）TPU 的清除请求信号
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            clear_req_dly <= 1'b0;
        end else begin
            clear_req_dly <= tpu_clear_config_req;
        end
    end

    // 更新组加载标志位 和 写计数器
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            group_loaded_flag <= CONFIG_GROUP_EMPTY;
            write_count       <= {COUNT_WIDTH{1'b0}};
        end else if (clear_req_dly) begin
            // 清除操作：复位标志位和计数器
            group_loaded_flag <= CONFIG_GROUP_EMPTY;
            write_count       <= {COUNT_WIDTH{1'b0}};
        end else if (perform_write) begin
            // 成功写入一次 (且组未满)
            if (write_count == WRITES_PER_GROUP - 1) begin
                // 这是本组的最后一次写入
                group_loaded_flag <= CONFIG_GROUP_LOADED; // 标记组已满
                write_count       <= {COUNT_WIDTH{1'b0}}; // 计数器达到最大值 (可选, 或清零)
                                                      // 或 write_count <= {COUNT_WIDTH{1'b0}}; // 写满后清零计数器
            end else begin
                // 写入还未满一组
                write_count <= write_count + 1'b1; // 计数器递增
                // group_loaded_flag 保持 EMPTY
            end
        // 处理 FSM 离开 ACCESS/SETUP 状态但组未写满的情况 (例如 Master 中止传输)
        // 如果状态机从 SETUP 或 ACCESS 意外回到 IDLE 且组未满，则重置计数器
        end //else if ( (current_state == APB_SETUP || current_state == APB_ACCESS) && next_state == APB_IDLE && group_loaded_flag == CONFIG_GROUP_EMPTY && write_count != 0 ) begin
             //write_count <= {COUNT_WIDTH{1'b0}}; // 复位计数器，丢弃不完整的组
        //end
        // else: flag and counter retain their values (e.g., when stalled or idle)
    end

    //--------------------------------------------------------------------------
    // 配置寄存器写入逻辑
    //--------------------------------------------------------------------------
    // 实际的写操作信号：在 ACCESS 状态，pready 为高，是写操作，地址匹配，且当前组未满
    assign perform_write = (current_state == APB_ACCESS) && pready && pwrite && addr_match && (group_loaded_flag == CONFIG_GROUP_EMPTY);

    // 配置寄存器更新 (写入 & 清除)
    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            // 复位状态
            reg_cfg_precision       <= 3'b0;
            reg_cfg_matrix_dim      <= 2'b0;
            reg_cfg_start           <= 1'b0;
            reg_cfg_mixed_precision <= 1'b0;
            reg_cfg_addr_a          <= 32'b0;
            reg_cfg_addr_b          <= 32'b0;
            reg_cfg_addr_c          <= 32'b0;
            reg_cfg_addr_out        <= 32'b0;
            reg_cfg_addr_mask       <= 32'b0;
	    reg_cfg_is_sparse       <= 1'b0;
        end else if (clear_req_dly) begin // 清除操作优先于写入
            // 清除条件
            reg_cfg_precision       <= 3'b0;
            reg_cfg_matrix_dim      <= 2'b0;
            reg_cfg_start           <= 1'b0;
            reg_cfg_mixed_precision <= 1'b0;
            reg_cfg_addr_a          <= 32'b0;
            reg_cfg_addr_b          <= 32'b0;
            reg_cfg_addr_c          <= 32'b0;
            reg_cfg_addr_out        <= 32'b0;
            reg_cfg_addr_mask       <= 32'b0;
	    reg_cfg_is_sparse       <= 1'b0;
        end else if (perform_write) begin // 只有在允许写入时才写入
            // 写入条件
            case (selected_addr_offset)
                REG_CTRL_OFFSET: begin
                    reg_cfg_precision       <= pwdata[2:0];
                    reg_cfg_matrix_dim      <= pwdata[4:3];
                    reg_cfg_start           <= pwdata[5];
                    reg_cfg_mixed_precision <= pwdata[6];
		    reg_cfg_is_sparse       <= pwdata[7];
                end
                REG_ADDR_A_OFFSET:   reg_cfg_addr_a <= pwdata;
                REG_ADDR_B_OFFSET:   reg_cfg_addr_b <= pwdata;
                REG_ADDR_C_OFFSET:   reg_cfg_addr_c <= pwdata;
                REG_ADDR_OUT_OFFSET: reg_cfg_addr_out <= pwdata;
		REG_ADDR_MASK_OFFSET:reg_cfg_addr_mask <= pwdata;
                default: ;
            endcase
        end
        // 如果不清零也不写入，寄存器保持原值
    end

    //--------------------------------------------------------------------------
    // 将内部寄存器值连接到输出端口
    //--------------------------------------------------------------------------
    assign cfg_precision       = reg_cfg_precision;
    assign cfg_matrix_dim      = reg_cfg_matrix_dim;
    assign cfg_start           = reg_cfg_start;
    assign cfg_mixed_precision = reg_cfg_mixed_precision;
    assign cfg_addr_a          = reg_cfg_addr_a;
    assign cfg_addr_b          = reg_cfg_addr_b;
    assign cfg_addr_c          = reg_cfg_addr_c;
    assign cfg_addr_out        = reg_cfg_addr_out;
    assign cfg_addr_mask       = reg_cfg_addr_mask;
    assign cfg_is_sparse       = reg_cfg_is_sparse;
endmodule
