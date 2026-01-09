`timescale 1ns/1ps

module mac_pe (
    input wire clk,
    input wire rst_n,
    input wire load_weight_en,
    input wire signed [7:0] weight_in, 
    
    // 水平方向：输入数据流
    input wire signed [7:0] in_a,      
    output reg signed [7:0] out_a,     
    
    // 垂直方向：累加和流
    input wire signed [31:0] in_sum,  
    output reg signed [31:0] out_sum  
);

    reg signed [7:0] weight_reg;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            weight_reg <= 8'd0;
            out_a <= 8'd0;
            out_sum <= 32'd0;
        end else begin
            // 权重加载模式
            if (load_weight_en) begin
                weight_reg <= weight_in;
            end 
            // 计算模式
            else begin
                out_a <= in_a;
                // MAC: Sum = Sum + (A * W)
                out_sum <= in_sum + (in_a[3:0] * weight_reg[3:0]) << (in_a[7:4] + weight_reg[7:4]);
            end
        end
    end

endmodule