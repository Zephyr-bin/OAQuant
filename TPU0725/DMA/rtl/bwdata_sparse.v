module bwdata_comb (
    input wire clk,
    input wire rst_n,
    input wire dma_trans_valid_i,
    input wire [1:0] pingpang_i,
    input wire [1:0] array_i,
    input wire [255:0] data_i,
    input wire [15:0] mask_i,
    output reg [63:0] bwdata00_o,
    output reg [63:0] bwdata01_o,
    output reg [63:0] bwdata02_o,
    output reg [63:0] bwdata03_o,
    output reg [63:0] bwdata04_o,
    output reg [63:0] bwdata05_o,
    output reg [63:0] bwdata06_o,
    output reg [63:0] bwdata07_o,
    output reg [31:0] bwdata08_o,
    output reg [31:0] bwdata09_o,
    output reg [31:0] bwdata10_o,
    output reg [31:0] bwdata11_o,
    output reg [31:0] bwdata12_o,
    output reg [31:0] bwdata13_o,
    output reg [31:0] bwdata14_o,
    output reg [31:0] bwdata15_o,
    output reg [31:0] bwdata16_o,
    output reg [31:0] bwdata17_o,
    output reg [31:0] bwdata18_o,
    output reg [31:0] bwdata19_o,
    output reg [31:0] bwdata20_o,
    output reg [31:0] bwdata21_o,
    output reg [31:0] bwdata22_o,
    output reg [31:0] bwdata23_o,
    output reg [31:0] bwdata24_o,
    output reg [31:0] bwdata25_o,
    output reg [31:0] bwdata26_o,
    output reg [31:0] bwdata27_o,
    output reg [31:0] bwdata28_o,
    output reg [31:0] bwdata29_o,
    output reg [31:0] bwdata30_o,
    output reg [31:0] bwdata31_o
);

