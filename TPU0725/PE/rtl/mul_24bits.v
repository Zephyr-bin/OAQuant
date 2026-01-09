module mul_24bits (
    clk,
    rst_n,
    A_i,
    B_i,
    mode,
    is_B_normal,
    result_o
);
parameter WIDTH = 24;
input clk, rst_n;
input [WIDTH-1:0] A_i, B_i;
input [4:0] mode; //00001: 24bits, 00010: 11bits,00100: 8bits, 01000: bf16, 10000: 4bits
input [2:0] is_B_normal;
output [2*WIDTH-1:0] result_o;

wire [WIDTH:0] pp_stage1_1;
wire [WIDTH:0] pp_stage1_2;
wire [WIDTH:0] pp_stage1_3;
wire [WIDTH:0] pp_stage1_4;
wire [WIDTH:0] pp_stage1_5;
wire [WIDTH:0] pp_stage1_6;
wire [WIDTH:0] pp_stage1_7;
wire [WIDTH:0] pp_stage1_8;
wire [WIDTH:0] pp_stage1_9;
wire [WIDTH:0] pp_stage1_10;
wire [WIDTH:0] pp_stage1_11;
wire [WIDTH:0] pp_stage1_12;
// wire [WIDTH:0] pp_stage1_13;
reg [WIDTH+3:0] sign_extend_pp1;
reg [WIDTH+2:0] sign_extend_pp2;
reg [WIDTH+2:0] sign_extend_pp3;
reg [WIDTH+2:0] sign_extend_pp4;  
reg [WIDTH+2:0] sign_extend_pp5;
reg [WIDTH+2:0] sign_extend_pp6;
reg [WIDTH+2:0] sign_extend_pp7;
reg [WIDTH+2:0] sign_extend_pp8;
reg [WIDTH+2:0] sign_extend_pp9;
reg [WIDTH+2:0] sign_extend_pp10;
reg [WIDTH+2:0] sign_extend_pp11;
reg [WIDTH+1:0] sign_extend_pp12;
reg [WIDTH-1:0] sign_extend_pp13;

wire [WIDTH+3:0] sign_extend_pp1_24bits;
wire [WIDTH+2:0] sign_extend_pp2_24bits;
wire [WIDTH+2:0] sign_extend_pp3_24bits;
wire [WIDTH+2:0] sign_extend_pp4_24bits;
wire [WIDTH+2:0] sign_extend_pp5_24bits;
wire [WIDTH+2:0] sign_extend_pp6_24bits;
wire [WIDTH+2:0] sign_extend_pp7_24bits;
wire [WIDTH+2:0] sign_extend_pp8_24bits;
wire [WIDTH+2:0] sign_extend_pp9_24bits;
wire [WIDTH+2:0] sign_extend_pp10_24bits;
wire [WIDTH+2:0] sign_extend_pp11_24bits;
wire [WIDTH+1:0] sign_extend_pp12_24bits;
wire [WIDTH-1:0] sign_extend_pp13_24bits;

wire [WIDTH+3:0] sign_extend_pp1_11bits;
wire [WIDTH+2:0] sign_extend_pp2_11bits;
wire [WIDTH+2:0] sign_extend_pp3_11bits;
wire [WIDTH+2:0] sign_extend_pp4_11bits;
wire [WIDTH+2:0] sign_extend_pp5_11bits;
wire [WIDTH+2:0] sign_extend_pp6_11bits;
wire [WIDTH+3:0] sign_extend_pp7_11bits;
wire [WIDTH+2:0] sign_extend_pp8_11bits;
wire [WIDTH+2:0] sign_extend_pp9_11bits;
wire [WIDTH+2:0] sign_extend_pp10_11bits;
wire [WIDTH+2:0] sign_extend_pp11_11bits;
wire [WIDTH+1:0] sign_extend_pp12_11bits;

wire [WIDTH+3:0] sign_extend_pp1_int8;
wire [WIDTH+2:0] sign_extend_pp2_int8;
wire [WIDTH+2:0] sign_extend_pp3_int8;
wire [WIDTH+2:0] sign_extend_pp4_int8;
wire [WIDTH+2:0] sign_extend_pp5_int8;
wire [WIDTH+2:0] sign_extend_pp6_int8;
wire [WIDTH+2:0] sign_extend_pp7_int8;
wire [WIDTH+2:0] sign_extend_pp8_int8;
wire [WIDTH+3:0] sign_extend_pp9_int8;
wire [WIDTH+2:0] sign_extend_pp10_int8;
wire [WIDTH+2:0] sign_extend_pp11_int8;
wire [WIDTH+1:0] sign_extend_pp12_int8;

wire [WIDTH+3:0] sign_extend_pp1_int4;
wire [WIDTH+2:0] sign_extend_pp2_int4;
wire [WIDTH+2:0] sign_extend_pp3_int4;
wire [WIDTH+2:0] sign_extend_pp4_int4;
wire [WIDTH+2:0] sign_extend_pp5_int4;
wire [WIDTH+2:0] sign_extend_pp6_int4;
wire [WIDTH+2:0] sign_extend_pp7_int4;
wire [WIDTH+2:0] sign_extend_pp8_int4;
wire [WIDTH+2:0] sign_extend_pp9_int4;
wire [WIDTH+2:0] sign_extend_pp10_int4;
wire [WIDTH+3:0] sign_extend_pp11_int4;
wire [WIDTH+1:0] sign_extend_pp12_int4;

wire s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, s13;
wire signed_input;
//generate partial product
wire [2:0] B_i_encode1;
wire [2:0] B_i_encode2;
wire [2:0] B_i_encode3;
wire [2:0] B_i_encode4;
wire [2:0] B_i_encode5;
wire [2:0] B_i_encode6;
wire [2:0] B_i_encode7;
wire [2:0] B_i_encode8;
wire [2:0] B_i_encode9;
wire [0:0] A_i_ext1_4th,A_i_ext2_8th,A_i_ext3_12th,A_i_ext4_16th,A_i_ext5_20th;
wire [WIDTH-1:0] A_i_ext1;
wire [WIDTH-1:0] A_i_ext2;
wire [WIDTH-1:0] A_i_ext3;
wire [WIDTH-1:0] A_i_ext4;
wire [WIDTH-1:0] A_i_ext5;
wire [WIDTH-1:0] A_i_ext6;
wire set_zero = mode[2] | mode[4] | mode[3];

