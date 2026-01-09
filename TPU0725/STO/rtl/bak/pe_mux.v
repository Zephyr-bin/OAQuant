`timescale 1ns/1ps

module pe_mux(
    //Global signals
    clk,
    rst_n,
    //signal from main controller
    matrix_mode_i,
    mixed_mode_i,
    matrix_Arow_i,
    A_pingpong_i,
    B_pingpong_i,
    res_pingpong_i,
    //signal from pe
    pe_finish_mul_i,
    pe_result0_mul_i,
    pe_result1_mul_i,
    pe_result2_mul_i,
    pe_result3_mul_i,
    pe_result4_mul_i,
    pe_result5_mul_i,
    pe_result6_mul_i,
    pe_result7_mul_i,
    pe_result8_mul_i,
    pe_result9_mul_i,
    pe_result10_mul_i,
    pe_result11_mul_i,
    pe_result12_mul_i,
    pe_result13_mul_i,
    pe_result14_mul_i,
    pe_result15_mul_i,
    pe_result16_mul_i,
    pe_result17_mul_i,
    pe_result18_mul_i,
    pe_result19_mul_i,
    pe_result20_mul_i,
    pe_result21_mul_i,
    pe_result22_mul_i,
    pe_result23_mul_i,
    pe_result24_mul_i,
    pe_result25_mul_i,
    pe_result26_mul_i,
    pe_result27_mul_i,
    pe_result28_mul_i,
    pe_result29_mul_i,
    pe_result30_mul_i,
    pe_result31_mul_i,
    pe_result0_add_i,
    pe_result1_add_i,
    pe_result2_add_i,
    pe_result3_add_i,
    pe_result4_add_i,
    pe_result5_add_i,
    pe_result6_add_i,
    pe_result7_add_i,
    pe_result8_add_i,
    pe_result9_add_i,
    pe_result10_add_i,
    pe_result11_add_i,
    pe_result12_add_i,
    pe_result13_add_i,
    pe_result14_add_i,
    pe_result15_add_i,
    //signal from sram
    brvalid0_i,
    brvalid1_i,
    brvalid2_i,
    brvalid3_i,
    brvalid4_i,
    brvalid5_i,
    brvalid6_i,
    brvalid7_i,
    brvalid8_i,
    brvalid9_i,
    brvalid10_i,
    brvalid11_i,
    brvalid12_i,
    brvalid13_i,
    brvalid14_i,
    brvalid15_i,
    brvalid16_i,
    brvalid17_i,
    brvalid18_i,
    brvalid19_i,
    brvalid20_i,
    brvalid21_i,
    brvalid22_i,
    brvalid23_i,
    brvalid24_i,
    brvalid25_i,
    brvalid26_i,
    brvalid27_i,
    brvalid28_i,
    brvalid29_i,
    brvalid30_i,
    brvalid31_i,
    brvalid32_i,
    brvalid33_i,
    brvalid34_i,
    brvalid35_i,
    brvalid36_i,
    brvalid37_i,
    brvalid38_i,
    brvalid39_i,
    brvalid40_i,
    brvalid41_i,
    brvalid42_i,
    brvalid43_i,
    brvalid44_i,
    brvalid45_i,
    brvalid46_i,
    brvalid47_i,
    brvalid48_i,
    brvalid50_i,
    brvalid52_i,
    brvalid54_i,
    brvalid56_i,
    brvalid60_i,
    brvalid64_i,
    brvalid72_i,
    //SRC1
    brdata0_i,
    brdata1_i,
    brdata2_i,
    brdata3_i,
    brdata4_i,
    brdata5_i,
    brdata6_i,
    brdata7_i,
    brdata8_i,
    brdata9_i,
    brdata10_i,
    brdata11_i,
    brdata12_i,
    brdata13_i,
    brdata14_i,
    brdata15_i,
    brdata16_i,
    brdata17_i,
    brdata18_i,
    brdata19_i,
    brdata20_i,
    brdata21_i,
    brdata22_i,
    brdata23_i,
    brdata24_i,
    brdata25_i,
    brdata26_i,
    brdata27_i,
    brdata28_i,
    brdata29_i,
    brdata30_i,
    brdata31_i,
    //SRC2
    brdata32_i,
    brdata33_i,
    brdata34_i,
    brdata35_i,
    brdata36_i,
    brdata37_i,
    brdata38_i,
    brdata39_i,
    brdata40_i,
    brdata41_i,
    brdata42_i,
    brdata43_i,
    brdata44_i,
    brdata45_i,
    brdata46_i,
    brdata47_i,
    //SRC3
    brdata48_i,
    brdata49_i,
    brdata50_i,
    brdata51_i,
    brdata52_i,
    brdata53_i,
    brdata54_i,
    brdata55_i,
    brdata56_i,
    brdata57_i,
    brdata58_i,
    brdata59_i,
    brdata60_i,
    brdata61_i,
    brdata62_i,
    brdata63_i,
    //Mid result
    brdata64_i,
    brdata65_i,
    brdata66_i,
    brdata67_i,
    brdata68_i,
    brdata69_i,
    brdata70_i,
    brdata71_i,
    brdata72_i,
    brdata73_i,
    brdata74_i,
    brdata75_i,
    brdata76_i,
    brdata77_i,
    brdata78_i,
    brdata79_i,
    //signal to pe
    pe_req_mul_o,
    pe_req_add_o,
    last_mul_o,
    mac_start_o,
    sto2pe_src1_0_o,
    sto2pe_src1_1_o,
    sto2pe_src1_2_o,
    sto2pe_src1_3_o,
    sto2pe_src1_4_o,
    sto2pe_src1_5_o,
    sto2pe_src1_6_o,
    sto2pe_src1_7_o,
    sto2pe_src1_8_o,
    sto2pe_src1_9_o,
    sto2pe_src1_10_o,
    sto2pe_src1_11_o,
    sto2pe_src1_12_o,
    sto2pe_src1_13_o,
    sto2pe_src1_14_o,
    sto2pe_src1_15_o,
    sto2pe_src1_16_o,
    sto2pe_src1_17_o,
    sto2pe_src1_18_o,
    sto2pe_src1_19_o,
    sto2pe_src1_20_o,
    sto2pe_src1_21_o,
    sto2pe_src1_22_o,
    sto2pe_src1_23_o,
    sto2pe_src1_24_o,
    sto2pe_src1_25_o,
    sto2pe_src1_26_o,
    sto2pe_src1_27_o,
    sto2pe_src1_28_o,
    sto2pe_src1_29_o,
    sto2pe_src1_30_o,
    sto2pe_src1_31_o,
    sto2pe_src2_0_o,
    sto2pe_src2_1_o,
    sto2pe_src2_2_o,
    sto2pe_src2_3_o,
    sto2pe_src2_4_o,
    sto2pe_src2_5_o,
    sto2pe_src2_6_o,
    sto2pe_src2_7_o,
    sto2pe_src2_8_o,
    sto2pe_src2_9_o,
    sto2pe_src2_10_o,
    sto2pe_src2_11_o,
    sto2pe_src2_12_o,
    sto2pe_src2_13_o,
    sto2pe_src2_14_o,
    sto2pe_src2_15_o,
    sto2pe_src2_16_o,
    sto2pe_src2_17_o,
    sto2pe_src2_18_o,
    sto2pe_src2_19_o,
    sto2pe_src2_20_o,
    sto2pe_src2_21_o,
    sto2pe_src2_22_o,
    sto2pe_src2_23_o,
    sto2pe_src2_24_o,
    sto2pe_src2_25_o,
    sto2pe_src2_26_o,
    sto2pe_src2_27_o,
    sto2pe_src2_28_o,
    sto2pe_src2_29_o,
    sto2pe_src2_30_o,
    sto2pe_src2_31_o,
    sto2pe_src3_0_o,
    sto2pe_src3_1_o,
    sto2pe_src3_2_o,
    sto2pe_src3_3_o,
    sto2pe_src3_4_o,
    sto2pe_src3_5_o,
    sto2pe_src3_6_o,
    sto2pe_src3_7_o,
    sto2pe_src3_8_o,
    sto2pe_src3_9_o,
    sto2pe_src3_10_o,
    sto2pe_src3_11_o,
    sto2pe_src3_12_o,
    sto2pe_src3_13_o,
    sto2pe_src3_14_o,
    sto2pe_src3_15_o,
    sto2pe_src4_0_o,
    sto2pe_src4_1_o,
    sto2pe_src4_2_o,
    sto2pe_src4_3_o,
    sto2pe_src4_4_o,
    sto2pe_src4_5_o,
    sto2pe_src4_6_o,
    sto2pe_src4_7_o,
    sto2pe_src4_8_o,
    sto2pe_src4_9_o,
    sto2pe_src4_10_o,
    sto2pe_src4_11_o,
    sto2pe_src4_12_o,
    sto2pe_src4_13_o,
    sto2pe_src4_14_o,
    sto2pe_src4_15_o,
    //signals to sto
    pe_result0_mul,
    pe_result1_mul,
    pe_result2_mul,
    pe_result3_mul,
    pe_result4_mul,
    pe_result5_mul,
    pe_result6_mul,
    pe_result7_mul,
    pe_result8_mul,
    pe_result9_mul,
    pe_result10_mul,
    pe_result11_mul,
    pe_result12_mul,
    pe_result13_mul,
    pe_result14_mul,
    pe_result15_mul,
    pe_result0_add,
    pe_result1_add,
    pe_result2_add,
    pe_result3_add,
    pe_result4_add,
    pe_result5_add,
    pe_result6_add,
    pe_result7_add,
    pe_result8_add,
    pe_result9_add,
    pe_result10_add,
    pe_result11_add,
    pe_result12_add,
    pe_result13_add,
    pe_result14_add,
    pe_result15_add,
    pe_finish_mul
);
input clk;
input rst_n;
input [1:0]matrix_mode_i;
input mixed_mode_i;
input [5:0]matrix_Arow_i;
input A_pingpong_i;
input B_pingpong_i;
input res_pingpong_i;
input pe_finish_mul_i;
input [255:0] pe_result0_mul_i;
input [255:0] pe_result1_mul_i;
input [255:0] pe_result2_mul_i;
input [255:0] pe_result3_mul_i;
input [255:0] pe_result4_mul_i;
input [255:0] pe_result5_mul_i;
input [255:0] pe_result6_mul_i;
input [255:0] pe_result7_mul_i;
input [255:0] pe_result8_mul_i;
input [255:0] pe_result9_mul_i;
input [255:0] pe_result10_mul_i;
input [255:0] pe_result11_mul_i;
input [255:0] pe_result12_mul_i;
input [255:0] pe_result13_mul_i;
input [255:0] pe_result14_mul_i;
input [255:0] pe_result15_mul_i;
input [255:0] pe_result16_mul_i;
input [255:0] pe_result17_mul_i;
input [255:0] pe_result18_mul_i;
input [255:0] pe_result19_mul_i;
input [255:0] pe_result20_mul_i;
input [255:0] pe_result21_mul_i;
input [255:0] pe_result22_mul_i;
input [255:0] pe_result23_mul_i;
input [255:0] pe_result24_mul_i;
input [255:0] pe_result25_mul_i;
input [255:0] pe_result26_mul_i;
input [255:0] pe_result27_mul_i;
input [255:0] pe_result28_mul_i;
input [255:0] pe_result29_mul_i;
input [255:0] pe_result30_mul_i;
input [255:0] pe_result31_mul_i;
input [31:0] pe_result0_add_i;
input [31:0] pe_result1_add_i;
input [31:0] pe_result2_add_i;
input [31:0] pe_result3_add_i;
input [31:0] pe_result4_add_i;
input [31:0] pe_result5_add_i;
input [31:0] pe_result6_add_i;
input [31:0] pe_result7_add_i;
input [31:0] pe_result8_add_i;
input [31:0] pe_result9_add_i;
input [31:0] pe_result10_add_i;
input [31:0] pe_result11_add_i;
input [31:0] pe_result12_add_i;
input [31:0] pe_result13_add_i;
input [31:0] pe_result14_add_i;
input [31:0] pe_result15_add_i;
input brvalid0_i;
input brvalid1_i;
input brvalid2_i;
input brvalid3_i;
input brvalid4_i;
input brvalid5_i;
input brvalid6_i;
input brvalid7_i;
input brvalid8_i;
input brvalid9_i;
input brvalid10_i;
input brvalid11_i;
input brvalid12_i;
input brvalid13_i;
input brvalid14_i;
input brvalid15_i;
input brvalid16_i;
input brvalid17_i;
input brvalid18_i;
input brvalid19_i;
input brvalid20_i;
input brvalid21_i;
input brvalid22_i;
input brvalid23_i;
input brvalid24_i;
input brvalid25_i;
input brvalid26_i;
input brvalid27_i;
input brvalid28_i;
input brvalid29_i;
input brvalid30_i;
input brvalid31_i;
input brvalid32_i;
input brvalid33_i;
input brvalid34_i;
input brvalid35_i;
input brvalid36_i;
input brvalid37_i;
input brvalid38_i;
input brvalid39_i;
input brvalid40_i;
input brvalid41_i;
input brvalid42_i;
input brvalid43_i;
input brvalid44_i;
input brvalid45_i;
input brvalid46_i;
input brvalid47_i;
input brvalid48_i;
input brvalid50_i;
input brvalid52_i;
input brvalid54_i;
input brvalid56_i;
input brvalid60_i;
input brvalid64_i;
input brvalid72_i;
input [127:0] brdata0_i;
input [127:0] brdata1_i;
input [127:0] brdata2_i;
input [127:0] brdata3_i;
input [127:0] brdata4_i;
input [127:0] brdata5_i;
input [127:0] brdata6_i;
input [127:0] brdata7_i;
input [127:0] brdata8_i;
input [127:0] brdata9_i;
input [127:0] brdata10_i;
input [127:0] brdata11_i;
input [127:0] brdata12_i;
input [127:0] brdata13_i;
input [127:0] brdata14_i;
input [127:0] brdata15_i;
input [127:0] brdata16_i;
input [127:0] brdata17_i;
input [127:0] brdata18_i;
input [127:0] brdata19_i;
input [127:0] brdata20_i;
input [127:0] brdata21_i;
input [127:0] brdata22_i;
input [127:0] brdata23_i;
input [127:0] brdata24_i;
input [127:0] brdata25_i;
input [127:0] brdata26_i;
input [127:0] brdata27_i;
input [127:0] brdata28_i;
input [127:0] brdata29_i;
input [127:0] brdata30_i;
input [127:0] brdata31_i;
input [31:0] brdata32_i;
input [31:0] brdata33_i;
input [31:0] brdata34_i;
input [31:0] brdata35_i;
input [31:0] brdata36_i;
input [31:0] brdata37_i;
input [31:0] brdata38_i;
input [31:0] brdata39_i;
input [31:0] brdata40_i;
input [31:0] brdata41_i;
input [31:0] brdata42_i;
input [31:0] brdata43_i;
input [31:0] brdata44_i;
input [31:0] brdata45_i;
input [31:0] brdata46_i;
input [31:0] brdata47_i;
input [31:0] brdata48_i;
input [31:0] brdata49_i;
input [31:0] brdata50_i;
input [31:0] brdata51_i;
input [31:0] brdata52_i;
input [31:0] brdata53_i;
input [31:0] brdata54_i;
input [31:0] brdata55_i;
input [31:0] brdata56_i;
input [31:0] brdata57_i;
input [31:0] brdata58_i;
input [31:0] brdata59_i;
input [31:0] brdata60_i;
input [31:0] brdata61_i;
input [31:0] brdata62_i;
input [31:0] brdata63_i;
input [31:0] brdata64_i;
input [31:0] brdata65_i;
input [31:0] brdata66_i;
input [31:0] brdata67_i;
input [31:0] brdata68_i;
input [31:0] brdata69_i;
input [31:0] brdata70_i;
input [31:0] brdata71_i;
input [31:0] brdata72_i;
input [31:0] brdata73_i;
input [31:0] brdata74_i;
input [31:0] brdata75_i;
input [31:0] brdata76_i;
input [31:0] brdata77_i;
input [31:0] brdata78_i;
input [31:0] brdata79_i;
output wire pe_req_mul_o;
output wire pe_req_add_o;
output reg last_mul_o;
output reg mac_start_o;
output reg[31:0] sto2pe_src1_0_o;
output reg[31:0] sto2pe_src1_1_o;
output reg[31:0] sto2pe_src1_2_o;
output reg[31:0] sto2pe_src1_3_o;
output reg[31:0] sto2pe_src1_4_o;
output reg[31:0] sto2pe_src1_5_o;
output reg[31:0] sto2pe_src1_6_o;
output reg[31:0] sto2pe_src1_7_o;
output reg[31:0] sto2pe_src1_8_o;
output reg[31:0] sto2pe_src1_9_o;
output reg[31:0] sto2pe_src1_10_o;
output reg[31:0] sto2pe_src1_11_o;
output reg[31:0] sto2pe_src1_12_o;
output reg[31:0] sto2pe_src1_13_o;
output reg[31:0] sto2pe_src1_14_o;
output reg[31:0] sto2pe_src1_15_o;
output reg[31:0] sto2pe_src1_16_o;
output reg[31:0] sto2pe_src1_17_o;
output reg[31:0] sto2pe_src1_18_o;
output reg[31:0] sto2pe_src1_19_o;
output reg[31:0] sto2pe_src1_20_o;
output reg[31:0] sto2pe_src1_21_o;
output reg[31:0] sto2pe_src1_22_o;
output reg[31:0] sto2pe_src1_23_o;
output reg[31:0] sto2pe_src1_24_o;
output reg[31:0] sto2pe_src1_25_o;
output reg[31:0] sto2pe_src1_26_o;
output reg[31:0] sto2pe_src1_27_o;
output reg[31:0] sto2pe_src1_28_o;
output reg[31:0] sto2pe_src1_29_o;
output reg[31:0] sto2pe_src1_30_o;
output reg[31:0] sto2pe_src1_31_o;
output reg[31:0] sto2pe_src2_0_o;
output reg[31:0] sto2pe_src2_1_o;
output reg[31:0] sto2pe_src2_2_o;
output reg[31:0] sto2pe_src2_3_o;
output reg[31:0] sto2pe_src2_4_o;
output reg[31:0] sto2pe_src2_5_o;
output reg[31:0] sto2pe_src2_6_o;
output reg[31:0] sto2pe_src2_7_o;
output reg[31:0] sto2pe_src2_8_o;
output reg[31:0] sto2pe_src2_9_o;
output reg[31:0] sto2pe_src2_10_o;
output reg[31:0] sto2pe_src2_11_o;
output reg[31:0] sto2pe_src2_12_o;
output reg[31:0] sto2pe_src2_13_o;
output reg[31:0] sto2pe_src2_14_o;
output reg[31:0] sto2pe_src2_15_o;
output reg[31:0] sto2pe_src2_16_o;
output reg[31:0] sto2pe_src2_17_o;
output reg[31:0] sto2pe_src2_18_o;
output reg[31:0] sto2pe_src2_19_o;
output reg[31:0] sto2pe_src2_20_o;
output reg[31:0] sto2pe_src2_21_o;
output reg[31:0] sto2pe_src2_22_o;
output reg[31:0] sto2pe_src2_23_o;
output reg[31:0] sto2pe_src2_24_o;
output reg[31:0] sto2pe_src2_25_o;
output reg[31:0] sto2pe_src2_26_o;
output reg[31:0] sto2pe_src2_27_o;
output reg[31:0] sto2pe_src2_28_o;
output reg[31:0] sto2pe_src2_29_o;
output reg[31:0] sto2pe_src2_30_o;
output reg[31:0] sto2pe_src2_31_o;
output reg[31:0] sto2pe_src3_0_o;
output reg[31:0] sto2pe_src3_1_o;
output reg[31:0] sto2pe_src3_2_o;
output reg[31:0] sto2pe_src3_3_o;
output reg[31:0] sto2pe_src3_4_o;
output reg[31:0] sto2pe_src3_5_o;
output reg[31:0] sto2pe_src3_6_o;
output reg[31:0] sto2pe_src3_7_o;
output reg[31:0] sto2pe_src3_8_o;
output reg[31:0] sto2pe_src3_9_o;
output reg[31:0] sto2pe_src3_10_o;
output reg[31:0] sto2pe_src3_11_o;
output reg[31:0] sto2pe_src3_12_o;
output reg[31:0] sto2pe_src3_13_o;
output reg[31:0] sto2pe_src3_14_o;
output reg[31:0] sto2pe_src3_15_o;
output reg[31:0] sto2pe_src4_0_o;
output reg[31:0] sto2pe_src4_1_o;
output reg[31:0] sto2pe_src4_2_o;
output reg[31:0] sto2pe_src4_3_o;
output reg[31:0] sto2pe_src4_4_o;
output reg[31:0] sto2pe_src4_5_o;
output reg[31:0] sto2pe_src4_6_o;
output reg[31:0] sto2pe_src4_7_o;
output reg[31:0] sto2pe_src4_8_o;
output reg[31:0] sto2pe_src4_9_o;
output reg[31:0] sto2pe_src4_10_o;
output reg[31:0] sto2pe_src4_11_o;
output reg[31:0] sto2pe_src4_12_o;
output reg[31:0] sto2pe_src4_13_o;
output reg[31:0] sto2pe_src4_14_o;
output reg[31:0] sto2pe_src4_15_o;
output reg[127:0] pe_result0_mul;
output reg[127:0] pe_result1_mul;
output reg[127:0] pe_result2_mul;
output reg[127:0] pe_result3_mul;
output reg[127:0] pe_result4_mul;
output reg[127:0] pe_result5_mul;
output reg[127:0] pe_result6_mul;
output reg[127:0] pe_result7_mul;
output reg[127:0] pe_result8_mul;
output reg[127:0] pe_result9_mul;
output reg[127:0] pe_result10_mul;
output reg[127:0] pe_result11_mul;
output reg[127:0] pe_result12_mul;
output reg[127:0] pe_result13_mul;
output reg[127:0] pe_result14_mul;
output reg[127:0] pe_result15_mul;
output wire[31:0] pe_result0_add;
output wire[31:0] pe_result1_add;
output wire[31:0] pe_result2_add;
output wire[31:0] pe_result3_add;
output wire[31:0] pe_result4_add;
output wire[31:0] pe_result5_add;
output wire[31:0] pe_result6_add;
output wire[31:0] pe_result7_add;
output wire[31:0] pe_result8_add;
output wire[31:0] pe_result9_add;
output wire[31:0] pe_result10_add;
output wire[31:0] pe_result11_add;
output wire[31:0] pe_result12_add;
output wire[31:0] pe_result13_add;
output wire[31:0] pe_result14_add;
output wire[31:0] pe_result15_add;
output wire pe_finish_mul;

localparam FP32 = 2'b00;
localparam FP16 = 2'b01;
localparam INT8 = 2'b10;
localparam INT4 = 2'b11;


reg pe_finish_mul_r;
reg brvlaid0_r;
reg brvalid16_r;
always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        pe_finish_mul_r <= 1'b0;
        brvlaid0_r <= 1'b0;
        brvalid16_r <= 1'b0;
    end
    else
    begin
        pe_finish_mul_r <= pe_finish_mul_i;
        brvlaid0_r <= brvalid0_i;
        brvalid16_r <= brvalid16_i;
    end
end

assign pe_finish_mul = matrix_mode_i == INT8 ? (pe_finish_mul_i || pe_finish_mul_r) : pe_finish_mul_i;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        mac_start_o <= 1'b0;
    else if(mac_start_o)
        mac_start_o <= 1'b0;
    else if((brvalid0_i && !brvlaid0_r) || (brvalid16_i && !brvalid16_r))
        mac_start_o <= 1'b1;
end

reg [127:0] pe_result0_mul_r;
reg [127:0] pe_result1_mul_r;
reg [127:0] pe_result2_mul_r;
reg [127:0] pe_result3_mul_r;
reg [127:0] pe_result4_mul_r;
reg [127:0] pe_result5_mul_r;
reg [127:0] pe_result6_mul_r;
reg [127:0] pe_result7_mul_r;
reg [127:0] pe_result8_mul_r;
reg [127:0] pe_result9_mul_r;
reg [127:0] pe_result10_mul_r;
reg [127:0] pe_result11_mul_r;
reg [127:0] pe_result12_mul_r;
reg [127:0] pe_result13_mul_r;
reg [127:0] pe_result14_mul_r;
reg [127:0] pe_result15_mul_r;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        pe_result0_mul_r <= 128'h0;
        pe_result1_mul_r <= 128'h0;
        pe_result2_mul_r <= 128'h0;
        pe_result3_mul_r <= 128'h0;
        pe_result4_mul_r <= 128'h0;
        pe_result5_mul_r <= 128'h0;
        pe_result6_mul_r <= 128'h0;
        pe_result7_mul_r <= 128'h0;
        pe_result8_mul_r <= 128'h0;
        pe_result9_mul_r <= 128'h0;
        pe_result10_mul_r <= 128'h0;
        pe_result11_mul_r <= 128'h0;
        pe_result12_mul_r <= 128'h0;
        pe_result13_mul_r <= 128'h0;
        pe_result14_mul_r <= 128'h0;
        pe_result15_mul_r <= 128'h0;
    end
    else if(pe_finish_mul_i)
    begin
        pe_result0_mul_r <= pe_result16_mul_i;
        pe_result1_mul_r <= pe_result17_mul_i;
        pe_result2_mul_r <= pe_result18_mul_i;
        pe_result3_mul_r <= pe_result19_mul_i;
        pe_result4_mul_r <= pe_result20_mul_i;
        pe_result5_mul_r <= pe_result21_mul_i;
        pe_result6_mul_r <= pe_result22_mul_i;
        pe_result7_mul_r <= pe_result23_mul_i;
        pe_result8_mul_r <= pe_result24_mul_i;
        pe_result9_mul_r <= pe_result25_mul_i;
        pe_result10_mul_r <= pe_result26_mul_i;
        pe_result11_mul_r <= pe_result27_mul_i;
        pe_result12_mul_r <= pe_result28_mul_i;
        pe_result13_mul_r <= pe_result29_mul_i;
        pe_result14_mul_r <= pe_result30_mul_i;
        pe_result15_mul_r <= pe_result31_mul_i;
    end
end

always @(*) 
begin
    case(matrix_mode_i)
        FP32:
        begin
            pe_result0_mul  = {pe_result24_mul_i[31:0],pe_result16_mul_i[31:0],pe_result8_mul_i[31:0],pe_result0_mul_i[31:0]};
            pe_result1_mul  = {pe_result25_mul_i[31:0],pe_result17_mul_i[31:0],pe_result9_mul_i[31:0],pe_result1_mul_i[31:0]};
            pe_result2_mul  = {pe_result26_mul_i[31:0],pe_result18_mul_i[31:0],pe_result10_mul_i[31:0],pe_result2_mul_i[31:0]};
            pe_result3_mul  = {pe_result27_mul_i[31:0],pe_result19_mul_i[31:0],pe_result11_mul_i[31:0],pe_result3_mul_i[31:0]};
            pe_result4_mul  = {pe_result28_mul_i[31:0],pe_result20_mul_i[31:0],pe_result12_mul_i[31:0],pe_result4_mul_i[31:0]};
            pe_result5_mul  = {pe_result29_mul_i[31:0],pe_result21_mul_i[31:0],pe_result13_mul_i[31:0],pe_result5_mul_i[31:0]};
            pe_result6_mul  = {pe_result30_mul_i[31:0],pe_result22_mul_i[31:0],pe_result14_mul_i[31:0],pe_result6_mul_i[31:0]};
            pe_result7_mul  = {pe_result31_mul_i[31:0],pe_result23_mul_i[31:0],pe_result15_mul_i[31:0],pe_result7_mul_i[31:0]};
            pe_result8_mul  = 128'h0;
            pe_result9_mul  = 128'h0;
            pe_result10_mul = 128'h0;
            pe_result11_mul = 128'h0;
            pe_result12_mul = 128'h0;
            pe_result13_mul = 128'h0;
            pe_result14_mul = 128'h0;
            pe_result15_mul = 128'h0;
        end
        FP16:
        begin
            pe_result0_mul  = {pe_result24_mul_i[31:0],pe_result16_mul_i[31:0],pe_result8_mul_i[31:0],pe_result0_mul_i[31:0]};
            pe_result1_mul  = {pe_result24_mul_i[63:32],pe_result16_mul_i[63:32],pe_result8_mul_i[63:32],pe_result0_mul_i[63:32]};
            pe_result2_mul  = {pe_result25_mul_i[31:0],pe_result17_mul_i[31:0],pe_result9_mul_i[31:0],pe_result1_mul_i[31:0]};
            pe_result3_mul  = {pe_result25_mul_i[63:32],pe_result17_mul_i[63:32],pe_result9_mul_i[63:32],pe_result1_mul_i[63:32]};
            pe_result4_mul  = {pe_result26_mul_i[31:0],pe_result18_mul_i[31:0],pe_result10_mul_i[31:0],pe_result2_mul_i[31:0]};
            pe_result5_mul  = {pe_result26_mul_i[63:32],pe_result18_mul_i[63:32],pe_result10_mul_i[63:32],pe_result2_mul_i[63:32]};
            pe_result6_mul  = {pe_result27_mul_i[31:0],pe_result19_mul_i[31:0],pe_result11_mul_i[31:0],pe_result3_mul_i[31:0]};
            pe_result7_mul  = {pe_result27_mul_i[63:32],pe_result19_mul_i[63:32],pe_result11_mul_i[63:32],pe_result3_mul_i[63:32]};
            pe_result8_mul  = {pe_result28_mul_i[31:0],pe_result20_mul_i[31:0],pe_result12_mul_i[31:0],pe_result4_mul_i[31:0]};
            pe_result9_mul  = {pe_result28_mul_i[63:32],pe_result20_mul_i[63:32],pe_result12_mul_i[63:32],pe_result4_mul_i[63:32]};
            pe_result10_mul = {pe_result29_mul_i[31:0],pe_result21_mul_i[31:0],pe_result13_mul_i[31:0],pe_result5_mul_i[31:0]};
            pe_result11_mul = {pe_result29_mul_i[63:32],pe_result21_mul_i[63:32],pe_result13_mul_i[63:32],pe_result5_mul_i[63:32]};
            pe_result12_mul = {pe_result30_mul_i[31:0],pe_result22_mul_i[31:0],pe_result14_mul_i[31:0],pe_result6_mul_i[31:0]};
            pe_result13_mul = {pe_result30_mul_i[63:32],pe_result22_mul_i[63:32],pe_result14_mul_i[63:32],pe_result6_mul_i[63:32]};
            pe_result14_mul = {pe_result31_mul_i[31:0],pe_result23_mul_i[31:0],pe_result15_mul_i[31:0],pe_result7_mul_i[31:0]};
            pe_result15_mul = {pe_result31_mul_i[63:32],pe_result23_mul_i[63:32],pe_result15_mul_i[63:32],pe_result7_mul_i[63:32]};
        end
        INT8:
        begin
            if(pe_finish_mul_i)
            begin
                pe_result0_mul  = {pe_result12_mul_i[31:0],pe_result8_mul_i[31:0],pe_result4_mul_i[31:0],pe_result0_mul_i[31:0]};
                pe_result1_mul  = {pe_result12_mul_i[63:32],pe_result8_mul_i[63:32],pe_result4_mul_i[63:32],pe_result0_mul_i[63:32]};
                pe_result2_mul  = {pe_result12_mul_i[95:64],pe_result8_mul_i[95:64],pe_result4_mul_i[95:64],pe_result0_mul_i[95:64]};
                pe_result3_mul  = {pe_result12_mul_i[127:96],pe_result8_mul_i[127:96],pe_result4_mul_i[127:96],pe_result0_mul_i[127:96]};
                pe_result4_mul  = {pe_result13_mul_i[31:0],pe_result9_mul_i[31:0],pe_result5_mul_i[31:0],pe_result1_mul_i[31:0]};
                pe_result5_mul  = {pe_result13_mul_i[63:32],pe_result9_mul_i[63:32],pe_result5_mul_i[63:32],pe_result1_mul_i[63:32]};
                pe_result6_mul  = {pe_result13_mul_i[95:64],pe_result9_mul_i[95:64],pe_result5_mul_i[95:64],pe_result1_mul_i[95:64]};
                pe_result7_mul  = {pe_result13_mul_i[127:96],pe_result9_mul_i[127:96],pe_result5_mul_i[127:96],pe_result1_mul_i[127:96]};
                pe_result8_mul  = {pe_result14_mul_i[31:0],pe_result10_mul_i[31:0],pe_result6_mul_i[31:0],pe_result2_mul_i[31:0]};
                pe_result9_mul  = {pe_result14_mul_i[63:32],pe_result10_mul_i[63:32],pe_result6_mul_i[63:32],pe_result2_mul_i[63:32]};
                pe_result10_mul = {pe_result14_mul_i[95:64],pe_result10_mul_i[95:64],pe_result6_mul_i[95:64],pe_result2_mul_i[95:64]};
                pe_result11_mul = {pe_result14_mul_i[127:96],pe_result10_mul_i[127:96],pe_result6_mul_i[127:96],pe_result2_mul_i[127:96]};
                pe_result12_mul = {pe_result15_mul_i[31:0],pe_result11_mul_i[31:0],pe_result7_mul_i[31:0],pe_result3_mul_i[31:0]};
                pe_result13_mul = {pe_result15_mul_i[63:32],pe_result11_mul_i[63:32],pe_result7_mul_i[63:32],pe_result3_mul_i[63:32]};
                pe_result14_mul = {pe_result15_mul_i[95:64],pe_result11_mul_i[95:64],pe_result7_mul_i[95:64],pe_result3_mul_i[95:64]};
                pe_result15_mul = {pe_result15_mul_i[127:96],pe_result11_mul_i[127:96],pe_result7_mul_i[127:96],pe_result3_mul_i[127:96]};
            end
            else if(pe_finish_mul_r)
            begin
                pe_result0_mul  = {pe_result12_mul_r[31:0],pe_result8_mul_r[31:0],pe_result4_mul_r[31:0],pe_result0_mul_r[31:0]};
                pe_result1_mul  = {pe_result12_mul_r[63:32],pe_result8_mul_r[63:32],pe_result4_mul_r[63:32],pe_result0_mul_r[63:32]};
                pe_result2_mul  = {pe_result12_mul_r[95:64],pe_result8_mul_r[95:64],pe_result4_mul_r[95:64],pe_result0_mul_r[95:64]};
                pe_result3_mul  = {pe_result12_mul_r[127:96],pe_result8_mul_r[127:96],pe_result4_mul_r[127:96],pe_result0_mul_r[127:96]};
                pe_result4_mul  = {pe_result13_mul_r[31:0],pe_result9_mul_r[31:0],pe_result5_mul_r[31:0],pe_result1_mul_r[31:0]};
                pe_result5_mul  = {pe_result13_mul_r[63:32],pe_result9_mul_r[63:32],pe_result5_mul_r[63:32],pe_result1_mul_r[63:32]};
                pe_result6_mul  = {pe_result13_mul_r[95:64],pe_result9_mul_r[95:64],pe_result5_mul_r[95:64],pe_result1_mul_r[95:64]};
                pe_result7_mul  = {pe_result13_mul_r[127:96],pe_result9_mul_r[127:96],pe_result5_mul_r[127:96],pe_result1_mul_r[127:96]};
                pe_result8_mul  = {pe_result14_mul_r[31:0],pe_result10_mul_r[31:0],pe_result6_mul_r[31:0],pe_result2_mul_r[31:0]};
                pe_result9_mul  = {pe_result14_mul_r[63:32],pe_result10_mul_r[63:32],pe_result6_mul_r[63:32],pe_result2_mul_r[63:32]};
                pe_result10_mul = {pe_result14_mul_r[95:64],pe_result10_mul_r[95:64],pe_result6_mul_r[95:64],pe_result2_mul_r[95:64]};
                pe_result11_mul = {pe_result14_mul_r[127:96],pe_result10_mul_r[127:96],pe_result6_mul_r[127:96],pe_result2_mul_r[127:96]};
                pe_result12_mul = {pe_result15_mul_r[31:0],pe_result11_mul_r[31:0],pe_result7_mul_r[31:0],pe_result3_mul_r[31:0]};
                pe_result13_mul = {pe_result15_mul_r[63:32],pe_result11_mul_r[63:32],pe_result7_mul_r[63:32],pe_result3_mul_r[63:32]};
                pe_result14_mul = {pe_result15_mul_r[95:64],pe_result11_mul_r[95:64],pe_result7_mul_r[95:64],pe_result3_mul_r[95:64]};
                pe_result15_mul = {pe_result15_mul_r[127:96],pe_result11_mul_r[127:96],pe_result7_mul_r[127:96],pe_result3_mul_r[127:96]};
            end
            else
            begin
                pe_result0_mul  =  128'h0;
                pe_result1_mul  =  128'h0;
                pe_result2_mul  =  128'h0;
                pe_result3_mul  =  128'h0;
                pe_result4_mul  =  128'h0;
                pe_result5_mul  =  128'h0;
                pe_result6_mul  =  128'h0;
                pe_result7_mul  =  128'h0;
                pe_result8_mul  =  128'h0;
                pe_result9_mul  =  128'h0;
                pe_result10_mul =  128'h0;
                pe_result11_mul =  128'h0;
                pe_result12_mul =  128'h0;
                pe_result13_mul =  128'h0;
                pe_result14_mul =  128'h0;
                pe_result15_mul =  128'h0;
            end
        end
        default:
        begin
            pe_result0_mul  =  128'h0;
            pe_result1_mul  =  128'h0;
            pe_result2_mul  =  128'h0;
            pe_result3_mul  =  128'h0;
            pe_result4_mul  =  128'h0;
            pe_result5_mul  =  128'h0;
            pe_result6_mul  =  128'h0;
            pe_result7_mul  =  128'h0;
            pe_result8_mul  =  128'h0;
            pe_result9_mul  =  128'h0;
            pe_result10_mul =  128'h0;
            pe_result11_mul =  128'h0;
            pe_result12_mul =  128'h0;
            pe_result13_mul =  128'h0;
            pe_result14_mul =  128'h0;
            pe_result15_mul =  128'h0;
        end
    endcase    
end

assign pe_result0_add  = (matrix_mode_i == FP16 && !mixed_mode_i) ? {pe_result1_add_i[15:0],pe_result0_add_i[15:0]} : pe_result0_add_i;
assign pe_result1_add  = (matrix_mode_i == FP16 && !mixed_mode_i) ? {pe_result3_add_i[15:0],pe_result2_add_i[15:0]} : pe_result1_add_i;
assign pe_result2_add  = (matrix_mode_i == FP16 && !mixed_mode_i) ? {pe_result5_add_i[15:0],pe_result4_add_i[15:0]} : pe_result2_add_i;
assign pe_result3_add  = (matrix_mode_i == FP16 && !mixed_mode_i) ? {pe_result7_add_i[15:0],pe_result6_add_i[15:0]} : pe_result3_add_i;
assign pe_result4_add  = (matrix_mode_i == FP16 && !mixed_mode_i) ? {pe_result1_add_i[15:0],pe_result0_add_i[15:0]} : pe_result4_add_i;
assign pe_result5_add  = (matrix_mode_i == FP16 && !mixed_mode_i) ? {pe_result3_add_i[15:0],pe_result2_add_i[15:0]} : pe_result5_add_i;
assign pe_result6_add  = (matrix_mode_i == FP16 && !mixed_mode_i) ? {pe_result5_add_i[15:0],pe_result4_add_i[15:0]} : pe_result6_add_i;
assign pe_result7_add  = (matrix_mode_i == FP16 && !mixed_mode_i) ? {pe_result7_add_i[15:0],pe_result6_add_i[15:0]} : pe_result7_add_i;
assign pe_result8_add  = pe_result8_add_i;   
assign pe_result9_add  = pe_result9_add_i;
assign pe_result10_add = pe_result10_add_i;
assign pe_result11_add = pe_result11_add_i;
assign pe_result12_add = pe_result12_add_i;
assign pe_result13_add = pe_result13_add_i;
assign pe_result14_add = pe_result14_add_i;
assign pe_result15_add = pe_result15_add_i;



reg [127:0] src1_rdata;
wire [15:0] brvalid0_15;
assign brvalid0_15 = {brvalid0_i, brvalid1_i, brvalid2_i, brvalid3_i, brvalid4_i, brvalid5_i, brvalid6_i, brvalid7_i,
                      brvalid8_i, brvalid9_i, brvalid10_i, brvalid11_i, brvalid12_i, brvalid13_i, brvalid14_i, brvalid15_i};

wire [15:0] brvalid16_31;
assign brvalid16_31 = {brvalid16_i, brvalid17_i, brvalid18_i, brvalid19_i, brvalid20_i, brvalid21_i, brvalid22_i, brvalid23_i,
                       brvalid24_i, brvalid25_i, brvalid26_i, brvalid27_i, brvalid28_i, brvalid29_i, brvalid30_i, brvalid31_i};

assign pe_req_mul_o = (brvalid0_15 != 0) ? 1'b1 : ((brvalid16_31 != 0) ? 1'b1 : 1'b0);
assign pe_req_add_o = brvalid48_i | brvalid50_i | brvalid52_i | brvalid54_i | brvalid56_i | brvalid60_i;

reg [3:0]cnt_req;
always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        cnt_req <= 4'b0;
    else if(pe_req_mul_o)
        cnt_req <= cnt_req + 1'b1;
    else
        cnt_req <= 4'b0;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        last_mul_o <= 1'b0;
    else if(last_mul_o)
        last_mul_o <= 1'b0;
    else if(cnt_req == 4'd14)
        last_mul_o <= 1'b1;
end

always @(*)
begin
    if(!A_pingpong_i)
    begin
        case(brvalid0_15)
            16'b1000000000000000: src1_rdata = brdata0_i;
            16'b0100000000000000: src1_rdata = brdata1_i;
            16'b0010000000000000: src1_rdata = brdata2_i;
            16'b0001000000000000: src1_rdata = brdata3_i;
            16'b0000100000000000: src1_rdata = brdata4_i;
            16'b0000010000000000: src1_rdata = brdata5_i;
            16'b0000001000000000: src1_rdata = brdata6_i;
            16'b0000000100000000: src1_rdata = brdata7_i;
            16'b0000000010000000: src1_rdata = brdata8_i;
            16'b0000000001000000: src1_rdata = brdata9_i;
            16'b0000000000100000: src1_rdata = brdata10_i;
            16'b0000000000010000: src1_rdata = brdata11_i;
            16'b0000000000001000: src1_rdata = brdata12_i;
            16'b0000000000000100: src1_rdata = brdata13_i;
            16'b0000000000000010: src1_rdata = brdata14_i;
            16'b0000000000000001: src1_rdata = brdata15_i;
            default: src1_rdata = 128'h0;
    endcase
    end
    else
    begin
        case(brvalid16_31)
            16'b1000000000000000: src1_rdata = brdata16_i;
            16'b0100000000000000: src1_rdata = brdata17_i;
            16'b0010000000000000: src1_rdata = brdata18_i;
            16'b0001000000000000: src1_rdata = brdata19_i;
            16'b0000100000000000: src1_rdata = brdata20_i;
            16'b0000010000000000: src1_rdata = brdata21_i;
            16'b0000001000000000: src1_rdata = brdata22_i;
            16'b0000000100000000: src1_rdata = brdata23_i;
            16'b0000000010000000: src1_rdata = brdata24_i;
            16'b0000000001000000: src1_rdata = brdata25_i;
            16'b0000000000100000: src1_rdata = brdata26_i;
            16'b0000000000010000: src1_rdata = brdata27_i;
            16'b0000000000001000: src1_rdata = brdata28_i;
            16'b0000000000000100: src1_rdata = brdata29_i;
            16'b0000000000000010: src1_rdata = brdata30_i;
            16'b0000000000000001: src1_rdata = brdata31_i;
            default: src1_rdata = 128'h0; 
        endcase
    end
end


always @(*)
begin
    case(matrix_mode_i)
        FP32:
        begin
            sto2pe_src1_0_o = src1_rdata[31:0];
            sto2pe_src1_1_o = src1_rdata[31:0];
            sto2pe_src1_2_o = src1_rdata[31:0];
            sto2pe_src1_3_o = src1_rdata[31:0];
            sto2pe_src1_4_o = src1_rdata[31:0];
            sto2pe_src1_5_o = src1_rdata[31:0];
            sto2pe_src1_6_o = src1_rdata[31:0];
            sto2pe_src1_7_o = src1_rdata[31:0];
            sto2pe_src1_8_o = src1_rdata[63:32];
            sto2pe_src1_9_o = src1_rdata[63:32];
            sto2pe_src1_10_o = src1_rdata[63:32];
            sto2pe_src1_11_o = src1_rdata[63:32];
            sto2pe_src1_12_o = src1_rdata[63:32];
            sto2pe_src1_13_o = src1_rdata[63:32];
            sto2pe_src1_14_o = src1_rdata[63:32];
            sto2pe_src1_15_o = src1_rdata[63:32];
            sto2pe_src1_16_o = src1_rdata[95:64];
            sto2pe_src1_17_o = src1_rdata[95:64];
            sto2pe_src1_18_o = src1_rdata[95:64];
            sto2pe_src1_19_o = src1_rdata[95:64];
            sto2pe_src1_20_o = src1_rdata[95:64];
            sto2pe_src1_21_o = src1_rdata[95:64];
            sto2pe_src1_22_o = src1_rdata[95:64];
            sto2pe_src1_23_o = src1_rdata[95:64];
            sto2pe_src1_24_o = src1_rdata[127:96];
            sto2pe_src1_25_o = src1_rdata[127:96];
            sto2pe_src1_26_o = src1_rdata[127:96];
            sto2pe_src1_27_o = src1_rdata[127:96];
            sto2pe_src1_28_o = src1_rdata[127:96];
            sto2pe_src1_29_o = src1_rdata[127:96];
            sto2pe_src1_30_o = src1_rdata[127:96];
            sto2pe_src1_31_o = src1_rdata[127:96];
        end
        FP16:
        begin
            if(matrix_Arow_i[5])
            begin
                sto2pe_src1_0_o = {2{src1_rdata[15:0]}};
                sto2pe_src1_1_o = {2{src1_rdata[15:0]}};
                sto2pe_src1_2_o = {2{src1_rdata[15:0]}};
                sto2pe_src1_3_o = {2{src1_rdata[15:0]}};
                sto2pe_src1_4_o = {2{src1_rdata[31:16]}};
                sto2pe_src1_5_o = {2{src1_rdata[31:16]}};
                sto2pe_src1_6_o = {2{src1_rdata[31:16]}};  
                sto2pe_src1_7_o = {2{src1_rdata[31:16]}};
                sto2pe_src1_8_o = {2{src1_rdata[47:32]}};
                sto2pe_src1_9_o = {2{src1_rdata[47:32]}};
                sto2pe_src1_10_o = {2{src1_rdata[47:32]}};
                sto2pe_src1_11_o = {2{src1_rdata[47:32]}};
                sto2pe_src1_12_o = {2{src1_rdata[63:48]}};
                sto2pe_src1_13_o = {2{src1_rdata[63:48]}};
                sto2pe_src1_14_o = {2{src1_rdata[63:48]}};
                sto2pe_src1_15_o = {2{src1_rdata[63:48]}};
                sto2pe_src1_16_o = {2{src1_rdata[79:64]}};
                sto2pe_src1_17_o = {2{src1_rdata[79:64]}};
                sto2pe_src1_18_o = {2{src1_rdata[79:64]}};
                sto2pe_src1_19_o = {2{src1_rdata[79:64]}};
                sto2pe_src1_20_o = {2{src1_rdata[95:80]}};
                sto2pe_src1_21_o = {2{src1_rdata[95:80]}};
                sto2pe_src1_22_o = {2{src1_rdata[95:80]}};
                sto2pe_src1_23_o = {2{src1_rdata[95:80]}};
                sto2pe_src1_24_o = {2{src1_rdata[111:96]}};
                sto2pe_src1_25_o = {2{src1_rdata[111:96]}};
                sto2pe_src1_26_o = {2{src1_rdata[111:96]}};
                sto2pe_src1_27_o = {2{src1_rdata[111:96]}};
                sto2pe_src1_28_o = {2{src1_rdata[127:112]}};
                sto2pe_src1_29_o = {2{src1_rdata[127:112]}};
                sto2pe_src1_30_o = {2{src1_rdata[127:112]}};
                sto2pe_src1_31_o = {2{src1_rdata[127:112]}};
            end
            else
            begin
                sto2pe_src1_0_o = {2{src1_rdata[15:0]}};
                sto2pe_src1_1_o = {2{src1_rdata[15:0]}};
                sto2pe_src1_2_o = {2{src1_rdata[15:0]}};
                sto2pe_src1_3_o = {2{src1_rdata[15:0]}};
                sto2pe_src1_4_o = {2{src1_rdata[15:0]}};
                sto2pe_src1_5_o = {2{src1_rdata[15:0]}};
                sto2pe_src1_6_o = {2{src1_rdata[15:0]}};
                sto2pe_src1_7_o = {2{src1_rdata[15:0]}};
                sto2pe_src1_8_o = {2{src1_rdata[31:16]}};
                sto2pe_src1_9_o = {2{src1_rdata[31:16]}};
                sto2pe_src1_10_o = {2{src1_rdata[31:16]}};
                sto2pe_src1_11_o = {2{src1_rdata[31:16]}};
                sto2pe_src1_12_o = {2{src1_rdata[31:16]}};
                sto2pe_src1_13_o = {2{src1_rdata[31:16]}};
                sto2pe_src1_14_o = {2{src1_rdata[31:16]}};
                sto2pe_src1_15_o = {2{src1_rdata[31:16]}};
                sto2pe_src1_16_o = {2{src1_rdata[47:32]}};
                sto2pe_src1_17_o = {2{src1_rdata[47:32]}};
                sto2pe_src1_18_o = {2{src1_rdata[47:32]}};
                sto2pe_src1_19_o = {2{src1_rdata[47:32]}};
                sto2pe_src1_20_o = {2{src1_rdata[47:32]}};
                sto2pe_src1_21_o = {2{src1_rdata[47:32]}};
                sto2pe_src1_22_o = {2{src1_rdata[47:32]}};
                sto2pe_src1_23_o = {2{src1_rdata[47:32]}};
                sto2pe_src1_24_o = {2{src1_rdata[63:48]}};
                sto2pe_src1_25_o = {2{src1_rdata[63:48]}};
                sto2pe_src1_26_o = {2{src1_rdata[63:48]}};
                sto2pe_src1_27_o = {2{src1_rdata[63:48]}};
                sto2pe_src1_28_o = {2{src1_rdata[63:48]}};
                sto2pe_src1_29_o = {2{src1_rdata[63:48]}};
                sto2pe_src1_30_o = {2{src1_rdata[63:48]}};
                sto2pe_src1_31_o = {2{src1_rdata[63:48]}};
            end
        end
        INT8:
        begin
            if(matrix_Arow_i[5])
            begin
                sto2pe_src1_0_o = {4{src1_rdata[7:0]}};
                sto2pe_src1_1_o = {4{src1_rdata[7:0]}};
                sto2pe_src1_2_o = {4{src1_rdata[15:8]}};
                sto2pe_src1_3_o = {4{src1_rdata[15:8]}};
                sto2pe_src1_4_o = {4{src1_rdata[23:16]}};
                sto2pe_src1_5_o = {4{src1_rdata[23:16]}};
                sto2pe_src1_6_o = {4{src1_rdata[31:24]}};
                sto2pe_src1_7_o = {4{src1_rdata[31:24]}};
                sto2pe_src1_8_o = {4{src1_rdata[39:32]}};
                sto2pe_src1_9_o = {4{src1_rdata[39:32]}};
                sto2pe_src1_10_o = {4{src1_rdata[47:40]}};
                sto2pe_src1_11_o = {4{src1_rdata[47:40]}};
                sto2pe_src1_12_o = {4{src1_rdata[55:48]}};
                sto2pe_src1_13_o = {4{src1_rdata[55:48]}};
                sto2pe_src1_14_o = {4{src1_rdata[63:56]}};
                sto2pe_src1_15_o = {4{src1_rdata[63:56]}};
                sto2pe_src1_16_o = {4{src1_rdata[71:64]}};
                sto2pe_src1_17_o = {4{src1_rdata[71:64]}};
                sto2pe_src1_18_o = {4{src1_rdata[79:72]}};
                sto2pe_src1_19_o = {4{src1_rdata[79:72]}};
                sto2pe_src1_20_o = {4{src1_rdata[87:80]}};
                sto2pe_src1_21_o = {4{src1_rdata[87:80]}};
                sto2pe_src1_22_o = {4{src1_rdata[95:88]}};
                sto2pe_src1_23_o = {4{src1_rdata[95:88]}};
                sto2pe_src1_24_o = {4{src1_rdata[103:96]}};
                sto2pe_src1_25_o = {4{src1_rdata[103:96]}};
                sto2pe_src1_26_o = {4{src1_rdata[111:104]}};
                sto2pe_src1_27_o = {4{src1_rdata[111:104]}};
                sto2pe_src1_28_o = {4{src1_rdata[119:112]}};
                sto2pe_src1_29_o = {4{src1_rdata[119:112]}};
                sto2pe_src1_30_o = {4{src1_rdata[127:120]}};
                sto2pe_src1_31_o = {4{src1_rdata[127:120]}};
            end
            else if(matrix_Arow_i[4])
            begin
                sto2pe_src1_0_o = {4{src1_rdata[7:0]}};
                sto2pe_src1_1_o = {4{src1_rdata[7:0]}};
                sto2pe_src1_2_o = {4{src1_rdata[7:0]}};
                sto2pe_src1_3_o = {4{src1_rdata[7:0]}};
                sto2pe_src1_4_o = {4{src1_rdata[15:8]}};
                sto2pe_src1_5_o = {4{src1_rdata[15:8]}};
                sto2pe_src1_6_o = {4{src1_rdata[15:8]}};
                sto2pe_src1_7_o = {4{src1_rdata[15:8]}};
                sto2pe_src1_8_o = {4{src1_rdata[23:16]}};
                sto2pe_src1_9_o = {4{src1_rdata[23:16]}};
                sto2pe_src1_10_o = {4{src1_rdata[23:16]}};
                sto2pe_src1_11_o = {4{src1_rdata[23:16]}};
                sto2pe_src1_12_o = {4{src1_rdata[31:24]}};
                sto2pe_src1_13_o = {4{src1_rdata[31:24]}};
                sto2pe_src1_14_o = {4{src1_rdata[31:24]}};
                sto2pe_src1_15_o = {4{src1_rdata[31:24]}};
                sto2pe_src1_16_o = {4{src1_rdata[39:32]}};
                sto2pe_src1_17_o = {4{src1_rdata[39:32]}};
                sto2pe_src1_18_o = {4{src1_rdata[39:32]}};
                sto2pe_src1_19_o = {4{src1_rdata[39:32]}};
                sto2pe_src1_20_o = {4{src1_rdata[47:40]}};
                sto2pe_src1_21_o = {4{src1_rdata[47:40]}};
                sto2pe_src1_22_o = {4{src1_rdata[47:40]}};
                sto2pe_src1_23_o = {4{src1_rdata[47:40]}};
                sto2pe_src1_24_o = {4{src1_rdata[55:48]}};
                sto2pe_src1_25_o = {4{src1_rdata[55:48]}};
                sto2pe_src1_26_o = {4{src1_rdata[55:48]}};
                sto2pe_src1_27_o = {4{src1_rdata[55:48]}};
                sto2pe_src1_28_o = {4{src1_rdata[63:56]}};
                sto2pe_src1_29_o = {4{src1_rdata[63:56]}};
                sto2pe_src1_30_o = {4{src1_rdata[63:56]}};
                sto2pe_src1_31_o = {4{src1_rdata[63:56]}};
            end
            else
            begin
                sto2pe_src1_0_o = {4{src1_rdata[7:0]}};
                sto2pe_src1_1_o = {4{src1_rdata[7:0]}};
                sto2pe_src1_2_o = {4{src1_rdata[7:0]}};
                sto2pe_src1_3_o = {4{src1_rdata[7:0]}};
                sto2pe_src1_4_o = {4{src1_rdata[7:0]}};
                sto2pe_src1_5_o = {4{src1_rdata[7:0]}};
                sto2pe_src1_6_o = {4{src1_rdata[7:0]}};
                sto2pe_src1_7_o = {4{src1_rdata[7:0]}};
                sto2pe_src1_8_o = {4{src1_rdata[15:8]}};
                sto2pe_src1_9_o = {4{src1_rdata[15:8]}};
                sto2pe_src1_10_o = {4{src1_rdata[15:8]}};
                sto2pe_src1_11_o = {4{src1_rdata[15:8]}};
                sto2pe_src1_12_o = {4{src1_rdata[15:8]}};
                sto2pe_src1_13_o = {4{src1_rdata[15:8]}};
                sto2pe_src1_14_o = {4{src1_rdata[15:8]}};
                sto2pe_src1_15_o = {4{src1_rdata[15:8]}};
                sto2pe_src1_16_o = {4{src1_rdata[23:16]}};
                sto2pe_src1_17_o = {4{src1_rdata[23:16]}};
                sto2pe_src1_18_o = {4{src1_rdata[23:16]}};
                sto2pe_src1_19_o = {4{src1_rdata[23:16]}};
                sto2pe_src1_20_o = {4{src1_rdata[23:16]}};
                sto2pe_src1_21_o = {4{src1_rdata[23:16]}};
                sto2pe_src1_22_o = {4{src1_rdata[23:16]}};
                sto2pe_src1_23_o = {4{src1_rdata[23:16]}};
                sto2pe_src1_24_o = {4{src1_rdata[31:24]}};
                sto2pe_src1_25_o = {4{src1_rdata[31:24]}};
                sto2pe_src1_26_o = {4{src1_rdata[31:24]}};
                sto2pe_src1_27_o = {4{src1_rdata[31:24]}};
                sto2pe_src1_28_o = {4{src1_rdata[31:24]}};
                sto2pe_src1_29_o = {4{src1_rdata[31:24]}};
                sto2pe_src1_30_o = {4{src1_rdata[31:24]}};
                sto2pe_src1_31_o = {4{src1_rdata[31:24]}};
            end
        end
        INT4:
        begin
            if(matrix_Arow_i[5])
            begin
                sto2pe_src1_0_o = {8{src1_rdata[3:0]}};
                sto2pe_src1_1_o = {8{src1_rdata[7:4]}};
                sto2pe_src1_2_o = {8{src1_rdata[11:8]}};
                sto2pe_src1_3_o = {8{src1_rdata[15:12]}};
                sto2pe_src1_4_o = {8{src1_rdata[19:16]}};
                sto2pe_src1_5_o = {8{src1_rdata[23:20]}};
                sto2pe_src1_6_o = {8{src1_rdata[27:24]}};
                sto2pe_src1_7_o = {8{src1_rdata[31:28]}};
                sto2pe_src1_8_o = {8{src1_rdata[35:32]}};
                sto2pe_src1_9_o = {8{src1_rdata[39:36]}};
                sto2pe_src1_10_o = {8{src1_rdata[43:40]}};
                sto2pe_src1_11_o = {8{src1_rdata[47:44]}};
                sto2pe_src1_12_o = {8{src1_rdata[51:48]}};
                sto2pe_src1_13_o = {8{src1_rdata[55:52]}};
                sto2pe_src1_14_o = {8{src1_rdata[59:56]}};
                sto2pe_src1_15_o = {8{src1_rdata[63:60]}};
                sto2pe_src1_16_o = {8{src1_rdata[67:64]}};
                sto2pe_src1_17_o = {8{src1_rdata[71:68]}};
                sto2pe_src1_18_o = {8{src1_rdata[75:72]}};
                sto2pe_src1_19_o = {8{src1_rdata[79:76]}};
                sto2pe_src1_20_o = {8{src1_rdata[83:80]}};
                sto2pe_src1_21_o = {8{src1_rdata[87:84]}};
                sto2pe_src1_22_o = {8{src1_rdata[91:88]}};
                sto2pe_src1_23_o = {8{src1_rdata[95:92]}};
                sto2pe_src1_24_o = {8{src1_rdata[99:96]}};
                sto2pe_src1_25_o = {8{src1_rdata[103:100]}};
                sto2pe_src1_26_o = {8{src1_rdata[107:104]}};
                sto2pe_src1_27_o = {8{src1_rdata[111:108]}};
                sto2pe_src1_28_o = {8{src1_rdata[115:112]}};
                sto2pe_src1_29_o = {8{src1_rdata[119:116]}};
                sto2pe_src1_30_o = {8{src1_rdata[123:120]}};
                sto2pe_src1_31_o = {8{src1_rdata[127:124]}};
            end
            else if(matrix_Arow_i[4])
            begin
                sto2pe_src1_0_o = {8{src1_rdata[3:0]}};
                sto2pe_src1_1_o = {8{src1_rdata[3:0]}};
                sto2pe_src1_2_o = {8{src1_rdata[7:4]}};
                sto2pe_src1_3_o = {8{src1_rdata[7:4]}};
                sto2pe_src1_4_o = {8{src1_rdata[11:8]}};
                sto2pe_src1_5_o = {8{src1_rdata[11:8]}};
                sto2pe_src1_6_o = {8{src1_rdata[15:12]}};
                sto2pe_src1_7_o = {8{src1_rdata[15:12]}};
                sto2pe_src1_8_o = {8{src1_rdata[19:16]}};
                sto2pe_src1_9_o = {8{src1_rdata[19:16]}};
                sto2pe_src1_10_o = {8{src1_rdata[23:20]}};
                sto2pe_src1_11_o = {8{src1_rdata[23:20]}};
                sto2pe_src1_12_o = {8{src1_rdata[27:24]}};
                sto2pe_src1_13_o = {8{src1_rdata[27:24]}};
                sto2pe_src1_14_o = {8{src1_rdata[31:28]}};
                sto2pe_src1_15_o = {8{src1_rdata[31:28]}};
                sto2pe_src1_16_o = {8{src1_rdata[35:32]}};
                sto2pe_src1_17_o = {8{src1_rdata[35:32]}};
                sto2pe_src1_18_o = {8{src1_rdata[39:36]}};
                sto2pe_src1_19_o = {8{src1_rdata[39:36]}};
                sto2pe_src1_20_o = {8{src1_rdata[43:40]}};
                sto2pe_src1_21_o = {8{src1_rdata[43:40]}};
                sto2pe_src1_22_o = {8{src1_rdata[47:44]}};
                sto2pe_src1_23_o = {8{src1_rdata[47:44]}};
                sto2pe_src1_24_o = {8{src1_rdata[51:48]}};
                sto2pe_src1_25_o = {8{src1_rdata[51:48]}};
                sto2pe_src1_26_o = {8{src1_rdata[55:52]}};
                sto2pe_src1_27_o = {8{src1_rdata[55:52]}};
                sto2pe_src1_28_o = {8{src1_rdata[59:56]}};
                sto2pe_src1_29_o = {8{src1_rdata[59:56]}};
                sto2pe_src1_30_o = {8{src1_rdata[63:60]}};
                sto2pe_src1_31_o = {8{src1_rdata[63:60]}};
            end
            else
            begin
                sto2pe_src1_0_o = {8{src1_rdata[3:0]}};
                sto2pe_src1_1_o = {8{src1_rdata[3:0]}};
                sto2pe_src1_2_o = {8{src1_rdata[3:0]}};
                sto2pe_src1_3_o = {8{src1_rdata[3:0]}};
                sto2pe_src1_4_o = {8{src1_rdata[7:4]}};
                sto2pe_src1_5_o = {8{src1_rdata[7:4]}};
                sto2pe_src1_6_o = {8{src1_rdata[7:4]}};
                sto2pe_src1_7_o = {8{src1_rdata[7:4]}};
                sto2pe_src1_8_o = {8{src1_rdata[11:8]}};
                sto2pe_src1_9_o = {8{src1_rdata[11:8]}};
                sto2pe_src1_10_o = {8{src1_rdata[11:8]}};
                sto2pe_src1_11_o = {8{src1_rdata[11:8]}};
                sto2pe_src1_12_o = {8{src1_rdata[15:12]}};
                sto2pe_src1_13_o = {8{src1_rdata[15:12]}};
                sto2pe_src1_14_o = {8{src1_rdata[15:12]}};
                sto2pe_src1_15_o = {8{src1_rdata[15:12]}};
                sto2pe_src1_16_o = {8{src1_rdata[19:16]}};
                sto2pe_src1_17_o = {8{src1_rdata[19:16]}};
                sto2pe_src1_18_o = {8{src1_rdata[19:16]}};
                sto2pe_src1_19_o = {8{src1_rdata[19:16]}};
                sto2pe_src1_20_o = {8{src1_rdata[23:20]}};
                sto2pe_src1_21_o = {8{src1_rdata[23:20]}};
                sto2pe_src1_22_o = {8{src1_rdata[23:20]}};
                sto2pe_src1_23_o = {8{src1_rdata[23:20]}};
                sto2pe_src1_24_o = {8{src1_rdata[27:24]}};
                sto2pe_src1_25_o = {8{src1_rdata[27:24]}};
                sto2pe_src1_26_o = {8{src1_rdata[27:24]}};
                sto2pe_src1_27_o = {8{src1_rdata[27:24]}};
                sto2pe_src1_28_o = {8{src1_rdata[31:28]}};
                sto2pe_src1_29_o = {8{src1_rdata[31:28]}};
                sto2pe_src1_30_o = {8{src1_rdata[31:28]}};
                sto2pe_src1_31_o = {8{src1_rdata[31:28]}};
            end
        end
    endcase
end


//src2
reg [31:0] src2_rdata_0;
reg [31:0] src2_rdata_1;
reg [31:0] src2_rdata_2;
reg [31:0] src2_rdata_3;
reg [31:0] src2_rdata_4;
reg [31:0] src2_rdata_5;
reg [31:0] src2_rdata_6;
reg [31:0] src2_rdata_7;

reg [31:0] brdata32;
reg [31:0] brdata33;
reg [31:0] brdata34;
reg [31:0] brdata35;
reg [31:0] brdata36;
reg [31:0] brdata37;
reg [31:0] brdata38;
reg [31:0] brdata39;
reg brvalid32;
reg brvalid33;
reg brvalid34;
reg brvalid35;
reg brvalid36;
reg brvalid37;
reg brvalid38;
reg brvalid39;

always @(*)
begin
    if(!B_pingpong_i)
    begin
        brdata32 = brdata32_i;
        brdata33 = brdata33_i;
        brdata34 = brdata34_i;
        brdata35 = brdata35_i;
        brdata36 = brdata36_i;
        brdata37 = brdata37_i;
        brdata38 = brdata38_i;
        brdata39 = brdata39_i;
    end
    else
    begin
        brdata32 = brdata40_i;
        brdata33 = brdata41_i;
        brdata34 = brdata42_i;
        brdata35 = brdata43_i;
        brdata36 = brdata44_i;
        brdata37 = brdata45_i;
        brdata38 = brdata46_i;
        brdata39 = brdata47_i;
    end
end

always @(*)
begin
    if(!B_pingpong_i)
    begin
        brvalid32 = brvalid32_i;
        brvalid33 = brvalid33_i;
        brvalid34 = brvalid34_i;
        brvalid35 = brvalid35_i;
        brvalid36 = brvalid36_i;
        brvalid37 = brvalid37_i;
        brvalid38 = brvalid38_i;
        brvalid39 = brvalid39_i;
    end
    else
    begin
        brvalid32 = brvalid40_i;
        brvalid33 = brvalid41_i;
        brvalid34 = brvalid42_i;
        brvalid35 = brvalid43_i;
        brvalid36 = brvalid44_i;
        brvalid37 = brvalid45_i;
        brvalid38 = brvalid46_i;
        brvalid39 = brvalid47_i;
    end
end

always @(*)
begin
    begin
        case(matrix_mode_i)
            FP32:
            begin
                src2_rdata_0 = brdata32;
                src2_rdata_1 = brdata33;
                src2_rdata_2 = brdata34;
                src2_rdata_3 = brdata35;
                src2_rdata_4 = brdata36;
                src2_rdata_5 = brdata37;
                src2_rdata_6 = brdata38;
                src2_rdata_7 = brdata39;
            end
            FP16:
            begin
                if(matrix_Arow_i[5])
                begin
                    src2_rdata_0 = brvalid32 ? brdata32 : brdata36;
                    src2_rdata_1 = brvalid33 ? brdata33 : brdata37;
                    src2_rdata_2 = brvalid34 ? brdata34 : brdata38;
                    src2_rdata_3 = brvalid35 ? brdata35 : brdata39;
                    src2_rdata_4 = brvalid32 ? brdata32 : brdata36;
                    src2_rdata_5 = brvalid33 ? brdata33 : brdata37;
                    src2_rdata_6 = brvalid34 ? brdata34 : brdata38;
                    src2_rdata_7 = brvalid35 ? brdata35 : brdata39;
                end
                else
                begin
                    src2_rdata_0 = brdata32;
                    src2_rdata_1 = brdata33;
                    src2_rdata_2 = brdata34;
                    src2_rdata_3 = brdata35;
                    src2_rdata_4 = brdata36;
                    src2_rdata_5 = brdata37;
                    src2_rdata_6 = brdata38;
                    src2_rdata_7 = brdata39;
                end
            end
            INT8:
            begin
                if(matrix_Arow_i[5])
                begin
                    case({brvalid32, brvalid34, brvalid36, brvalid38})
                        4'b1000:
                        begin
                            src2_rdata_0 = brdata32;
                            src2_rdata_1 = brdata33;
                            src2_rdata_2 = brdata32;
                            src2_rdata_3 = brdata33;
                            src2_rdata_4 = brdata32;
                            src2_rdata_5 = brdata33;
                            src2_rdata_6 = brdata32;
                            src2_rdata_7 = brdata33;
                        end
                        4'b0100:
                        begin
                            src2_rdata_0 = brdata34;
                            src2_rdata_1 = brdata35;
                            src2_rdata_2 = brdata34;
                            src2_rdata_3 = brdata35;
                            src2_rdata_4 = brdata34;
                            src2_rdata_5 = brdata35;
                            src2_rdata_6 = brdata34;
                            src2_rdata_7 = brdata35;
                        end
                        4'b0010:
                        begin
                            src2_rdata_0 = brdata36;
                            src2_rdata_1 = brdata37;
                            src2_rdata_2 = brdata36;
                            src2_rdata_3 = brdata37;
                            src2_rdata_4 = brdata36;
                            src2_rdata_5 = brdata37;
                            src2_rdata_6 = brdata36;
                            src2_rdata_7 = brdata37;
                        end
                        4'b0001:
                        begin
                            src2_rdata_0 = brdata38;
                            src2_rdata_1 = brdata39;
                            src2_rdata_2 = brdata38;
                            src2_rdata_3 = brdata39;
                            src2_rdata_4 = brdata38;
                            src2_rdata_5 = brdata39;
                            src2_rdata_6 = brdata38;
                            src2_rdata_7 = brdata39;
                        end
                        default:
                        begin
                            src2_rdata_0 = 32'b0;
                            src2_rdata_1 = 32'b0;
                            src2_rdata_2 = 32'b0;
                            src2_rdata_3 = 32'b0;
                            src2_rdata_4 = 32'b0;
                            src2_rdata_5 = 32'b0;
                            src2_rdata_6 = 32'b0;
                            src2_rdata_7 = 32'b0;
                        end
                    endcase
                end
                else if(matrix_Arow_i[4])
                begin
                    case({brvalid32, brvalid36})
                        2'b10:
                        begin
                            src2_rdata_0 = brdata32;
                            src2_rdata_1 = brdata33;
                            src2_rdata_2 = brdata34;
                            src2_rdata_3 = brdata35;
                            src2_rdata_4 = brdata32;
                            src2_rdata_5 = brdata33;
                            src2_rdata_6 = brdata34;
                            src2_rdata_7 = brdata35;
                        end
                        2'b01:
                        begin
                            src2_rdata_0 = brdata36;
                            src2_rdata_1 = brdata37;
                            src2_rdata_2 = brdata38;
                            src2_rdata_3 = brdata39;
                            src2_rdata_4 = brdata36;
                            src2_rdata_5 = brdata37;
                            src2_rdata_6 = brdata38;
                            src2_rdata_7 = brdata39;                            
                        end
                        default:
                        begin
                            src2_rdata_0 = 32'b0;
                            src2_rdata_1 = 32'b0;
                            src2_rdata_2 = 32'b0;
                            src2_rdata_3 = 32'b0;
                            src2_rdata_4 = 32'b0;
                            src2_rdata_5 = 32'b0;
                            src2_rdata_6 = 32'b0;
                            src2_rdata_7 = 32'b0;
                        end
                    endcase
                end
                else
                begin
                    src2_rdata_0 = brdata32;
                    src2_rdata_1 = brdata33;
                    src2_rdata_2 = brdata34;
                    src2_rdata_3 = brdata35;
                    src2_rdata_4 = brdata36;
                    src2_rdata_5 = brdata37;
                    src2_rdata_6 = brdata38;
                    src2_rdata_7 = brdata39;
                end
            end
            INT4:
            begin
                if(matrix_Arow_i[3])
                begin
                    case({brvalid32, brvalid36})
                        2'b10:
                        begin
                            src2_rdata_0 = brdata32;
                            src2_rdata_1 = brdata33;
                            src2_rdata_2 = brdata34;
                            src2_rdata_3 = brdata35;
                            src2_rdata_4 = brdata32;
                            src2_rdata_5 = brdata33;
                            src2_rdata_6 = brdata34;
                            src2_rdata_7 = brdata35;
                        end
                        2'b01:
                        begin
                            src2_rdata_0 = brdata36;
                            src2_rdata_1 = brdata37;
                            src2_rdata_2 = brdata38;
                            src2_rdata_3 = brdata39;
                            src2_rdata_4 = brdata36;
                            src2_rdata_5 = brdata37;
                            src2_rdata_6 = brdata38;
                            src2_rdata_7 = brdata39;
                        end
                        default:
                        begin
                            src2_rdata_0 = 32'b0;
                            src2_rdata_1 = 32'b0;
                            src2_rdata_2 = 32'b0;
                            src2_rdata_3 = 32'b0;
                            src2_rdata_4 = 32'b0;
                            src2_rdata_5 = 32'b0;
                            src2_rdata_6 = 32'b0;
                            src2_rdata_7 = 32'b0;
                        end
                    endcase
                end
                else if(matrix_Arow_i[4])
                begin
                    case({brvalid32, brvalid34, brvalid36, brvalid38})
                        4'b1000:
                        begin
                            src2_rdata_0 = brdata32;
                            src2_rdata_1 = brdata33;
                            src2_rdata_2 = brdata32;
                            src2_rdata_3 = brdata33;
                            src2_rdata_4 = brdata32;
                            src2_rdata_5 = brdata33;
                            src2_rdata_6 = brdata32;
                            src2_rdata_7 = brdata33;
                        end
                        4'b0100:
                        begin
                            src2_rdata_0 = brdata34;
                            src2_rdata_1 = brdata35;
                            src2_rdata_2 = brdata34;
                            src2_rdata_3 = brdata35;
                            src2_rdata_4 = brdata34;
                            src2_rdata_5 = brdata35;
                            src2_rdata_6 = brdata34;
                            src2_rdata_7 = brdata35;
                        end
                        4'b0010:
                        begin
                            src2_rdata_0 = brdata36;
                            src2_rdata_1 = brdata37;
                            src2_rdata_2 = brdata36;
                            src2_rdata_3 = brdata37;
                            src2_rdata_4 = brdata36;
                            src2_rdata_5 = brdata37;
                            src2_rdata_6 = brdata36;
                            src2_rdata_7 = brdata37;
                        end
                        4'b0001:
                        begin
                            src2_rdata_0 = brdata38;
                            src2_rdata_1 = brdata39;
                            src2_rdata_2 = brdata38;
                            src2_rdata_3 = brdata39;
                            src2_rdata_4 = brdata38;
                            src2_rdata_5 = brdata39;
                            src2_rdata_6 = brdata38;
                            src2_rdata_7 = brdata39;
                        end
                        default:
                        begin
                            src2_rdata_0 = 32'b0;
                            src2_rdata_1 = 32'b0;
                            src2_rdata_2 = 32'b0;
                            src2_rdata_3 = 32'b0;
                            src2_rdata_4 = 32'b0;
                            src2_rdata_5 = 32'b0;
                            src2_rdata_6 = 32'b0;
                            src2_rdata_7 = 32'b0;
                        end
                    endcase
                end
                else
                begin
                    case({brvalid32, brvalid33, brvalid34, brvalid35, brvalid36, brvalid37, brvalid38, brvalid39})
                        8'b10000000:
                        begin
                            src2_rdata_0 = brdata32;
                            src2_rdata_1 = brdata32;
                            src2_rdata_2 = brdata32;
                            src2_rdata_3 = brdata32;
                            src2_rdata_4 = brdata32;
                            src2_rdata_5 = brdata32;
                            src2_rdata_6 = brdata32;
                            src2_rdata_7 = brdata32;
                        end
                        8'b01000000:
                        begin
                            src2_rdata_0 = brdata33;
                            src2_rdata_1 = brdata33;
                            src2_rdata_2 = brdata33;
                            src2_rdata_3 = brdata33;
                            src2_rdata_4 = brdata33;
                            src2_rdata_5 = brdata33;
                            src2_rdata_6 = brdata33;
                            src2_rdata_7 = brdata33;
                        end
                        8'b00100000:
                        begin
                            src2_rdata_0 = brdata34;
                            src2_rdata_1 = brdata34;
                            src2_rdata_2 = brdata34;
                            src2_rdata_3 = brdata34;
                            src2_rdata_4 = brdata34;
                            src2_rdata_5 = brdata34;
                            src2_rdata_6 = brdata34;
                            src2_rdata_7 = brdata34;
                        end
                        8'b00010000:
                        begin
                            src2_rdata_0 = brdata35;
                            src2_rdata_1 = brdata35;
                            src2_rdata_2 = brdata35;
                            src2_rdata_3 = brdata35;
                            src2_rdata_4 = brdata35;
                            src2_rdata_5 = brdata35;
                            src2_rdata_6 = brdata35;
                            src2_rdata_7 = brdata35;
                        end
                        8'b00001000:
                        begin
                            src2_rdata_0 = brdata36;
                            src2_rdata_1 = brdata36;
                            src2_rdata_2 = brdata36;
                            src2_rdata_3 = brdata36;
                            src2_rdata_4 = brdata36;
                            src2_rdata_5 = brdata36;
                            src2_rdata_6 = brdata36;
                            src2_rdata_7 = brdata36;
                        end
                        8'b00000100:
                        begin
                            src2_rdata_0 = brdata37;
                            src2_rdata_1 = brdata37;
                            src2_rdata_2 = brdata37;
                            src2_rdata_3 = brdata37;
                            src2_rdata_4 = brdata37;
                            src2_rdata_5 = brdata37;
                            src2_rdata_6 = brdata37;
                            src2_rdata_7 = brdata37;
                        end
                        8'b00000010:
                        begin
                            src2_rdata_0 = brdata38;
                            src2_rdata_1 = brdata38;
                            src2_rdata_2 = brdata38;
                            src2_rdata_3 = brdata38;
                            src2_rdata_4 = brdata38;
                            src2_rdata_5 = brdata38;
                            src2_rdata_6 = brdata38;
                            src2_rdata_7 = brdata38;
                        end
                        8'b00000001:
                        begin
                            src2_rdata_0 = brdata39;
                            src2_rdata_1 = brdata39;
                            src2_rdata_2 = brdata39;
                            src2_rdata_3 = brdata39;
                            src2_rdata_4 = brdata39;
                            src2_rdata_5 = brdata39;
                            src2_rdata_6 = brdata39;
                            src2_rdata_7 = brdata39;
                        end
                        default:
                        begin
                            src2_rdata_0 = 32'b0;
                            src2_rdata_1 = 32'b0;
                            src2_rdata_2 = 32'b0;
                            src2_rdata_3 = 32'b0;
                            src2_rdata_4 = 32'b0;
                            src2_rdata_5 = 32'b0;
                            src2_rdata_6 = 32'b0;
                            src2_rdata_7 = 32'b0;
                        end
                    endcase
                end
            end
        endcase
    end
end

always @(*)
begin
    sto2pe_src2_0_o =  src2_rdata_0;
    sto2pe_src2_1_o =  src2_rdata_1;
    sto2pe_src2_2_o =  src2_rdata_2;
    sto2pe_src2_3_o =  src2_rdata_3;
    sto2pe_src2_4_o =  src2_rdata_4;
    sto2pe_src2_5_o =  src2_rdata_5;
    sto2pe_src2_6_o =  src2_rdata_6;
    sto2pe_src2_7_o =  src2_rdata_7;
    sto2pe_src2_8_o =  src2_rdata_0;
    sto2pe_src2_9_o =  src2_rdata_1;
    sto2pe_src2_10_o = src2_rdata_2;
    sto2pe_src2_11_o = src2_rdata_3;
    sto2pe_src2_12_o = src2_rdata_4;
    sto2pe_src2_13_o = src2_rdata_5;
    sto2pe_src2_14_o = src2_rdata_6;
    sto2pe_src2_15_o = src2_rdata_7;
    sto2pe_src2_16_o = src2_rdata_0;
    sto2pe_src2_17_o = src2_rdata_1;
    sto2pe_src2_18_o = src2_rdata_2;
    sto2pe_src2_19_o = src2_rdata_3;
    sto2pe_src2_20_o = src2_rdata_4;
    sto2pe_src2_21_o = src2_rdata_5;
    sto2pe_src2_22_o = src2_rdata_6;
    sto2pe_src2_23_o = src2_rdata_7;
    sto2pe_src2_24_o = src2_rdata_0;
    sto2pe_src2_25_o = src2_rdata_1;
    sto2pe_src2_26_o = src2_rdata_2;
    sto2pe_src2_27_o = src2_rdata_3;
    sto2pe_src2_28_o = src2_rdata_4;
    sto2pe_src2_29_o = src2_rdata_5;
    sto2pe_src2_30_o = src2_rdata_6;
    sto2pe_src2_31_o = src2_rdata_7;
end

always @(*)
begin
    case(matrix_mode_i)
    FP32:
    begin
        sto2pe_src3_0_o = brvalid48_i ? brdata48_i : brdata56_i;
        sto2pe_src3_1_o = 32'h0;
        sto2pe_src3_2_o = brvalid48_i ? brdata49_i : brdata57_i;
        sto2pe_src3_3_o = 32'h0;
        sto2pe_src3_4_o = brvalid48_i ? brdata50_i : brdata58_i;
        sto2pe_src3_5_o = 32'h0;
        sto2pe_src3_6_o = brvalid48_i ? brdata51_i : brdata59_i;
        sto2pe_src3_7_o = 32'h0;
        sto2pe_src3_8_o = brvalid48_i ? brdata52_i : brdata60_i;
        sto2pe_src3_9_o = 32'h0;
        sto2pe_src3_10_o = brvalid48_i ? brdata53_i : brdata61_i;
        sto2pe_src3_11_o = 32'h0;
        sto2pe_src3_12_o = brvalid48_i ? brdata54_i : brdata62_i;
        sto2pe_src3_13_o = 32'h0;
        sto2pe_src3_14_o = brvalid48_i ? brdata55_i : brdata63_i;
        sto2pe_src3_15_o = 32'h0;
    end
    FP16:
    begin
        if(mixed_mode_i)
        begin
            sto2pe_src3_0_o = brvalid48_i ? brdata48_i : brdata56_i;
            sto2pe_src3_1_o = 32'h0;
            sto2pe_src3_2_o = brvalid48_i ? brdata49_i : brdata57_i;
            sto2pe_src3_3_o = 32'h0;
            sto2pe_src3_4_o = brvalid48_i ? brdata50_i : brdata58_i;
            sto2pe_src3_5_o = 32'h0;
            sto2pe_src3_6_o = brvalid48_i ? brdata51_i : brdata59_i;
            sto2pe_src3_7_o = 32'h0;
            sto2pe_src3_8_o = brvalid48_i ? brdata52_i : brdata60_i;
            sto2pe_src3_9_o = 32'h0;
            sto2pe_src3_10_o = brvalid48_i ? brdata53_i : brdata61_i;
            sto2pe_src3_11_o = 32'h0;
            sto2pe_src3_12_o = brvalid48_i ? brdata54_i : brdata62_i;
            sto2pe_src3_13_o = 32'h0;
            sto2pe_src3_14_o = brvalid48_i ? brdata55_i : brdata63_i;
            sto2pe_src3_15_o = 32'h0;
        end
        else
        begin
            case({brvalid48_i,brvalid52_i,brvalid56_i,brvalid60_i})
            4'b1000:
            begin
                sto2pe_src3_0_o = {brdata48_i[15:0],16'b0};
                sto2pe_src3_1_o = 32'h0;
                sto2pe_src3_2_o = {brdata48_i[31:16],16'b0};
                sto2pe_src3_3_o = 32'h0;
                sto2pe_src3_4_o = {brdata49_i[15:0],16'b0};
                sto2pe_src3_5_o = 32'h0;
                sto2pe_src3_6_o = {brdata49_i[31:16],16'b0};
                sto2pe_src3_7_o = 32'h0;
                sto2pe_src3_8_o = {brdata50_i[15:0],16'b0};
                sto2pe_src3_9_o = 32'h0;
                sto2pe_src3_10_o = {brdata50_i[31:16],16'b0};
                sto2pe_src3_11_o = 32'h0;
                sto2pe_src3_12_o = {brdata51_i[15:0],16'b0};
                sto2pe_src3_13_o = 32'h0;
                sto2pe_src3_14_o = {brdata51_i[31:16],16'b0};
                sto2pe_src3_15_o = 32'h0;
            end
            4'b0100:
            begin
                sto2pe_src3_0_o = {brdata52_i[15:0],16'b0};
                sto2pe_src3_1_o = 32'h0;
                sto2pe_src3_2_o = {brdata52_i[31:16],16'b0};
                sto2pe_src3_3_o = 32'h0;
                sto2pe_src3_4_o = {brdata53_i[15:0],16'b0};
                sto2pe_src3_5_o = 32'h0;
                sto2pe_src3_6_o = {brdata53_i[31:16],16'b0};
                sto2pe_src3_7_o = 32'h0;
                sto2pe_src3_8_o = {brdata54_i[15:0],16'b0};
                sto2pe_src3_9_o = 32'h0;
                sto2pe_src3_10_o = {brdata54_i[31:16],16'b0};
                sto2pe_src3_11_o = 32'h0;
                sto2pe_src3_12_o = {brdata55_i[15:0],16'b0};
                sto2pe_src3_13_o = 32'h0;
                sto2pe_src3_14_o = {brdata55_i[31:16],16'b0};
                sto2pe_src3_15_o = 32'h0;
            end
            4'b0010:
            begin
                sto2pe_src3_0_o = {brdata56_i[15:0],16'b0};
                sto2pe_src3_1_o = 32'h0;
                sto2pe_src3_2_o = {brdata56_i[31:16],16'b0};
                sto2pe_src3_3_o = 32'h0;
                sto2pe_src3_4_o = {brdata57_i[15:0],16'b0};
                sto2pe_src3_5_o = 32'h0;
                sto2pe_src3_6_o = {brdata57_i[31:16],16'b0};
                sto2pe_src3_7_o = 32'h0;
                sto2pe_src3_8_o = {brdata58_i[15:0],16'b0};
                sto2pe_src3_9_o = 32'h0;
                sto2pe_src3_10_o = {brdata58_i[31:16],16'b0};
                sto2pe_src3_11_o = 32'h0;
                sto2pe_src3_12_o = {brdata59_i[15:0],16'b0};
                sto2pe_src3_13_o = 32'h0;
                sto2pe_src3_14_o = {brdata59_i[31:16],16'b0};
                sto2pe_src3_15_o = 32'h0;
            end
            4'b0001:
            begin
                sto2pe_src3_0_o = {brdata60_i[15:0],16'b0};
                sto2pe_src3_1_o = 32'h0;
                sto2pe_src3_2_o = {brdata60_i[31:16],16'b0};
                sto2pe_src3_3_o = 32'h0;
                sto2pe_src3_4_o = {brdata61_i[15:0],16'b0};
                sto2pe_src3_5_o = 32'h0;
                sto2pe_src3_6_o = {brdata61_i[31:16],16'b0};
                sto2pe_src3_7_o = 32'h0;
                sto2pe_src3_8_o = {brdata62_i[15:0],16'b0};
                sto2pe_src3_9_o = 32'h0;
                sto2pe_src3_10_o = {brdata62_i[31:16],16'b0};
                sto2pe_src3_11_o = 32'h0;
                sto2pe_src3_12_o = {brdata63_i[15:0],16'b0};
                sto2pe_src3_13_o = 32'h0;
                sto2pe_src3_14_o = {brdata63_i[31:16],16'b0};
                sto2pe_src3_15_o = 32'h0;
            end
            default:
            begin
                sto2pe_src3_0_o = 32'b0;
                sto2pe_src3_1_o = 32'b0;
                sto2pe_src3_2_o = 32'b0;
                sto2pe_src3_3_o = 32'b0;
                sto2pe_src3_4_o = 32'b0;
                sto2pe_src3_5_o = 32'b0;
                sto2pe_src3_6_o = 32'b0;
                sto2pe_src3_7_o = 32'b0;
                sto2pe_src3_8_o = 32'b0;
                sto2pe_src3_9_o = 32'b0;
                sto2pe_src3_10_o = 32'b0;
                sto2pe_src3_11_o = 32'b0;
                sto2pe_src3_12_o = 32'b0;
                sto2pe_src3_13_o = 32'b0;
                sto2pe_src3_14_o = 32'b0;
                sto2pe_src3_15_o = 32'b0;
            end
            endcase
        end
    end
    INT8:
    begin
        case({brvalid48_i, brvalid52_i})
        2'b10:
        begin
            sto2pe_src3_0_o = {{24{brdata48_i[7]}},brdata48_i[7:0]};
            sto2pe_src3_1_o = {{24{brdata48_i[15]}},brdata48_i[15:8]};
            sto2pe_src3_2_o = {{24{brdata48_i[23]}},brdata48_i[23:16]};
            sto2pe_src3_3_o = {{24{brdata48_i[31]}},brdata48_i[31:24]};
            sto2pe_src3_4_o = {{24{brdata49_i[7]}},brdata49_i[7:0]};
            sto2pe_src3_5_o = {{24{brdata49_i[15]}},brdata49_i[15:8]};
            sto2pe_src3_6_o = {{24{brdata49_i[23]}},brdata49_i[23:16]};
            sto2pe_src3_7_o = {{24{brdata49_i[31]}},brdata49_i[31:24]};
            sto2pe_src3_8_o = {{24{brdata50_i[7]}},brdata50_i[7:0]};
            sto2pe_src3_9_o = {{24{brdata50_i[15]}},brdata50_i[15:8]};
            sto2pe_src3_10_o = {{24{brdata50_i[23]}},brdata50_i[23:16]};
            sto2pe_src3_11_o = {{24{brdata50_i[31]}},brdata50_i[31:24]};
            sto2pe_src3_12_o = {{24{brdata51_i[7]}},brdata51_i[7:0]};
            sto2pe_src3_13_o = {{24{brdata51_i[15]}},brdata51_i[15:8]};
            sto2pe_src3_14_o = {{24{brdata51_i[23]}},brdata51_i[23:16]};
            sto2pe_src3_15_o = {{24{brdata51_i[31]}},brdata51_i[31:24]};
        end
        2'b01:
        begin
            sto2pe_src3_0_o = {{24{brdata52_i[7]}},brdata52_i[7:0]};
            sto2pe_src3_1_o = {{24{brdata52_i[15]}},brdata52_i[15:8]};
            sto2pe_src3_2_o = {{24{brdata52_i[23]}},brdata52_i[23:16]};
            sto2pe_src3_3_o = {{24{brdata52_i[31]}},brdata52_i[31:24]};
            sto2pe_src3_4_o = {{24{brdata53_i[7]}},brdata53_i[7:0]};
            sto2pe_src3_5_o = {{24{brdata53_i[15]}},brdata53_i[15:8]};
            sto2pe_src3_6_o = {{24{brdata53_i[23]}},brdata53_i[23:16]};
            sto2pe_src3_7_o = {{24{brdata53_i[31]}},brdata53_i[31:24]};
            sto2pe_src3_8_o = {{24{brdata54_i[7]}},brdata54_i[7:0]};
            sto2pe_src3_9_o = {{24{brdata54_i[15]}},brdata54_i[15:8]};
            sto2pe_src3_10_o = {{24{brdata54_i[23]}},brdata54_i[23:16]};
            sto2pe_src3_11_o = {{24{brdata54_i[31]}},brdata54_i[31:24]};
            sto2pe_src3_12_o = {{24{brdata55_i[7]}},brdata55_i[7:0]};
            sto2pe_src3_13_o = {{24{brdata55_i[15]}},brdata55_i[15:8]};
            sto2pe_src3_14_o = {{24{brdata55_i[23]}},brdata55_i[23:16]};
            sto2pe_src3_15_o = {{24{brdata55_i[31]}},brdata55_i[31:24]};
        end
        default:
        begin
            sto2pe_src3_0_o = 32'b0;
            sto2pe_src3_1_o = 32'b0;
            sto2pe_src3_2_o = 32'b0;
            sto2pe_src3_3_o = 32'b0;
            sto2pe_src3_4_o = 32'b0;
            sto2pe_src3_5_o = 32'b0;
            sto2pe_src3_6_o = 32'b0;
            sto2pe_src3_7_o = 32'b0;
            sto2pe_src3_8_o = 32'b0;
            sto2pe_src3_9_o = 32'b0;
            sto2pe_src3_10_o = 32'b0;
            sto2pe_src3_11_o = 32'b0;
            sto2pe_src3_12_o = 32'b0;
            sto2pe_src3_13_o = 32'b0;
            sto2pe_src3_14_o = 32'b0;
            sto2pe_src3_15_o = 32'b0;
        end
        endcase
    end
    INT4:
    begin
        case({brvalid48_i, brvalid50_i,brvalid52_i,brvalid54_i})
        4'b1000:
        begin
            sto2pe_src3_0_o = {{28{brdata48_i[3]}},brdata48_i[3:0]};
            sto2pe_src3_1_o = {{28{brdata48_i[7]}},brdata48_i[7:4]};
            sto2pe_src3_2_o = {{28{brdata48_i[11]}},brdata48_i[11:8]};
            sto2pe_src3_3_o = {{28{brdata48_i[15]}},brdata48_i[15:12]};
            sto2pe_src3_4_o = {{28{brdata48_i[19]}},brdata48_i[19:16]};
            sto2pe_src3_5_o = {{28{brdata48_i[23]}},brdata48_i[23:20]};
            sto2pe_src3_6_o = {{28{brdata48_i[27]}},brdata48_i[27:24]};
            sto2pe_src3_7_o = {{28{brdata48_i[31]}},brdata48_i[31:28]};
            sto2pe_src3_8_o = {{28{brdata49_i[3]}},brdata49_i[3:0]};
            sto2pe_src3_9_o = {{28{brdata49_i[7]}},brdata49_i[7:4]};
            sto2pe_src3_10_o = {{28{brdata49_i[11]}},brdata49_i[11:8]};
            sto2pe_src3_11_o = {{28{brdata49_i[15]}},brdata49_i[15:12]};
            sto2pe_src3_12_o = {{28{brdata49_i[19]}},brdata49_i[19:16]};
            sto2pe_src3_13_o = {{28{brdata49_i[23]}},brdata49_i[23:20]};
            sto2pe_src3_14_o = {{28{brdata49_i[27]}},brdata49_i[27:24]};
            sto2pe_src3_15_o = {{28{brdata49_i[31]}},brdata49_i[31:28]};
        end
        4'b0100:
        begin
            sto2pe_src3_0_o = {{28{brdata50_i[3]}},brdata50_i[3:0]};
            sto2pe_src3_1_o = {{28{brdata50_i[7]}},brdata50_i[7:4]};
            sto2pe_src3_2_o = {{28{brdata50_i[11]}},brdata50_i[11:8]};
            sto2pe_src3_3_o = {{28{brdata50_i[15]}},brdata50_i[15:12]};
            sto2pe_src3_4_o = {{28{brdata50_i[19]}},brdata50_i[19:16]};
            sto2pe_src3_5_o = {{28{brdata50_i[23]}},brdata50_i[23:20]};
            sto2pe_src3_6_o = {{28{brdata50_i[27]}},brdata50_i[27:24]};
            sto2pe_src3_7_o = {{28{brdata50_i[31]}},brdata50_i[31:28]};
            sto2pe_src3_8_o = {{28{brdata51_i[3]}},brdata51_i[3:0]};
            sto2pe_src3_9_o = {{28{brdata51_i[7]}},brdata51_i[7:4]};
            sto2pe_src3_10_o = {{28{brdata51_i[11]}},brdata51_i[11:8]};
            sto2pe_src3_11_o = {{28{brdata51_i[15]}},brdata51_i[15:12]};
            sto2pe_src3_12_o = {{28{brdata51_i[19]}},brdata51_i[19:16]};
            sto2pe_src3_13_o = {{28{brdata51_i[23]}},brdata51_i[23:20]};
            sto2pe_src3_14_o = {{28{brdata51_i[27]}},brdata51_i[27:24]};
            sto2pe_src3_15_o = {{28{brdata51_i[31]}},brdata51_i[31:28]};
        end
        4'b0010:
        begin
            sto2pe_src3_0_o = {{28{brdata52_i[3]}},brdata52_i[3:0]};
            sto2pe_src3_1_o = {{28{brdata52_i[7]}},brdata52_i[7:4]};
            sto2pe_src3_2_o = {{28{brdata52_i[11]}},brdata52_i[11:8]};
            sto2pe_src3_3_o = {{28{brdata52_i[15]}},brdata52_i[15:12]};
            sto2pe_src3_4_o = {{28{brdata52_i[19]}},brdata52_i[19:16]};
            sto2pe_src3_5_o = {{28{brdata52_i[23]}},brdata52_i[23:20]};
            sto2pe_src3_6_o = {{28{brdata52_i[27]}},brdata52_i[27:24]};
            sto2pe_src3_7_o = {{28{brdata52_i[31]}},brdata52_i[31:28]};
            sto2pe_src3_8_o = {{28{brdata53_i[3]}},brdata53_i[3:0]};
            sto2pe_src3_9_o = {{28{brdata53_i[7]}},brdata53_i[7:4]};
            sto2pe_src3_10_o = {{28{brdata53_i[11]}},brdata53_i[11:8]};
            sto2pe_src3_11_o = {{28{brdata53_i[15]}},brdata53_i[15:12]};
            sto2pe_src3_12_o = {{28{brdata53_i[19]}},brdata53_i[19:16]};
            sto2pe_src3_13_o = {{28{brdata53_i[23]}},brdata53_i[23:20]};
            sto2pe_src3_14_o = {{28{brdata53_i[27]}},brdata53_i[27:24]};
            sto2pe_src3_15_o = {{28{brdata53_i[31]}},brdata53_i[31:28]};
        end
        4'b0001:
        begin
            sto2pe_src3_0_o = {{28{brdata54_i[3]}},brdata54_i[3:0]};
            sto2pe_src3_1_o = {{28{brdata54_i[7]}},brdata54_i[7:4]};
            sto2pe_src3_2_o = {{28{brdata54_i[11]}},brdata54_i[11:8]};
            sto2pe_src3_3_o = {{28{brdata54_i[15]}},brdata54_i[15:12]};
            sto2pe_src3_4_o = {{28{brdata54_i[19]}},brdata54_i[19:16]};
            sto2pe_src3_5_o = {{28{brdata54_i[23]}},brdata54_i[23:20]};
            sto2pe_src3_6_o = {{28{brdata54_i[27]}},brdata54_i[27:24]};
            sto2pe_src3_7_o = {{28{brdata54_i[31]}},brdata54_i[31:28]};
            sto2pe_src3_8_o = {{28{brdata55_i[3]}},brdata55_i[3:0]};
            sto2pe_src3_9_o = {{28{brdata55_i[7]}},brdata55_i[7:4]};
            sto2pe_src3_10_o = {{28{brdata55_i[11]}},brdata55_i[11:8]};
            sto2pe_src3_11_o = {{28{brdata55_i[15]}},brdata55_i[15:12]};
            sto2pe_src3_12_o = {{28{brdata55_i[19]}},brdata55_i[19:16]};
            sto2pe_src3_13_o = {{28{brdata55_i[23]}},brdata55_i[23:20]};
            sto2pe_src3_14_o = {{28{brdata55_i[27]}},brdata55_i[27:24]};
            sto2pe_src3_15_o = {{28{brdata55_i[31]}},brdata55_i[31:28]};
        end
        default:
        begin
            sto2pe_src3_0_o = 32'b0;
            sto2pe_src3_1_o = 32'b0;
            sto2pe_src3_2_o = 32'b0;
            sto2pe_src3_3_o = 32'b0;
            sto2pe_src3_4_o = 32'b0;
            sto2pe_src3_5_o = 32'b0;
            sto2pe_src3_6_o = 32'b0;
            sto2pe_src3_7_o = 32'b0;
            sto2pe_src3_8_o = 32'b0;
            sto2pe_src3_9_o = 32'b0;
            sto2pe_src3_10_o = 32'b0;
            sto2pe_src3_11_o = 32'b0;
            sto2pe_src3_12_o = 32'b0;
            sto2pe_src3_13_o = 32'b0;
            sto2pe_src3_14_o = 32'b0;
            sto2pe_src3_15_o = 32'b0;
        end
        endcase
    end
    default:
    begin
        sto2pe_src3_0_o = 32'b0;
        sto2pe_src3_1_o = 32'b0;
        sto2pe_src3_2_o = 32'b0;
        sto2pe_src3_3_o = 32'b0;
        sto2pe_src3_4_o = 32'b0;
        sto2pe_src3_5_o = 32'b0;
        sto2pe_src3_6_o = 32'b0;
        sto2pe_src3_7_o = 32'b0;
        sto2pe_src3_8_o = 32'b0;
        sto2pe_src3_9_o = 32'b0;
        sto2pe_src3_10_o = 32'b0;
        sto2pe_src3_11_o = 32'b0;
        sto2pe_src3_12_o = 32'b0;
        sto2pe_src3_13_o = 32'b0;
        sto2pe_src3_14_o = 32'b0;
        sto2pe_src3_15_o = 32'b0;
    end
    endcase
end

reg [255:0]sto2pe_src4_int4_0;
reg [255:0]sto2pe_src4_int4_1;
reg [3:0]brvalid_cnt;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        brvalid_cnt <= 4'b0;
    else if(pe_finish_mul_i && matrix_mode_i == INT4)
        brvalid_cnt <= 4'b1;
    else if(brvalid48_i || brvalid50_i || brvalid52_i || brvalid54_i)
        brvalid_cnt <= brvalid_cnt + 1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        sto2pe_src4_int4_0 <= 256'b0;
    else if(matrix_mode_i == INT4 && pe_finish_mul_i)
        sto2pe_src4_int4_0 <= pe_result0_mul_i;
    else if(brvalid48_i || brvalid50_i || brvalid52_i || brvalid54_i)
        case(brvalid_cnt)
        4'd1: sto2pe_src4_int4_0 <= pe_result2_mul_i;
        4'd2: sto2pe_src4_int4_0 <= pe_result4_mul_i;
        4'd3: sto2pe_src4_int4_0 <= pe_result6_mul_i;        
        4'd4: sto2pe_src4_int4_0 <= pe_result8_mul_i;
        4'd5: sto2pe_src4_int4_0 <= pe_result10_mul_i;
        4'd6: sto2pe_src4_int4_0 <= pe_result12_mul_i;
        4'd7: sto2pe_src4_int4_0 <= pe_result14_mul_i;
        4'd8: sto2pe_src4_int4_0 <= pe_result16_mul_i;
        4'd9: sto2pe_src4_int4_0 <= pe_result18_mul_i;
        4'd10: sto2pe_src4_int4_0 <= pe_result20_mul_i;
        4'd11: sto2pe_src4_int4_0 <= pe_result22_mul_i;
        4'd12: sto2pe_src4_int4_0 <= pe_result24_mul_i;        
        4'd13: sto2pe_src4_int4_0 <= pe_result26_mul_i;
        4'd14: sto2pe_src4_int4_0 <= pe_result28_mul_i;
        4'd15: sto2pe_src4_int4_0 <= pe_result30_mul_i;      
        default: sto2pe_src4_int4_0 <= 256'b0;       
        endcase
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        sto2pe_src4_int4_1 <= 256'b0;
    else if(pe_finish_mul_i && matrix_mode_i == INT4)
        sto2pe_src4_int4_1 <= pe_result1_mul_i;
    else if(brvalid48_i || brvalid50_i || brvalid52_i || brvalid54_i)
        case(brvalid_cnt)
        4'd1: sto2pe_src4_int4_1 <= pe_result3_mul_i;
        4'd2: sto2pe_src4_int4_1 <= pe_result5_mul_i;
        4'd3: sto2pe_src4_int4_1 <= pe_result7_mul_i;        
        4'd4: sto2pe_src4_int4_1 <= pe_result9_mul_i;
        4'd5: sto2pe_src4_int4_1 <= pe_result11_mul_i;
        4'd6: sto2pe_src4_int4_1 <= pe_result13_mul_i;
        4'd7: sto2pe_src4_int4_1 <= pe_result15_mul_i;
        4'd8: sto2pe_src4_int4_1 <= pe_result17_mul_i;
        4'd9: sto2pe_src4_int4_1 <= pe_result19_mul_i;
        4'd10: sto2pe_src4_int4_1 <= pe_result21_mul_i;
        4'd11: sto2pe_src4_int4_1 <= pe_result23_mul_i;
        4'd12: sto2pe_src4_int4_1 <= pe_result25_mul_i;        
        4'd13: sto2pe_src4_int4_1 <= pe_result27_mul_i;
        4'd14: sto2pe_src4_int4_1 <= pe_result29_mul_i;
        4'd15: sto2pe_src4_int4_1 <= pe_result31_mul_i;      
        default: sto2pe_src4_int4_1 <= 256'b0;       
        endcase
end

always @(*)
begin
    case({brvalid64_i, brvalid72_i})
        2'b10:
        begin
            sto2pe_src4_0_o = brdata64_i;
            sto2pe_src4_1_o = 32'b0;
            sto2pe_src4_2_o = brdata65_i;
            sto2pe_src4_3_o = 32'b0;
            sto2pe_src4_4_o = brdata66_i;
            sto2pe_src4_5_o = 32'b0;
            sto2pe_src4_6_o = brdata67_i;
            sto2pe_src4_7_o = 32'b0;
            sto2pe_src4_8_o = brdata68_i;
            sto2pe_src4_9_o = 32'b0;
            sto2pe_src4_10_o = brdata69_i;
            sto2pe_src4_11_o = 32'b0;
            sto2pe_src4_12_o = brdata70_i;
            sto2pe_src4_13_o = 32'b0;
            sto2pe_src4_14_o = brdata71_i;
            sto2pe_src4_15_o = 32'b0;
        end
        2'b01:
        begin
            sto2pe_src4_0_o = brdata72_i;
            sto2pe_src4_1_o = 32'b0;
            sto2pe_src4_2_o = brdata73_i;
            sto2pe_src4_3_o = 32'b0;
            sto2pe_src4_4_o = brdata74_i;
            sto2pe_src4_5_o = 32'b0;
            sto2pe_src4_6_o = brdata75_i;
            sto2pe_src4_7_o = 32'b0;
            sto2pe_src4_8_o = brdata76_i;
            sto2pe_src4_9_o = 32'b0;
            sto2pe_src4_10_o = brdata77_i;
            sto2pe_src4_11_o = 32'b0;
            sto2pe_src4_12_o = brdata78_i;
            sto2pe_src4_13_o = 32'b0;
            sto2pe_src4_14_o = brdata79_i;
            sto2pe_src4_15_o = 32'b0;
        end
        2'b11:
        begin
            sto2pe_src4_0_o = brdata64_i;
            sto2pe_src4_1_o = brdata65_i;
            sto2pe_src4_2_o = brdata66_i;
            sto2pe_src4_3_o = brdata67_i;
            sto2pe_src4_4_o = brdata68_i;
            sto2pe_src4_5_o = brdata69_i;
            sto2pe_src4_6_o = brdata70_i;
            sto2pe_src4_7_o = brdata71_i;
            sto2pe_src4_8_o = brdata72_i;
            sto2pe_src4_9_o = brdata73_i;
            sto2pe_src4_10_o = brdata74_i;
            sto2pe_src4_11_o = brdata75_i;
            sto2pe_src4_12_o = brdata76_i;
            sto2pe_src4_13_o = brdata77_i;
            sto2pe_src4_14_o = brdata78_i;
            sto2pe_src4_15_o = brdata79_i;
        end
        default:
        begin
            sto2pe_src4_0_o = sto2pe_src4_int4_0[31:0];
            sto2pe_src4_1_o = sto2pe_src4_int4_0[63:32];
            sto2pe_src4_2_o = sto2pe_src4_int4_0[95:64];
            sto2pe_src4_3_o = sto2pe_src4_int4_0[127:96];
            sto2pe_src4_4_o = sto2pe_src4_int4_0[159:128];
            sto2pe_src4_5_o = sto2pe_src4_int4_0[191:160];
            sto2pe_src4_6_o = sto2pe_src4_int4_0[223:192];
            sto2pe_src4_7_o = sto2pe_src4_int4_0[255:224];
            sto2pe_src4_8_o = sto2pe_src4_int4_1[31:0];
            sto2pe_src4_9_o = sto2pe_src4_int4_1[63:32];
            sto2pe_src4_10_o = sto2pe_src4_int4_1[95:64];
            sto2pe_src4_11_o = sto2pe_src4_int4_1[127:96];
            sto2pe_src4_12_o = sto2pe_src4_int4_1[159:128];
            sto2pe_src4_13_o = sto2pe_src4_int4_1[191:160];
            sto2pe_src4_14_o = sto2pe_src4_int4_1[223:192];
            sto2pe_src4_15_o = sto2pe_src4_int4_1[255:224];
        end
    endcase
end

endmodule