always @(*) begin
    if(!rst_n) begin
        bwdata00_o = 64'b0;
        bwdata01_o = 64'b0;
        bwdata02_o = 64'b0;
        bwdata03_o = 64'b0;
        bwdata04_o = 64'b0;
        bwdata05_o = 64'b0;
        bwdata06_o = 64'b0;
        bwdata07_o = 64'b0;
        bwdata08_o = 32'b0;
        bwdata09_o = 32'b0;
        bwdata10_o = 32'b0;
        bwdata11_o = 32'b0;
        bwdata12_o = 32'b0;
        bwdata13_o = 32'b0;
        bwdata14_o = 32'b0;
        bwdata15_o = 32'b0;
        bwdata16_o = 32'b0;
        bwdata17_o = 32'b0;
        bwdata18_o = 32'b0;
        bwdata19_o = 32'b0;
        bwdata20_o = 32'b0;
        bwdata21_o = 32'b0;
        bwdata22_o = 32'b0;
        bwdata23_o = 32'b0;
        bwdata24_o = 32'b0;
        bwdata25_o = 32'b0;
        bwdata26_o = 32'b0;
        bwdata27_o = 32'b0;
        bwdata28_o = 32'b0;
        bwdata29_o = 32'b0;
        bwdata30_o = 32'b0;
        bwdata31_o = 32'b0;
    end else if(dma_trans_valid_i) begin
        if(pingpang_i == 2'b01) begin
            bwdata16_o = 32'b0;
            bwdata17_o = 32'b0;
            bwdata18_o = 32'b0;
            bwdata19_o = 32'b0;
            bwdata20_o = 32'b0;
            bwdata21_o = 32'b0;
            bwdata22_o = 32'b0;
            bwdata23_o = 32'b0;
            bwdata24_o = 32'b0;
            bwdata25_o = 32'b0;
            bwdata26_o = 32'b0;
            bwdata27_o = 32'b0;
            bwdata28_o = 32'b0;
            bwdata29_o = 32'b0;
            bwdata30_o = 32'b0;
            bwdata31_o = 32'b0;
            if(array_i == 2'b10) begin
                bwdata00_o = (mask_i[0] & mask_i[8]) ?  {data_i[159:128], data_i[31:0]}  : (mask_i[0] ? {32'd0, data_i[31:0]} : (mask_i[8] ? {32'd0, data_i[159:128]} : 64'd0));
                bwdata03_o = (mask_i[3] & mask_i[11]) ? {data_i[191:160], data_i[63:32]} : (mask_i[3] ? {32'd0, data_i[63:32]} : (mask_i[11] ? {32'd0, data_i[191:160]} : 64'd0));
                bwdata04_o = (mask_i[4] & mask_i[12]) ? {data_i[223:192], data_i[95:64]} : (mask_i[4] ? {32'd0, data_i[95:64]} : (mask_i[12] ? {32'd0, data_i[223:192]} : 64'd0));
                bwdata07_o = (mask_i[7] & mask_i[15]) ? {data_i[255:224], data_i[127:96]} : (mask_i[7] ? {32'd0, data_i[127:96]} : (mask_i[15] ? {32'd0, data_i[255:224]} : 64'd0));
                bwdata08_o = 32'b0;
                bwdata09_o = 32'b0;
                bwdata10_o = 32'b0;
                bwdata11_o = 32'b0;
                bwdata12_o = 32'b0;
                bwdata13_o = 32'b0;
                bwdata14_o = 32'b0;
                bwdata15_o = 32'b0;
                if(mask_i[1] & mask_i[9]) begin
                    if(mask_i[0] & mask_i[8]) begin
                        bwdata01_o = {data_i[191:160], data_i[63:32]};
                    end else if(mask_i[0]) begin
                        bwdata01_o = {data_i[159:128], data_i[63:32]};
                    end else if(mask_i[8]) begin
                        bwdata01_o = {data_i[191:160], data_i[31:0]};
                    end else begin
                        bwdata01_o = {data_i[159:128], data_i[31:0]};
                    end
                end else if(mask_i[1]) begin
                    if(mask_i[0]) begin
                        bwdata01_o = {32'd0, data_i[63:32]};
                    end else begin
                        bwdata01_o = {32'd0, data_i[31:0]};
                    end
                end else if(mask_i[9]) begin
                    if(mask_i[8]) begin
                        bwdata01_o = {32'd0, data_i[191:160]};
                    end else begin
                        bwdata01_o = {32'd0, data_i[159:128]};
                    end
                end else begin
                    bwdata01_o = 64'd0;
                end

                if(mask_i[2] & mask_i[10]) begin
                    if(mask_i[3] & mask_i[11]) begin
                        bwdata02_o = {data_i[159:128], data_i[31:0]};
                    end else if(mask_i[3]) begin
                        bwdata02_o = {data_i[191:160], data_i[31:0]};
                    end else if(mask_i[11]) begin
                        bwdata02_o = {data_i[159:128], data_i[63:32]};
                    end else begin
                        bwdata02_o = {data_i[191:160], data_i[63:32]};
                    end
                end else if(mask_i[2]) begin
                    if(mask_i[3]) begin
                        bwdata02_o = {32'd0, data_i[31:0]};
                    end else begin
                        bwdata02_o = {32'd0, data_i[63:32]};
                    end
                end else if(mask_i[10]) begin
                    if(mask_i[11]) begin
                        bwdata02_o = {32'd0, data_i[159:128]};
                    end else begin
                        bwdata02_o = {32'd0, data_i[191:160]};
                    end
                end else begin
                    bwdata02_o = 64'd0;
                end

                if(mask_i[5] & mask_i[13]) begin
                    if(mask_i[4] & mask_i[12]) begin
                        bwdata05_o = {data_i[255:224], data_i[127:96]};
                    end else if(mask_i[4]) begin
                        bwdata05_o = {data_i[223:192], data_i[127:96]};
                    end else if(mask_i[12]) begin
                        bwdata05_o = {data_i[255:224], data_i[95:64]};
                    end else begin
                        bwdata05_o = {data_i[223:192], data_i[95:64]};
                    end
                end else if(mask_i[5]) begin
                    if(mask_i[4]) begin
                        bwdata05_o = {32'd0, data_i[127:96]};
                    end else begin
                        bwdata05_o = {32'd0, data_i[95:64]};
                    end
                end else if(mask_i[13]) begin
                    if(mask_i[12]) begin
                        bwdata05_o = {32'd0, data_i[255:224]};
                    end else begin
                        bwdata05_o = {32'd0, data_i[223:192]};
                    end
                end else begin
                    bwdata05_o = 64'd0;
                end
                        
                if(mask_i[6] & mask_i[14]) begin
                    if(mask_i[7] & mask_i[15]) begin
                        bwdata06_o = {data_i[223:192], data_i[95:64]};
                    end else if(mask_i[7]) begin
                        bwdata06_o = {data_i[255:224], data_i[95:64]};
                    end else if(mask_i[15]) begin
                        bwdata06_o = {data_i[223:192], data_i[127:96]};
                    end else begin
                        bwdata06_o = {data_i[255:224], data_i[127:96]};
                    end
                end else if(mask_i[6]) begin
                    if(mask_i[7]) begin
                        bwdata06_o = {32'd0, data_i[95:64]};
                    end else begin
                        bwdata06_o = {32'd0, data_i[127:96]};
                    end
                end else if(mask_i[14]) begin
                    if(mask_i[15]) begin
                        bwdata06_o = {32'd0, data_i[223:192]};
                    end else begin
                        bwdata06_o = {32'd0, data_i[255:224]};
                    end
                end else begin
                    bwdata06_o = 64'd0;
                end
            end else begin
                bwdata00_o = mask_i[0] ? {32'd0, data_i[31:0]} : 64'd0;
                bwdata01_o = mask_i[1] ? (mask_i[0] ? {32'd0, data_i[63:32]} : {32'd0, data_i[31:0]}) : 64'd0;
                bwdata02_o = mask_i[2] ? (mask_i[3] ? {32'd0, data_i[31:0]} : {32'd0, data_i[63:32]}) : 64'd0;
                bwdata03_o = mask_i[3] ? {32'd0, data_i[63:32]} : 64'd0;
                bwdata04_o = mask_i[4] ? {32'd0, data_i[95:64]} : 64'd0;
                bwdata05_o = mask_i[5] ? (mask_i[4] ? {32'd0, data_i[127:96]} : {32'd0, data_i[95:64]}): 64'd0;
                bwdata06_o = mask_i[6] ? (mask_i[7] ? {32'd0, data_i[95:64]} : {32'd0, data_i[127:96]}): 64'd0;
                bwdata07_o = mask_i[7] ? {32'd0, data_i[127:96]} : 64'd0;
                bwdata08_o = mask_i[8] ? data_i[159:128] : 32'd0;
                bwdata09_o = mask_i[9] ? (mask_i[8] ? data_i[191:160] : data_i[159:128]) : 32'd0;
                bwdata10_o = mask_i[10] ? (mask_i[11] ? data_i[159:128] : data_i[191:160]) : 32'd0;
                bwdata11_o = mask_i[11] ? data_i[191:160] : 32'd0;
                bwdata12_o = mask_i[12] ? data_i[223:192] : 32'd0;
                bwdata13_o = mask_i[13] ? (mask_i[12] ? data_i[255:224] : data_i[223:192]) : 32'd0;
                bwdata14_o = mask_i[14] ? (mask_i[15] ? data_i[223:192] : data_i[255:224]) : 32'd0;
                bwdata15_o = mask_i[15] ? data_i[255:224] : 32'd0;
            end
        end else begin
            bwdata00_o = 64'b0;
            bwdata01_o = 64'b0;
            bwdata02_o = 64'b0;
            bwdata03_o = 64'b0;
            bwdata04_o = 64'b0;
            bwdata05_o = 64'b0;
            bwdata06_o = 64'b0;
            bwdata07_o = 64'b0;
            bwdata08_o = 32'b0;
            bwdata09_o = 32'b0;
            bwdata10_o = 32'b0;
            bwdata11_o = 32'b0;
            bwdata12_o = 32'b0;
            bwdata13_o = 32'b0;
            bwdata14_o = 32'b0;
            bwdata15_o = 32'b0;
            bwdata16_o = mask_i[0] ? data_i[31:0] : 32'd0;
            bwdata17_o = mask_i[1] ? (mask_i[0] ? data_i[63:32] : data_i[31:0]) : 32'd0;
            bwdata18_o = mask_i[2] ? (mask_i[3] ? data_i[31:0] : data_i[63:32]) : 32'd0;
            bwdata19_o = mask_i[3] ? data_i[63:32] : 32'd0;
            bwdata20_o = mask_i[4] ? data_i[95:64] : 32'd0;
            bwdata21_o = mask_i[5] ? (mask_i[4] ? data_i[127:96] : data_i[95:64]) : 32'd0;
            bwdata22_o = mask_i[6] ? (mask_i[7] ? data_i[95:64] : data_i[127:96]) : 32'd0;
            bwdata23_o = mask_i[7] ? data_i[127:96] : 32'd0;
            bwdata24_o = mask_i[8] ? data_i[159:128] : 32'd0;
            bwdata25_o = mask_i[9] ? (mask_i[8] ? data_i[191:160] : data_i[159:128]) : 32'd0;
            bwdata26_o = mask_i[10] ? (mask_i[11] ? data_i[159:128] : data_i[191:160]) : 32'd0;
            bwdata27_o = mask_i[11] ? data_i[191:160] : 32'd0;
            bwdata28_o = mask_i[12] ? data_i[223:192] : 32'd0;
            bwdata29_o = mask_i[13] ? (mask_i[12] ? data_i[255:224] : data_i[223:192]) : 32'd0;
            bwdata30_o = mask_i[14] ? (mask_i[15] ? data_i[223:192] : data_i[255:224]) : 32'd0;
            bwdata31_o = mask_i[15] ? data_i[255:224] : 32'd0;
        end
    end else begin
        bwdata00_o = 64'b0;
        bwdata01_o = 64'b0;
        bwdata02_o = 64'b0;
        bwdata03_o = 64'b0;
        bwdata04_o = 64'b0;
        bwdata05_o = 64'b0;
        bwdata06_o = 64'b0;
        bwdata07_o = 64'b0;
        bwdata08_o = 32'b0;
        bwdata09_o = 32'b0;
        bwdata10_o = 32'b0;
        bwdata11_o = 32'b0;
        bwdata12_o = 32'b0;
        bwdata13_o = 32'b0;
        bwdata14_o = 32'b0;
        bwdata15_o = 32'b0;
        bwdata16_o = 32'b0;
        bwdata17_o = 32'b0;
        bwdata18_o = 32'b0;
        bwdata19_o = 32'b0;
        bwdata20_o = 32'b0;
        bwdata21_o = 32'b0;
        bwdata22_o = 32'b0;
        bwdata23_o = 32'b0;
        bwdata24_o = 32'b0;
        bwdata25_o = 32'b0;
        bwdata26_o = 32'b0;
        bwdata27_o = 32'b0;
        bwdata28_o = 32'b0;
        bwdata29_o = 32'b0;
        bwdata30_o = 32'b0;
        bwdata31_o = 32'b0;
    end
end

endmodule