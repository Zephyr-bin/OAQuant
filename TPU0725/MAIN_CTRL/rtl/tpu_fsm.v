module tpu_fsm(
    input clk,
    input rst_n,

    //from config register
    input start_i,            
    input [2:0] precision_i,
    input [1:0] matrix_dim_i,
    input mixed_precision_i,
    input [31:0] addr_a_i,
    input [31:0] addr_b_i,
    input [31:0] addr_c_i,
    input [31:0] addr_mask_i,
    input [0:0]  is_sparse_i,
    input [31:0] addr_out_i,

    //from dma_controller
    input src_finish_i,
    input res_finish_i,

    //to dma_controller
    output reg dma_trans_start_r,
    output reg [31:0] cfg_addr_a_r,
    output reg [31:0] cfg_addr_b_r,
    output reg [31:0] cfg_addr_c_r,
    output reg [31:0] cfg_addr_out_r,
    output reg mixed_precision_r,
    output reg [31:0] cfg_addr_mask_r,
    output reg [1:0] cfg_matrix_dim_r,
    //to sto controller
    output reg sto_start_r,
    output reg sto_valid_r,

    //to config register
    output reg clear_r,

    //to both dma_controller and sto controller
    output reg [2:0] cfg_precision_r,    //also to pe
    output reg [5:0] cfg_matrix_a_row_r,
    output reg cfg_is_sparse_r,
    output reg cfg_matrix_c_col_r,
    output reg [5:0] cfg_matrix_b_row_r,

    //tpu finish signal
    output reg tpu_finish_r
);
    localparam IDLE = 3'b000;
    localparam DECODE = 3'b001;
    localparam CAL = 3'b010;
    localparam FINISH = 3'b100;

    reg [2:0] state, next_state;

    always @(posedge clk or negedge rst_n) 
    begin
        if (!rst_n) 
        begin
            state <= IDLE;
        end 
        else 
        begin
            state <= next_state;
        end
    end

    always @(*)
    begin
        case (state)
            IDLE: 
            begin
                if (start_i) 
                begin
                    next_state = DECODE;
                end 
                else 
                begin
                    next_state = IDLE;
                end
            end

            DECODE: 
            begin
                if (src_finish_i) 
                begin
                    next_state = CAL;
                end 
                else 
                begin
                    next_state = DECODE;
                end
            end

            CAL: 
            begin
                if (res_finish_i) 
                begin
                    next_state = FINISH;
                end 
                else 
                begin
                    next_state = CAL;
                end
            end

            FINISH: 
            begin
                if (start_i) 
                begin
                    next_state = DECODE;
                end 
                else 
                begin
                    next_state = IDLE;
                end
            end

            default: next_state = IDLE;
        endcase
    end

    //decode the configuration 
    always @(posedge clk or negedge rst_n)
    begin
        if(~rst_n)
        begin
            cfg_precision_r <= 3'b0;
            cfg_matrix_a_row_r <= 6'b0;
            cfg_matrix_c_col_r <= 1'b0;
            cfg_matrix_b_row_r <= 6'b0;
            cfg_addr_a_r <= 32'b0;
            cfg_addr_b_r <= 32'b0;
            cfg_addr_c_r <= 32'b0;
            cfg_addr_mask_r <= 32'b0;
	    cfg_is_sparse_r <= 'b0;
            cfg_addr_out_r <= 32'b0;
            mixed_precision_r <= 1'b0;
        end
        else if (state == IDLE && next_state == DECODE)
        begin
            cfg_precision_r <= precision_i;
            mixed_precision_r <= mixed_precision_i;
            cfg_addr_a_r <= addr_a_i;
            cfg_addr_b_r <= addr_b_i;
            cfg_addr_c_r <= addr_c_i;
            cfg_addr_out_r <= addr_out_i;
            cfg_matrix_dim_r <= matrix_dim_i;
            cfg_addr_mask_r <= addr_mask_i;
	    cfg_is_sparse_r <= is_sparse_i;
	    cfg_matrix_c_col_r <= (matrix_dim_i == 2'b10) && (precision_i == 3'b001 || precision_i == 3'b011);
            case(matrix_dim_i)
                2'b00: begin
                    cfg_matrix_a_row_r <= 6'd8;
                    cfg_matrix_b_row_r <= 6'd32;
                end
                2'b01: begin
                    cfg_matrix_a_row_r <= 6'd16;
                    cfg_matrix_b_row_r <= 6'd16;
                end
                2'b10: begin
                    cfg_matrix_a_row_r <= 6'd32;
                    cfg_matrix_b_row_r <= 6'd8;
                end
                default: begin
                    cfg_matrix_a_row_r <= 6'd0;
                    cfg_matrix_b_row_r <= 6'd0;
                end
            endcase
        end
    end

    //start dma transfer
    always @(posedge clk or negedge rst_n)
    begin
        if(~rst_n)
        begin
            dma_trans_start_r <= 1'b0;
        end
        else if(dma_trans_start_r)
        begin
            dma_trans_start_r <= 1'b0;
        end
        else if (state == IDLE && next_state == DECODE)
        begin
            dma_trans_start_r <= 1'b1;
        end
    end

    //after configuration decoded, clear the config register
    always @(posedge clk or negedge rst_n) 
    begin
        if(~rst_n)
        begin
            clear_r <= 1'b0;
        end
        else if (clear_r)
        begin
            clear_r <= 1'b0;
        end
        else if (state == DECODE && next_state == CAL)
        begin
            clear_r <= 1'b1;
        end    
    end

    //start sto controller
    always @(posedge clk or negedge rst_n)
    begin
        if(~rst_n)
        begin
            sto_start_r <= 1'b0;
        end
        else if (sto_start_r)
        begin
            sto_start_r <= 1'b0;
        end
        else if (state == DECODE && next_state == CAL)
        begin
            sto_start_r <= 1'b1;
        end       
    end

    //sto valid signal
    always @(posedge clk or negedge rst_n) 
    begin
        if(~rst_n)    
        begin
            sto_valid_r <= 1'b0;
        end
        else if (next_state == IDLE || next_state == FINISH)
        begin
            sto_valid_r <= 1'b0;
        end
        else
        begin
            sto_valid_r <= 1'b1;
        end
    end
    //tpu finish signal
    always @(posedge clk or negedge rst_n)
    begin
        if(~rst_n)
        begin
            tpu_finish_r <= 1'b0;
        end
        else if (tpu_finish_r)
        begin
            tpu_finish_r <= 1'b0;
        end
        else if (next_state == FINISH)
        begin
            tpu_finish_r <= 1'b1;
        end
    end
endmodule
