module booth_radix4_encoder #(parameter WIDTH=8)(
    encode_i,
    mul1_i,
    signed_input,
    neg_o,
    pp_stage1_o
);
// parameter WIDTH = 8;
input [2:0] encode_i;
input [WIDTH-1:0] mul1_i;
input signed_input;
output neg_o;
output reg [WIDTH:0] pp_stage1_o;

always @(*) begin
    case(encode_i)
    3'b000: pp_stage1_o = 0;
    3'b001: pp_stage1_o = {mul1_i[WIDTH-1] & signed_input,mul1_i};
    3'b010: pp_stage1_o = {mul1_i[WIDTH-1] & signed_input,mul1_i};
    3'b011: pp_stage1_o = mul1_i << 1;
    3'b100: pp_stage1_o = ~(mul1_i << 1);
    3'b101: pp_stage1_o = ~{mul1_i[WIDTH-1] & signed_input,mul1_i};
    3'b110: pp_stage1_o = ~{mul1_i[WIDTH-1] & signed_input,mul1_i};
    3'b111: pp_stage1_o = 0;
    endcase
end

assign neg_o = encode_i[2] & (~(&(encode_i[1:0])));
endmodule