assign A_i_ext1_4th = mode[4] ? A_i[3] : A_i[4];
assign A_i_ext2_8th = (mode[2]|mode[4])? A_i[7] : A_i[8] & (~mode[3]);
assign A_i_ext3_12th = mode[4] ? A_i[11] : A_i[12];
assign A_i_ext4_16th = (mode[2]|mode[4])? A_i[15] : A_i[16] & (~mode[3]);
assign A_i_ext5_20th = mode[4] ? A_i[19] : A_i[20];
assign A_i_ext1 = {A_i[WIDTH-1:21], A_i_ext5_20th, A_i[19:17],A_i_ext4_16th, A_i[15:13],A_i_ext3_12th, A_i[11:9],A_i_ext2_8th, A_i[7:5],A_i_ext1_4th,A_i[3:0]};
assign A_i_ext2 = {A_i[WIDTH-1:21], A_i_ext5_20th, A_i[19:17],A_i_ext4_16th, A_i[15:13],A_i_ext3_12th, A_i[11:9],A_i_ext2_8th, A_i[7:4], ~mode[4] & A_i[3],A_i[2:0]};
assign A_i_ext3 = {A_i[WIDTH-1:21], A_i_ext5_20th, A_i[19:17],A_i_ext4_16th, A_i[15:13],A_i_ext3_12th, A_i[11:8], ~(set_zero) & A_i[7], A_i[6:0]};
assign A_i_ext4 = {A_i[WIDTH-1:21], A_i_ext5_20th, A_i[19:17],A_i_ext4_16th, A_i[15:12], ~mode[4] & A_i[11], A_i[10:8], ~(mode[2]|mode[3]) & A_i[7], A_i[6:0]};
assign A_i_ext5 = {A_i[WIDTH-1:21], A_i_ext5_20th, A_i[19:16], ~(mode[2]|mode[4]) & A_i[15], A_i[14:0]};
assign A_i_ext6 = {A_i[WIDTH-1:20], ~mode[4] & A_i[19], A_i[18:16], ~mode[2] & A_i[15], A_i[14:0]};
// always @(*)
// begin
//     $display("\nA_i_ext3[16:8]: %b", A_i_ext3[16:8]);
//     $display("A_i_ext4[16:8]: %b", A_i_ext4[16:8]);
//     $display("sign_extend_pp5: %b", sign_extend_pp5);
//     $display("sign_extend_pp6: %b", sign_extend_pp6);
//     $display("sign_extend_pp7: %b", sign_extend_pp7);
//     $display("sign_extend_pp8: %b", sign_extend_pp8);
//     $display("pp_stage1_8: %b", pp_stage1_8);
//     $display("*****:       %b", ~(A_i_ext4 << 1'b1));
//     $display("{B_i[9:8],(~set_zero & B_i[7])}: %b",{B_i[9:8],(~set_zero & B_i[7])});
//     $display("B_i[11:9]: %b", B_i[11:9]);
//     $display("B_i_encode2: %b", B_i_encode2);
//     $display("B_i_encode3: %b", B_i_encode3);
//     $display("B_i[15:8]: %b", B_i[15:8]);
// end


