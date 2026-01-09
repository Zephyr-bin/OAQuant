module mul_int8_4 #(parameter WIDTH = 8)(
    A_i,
    B_i,
    mode_i, //1: 8bits, 0: 4bits
    result_o
);
// parameter WIDTH = 8;
input [WIDTH-1:0] A_i,B_i;
input mode_i;
output [2*WIDTH-1:0] result_o;

wire [WIDTH:0] pp_stage1_1;
wire [WIDTH:0] pp_stage1_2;
wire [WIDTH:0] pp_stage1_3;
wire [WIDTH:0] pp_stage1_4;
wire [WIDTH+3:0] sign_extend_pp1;
wire [WIDTH+2:0] sign_extend_pp2;
wire [WIDTH+2:0] sign_extend_pp3;
wire [WIDTH+1:0] sign_extend_pp4;
wire s1,s2,s3,s4;
wire [WIDTH-1:0] A_4bit; //8bit mode is A_i, 4bit mode need an additional processing
wire [WIDTH-1:0] A_4bit2; //8bit mode is A_i, 4bit mode need an additional processing
//generate partial product
assign A_4bit = mode_i ? A_i : {{4{A_i[3]}}, A_i[3:0]};
assign A_4bit2 = mode_i ? A_i : {A_i[7:4],1'b0,A_i[2:0]};
booth_radix4_encoder u1_pp(.encode_i({B_i[1:0],1'b0}), .mul1_i(A_4bit), .signed_input(1'b1),.neg_o(s1), .pp_stage1_o(pp_stage1_1));
booth_radix4_encoder u2_pp(.encode_i(B_i[3:1]), .mul1_i(A_4bit), .signed_input(1'b1),.neg_o(s2), .pp_stage1_o(pp_stage1_2));
booth_radix4_encoder u3_pp(.encode_i({B_i[5:4],B_i[3]&mode_i}), .signed_input(1'b1),.mul1_i(A_4bit2), .neg_o(s3), .pp_stage1_o(pp_stage1_3));
booth_radix4_encoder u4_pp(.encode_i(B_i[7:5]), .mul1_i(A_4bit2), .signed_input(1'b1),.neg_o(s4), .pp_stage1_o(pp_stage1_4));

//sign extension of partial product
assign sign_extend_pp1 = {~pp_stage1_1[WIDTH],pp_stage1_1[WIDTH],pp_stage1_1[WIDTH],pp_stage1_1};
assign sign_extend_pp2 = {1'b1,~pp_stage1_2[WIDTH],pp_stage1_2};
assign sign_extend_pp3 = {1'b1,~pp_stage1_3[WIDTH],pp_stage1_3};
assign sign_extend_pp4 = {~pp_stage1_4[WIDTH],pp_stage1_4};

//tuncate the partial product for 4bit mode
wire [WIDTH-1:0] sign_extend_pp1_4bit;
wire [WIDTH-1:0] sign_extend_pp2_4bit;
wire [WIDTH-1:0] sign_extend_pp3_4bit;
wire [WIDTH-1:0] sign_extend_pp4_4bit;
wire [WIDTH-3:0] sign_extend_pp2_4bit_add_s2;
wire [WIDTH-3:0] sign_extend_pp4_4bit_add_s4;

assign sign_extend_pp1_4bit = {sign_extend_pp1[WIDTH+3:WIDTH+1],sign_extend_pp1[4:0]};
assign sign_extend_pp2_4bit = {sign_extend_pp2[WIDTH+1],sign_extend_pp2[4:0],1'b0,s1};
assign sign_extend_pp3_4bit = {sign_extend_pp3[WIDTH+1],~sign_extend_pp3[WIDTH+1],~sign_extend_pp3[WIDTH+1],sign_extend_pp3[WIDTH:WIDTH-4]};
assign sign_extend_pp4_4bit = {sign_extend_pp4[WIDTH+1],sign_extend_pp4[WIDTH:WIDTH-4],1'b0,s3};
//use wallace tree to compress the partial product
wire [8:0] sum1;
wire [8:0] carry1;
wire cout1;
wire sum2;
wire cout2;
wire sum3;
wire cout3;
wire sum4;
wire cout4;
wire sum5;
wire cout5;
wire [15:0] sum6;
wire [15:0] carry6;
wire [9:0] carry6_s4;

//compress the 4 rows to 2 rows and s4 is remained
compressor42 #(9) u1_compress42(.a({1'b0,sign_extend_pp1[WIDTH+3:4]}), .b(sign_extend_pp2[WIDTH+2:2]), .c(sign_extend_pp3[WIDTH:0]), .d({sign_extend_pp4[WIDTH-2:0],1'b0,s3}), .cin(1'b0), .sum(sum1), .carry(carry1), .cout(cout1));
HA u2_HA(.a(sign_extend_pp1[2]), .b(sign_extend_pp2[0]), .sum(sum2), .carry(cout2));                         
HA u3_HA(.a(sign_extend_pp1[3]), .b(sign_extend_pp2[1]), .sum(sum3), .carry(cout3));
compressor32 #(1) u4_compress32(.in1(sign_extend_pp3[9]), .in2(sign_extend_pp4[7]), .in3(cout1), .sum(sum4), .cout(cout4));
HA u5_HA(.a(sign_extend_pp3[10]), .b(sign_extend_pp4[8]), .sum(sum5), .carry(cout5));

// Concatenate intermediate results
assign sum6 = {sign_extend_pp4[WIDTH+1],sum5,sum4,sum1,sum3,sum2,sign_extend_pp1[1:0]};
assign carry6 = {cout5,cout4,carry1,cout3,cout2,s2,1'b0,s1};
//process the s4
assign carry6_s4 = carry6[15:6] + s4;
assign sign_extend_pp2_4bit_add_s2 = sign_extend_pp2_4bit[WIDTH-1:2] + s2;
assign sign_extend_pp4_4bit_add_s4 = sign_extend_pp4_4bit[WIDTH-1:2] + s4;

//use CLA to compress the 2 rows to 1 row
wire [7:0] ADD8_A1;
wire [7:0] ADD8_B1;
wire [7:0] ADD8_A2;
wire [7:0] ADD8_B2;
wire ADD_G;
wire ADD_P;
assign ADD8_A1 = mode_i ? sum6[7:0] : sign_extend_pp1_4bit;
assign ADD8_B1 = mode_i ? {carry6_s4[1:0],carry6[5:0]} : {sign_extend_pp2_4bit_add_s2,sign_extend_pp2_4bit[1:0]};
assign ADD8_A2 = mode_i ? sum6[15:8] : sign_extend_pp3_4bit;
assign ADD8_B2 = mode_i ? carry6_s4[9:2]: {sign_extend_pp4_4bit_add_s4,sign_extend_pp4_4bit[1:0]};

add_8 u1_add8(.ADD8_A(ADD8_A1), .ADD8_B(ADD8_B1), .ADD8_CIN(1'b0), .ADD_OUT(result_o[7:0]), .ADD_G(ADD_G), .ADD_P(ADD_P));
add_8 u2_add8(.ADD8_A(ADD8_A2), .ADD8_B(ADD8_B2), .ADD8_CIN(mode_i & ADD_G), .ADD_OUT(result_o[15:8]), .ADD_G(), .ADD_P());

endmodule