assign signed_input = mode[2] | mode[4];
assign B_i_encode2 = mode[1]? B_i[14:12] : {B_i[13:12],(~mode[4] & B_i[11])};
assign B_i_encode3 = mode[1]? B_i[16:14] : B_i[15:13];
assign B_i_encode4 = mode[1]? B_i[18:16] : {B_i[17:16],(~set_zero & B_i[15])};
assign B_i_encode5 = mode[1]? B_i[20:18] : B_i[19:17];
assign B_i_encode6 = mode[1]? B_i[22:20] : {B_i[21:20],(~mode[4] & B_i[19])};
assign B_i_encode7 = mode[1]? {1'b0,B_i[23:22]} : B_i[23:21];

booth_radix4_encoder #(24) u1_pp(.encode_i({B_i[1:0],1'b0}), .mul1_i(A_i_ext1), .signed_input(signed_input),.neg_o(s1), .pp_stage1_o(pp_stage1_1));
booth_radix4_encoder #(24) u2_pp(.encode_i(B_i[3:1]), .mul1_i(A_i_ext1), .signed_input(signed_input), .neg_o(s2), .pp_stage1_o(pp_stage1_2));
booth_radix4_encoder #(24) u3_pp(.encode_i({B_i[5:4],(~mode[4] &B_i[3])}), .mul1_i(A_i_ext2), .signed_input(signed_input), .neg_o(s3), .pp_stage1_o(pp_stage1_3));
booth_radix4_encoder #(24) u4_pp(.encode_i(B_i[7:5]), .mul1_i(A_i_ext2), .signed_input(signed_input), .neg_o(s4), .pp_stage1_o(pp_stage1_4));
booth_radix4_encoder #(24) u5_pp(.encode_i({B_i[9:8],(~set_zero & B_i[7])}), .mul1_i(A_i_ext3), .signed_input(signed_input),.neg_o(s5), .pp_stage1_o(pp_stage1_5));
booth_radix4_encoder #(24) u6_pp(.encode_i(B_i[11:9]), .mul1_i(A_i_ext3), .signed_input(signed_input), .neg_o(s6), .pp_stage1_o(pp_stage1_6));
booth_radix4_encoder #(24) u7_pp(.encode_i(B_i_encode2), .mul1_i(A_i_ext4), .signed_input(signed_input),.neg_o(s7), .pp_stage1_o(pp_stage1_7));
booth_radix4_encoder #(24) u8_pp(.encode_i(B_i_encode3), .mul1_i(A_i_ext4), .signed_input(signed_input),.neg_o(s8), .pp_stage1_o(pp_stage1_8));
booth_radix4_encoder #(24) u9_pp(.encode_i(B_i_encode4), .mul1_i(A_i_ext5), .signed_input(signed_input), .neg_o(s9), .pp_stage1_o(pp_stage1_9));
booth_radix4_encoder #(24) u10_pp(.encode_i(B_i_encode5), .mul1_i(A_i_ext5), .signed_input(signed_input), .neg_o(s10), .pp_stage1_o(pp_stage1_10));
booth_radix4_encoder #(24) u11_pp(.encode_i(B_i_encode6), .mul1_i(A_i_ext6), .signed_input(signed_input), .neg_o(s11), .pp_stage1_o(pp_stage1_11));
booth_radix4_encoder #(24) u12_pp(.encode_i(B_i_encode7), .mul1_i(A_i_ext6), .signed_input(signed_input), .neg_o(s12), .pp_stage1_o(pp_stage1_12));
// booth_radix4_encoder u13_pp(.encode_i({2'b0, B_i_ext[23]}), .mul1_i(A_i), .neg_o(s13), .pp_stage1_o(pp_stage1_13));

//sign extension of partial product
assign sign_extend_pp1_24bits = {~s1, s1, s1, pp_stage1_1};
assign sign_extend_pp2_24bits = {1'b1,~s2, pp_stage1_2};
assign sign_extend_pp3_24bits = {1'b1, ~s3, pp_stage1_3};
assign sign_extend_pp4_24bits = {1'b1, ~s4, pp_stage1_4};
assign sign_extend_pp5_24bits = {1'b1, ~s5, pp_stage1_5};
assign sign_extend_pp6_24bits = {1'b1, ~s6, pp_stage1_6};
assign sign_extend_pp7_24bits = {1'b1, ~s7, pp_stage1_7};
assign sign_extend_pp8_24bits = {1'b1, ~s8, pp_stage1_8};
assign sign_extend_pp9_24bits = {1'b1, ~s9, pp_stage1_9};
assign sign_extend_pp10_24bits = {1'b1, ~s10, pp_stage1_10};
assign sign_extend_pp11_24bits = {1'b1, ~s11, pp_stage1_11};
assign sign_extend_pp12_24bits = {~s12, pp_stage1_12};
assign sign_extend_pp13_24bits = is_B_normal[0] ? A_i : 'd0;  

assign sign_extend_pp1_11bits = {13'b0,~s1,s1,s1,pp_stage1_1[11:0]};
assign sign_extend_pp2_11bits = {13'b0,1'b1,~s2,pp_stage1_2[11:0]};
assign sign_extend_pp3_11bits = {13'b0,1'b1,~s3,pp_stage1_3[11:0]};
assign sign_extend_pp4_11bits = {13'b0,1'b1,~s4,pp_stage1_4[11:0]};
assign sign_extend_pp5_11bits = {13'b0,1'b1,~s5,pp_stage1_5[11:0]};
assign sign_extend_pp6_11bits = {14'b0,~s6,pp_stage1_6[11:0]};
assign sign_extend_pp7_11bits = {~s7,s7,s7,pp_stage1_7[WIDTH:13],13'b0};
assign sign_extend_pp8_11bits = {1'b1,~s8,pp_stage1_8[WIDTH:13],1'b0,s7,11'b0};
assign sign_extend_pp9_11bits = {1'b1,~s9,pp_stage1_9[WIDTH:13],1'b0,s8,11'b0};
assign sign_extend_pp10_11bits = {1'b1,~s10,pp_stage1_10[WIDTH:13],1'b0,s9,11'b0};
assign sign_extend_pp11_11bits = {1'b1,~s11,pp_stage1_11[WIDTH:13],1'b0,s10,11'b0};
assign sign_extend_pp12_11bits = {~s12,pp_stage1_12[WIDTH:13],1'b0,s11,11'b0};

wire sign_ext_8bit_mode1;
wire sign_ext_8bit_mode2;
wire sign_ext_8bit_mode3;
wire sign_ext_8bit_mode4;
wire sign_ext_8bit_mode5;
wire sign_ext_8bit_mode6;
wire sign_ext_8bit_mode7;
wire sign_ext_8bit_mode8;
wire sign_ext_8bit_mode9;
wire sign_ext_8bit_mode10;
wire sign_ext_8bit_mode11;
wire sign_ext_8bit_mode12;

assign sign_ext_8bit_mode1 = mode[2]? pp_stage1_1[8] : s1; //mode[2]==1 is int8, mode[2]==0 is bf16
assign sign_ext_8bit_mode2 = mode[2]? pp_stage1_2[8] : s2;
assign sign_ext_8bit_mode3 = mode[2]? pp_stage1_3[8] : s3;
assign sign_ext_8bit_mode4 = mode[2]? pp_stage1_4[8] : s4;
assign sign_ext_8bit_mode5 = mode[2]? pp_stage1_5[16] : s5;
assign sign_ext_8bit_mode6 = mode[2]? pp_stage1_6[16] : s6;
assign sign_ext_8bit_mode7 = mode[2]? pp_stage1_7[16] : s7;
assign sign_ext_8bit_mode8 = mode[2]? pp_stage1_8[16] : s8;
assign sign_ext_8bit_mode9 = mode[2]? pp_stage1_9[24] : s9;
assign sign_ext_8bit_mode10 = mode[2]? pp_stage1_10[24] : s10;
assign sign_ext_8bit_mode11 = mode[2]? pp_stage1_11[24] : s11;
assign sign_ext_8bit_mode12 = mode[2]? pp_stage1_12[24] : s12;

assign sign_extend_pp1_int8 = {16'b0,~sign_ext_8bit_mode1,sign_ext_8bit_mode1,sign_ext_8bit_mode1,pp_stage1_1[8:0]};
assign sign_extend_pp2_int8 = {16'b0,1'b1,~sign_ext_8bit_mode2,pp_stage1_2[8:0]};
assign sign_extend_pp3_int8 = {16'b0,1'b1,~sign_ext_8bit_mode3,pp_stage1_3[8:0]};
assign sign_extend_pp4_int8 = {17'b0,~sign_ext_8bit_mode4,pp_stage1_4[8:0]};
assign sign_extend_pp5_int8 = {7'b0,~sign_ext_8bit_mode5,sign_ext_8bit_mode5,sign_ext_8bit_mode5,pp_stage1_5[16:8],8'b0};
assign sign_extend_pp6_int8 = {8'b0,1'b1,~sign_ext_8bit_mode6,pp_stage1_6[16:8],1'b0,s5,6'b0};
assign sign_extend_pp7_int8 = {8'b0,1'b1,~sign_ext_8bit_mode7,pp_stage1_7[16:8],1'b0,s6,6'b0};
assign sign_extend_pp8_int8 = {9'b0,~sign_ext_8bit_mode8,pp_stage1_8[16:8],1'b0,s7,6'b0};
assign sign_extend_pp9_int8 = {~sign_ext_8bit_mode9,sign_ext_8bit_mode9,sign_ext_8bit_mode9,pp_stage1_9[24:16],16'b0};
assign sign_extend_pp10_int8 = {1'b1,~sign_ext_8bit_mode10,pp_stage1_10[24:16],1'b0,s9,14'b0};
assign sign_extend_pp11_int8 = {1'b1,~sign_ext_8bit_mode11,pp_stage1_11[24:16],1'b0,s10,14'b0};
assign sign_extend_pp12_int8 = {~sign_ext_8bit_mode12,pp_stage1_12[24:16],1'b0,s11,14'b0};

assign sign_extend_pp1_int4 = {20'b0,~pp_stage1_1[4],pp_stage1_1[4],pp_stage1_1[4],pp_stage1_1[4:0]};
assign sign_extend_pp2_int4 = {21'b0,~pp_stage1_2[4],pp_stage1_2[4:0]};
assign sign_extend_pp3_int4 = {15'b0,~pp_stage1_3[8],pp_stage1_3[8],pp_stage1_3[8],pp_stage1_3[8:4],4'b0};
assign sign_extend_pp4_int4 = {17'b0,~pp_stage1_4[8],pp_stage1_4[8:4],1'b0,s3,2'b0};
assign sign_extend_pp5_int4 = {11'b0,~pp_stage1_5[12],pp_stage1_5[12],pp_stage1_5[12],pp_stage1_5[12:8],8'b0};
assign sign_extend_pp6_int4 = {13'b0,~pp_stage1_6[12],pp_stage1_6[12:8],1'b0,s5,6'b0};
assign sign_extend_pp7_int4 = {7'b0,~pp_stage1_7[16],pp_stage1_7[16],pp_stage1_7[16],pp_stage1_7[16:12],12'b0};
assign sign_extend_pp8_int4 = {9'b0,~pp_stage1_8[16],pp_stage1_8[16:12],1'b0,s7,10'b0};
assign sign_extend_pp9_int4 = {3'b0,~pp_stage1_9[20],pp_stage1_9[20],pp_stage1_9[20],pp_stage1_9[20:16],16'b0};
assign sign_extend_pp10_int4 = {5'b0,~pp_stage1_10[20],pp_stage1_10[20:16],1'b0,s9,14'b0};
assign sign_extend_pp11_int4 = {~pp_stage1_11[24],pp_stage1_11[24],pp_stage1_11[24],pp_stage1_11[24:20],20'b0};
assign sign_extend_pp12_int4 = {~pp_stage1_12[24],pp_stage1_12[24:20],1'b0,s11,18'b0};

// Select appropriate sign extensions based on mode
always @(*) begin
    case(mode)
        5'b00001: begin  // 24bits mode
            sign_extend_pp1 = sign_extend_pp1_24bits;
            sign_extend_pp2 = sign_extend_pp2_24bits;
            sign_extend_pp3 = sign_extend_pp3_24bits;
            sign_extend_pp4 = sign_extend_pp4_24bits;
            sign_extend_pp5 = sign_extend_pp5_24bits;
            sign_extend_pp6 = sign_extend_pp6_24bits;
            sign_extend_pp7 = sign_extend_pp7_24bits;
            sign_extend_pp8 = sign_extend_pp8_24bits;
            sign_extend_pp9 = sign_extend_pp9_24bits;
            sign_extend_pp10 = sign_extend_pp10_24bits;
            sign_extend_pp11 = sign_extend_pp11_24bits;
            sign_extend_pp12 = sign_extend_pp12_24bits;
            sign_extend_pp13 = sign_extend_pp13_24bits;
        end        
        5'b00010: begin  // 11bits mode
            sign_extend_pp1 = sign_extend_pp1_11bits;
            sign_extend_pp2 = sign_extend_pp2_11bits;
            sign_extend_pp3 = sign_extend_pp3_11bits;
            sign_extend_pp4 = sign_extend_pp4_11bits;
            sign_extend_pp5 = sign_extend_pp5_11bits;
            sign_extend_pp6 = sign_extend_pp6_11bits;
            sign_extend_pp7 = sign_extend_pp7_11bits;
            sign_extend_pp8 = sign_extend_pp8_11bits;
            sign_extend_pp9 = sign_extend_pp9_11bits;
            sign_extend_pp10 = sign_extend_pp10_11bits;
            sign_extend_pp11 = sign_extend_pp11_11bits;
            sign_extend_pp12 = sign_extend_pp12_11bits;
            sign_extend_pp13 = 0;
        end        
        5'b00100, 5'b01000: begin  // int8 or bf16 mode
            sign_extend_pp1 = sign_extend_pp1_int8;
            sign_extend_pp2 = sign_extend_pp2_int8;
            sign_extend_pp3 = sign_extend_pp3_int8;
            sign_extend_pp4 = sign_extend_pp4_int8;
            sign_extend_pp5 = sign_extend_pp5_int8;
            sign_extend_pp6 = sign_extend_pp6_int8;
            sign_extend_pp7 = sign_extend_pp7_int8;
            sign_extend_pp8 = sign_extend_pp8_int8;
            sign_extend_pp9 = sign_extend_pp9_int8[WIDTH+2:0];
            sign_extend_pp10 = sign_extend_pp10_int8;
            sign_extend_pp11 = sign_extend_pp11_int8;
            sign_extend_pp12 = sign_extend_pp12_int8;
            sign_extend_pp13 = 0;
        end        
        5'b10000: begin  // int4 mode
            sign_extend_pp1 = sign_extend_pp1_int4;
            sign_extend_pp2 = sign_extend_pp2_int4;
            sign_extend_pp3 = sign_extend_pp3_int4;
            sign_extend_pp4 = sign_extend_pp4_int4;
            sign_extend_pp5 = sign_extend_pp5_int4;
            sign_extend_pp6 = sign_extend_pp6_int4;
            sign_extend_pp7 = sign_extend_pp7_int4;
            sign_extend_pp8 = sign_extend_pp8_int4;
            sign_extend_pp9 = sign_extend_pp9_int4;
            sign_extend_pp10 = sign_extend_pp10_int4;
            sign_extend_pp11 = sign_extend_pp11_int4;
            sign_extend_pp12 = sign_extend_pp12_int4;
            sign_extend_pp13 = 0;
        end        
        default: begin  // default case
            sign_extend_pp1 = 0;
            sign_extend_pp2 = 0;
            sign_extend_pp3 = 0;
            sign_extend_pp4 = 0;
            sign_extend_pp5 = 0;
            sign_extend_pp6 = 0;
            sign_extend_pp7 = 0;
            sign_extend_pp8 = 0;
            sign_extend_pp9 = 0;
            sign_extend_pp10 = 0;
            sign_extend_pp11 = 0;
            sign_extend_pp12 = 0;
            sign_extend_pp13 = 0;
        end
    endcase
end

// always @(*)
// begin
//     $display("sign_extend_pp1: %b", sign_extend_pp1);
//     $display("sign_extend_pp2: %b", sign_extend_pp2);
//     $display("sign_extend_pp3: %b", sign_extend_pp3);
//     $display("sign_extend_pp4: %b", sign_extend_pp4);
//     $display("sign_extend_pp5: %b", sign_extend_pp5);
//     $display("sign_extend_pp6: %b", sign_extend_pp6);
//     $display("sign_extend_pp7: %b", sign_extend_pp7);
//     $display("sign_extend_pp8: %b", sign_extend_pp8);
//     $display("sign_extend_pp9: %b", sign_extend_pp9);
//     $display("sign_extend_pp10: %b", sign_extend_pp10);
//     $display("sign_extend_pp11: %b", sign_extend_pp11);
//     $display("sign_extend_pp12: %b", sign_extend_pp12);
//     $display("sign_extend_pp13: %b", sign_extend_pp13);
// end

//use wallace tree to compress the partial product
//first stage
wire [24:0] sum1, carry1;
wire cout1;
wire [24:0] sum2, carry2;
wire cout2;
wire [24:0] sum3, carry3;
wire cout3;
wire sum4, carry4;
wire sum5, carry5;
wire sum6, carry6;
wire sum7, carry7;
wire sum8, carry8;
wire sum9, carry9;
wire sum10, carry10;
wire sum11, carry11;
wire sum12, carry12;
wire sum13, carry13;
wire sum14, carry14;
wire sum15, carry15;
wire only_for_11bits_sum, only_for_11bits_carry;
compressor42 #(25) u1_compress(.a({1'b0,sign_extend_pp1[WIDTH+3:4]}), .b(sign_extend_pp2[WIDTH+2:2]), 
                               .c(sign_extend_pp3[WIDTH:0]), .d({sign_extend_pp4[WIDTH-2:0],1'b0,s3}), 
                               .cin(1'b0), .sum(sum1), .carry(carry1), .cout(cout1));
compressor42 #(25) u2_compress(.a({2'b0,sign_extend_pp5[WIDTH+2:4]}), .b(sign_extend_pp6[WIDTH+2:2]), 
                               .c(sign_extend_pp7[WIDTH:0]), .d({sign_extend_pp8[WIDTH-2:0],1'b0,s7 & mode[0]}), 
                               .cin(1'b0), .sum(sum2), .carry(carry2), .cout(cout2));
compressor42 #(25) u3_compress(.a({1'b0,mode[2] & sign_extend_pp9_int8[WIDTH+3],sign_extend_pp9[WIDTH+2:4]}), .b(sign_extend_pp10[WIDTH+2:2]), 
                               .c(sign_extend_pp11[WIDTH:0]), .d({sign_extend_pp12[WIDTH-2:0],1'b0,s11 & mode[0]}), 
                               .cin(1'b0), .sum(sum3), .carry(carry3), .cout(cout3));                               
HA u4_compress(.a(sign_extend_pp1[2]), .b(sign_extend_pp2[0]), .sum(sum4), .carry(carry4));
HA u5_compress(.a(sign_extend_pp1[3]), .b(sign_extend_pp2[1]), .sum(sum5), .carry(carry5));
compressor32 #(1) u6_compress(.in1(cout1), .in2(sign_extend_pp3[WIDTH+1]), .in3(sign_extend_pp4[WIDTH-1]), .sum(sum6), .cout(carry6));
HA u7_compress(.a(sign_extend_pp3[WIDTH+2]), .b(sign_extend_pp4[WIDTH]), .sum(sum7), .carry(carry7));
compressor32 #(1) u8_compress(.in1(cout2), .in2(sign_extend_pp7[WIDTH+1]), .in3(sign_extend_pp8[WIDTH-1]), .sum(sum8), .cout(carry8));
HA u9_compress(.a(sign_extend_pp7[WIDTH+2]), .b(sign_extend_pp8[WIDTH]), .sum(sum9), .carry(carry9)); 
compressor32 #(1) u10_compress(.in1(cout3), .in2(sign_extend_pp11[WIDTH+1]), .in3(sign_extend_pp12[WIDTH-1]), .sum(sum10), .cout(carry10));
HA u11_compress(.a(sign_extend_pp11[WIDTH+2]), .b(sign_extend_pp12[WIDTH]), .sum(sum11), .carry(carry11));

HA u12_compress(.a(sign_extend_pp5[2]), .b(sign_extend_pp6[0]), .sum(sum12), .carry(carry12));
HA u13_compress(.a(sign_extend_pp5[3]), .b(sign_extend_pp6[1]), .sum(sum13), .carry(carry13));
HA u14_compress(.a(sign_extend_pp9[2]), .b(sign_extend_pp10[0]), .sum(sum14), .carry(carry14));
HA u15_compress(.a(sign_extend_pp9[3]), .b(sign_extend_pp10[1]), .sum(sum15), .carry(carry15));
//add a HA for 11bits mode
HA u_for_11bits(.a(~s7), .b(sign_extend_pp8_11bits[WIDTH+1]), .sum(only_for_11bits_sum), .carry(only_for_11bits_carry));

//int4 need process s2,s4,s6,s8,s10,s12
wire [5:0] sum1_4bits;
wire [5:0] sum2_4bits;
wire [5:0] sum3_4bits;
wire [5:0] sum4_4bits;
wire [5:0] sum5_4bits;
wire [5:0] sum6_4bits;
wire [47:0] row1_4bits, row2_4bits;
assign sum1_4bits = sign_extend_pp2[5:0] + s2;
assign sum2_4bits = sign_extend_pp4[9:4] + s4;
assign sum3_4bits = sign_extend_pp6[13:8] + s6;
assign sum4_4bits = sign_extend_pp8[17:12] + s8;
assign sum5_4bits = sign_extend_pp10[21:16] + s10;
assign sum6_4bits = sign_extend_pp12[25:20] + s12;
assign row1_4bits = {~pp_stage1_11[24],sign_extend_pp11[WIDTH+2:WIDTH-4],sign_extend_pp9[WIDTH-1:WIDTH-8],sign_extend_pp7[WIDTH-5:WIDTH-12],sign_extend_pp5[WIDTH-9:WIDTH-16],sign_extend_pp3[WIDTH-13:WIDTH-20],sign_extend_pp1[WIDTH-17:WIDTH-24]};
assign row2_4bits = {sum6_4bits,1'b0,s11,sum5_4bits,1'b0,s9,sum4_4bits,1'b0,s7,sum3_4bits,1'b0,s5,sum2_4bits,1'b0,s3,sum1_4bits,1'b0,s1};

//for 8bits mode, int8 mode:s4,s8,s12; bf16 mode:A_i[23:16],A_i[15:8],A_i[7:0]
//use 3:2 compressor to compress the 8bits partial product
wire[15:0] row1_8bits_1, row1_8bits_2, row1_8bits_3;
wire[15:0] row2_8bits_1, row2_8bits_2, row2_8bits_3;
wire[9:0] sum_8bits_1, sum_8bits_2, sum_8bits_3;
wire[9:0] carry_8bits_1, carry_8bits_2, carry_8bits_3;
wire[47:0] row1_8bit_final, row2_8bit_final;

assign row1_8bits_1 = {sum1[11:0],sum5,sum4,pp_stage1_1[1:0]};
assign row2_8bits_1 = {carry1[10:0],carry5,carry4,s2,1'b0,s1};
assign row1_8bits_2 = {sum2[19:4]};
assign row2_8bits_2 = {carry2[18:3]};
assign row1_8bits_3 = {sign_extend_pp12[WIDTH+1],sum11,sum10,sum3[24:12]};
assign row2_8bits_3 = {carry11,carry10,carry3[24:11]};

wire [7:0] A_i_1;
wire [7:0] A_i_2;
wire [7:0] A_i_3;
assign A_i_1 = is_B_normal[1] ? A_i[7:0] : 'd0;
assign A_i_2 = is_B_normal[2] ? A_i[15:8] : 'd0;
assign A_i_3 = 'd0;
compressor32 #(10) u_compress_8bits1(.in1(row1_8bits_1[15:6]), .in2(row2_8bits_1[15:6]), .in3({{8{mode[3]}} & A_i_1,1'b0,s4}), .sum(sum_8bits_1), .cout(carry_8bits_1));
compressor32 #(10) u_compress_8bits2(.in1(row1_8bits_2[15:6]), .in2(row2_8bits_2[15:6]), .in3({{8{mode[3]}} & A_i_2,1'b0,s8}), .sum(sum_8bits_2), .cout(carry_8bits_2));   
compressor32 #(10) u_compress_8bits3(.in1(row1_8bits_3[15:6]), .in2(row2_8bits_3[15:6]), .in3({{8{mode[3]}} & A_i_3,1'b0,s12}), .sum(sum_8bits_3), .cout(carry_8bits_3));
assign row1_8bit_final = {sum_8bits_3,row1_8bits_3[5:0],sum_8bits_2,row1_8bits_2[5:0],sum_8bits_1,row1_8bits_1[5:0]};
assign row2_8bit_final = {carry_8bits_3[8:0],1'b0,row2_8bits_3[5:0],carry_8bits_2[8:0],1'b0,row2_8bits_2[5:0],carry_8bits_1[8:0],1'b0,row2_8bits_1[5:0]};

//second stage
// 在433行插入流水线寄存器

// ================== 流水线寄存器 ==================
reg [47:0] row1_4bits_reg, row2_4bits_reg;
reg [47:0] row1_8bit_final_reg, row2_8bit_final_reg;
reg [4:0] mode_reg;
reg [2:0] is_B_normal_reg;
reg [24:0] sum1_reg, carry1_reg, sum2_reg, carry2_reg, sum3_reg, carry3_reg;
reg sum4_reg, sum5_reg, carry4_reg, carry5_reg;
reg sum6_reg, sum7_reg, carry6_reg, carry7_reg;
reg sum8_reg, sum9_reg, carry8_reg, carry9_reg;
reg sum10_reg, sum11_reg, carry10_reg, carry11_reg;
reg sum12_reg, sum13_reg, carry12_reg, carry13_reg;
reg sum14_reg, sum15_reg, carry14_reg, carry15_reg;
reg [11:0] s_reg; // s1-s12
reg [WIDTH-1:0] sign_extend_pp13_reg;
reg [WIDTH+2:0] sign_extend_pp4_reg, sign_extend_pp8_reg, sign_extend_pp13_width_reg;
reg only_for_11bits_sum_reg, only_for_11bits_carry_reg;
reg [WIDTH+3:0] sign_extend_pp1_reg;
reg [WIDTH+2:0] sign_extend_pp5_reg;
reg [WIDTH+2:0] sign_extend_pp9_reg;
reg [WIDTH+1:0] sign_extend_pp12_reg;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // 其他复位代码保持不变
        sign_extend_pp1_reg <= {(WIDTH+4){1'b0}};
        sign_extend_pp5_reg <= {(WIDTH+3){1'b0}};
        sign_extend_pp9_reg <= {(WIDTH+3){1'b0}};
        sign_extend_pp12_reg <= {(WIDTH+2){1'b0}};
    end else begin
        // 其他赋值代码保持不变
        sign_extend_pp1_reg <= sign_extend_pp1;
        sign_extend_pp5_reg <= sign_extend_pp5;
        sign_extend_pp9_reg <= sign_extend_pp9;
        sign_extend_pp12_reg <= sign_extend_pp12;
    end
end
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        row1_4bits_reg <= 48'b0;
        row2_4bits_reg <= 48'b0;
        row1_8bit_final_reg <= 48'b0;
        row2_8bit_final_reg <= 48'b0;
        mode_reg <= 5'b0;
        is_B_normal_reg <= 3'b0;
        sum1_reg <= 25'b0;
        carry1_reg <= 25'b0;
        sum2_reg <= 25'b0;
        carry2_reg <= 25'b0;
        sum3_reg <= 25'b0;
        carry3_reg <= 25'b0;
        sum4_reg <= 1'b0;
        sum5_reg <= 1'b0;
        carry4_reg <= 1'b0;
        carry5_reg <= 1'b0;
        sum6_reg <= 1'b0;
        sum7_reg <= 1'b0;
        carry6_reg <= 1'b0;
        carry7_reg <= 1'b0;
        sum8_reg <= 1'b0;
        sum9_reg <= 1'b0;
        carry8_reg <= 1'b0;
        carry9_reg <= 1'b0;
        sum10_reg <= 1'b0;
        sum11_reg <= 1'b0;
        carry10_reg <= 1'b0;
        carry11_reg <= 1'b0;
        sum12_reg <= 1'b0;
        sum13_reg <= 1'b0;
        carry12_reg <= 1'b0;
        carry13_reg <= 1'b0;
        sum14_reg <= 1'b0;
        sum15_reg <= 1'b0;
        carry14_reg <= 1'b0;
        carry15_reg <= 1'b0;
        s_reg <= 12'b0;
        sign_extend_pp13_reg <= {WIDTH{1'b0}};
        sign_extend_pp4_reg <= {WIDTH+3{1'b0}};
        sign_extend_pp8_reg <= {WIDTH+3{1'b0}};
        sign_extend_pp13_width_reg <= {WIDTH+3{1'b0}};
        only_for_11bits_sum_reg <= 1'b0;
        only_for_11bits_carry_reg <= 1'b0;
    end else begin
        row1_4bits_reg <= row1_4bits;
        row2_4bits_reg <= row2_4bits;
        row1_8bit_final_reg <= row1_8bit_final;
        row2_8bit_final_reg <= row2_8bit_final;
        mode_reg <= mode;
        is_B_normal_reg <= is_B_normal;
        sum1_reg <= sum1;
        carry1_reg <= carry1;
        sum2_reg <= sum2;
        carry2_reg <= carry2;
        sum3_reg <= sum3;
        carry3_reg <= carry3;
        sum4_reg <= sum4;
        sum5_reg <= sum5;
        carry4_reg <= carry4;
        carry5_reg <= carry5;
        sum6_reg <= sum6;
        sum7_reg <= sum7;
        carry6_reg <= carry6;
        carry7_reg <= carry7;
        sum8_reg <= sum8;
        sum9_reg <= sum9;
        carry8_reg <= carry8;
        carry9_reg <= carry9;
        sum10_reg <= sum10;
        sum11_reg <= sum11;
        carry10_reg <= carry10;
        carry11_reg <= carry11;
        sum12_reg <= sum12;
        sum13_reg <= sum13;
        carry12_reg <= carry12;
        carry13_reg <= carry13;
        sum14_reg <= sum14;
        sum15_reg <= sum15;
        carry14_reg <= carry14;
        carry15_reg <= carry15;
        s_reg <= {s12, s11, s10, s9, s8, s7, s6, s5, s4, s3, s2, s1};
        sign_extend_pp13_reg <= sign_extend_pp13;
        sign_extend_pp4_reg <= sign_extend_pp4;
        sign_extend_pp8_reg <= sign_extend_pp8;
        sign_extend_pp13_width_reg <= {{3{sign_extend_pp13[WIDTH-1]}}, sign_extend_pp13};
        only_for_11bits_sum_reg <= only_for_11bits_sum;
        only_for_11bits_carry_reg <= only_for_11bits_carry;
    end
end

//second stage - 使用寄存的信号
wire [16:0] sum16, carry16;
wire cout16;
wire [15:0] sum17, carry17;
wire cout17;
wire sum18, carry18;
wire sum19, carry19;
wire sum20, carry20;
wire sum21, carry21;
wire sum22, carry22;
wire [7:0] sum23, carry23;
wire sum24, carry24;
wire sum25, carry25;
wire sum26, carry26;
wire sum27, carry27;
wire sum28, carry28;
wire sum29, carry29;
wire sum30, carry30;
wire sum31, carry31;
wire u17_compress_a;
assign u17_compress_a = mode_reg[1] ? only_for_11bits_sum_reg : sign_extend_pp8_reg[WIDTH+1];

compressor42 #(17) u16_compress(
    .a({sum1_reg[20:4]}), 
    .b(carry1_reg[19:3]), 
    .c({sum2_reg[12:0], sum13_reg, sum12_reg, sign_extend_pp5_reg[1:0]}), 
    .d({carry2_reg[11:0], carry13_reg, carry12_reg, s_reg[5], 1'b0, s_reg[4]}), 
    .cin(1'b0), 
    .sum(sum16), 
    .carry(carry16), 
    .cout(cout16)
);

compressor42 #(16) u17_compress(
    .a({sign_extend_pp8_reg[WIDTH+2], u17_compress_a, sum9_reg, sum8_reg, sum2_reg[24:13]}), 
    .b({only_for_11bits_carry_reg & mode_reg[1], carry9_reg, carry8_reg, carry2_reg[24:12]}),
    .c(sum3_reg[20:5]), 
    .d(carry3_reg[19:4]), 
    .cin(cout16 & (mode_reg[0])), 
    .sum(sum17), 
    .carry(carry17), 
    .cout(cout17)
);                        

HA u18_compress(.a(sum1_reg[2]), .b(carry1_reg[1]), .sum(sum18), .carry(carry18));
HA u19_compress(.a(sum1_reg[3]), .b(carry1_reg[2]), .sum(sum19), .carry(carry19));
HA u20_compress(.a(sum3_reg[2]), .b(carry3_reg[1]), .sum(sum20), .carry(carry20));
HA u21_compress(.a(sum3_reg[3]), .b(carry3_reg[2]), .sum(sum21), .carry(carry21));
compressor32 #(1) u22_compress(.in1(sum3_reg[4]), .in2(carry3_reg[3]), .in3(sign_extend_pp13_reg[0]), .sum(sum22), .cout(carry22));
compressor32 #(8) u24_compress(
    .in1({sign_extend_pp4_reg[WIDTH+2:WIDTH+1], sum7_reg, sum6_reg, sum1_reg[24:21]}), 
    .in2({1'b0, carry7_reg, carry6_reg, carry1_reg[24:20]}), 
    .in3(sign_extend_pp13_reg[8:1]), 
    .sum(sum23), 
    .cout(carry23)
);

compressor32 #(1) u25_compress(.in1(cout17), .in2(sum3_reg[21]), .in3(carry3_reg[20]), .sum(sum24), .cout(carry24));
HA u26_compress(.a(sum3_reg[22]), .b(carry3_reg[21]), .sum(sum25), .carry(carry25));
HA u27_compress(.a(sum3_reg[23]), .b(carry3_reg[22]), .sum(sum26), .carry(carry26));
HA u28_compress(.a(sum3_reg[24]), .b(carry3_reg[23]), .sum(sum27), .carry(carry27));
HA u29_compress(.a(sum10_reg), .b(carry3_reg[24]), .sum(sum28), .carry(carry28));
HA u30_compress(.a(sum11_reg), .b(carry10_reg), .sum(sum29), .carry(carry29));
HA u31_compress(.a(sign_extend_pp12_reg[WIDTH+1]), .b(carry11_reg), .sum(sum30), .carry(carry30));      

wire [47:0] row1_11bits, row2_11bits;
assign row1_11bits = {1'b0, sum30, sum29, sum28, sum27, sum26, sum25, sum24, sum17, 1'b0, sum16[14:0], sum19, sum18, sum1_reg[1:0], sum5_reg, sum4_reg, sign_extend_pp1_reg[1:0]};
assign row2_11bits = {1'b0, carry29, carry28, carry27, carry26, carry25, carry24, carry17, 2'b0, carry16[13:0], carry19, carry18, s_reg[3], carry1_reg[0], carry5_reg, carry4_reg, s_reg[1], 1'b0, s_reg[0]};

//third stage, only for 24bits mode
wire sum32, carry32;
wire sum33, carry33;
wire [31:0] sum34, carry34;
wire cout34;
HA u32_compress(.a(sum16[6]), .b(carry16[5]), .sum(sum32), .carry(carry32));
HA u33_compress(.a(sum16[7]), .b(carry16[6]), .sum(sum33), .carry(carry33));
compressor42 #(32) u34_compress(
    .a({sum30, sum29, sum28, sum27, sum26, sum25, sum24, sum17, sum16[16:8]}), 
    .b({carry29, carry28, carry27, carry26, carry25, carry24, carry17, carry16[16:7]}), 
    .c({sign_extend_pp13_reg[WIDTH-1:9], sum23, sum22, sum21, sum20, sum3_reg[1:0], sum15_reg, sum14_reg, sign_extend_pp9_reg[1:0]}), 
    .d({14'b0, carry23, carry22, carry21, carry20, s_reg[11], carry3_reg[0], carry15_reg, carry14_reg, s_reg[9], 1'b0, s_reg[8]}), 
    .cin(1'b0), 
    .sum(sum34), 
    .carry(carry34), 
    .cout(cout34)
);

//use csa to compress the final sum - 使用寄存的信号
wire [47:0] row1_24bits, row2_24bits;
assign row1_24bits = {sum34[31:0], sum33, sum32, sum16[5:0], sum19, sum18, sum1_reg[1:0], sum5_reg, sum4_reg, sign_extend_pp1_reg[1:0]};
assign row2_24bits = {carry34[30:0], carry33, carry32, s_reg[7], carry16[4:0], carry19, carry18, s_reg[3], carry1_reg[0], carry5_reg, carry4_reg, s_reg[1], 1'b0, s_reg[0]};
reg [47:0] sum35, carry35;

always @(*)
begin
    case(mode_reg)  // 使用寄存的mode信号
        5'b00001: begin  // 24bits mode
            sum35 = row1_24bits;
            carry35 = row2_24bits;
        end        
        5'b00010: begin  // 11bits mode
            sum35 = row1_11bits;
            carry35 = row2_11bits;
        end        
        5'b00100, 5'b01000: begin  // int8 or bf16 mode
            sum35 = row1_8bit_final_reg;  // 使用寄存的信号
            carry35 = row2_8bit_final_reg;
        end        
        5'b10000: begin  // int4 mode
            sum35 = row1_4bits_reg;  // 使用寄存的信号
            carry35 = row2_4bits_reg;
        end        
        default: begin  // default case
            sum35 = 0;
            carry35 = 0;
        end
    endcase
end

wire [7:0] ADD8_A1, ADD8_A2, ADD8_A3, ADD8_A4, ADD8_A5, ADD8_A6;
wire [7:0] ADD8_B1, ADD8_B2, ADD8_B3, ADD8_B4, ADD8_B5, ADD8_B6;
wire ADD_G1, ADD_G2, ADD_G3, ADD_G4, ADD_G5, ADD_G6;
wire ADD_P1, ADD_P2, ADD_P3, ADD_P4, ADD_P5, ADD_P6;

assign ADD8_A1 = sum35[7:0];
assign ADD8_B1 = carry35[7:0];
assign ADD8_A2 = sum35[15:8];
assign ADD8_B2 = carry35[15:8];
assign ADD8_A3 = sum35[23:16];
assign ADD8_B3 = carry35[23:16];
assign ADD8_A4 = sum35[31:24];
assign ADD8_B4 = carry35[31:24];
assign ADD8_A5 = sum35[39:32];
assign ADD8_B5 = carry35[39:32];
assign ADD8_A6 = sum35[47:40];
assign ADD8_B6 = carry35[47:40];

wire is8  = mode_reg[4];  // 使用寄存的mode信号
wire is16 = mode_reg[2] | mode_reg[3]; 
wire is24 = mode_reg[1];
wire is48 = mode_reg[0];

wire ADD8_CIN1 = 1'b0;
wire ADD8_CIN2 = (~is8) & ADD_G1;
wire ADD8_CIN3 = (is8 | is16) ? 1'b0 : (ADD_G2 | (ADD_G1 & ADD_P2));
wire ADD8_CIN4 = (is8 | is24) ? 1'b0 : (ADD_G3 | (~is16) & ((ADD_G2 & ADD_P3) | (ADD_G1 & ADD_P2 & ADD_P3)));
wire ADD8_CIN5 = (is8 | is16) ? 1'b0 : ADD_G4 | ((~is24) & ((ADD_G3 & ADD_P4) | (ADD_G2 & ADD_P3 & ADD_P4) |
                                         (ADD_G1 & ADD_P2 & ADD_P3 & ADD_P4)));
wire ADD8_CIN6 = is8  ? 1'b0 :
                 is16 ? ADD_G5 : (ADD_G5 | (ADD_G4 & ADD_P5) | ((~is24) & ((ADD_G3 & ADD_P4 & ADD_P5) | (ADD_G2 & ADD_P3 & ADD_P4 & ADD_P5) |
                               (ADD_G1 & ADD_P2 & ADD_P3 & ADD_P4 & ADD_P5))));

// Fix the carry chain for the 48-bit adder:
add_8 u36_add8_1(.ADD8_A(ADD8_A1), .ADD8_B(ADD8_B1), .ADD8_CIN(ADD8_CIN1), .ADD_OUT(result_o[7:0]), .ADD_G(ADD_G1), .ADD_P(ADD_P1));
add_8 u37_add8_2(.ADD8_A(ADD8_A2), .ADD8_B(ADD8_B2), .ADD8_CIN(ADD8_CIN2), .ADD_OUT(result_o[15:8]), .ADD_G(ADD_G2), .ADD_P(ADD_P2));
add_8 u38_add8_3(.ADD8_A(ADD8_A3), .ADD8_B(ADD8_B3), .ADD8_CIN(ADD8_CIN3), .ADD_OUT(result_o[23:16]), .ADD_G(ADD_G3), .ADD_P(ADD_P3));
add_8 u39_add8_4(.ADD8_A(ADD8_A4), .ADD8_B(ADD8_B4), .ADD8_CIN(ADD8_CIN4), .ADD_OUT(result_o[31:24]), .ADD_G(ADD_G4), .ADD_P(ADD_P4));
add_8 u40_add8_5(.ADD8_A(ADD8_A5), .ADD8_B(ADD8_B5), .ADD8_CIN(ADD8_CIN5), .ADD_OUT(result_o[39:32]), .ADD_G(ADD_G5), .ADD_P(ADD_P5));
add_8 u41_add8_6(.ADD8_A(ADD8_A6), .ADD8_B(ADD8_B6), .ADD8_CIN(ADD8_CIN6), .ADD_OUT(result_o[47:40]), .ADD_G(ADD_G6), .ADD_P(ADD_P6));
endmodule