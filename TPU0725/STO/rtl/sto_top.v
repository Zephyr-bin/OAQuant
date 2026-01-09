`timescale 1ns/1ps

module sto_top(
    clk,
    rst_n,
    //Signals from MainControl
    matrix_mode_i,
    sparse_mode_i,
    mixed_mode_i,
    matrix_Arow_i,
    matrix_Bcol_i,
    matrix_Ccol_i,
    sto_start_i,
    sto_valid_i,
    //Signals from Memory Controller
    A_pingpong_i,
    B_pingpong_i,
    res_pingpong_i,
    dma_src_ack_i,
    dma_src_finish_i,
    dma_res_ack_i,
    dma_res_finish_i,
    sparse_mask0_i,
    sparse_mask1_i,
    //Signals from SRAM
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
    brvalid96_i,
    brvalid104_i,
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
    brdata96_i,
    brdata97_i,
    brdata98_i,
    brdata99_i,
    brdata100_i,
    brdata101_i,
    brdata102_i,
    brdata103_i,
    brdata104_i,
    brdata105_i,
    brdata106_i,
    brdata107_i,
    brdata108_i,
    brdata109_i,
    brdata110_i,
    brdata111_i,
    //Signals from PE
    pe_finish_mul_i,
    pe_finish_add_i,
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
    //Signals to Sram
    bce0_o,
    bce1_o,
    bce2_o,
    bce3_o,
    bce4_o,
    bce5_o,
    bce6_o,
    bce7_o,
    bce8_o,
    bce9_o,
    bce10_o,
    bce11_o,
    bce12_o,
    bce13_o,
    bce14_o,
    bce15_o,
    bce16_o,
    bce17_o,
    bce18_o,
    bce19_o,
    bce20_o,
    bce21_o,
    bce22_o,
    bce23_o,
    bce24_o,
    bce25_o,
    bce26_o,
    bce27_o,
    bce28_o,
    bce29_o,
    bce30_o,
    bce31_o,
    bce32_o,
    bce33_o,
    bce34_o,
    bce35_o,
    bce36_o,
    bce37_o,
    bce38_o,
    bce39_o,
    bce40_o,
    bce41_o,
    bce42_o,
    bce43_o,
    bce44_o,
    bce45_o,
    bce46_o,
    bce47_o,
    bce48_o,
    bce49_o,
    bce50_o,
    bce51_o,
    bce52_o,
    bce53_o,
    bce54_o,
    bce55_o,
    bce56_o,
    bce57_o,
    bce58_o,
    bce59_o,
    bce60_o,
    bce61_o,
    bce62_o,
    bce63_o,
    bce64_o,
    bce65_o,
    bce66_o,
    bce67_o,
    bce68_o,
    bce69_o,
    bce70_o,
    bce71_o,
    bce72_o,
    bce73_o,
    bce74_o,
    bce75_o,
    bce76_o,
    bce77_o,
    bce78_o,
    bce79_o,
    braddr0_o,
    braddr1_o,
    braddr2_o,
    braddr3_o,
    braddr4_o,
    braddr5_o,
    braddr6_o,
    braddr7_o,
    braddr8_o,
    braddr9_o,
    braddr10_o,
    braddr11_o,
    braddr12_o,
    braddr13_o,
    braddr14_o,
    braddr15_o,
    braddr16_o,
    braddr17_o,
    braddr18_o,
    braddr19_o,
    braddr20_o,
    braddr21_o,
    braddr22_o,
    braddr23_o,
    braddr24_o,
    braddr25_o,
    braddr26_o,
    braddr27_o,
    braddr28_o,
    braddr29_o,
    braddr30_o,
    braddr31_o,
    braddr32_o,
    braddr33_o,
    braddr34_o,
    braddr35_o,
    braddr36_o,
    braddr37_o,
    braddr38_o,
    braddr39_o,
    braddr40_o,
    braddr41_o,
    braddr42_o,
    braddr43_o,
    braddr44_o,
    braddr45_o,
    braddr46_o,
    braddr47_o,
    braddr48_o,
    braddr49_o,
    braddr50_o,
    braddr51_o,
    braddr52_o,
    braddr53_o,
    braddr54_o,
    braddr55_o,
    braddr56_o,
    braddr57_o,
    braddr58_o,
    braddr59_o,
    braddr60_o,
    braddr61_o,
    braddr62_o,
    braddr63_o,
    braddr64_o,
    braddr65_o,
    braddr66_o,
    braddr67_o,
    braddr68_o,
    braddr69_o,
    braddr70_o,
    braddr71_o,
    braddr72_o,
    braddr73_o,
    braddr74_o,
    braddr75_o,
    braddr76_o,
    braddr77_o,
    braddr78_o,
    braddr79_o,
    braddr96_o,
    braddr97_o,
    braddr98_o,
    braddr99_o,
    braddr100_o,
    braddr101_o,
    braddr102_o,
    braddr103_o,
    braddr104_o,
    braddr105_o,
    braddr106_o,
    braddr107_o,
    braddr108_o,
    braddr109_o,
    braddr110_o,
    braddr111_o,
    //mid result
    bwdata64_o,
    bwdata65_o,
    bwdata66_o,
    bwdata67_o,
    bwdata68_o,
    bwdata69_o,
    bwdata70_o,
    bwdata71_o,
    bwdata72_o,
    bwdata73_o,
    bwdata74_o,
    bwdata75_o,
    bwdata76_o,
    bwdata77_o,
    bwdata78_o,
    bwdata79_o,
    bwaddr64_o,
    bwaddr65_o,
    bwaddr66_o,
    bwaddr67_o,
    bwaddr68_o,
    bwaddr69_o,
    bwaddr70_o,
    bwaddr71_o,
    bwaddr72_o,
    bwaddr73_o,
    bwaddr74_o,
    bwaddr75_o,
    bwaddr76_o,
    bwaddr77_o,
    bwaddr78_o,
    bwaddr79_o,
    bwmode_src1_ping_o,
    bwmode_src1_pang_o,
    bwmode_src2_o,
    bwmode_src3_o,
    bwmode_src4_ping_o,
    bwmode_src4_pong_o,
    bwmode_res_o,
    bwren_mid_ping_o,    //for mid res in out bank
    bwren_mid_pong_o,
    //result
    bwren_res0_o,
    bwren_res1_o,
    bwren_res2_o,
    bwren_res3_o,
    bce80_o,
    bce81_o,
    bce82_o,
    bce83_o,
    bce84_o,
    bce85_o,
    bce86_o,
    bce87_o,
    bce88_o,
    bce89_o,
    bce90_o,
    bce91_o,
    bce92_o,
    bce93_o,
    bce94_o,
    bce95_o,
    bce96_o,
    bce97_o,
    bce98_o,
    bce99_o,
    bce100_o,
    bce101_o,
    bce102_o,
    bce103_o,
    bce104_o,
    bce105_o,
    bce106_o,
    bce107_o,
    bce108_o,
    bce109_o,
    bce110_o,
    bce111_o,
    bwaddr80_o,
    bwaddr81_o,
    bwaddr82_o,
    bwaddr83_o,
    bwaddr84_o,
    bwaddr85_o,
    bwaddr86_o,
    bwaddr87_o,
    bwaddr88_o,
    bwaddr89_o,
    bwaddr90_o,
    bwaddr91_o,
    bwaddr92_o,
    bwaddr93_o,
    bwaddr94_o,
    bwaddr95_o,
    bwaddr96_o,
    bwaddr97_o,
    bwaddr98_o,
    bwaddr99_o,
    bwaddr100_o,
    bwaddr101_o,
    bwaddr102_o,
    bwaddr103_o,
    bwaddr104_o,
    bwaddr105_o,
    bwaddr106_o,
    bwaddr107_o,
    bwaddr108_o,
    bwaddr109_o,
    bwaddr110_o,
    bwaddr111_o,
    bwdata80_o,
    bwdata81_o,
    bwdata82_o,
    bwdata83_o,
    bwdata84_o,
    bwdata85_o,
    bwdata86_o,
    bwdata87_o,
    bwdata88_o,
    bwdata89_o,
    bwdata90_o,
    bwdata91_o,
    bwdata92_o,
    bwdata93_o,
    bwdata94_o,
    bwdata95_o,
    bwdata96_o,
    bwdata97_o,
    bwdata98_o,
    bwdata99_o,
    bwdata100_o,
    bwdata101_o,
    bwdata102_o,
    bwdata103_o,
    bwdata104_o,
    bwdata105_o,
    bwdata106_o,
    bwdata107_o,
    bwdata108_o,
    bwdata109_o,
    bwdata110_o,
    bwdata111_o,
    //Signals to PE
    pe_req_mul_o,
    pe_req_add_o,
    last_mul_o,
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
    //Signals to Memory Controller
    sto_src_ack_o,    
    sto_src_finish_o, 
    sto_res_ack_o,    
    sto_res_finish_o, 
    mid_res_out_finish_o,
    sto_finish_o
);
//INPUT
input clk;
input rst_n;
input [1:0]matrix_mode_i;
input sparse_mode_i;
input mixed_mode_i;
input [5:0]matrix_Arow_i;
input [5:0]matrix_Bcol_i;
input matrix_Ccol_i;
input sto_start_i;
input sto_valid_i;
input A_pingpong_i;
input B_pingpong_i;
input res_pingpong_i;
input dma_src_ack_i;
input dma_src_finish_i;
input dma_res_ack_i;
input dma_res_finish_i;
input [127:0] sparse_mask0_i;
input [127:0] sparse_mask1_i;
//Signals from SRAM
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
input brvalid96_i;
input brvalid104_i;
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
input [31:0] brdata96_i;
input [31:0] brdata97_i;
input [31:0] brdata98_i;
input [31:0] brdata99_i;
input [31:0] brdata100_i;
input [31:0] brdata101_i;
input [31:0] brdata102_i;
input [31:0] brdata103_i;
input [31:0] brdata104_i;
input [31:0] brdata105_i;
input [31:0] brdata106_i;
input [31:0] brdata107_i;
input [31:0] brdata108_i;
input [31:0] brdata109_i;
input [31:0] brdata110_i;
input [31:0] brdata111_i;
input pe_finish_mul_i;
input pe_finish_add_i;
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
output wire bce0_o;
output wire bce1_o;
output wire bce2_o;
output wire bce3_o;
output wire bce4_o;
output wire bce5_o;
output wire bce6_o;
output wire bce7_o;
output wire bce8_o;
output wire bce9_o;
output wire bce10_o;
output wire bce11_o;
output wire bce12_o;
output wire bce13_o;
output wire bce14_o;
output wire bce15_o;
output wire bce16_o;
output wire bce17_o;
output wire bce18_o;
output wire bce19_o;
output wire bce20_o;
output wire bce21_o;
output wire bce22_o;
output wire bce23_o;
output wire bce24_o;
output wire bce25_o;
output wire bce26_o;
output wire bce27_o;
output wire bce28_o;
output wire bce29_o;
output wire bce30_o;
output wire bce31_o;
output wire bce32_o;
output wire bce33_o;
output wire bce34_o;
output wire bce35_o;
output wire bce36_o;
output wire bce37_o;
output wire bce38_o;
output wire bce39_o;
output wire bce40_o;
output wire bce41_o;
output wire bce42_o;
output wire bce43_o;
output wire bce44_o;
output wire bce45_o;
output wire bce46_o;
output wire bce47_o;
output wire bce48_o;
output wire bce49_o;
output wire bce50_o;
output wire bce51_o;
output wire bce52_o;
output wire bce53_o;
output wire bce54_o;
output wire bce55_o;
output wire bce56_o;
output wire bce57_o;
output wire bce58_o;
output wire bce59_o;
output wire bce60_o;
output wire bce61_o;
output wire bce62_o;
output wire bce63_o;
output wire bce64_o;
output wire bce65_o;
output wire bce66_o;
output wire bce67_o;
output wire bce68_o;
output wire bce69_o;
output wire bce70_o;
output wire bce71_o;
output wire bce72_o;
output wire bce73_o;
output wire bce74_o;
output wire bce75_o;
output wire bce76_o;
output wire bce77_o;
output wire bce78_o;
output wire bce79_o;
output wire [3:0] braddr0_o;
output wire [3:0] braddr1_o;
output wire [3:0] braddr2_o;
output wire [3:0] braddr3_o;
output wire [3:0] braddr4_o;
output wire [3:0] braddr5_o;
output wire [3:0] braddr6_o;
output wire [3:0] braddr7_o;
output wire [3:0] braddr8_o;
output wire [3:0] braddr9_o;
output wire [3:0] braddr10_o;
output wire [3:0] braddr11_o;
output wire [3:0] braddr12_o;
output wire [3:0] braddr13_o;
output wire [3:0] braddr14_o;
output wire [3:0] braddr15_o;
output wire [3:0] braddr16_o;
output wire [3:0] braddr17_o;
output wire [3:0] braddr18_o;
output wire [3:0] braddr19_o;
output wire [3:0] braddr20_o;
output wire [3:0] braddr21_o;
output wire [3:0] braddr22_o;
output wire [3:0] braddr23_o;
output wire [3:0] braddr24_o;
output wire [3:0] braddr25_o;
output wire [3:0] braddr26_o;
output wire [3:0] braddr27_o;
output wire [3:0] braddr28_o;
output wire [3:0] braddr29_o;
output wire [3:0] braddr30_o;
output wire [3:0] braddr31_o;
output wire [3:0] braddr32_o;
output wire [3:0] braddr33_o;
output wire [3:0] braddr34_o;
output wire [3:0] braddr35_o;
output wire [3:0] braddr36_o;
output wire [3:0] braddr37_o;
output wire [3:0] braddr38_o;
output wire [3:0] braddr39_o;
output wire [3:0] braddr40_o;
output wire [3:0] braddr41_o;
output wire [3:0] braddr42_o;
output wire [3:0] braddr43_o;
output wire [3:0] braddr44_o;
output wire [3:0] braddr45_o;
output wire [3:0] braddr46_o;
output wire [3:0] braddr47_o;
output wire [3:0] braddr48_o;
output wire [3:0] braddr49_o;
output wire [3:0] braddr50_o;
output wire [3:0] braddr51_o;
output wire [3:0] braddr52_o;
output wire [3:0] braddr53_o;
output wire [3:0] braddr54_o;
output wire [3:0] braddr55_o;
output wire [3:0] braddr56_o;
output wire [3:0] braddr57_o;
output wire [3:0] braddr58_o;
output wire [3:0] braddr59_o;
output wire [3:0] braddr60_o;
output wire [3:0] braddr61_o;
output wire [3:0] braddr62_o;
output wire [3:0] braddr63_o;
output wire [3:0] braddr64_o;
output wire [3:0] braddr65_o;
output wire [3:0] braddr66_o;
output wire [3:0] braddr67_o;
output wire [3:0] braddr68_o;
output wire [3:0] braddr69_o;
output wire [3:0] braddr70_o;
output wire [3:0] braddr71_o;
output wire [3:0] braddr72_o;
output wire [3:0] braddr73_o;
output wire [3:0] braddr74_o;
output wire [3:0] braddr75_o;
output wire [3:0] braddr76_o;
output wire [3:0] braddr77_o;
output wire [3:0] braddr78_o;
output wire [3:0] braddr79_o;
output wire [3:0] braddr96_o;
output wire [3:0] braddr97_o;
output wire [3:0] braddr98_o;
output wire [3:0] braddr99_o;
output wire [3:0] braddr100_o;
output wire [3:0] braddr101_o;
output wire [3:0] braddr102_o;
output wire [3:0] braddr103_o;
output wire [3:0] braddr104_o;
output wire [3:0] braddr105_o;
output wire [3:0] braddr106_o;
output wire [3:0] braddr107_o;
output wire [3:0] braddr108_o;
output wire [3:0] braddr109_o;
output wire [3:0] braddr110_o;
output wire [3:0] braddr111_o;
output wire [127:0] bwdata64_o;
output wire [127:0] bwdata65_o;
output wire [127:0] bwdata66_o;
output wire [127:0] bwdata67_o;
output wire [127:0] bwdata68_o;
output wire [127:0] bwdata69_o;
output wire [127:0] bwdata70_o;
output wire [127:0] bwdata71_o;
output wire [127:0] bwdata72_o;
output wire [127:0] bwdata73_o;
output wire [127:0] bwdata74_o;
output wire [127:0] bwdata75_o;
output wire [127:0] bwdata76_o;
output wire [127:0] bwdata77_o;
output wire [127:0] bwdata78_o;
output wire [127:0] bwdata79_o;
output wire [3:0] bwaddr64_o;
output wire [3:0] bwaddr65_o;
output wire [3:0] bwaddr66_o;
output wire [3:0] bwaddr67_o;
output wire [3:0] bwaddr68_o;
output wire [3:0] bwaddr69_o;
output wire [3:0] bwaddr70_o;
output wire [3:0] bwaddr71_o;
output wire [3:0] bwaddr72_o;
output wire [3:0] bwaddr73_o;
output wire [3:0] bwaddr74_o;
output wire [3:0] bwaddr75_o;
output wire [3:0] bwaddr76_o;
output wire [3:0] bwaddr77_o;
output wire [3:0] bwaddr78_o;
output wire [3:0] bwaddr79_o;
output wire [1:0] bwmode_src1_ping_o;
output wire [1:0] bwmode_src1_pang_o;
output wire [1:0] bwmode_src2_o;
output wire [1:0] bwmode_src3_o;
output wire [1:0] bwmode_src4_ping_o;
output wire [1:0] bwmode_src4_pong_o;
output wire [1:0] bwmode_res_o;
output wire bwren_mid_ping_o;
output wire bwren_mid_pong_o;
//output wire bwren_res_o;
output wire bwren_res0_o;
output wire bwren_res1_o;
output wire bwren_res2_o;
output wire bwren_res3_o;
output wire bce80_o;
output wire bce81_o;
output wire bce82_o;
output wire bce83_o;
output wire bce84_o;
output wire bce85_o;
output wire bce86_o;
output wire bce87_o;
output wire bce88_o;
output wire bce89_o;
output wire bce90_o;
output wire bce91_o;
output wire bce92_o;
output wire bce93_o;
output wire bce94_o;
output wire bce95_o;
output wire bce96_o;
output wire bce97_o;
output wire bce98_o;
output wire bce99_o;
output wire bce100_o;
output wire bce101_o;
output wire bce102_o;
output wire bce103_o;
output wire bce104_o;
output wire bce105_o;
output wire bce106_o;
output wire bce107_o;
output wire bce108_o;
output wire bce109_o;
output wire bce110_o;
output wire bce111_o;
output wire [3:0] bwaddr80_o;
output wire [3:0] bwaddr81_o;
output wire [3:0] bwaddr82_o;
output wire [3:0] bwaddr83_o;
output wire [3:0] bwaddr84_o;
output wire [3:0] bwaddr85_o;
output wire [3:0] bwaddr86_o;
output wire [3:0] bwaddr87_o;
output wire [3:0] bwaddr88_o;
output wire [3:0] bwaddr89_o;
output wire [3:0] bwaddr90_o;
output wire [3:0] bwaddr91_o;
output wire [3:0] bwaddr92_o;
output wire [3:0] bwaddr93_o;
output wire [3:0] bwaddr94_o;
output wire [3:0] bwaddr95_o;
output wire [3:0] bwaddr96_o;
output wire [3:0] bwaddr97_o;
output wire [3:0] bwaddr98_o;
output wire [3:0] bwaddr99_o;
output wire [3:0] bwaddr100_o;
output wire [3:0] bwaddr101_o;
output wire [3:0] bwaddr102_o;
output wire [3:0] bwaddr103_o;
output wire [3:0] bwaddr104_o;
output wire [3:0] bwaddr105_o;
output wire [3:0] bwaddr106_o;
output wire [3:0] bwaddr107_o;
output wire [3:0] bwaddr108_o;
output wire [3:0] bwaddr109_o;
output wire [3:0] bwaddr110_o;
output wire [3:0] bwaddr111_o;
output wire [31:0] bwdata80_o;
output wire [31:0] bwdata81_o;
output wire [31:0] bwdata82_o;
output wire [31:0] bwdata83_o;
output wire [31:0] bwdata84_o;
output wire [31:0] bwdata85_o;
output wire [31:0] bwdata86_o;
output wire [31:0] bwdata87_o;
output wire [31:0] bwdata88_o;
output wire [31:0] bwdata89_o;
output wire [31:0] bwdata90_o;
output wire [31:0] bwdata91_o;
output wire [31:0] bwdata92_o;
output wire [31:0] bwdata93_o;
output wire [31:0] bwdata94_o;
output wire [31:0] bwdata95_o;
output wire [31:0] bwdata96_o;
output wire [31:0] bwdata97_o;
output wire [31:0] bwdata98_o;
output wire [31:0] bwdata99_o;
output wire [31:0] bwdata100_o;
output wire [31:0] bwdata101_o;
output wire [31:0] bwdata102_o;
output wire [31:0] bwdata103_o;
output wire [31:0] bwdata104_o;
output wire [31:0] bwdata105_o;
output wire [31:0] bwdata106_o;
output wire [31:0] bwdata107_o;
output wire [31:0] bwdata108_o;
output wire [31:0] bwdata109_o;
output wire [31:0] bwdata110_o;
output wire [31:0] bwdata111_o;
output reg pe_req_mul_o;
output wire pe_req_add_o;
output reg last_mul_o;
output reg [31:0] sto2pe_src1_0_o;
output reg [31:0] sto2pe_src1_1_o;
output reg [31:0] sto2pe_src1_2_o;
output reg [31:0] sto2pe_src1_3_o;
output reg [31:0] sto2pe_src1_4_o;
output reg [31:0] sto2pe_src1_5_o;
output reg [31:0] sto2pe_src1_6_o;
output reg [31:0] sto2pe_src1_7_o;
output reg [31:0] sto2pe_src1_8_o;
output reg [31:0] sto2pe_src1_9_o;
output reg [31:0] sto2pe_src1_10_o;
output reg [31:0] sto2pe_src1_11_o;
output reg [31:0] sto2pe_src1_12_o;
output reg [31:0] sto2pe_src1_13_o;
output reg [31:0] sto2pe_src1_14_o;
output reg [31:0] sto2pe_src1_15_o;
output reg [31:0] sto2pe_src1_16_o;
output reg [31:0] sto2pe_src1_17_o;
output reg [31:0] sto2pe_src1_18_o;
output reg [31:0] sto2pe_src1_19_o;
output reg [31:0] sto2pe_src1_20_o;
output reg [31:0] sto2pe_src1_21_o;
output reg [31:0] sto2pe_src1_22_o;
output reg [31:0] sto2pe_src1_23_o;
output reg [31:0] sto2pe_src1_24_o;
output reg [31:0] sto2pe_src1_25_o;
output reg [31:0] sto2pe_src1_26_o;
output reg [31:0] sto2pe_src1_27_o;
output reg [31:0] sto2pe_src1_28_o;
output reg [31:0] sto2pe_src1_29_o;
output reg [31:0] sto2pe_src1_30_o;
output reg [31:0] sto2pe_src1_31_o;
output reg [31:0] sto2pe_src2_0_o;
output reg [31:0] sto2pe_src2_1_o;
output reg [31:0] sto2pe_src2_2_o;
output reg [31:0] sto2pe_src2_3_o;
output reg [31:0] sto2pe_src2_4_o;
output reg [31:0] sto2pe_src2_5_o;
output reg [31:0] sto2pe_src2_6_o;
output reg [31:0] sto2pe_src2_7_o;
output reg [31:0] sto2pe_src2_8_o;
output reg [31:0] sto2pe_src2_9_o;
output reg [31:0] sto2pe_src2_10_o;
output reg [31:0] sto2pe_src2_11_o;
output reg [31:0] sto2pe_src2_12_o;
output reg [31:0] sto2pe_src2_13_o;
output reg [31:0] sto2pe_src2_14_o;
output reg [31:0] sto2pe_src2_15_o;
output reg [31:0] sto2pe_src2_16_o;
output reg [31:0] sto2pe_src2_17_o;
output reg [31:0] sto2pe_src2_18_o;
output reg [31:0] sto2pe_src2_19_o;
output reg [31:0] sto2pe_src2_20_o;
output reg [31:0] sto2pe_src2_21_o;
output reg [31:0] sto2pe_src2_22_o;
output reg [31:0] sto2pe_src2_23_o;
output reg [31:0] sto2pe_src2_24_o;
output reg [31:0] sto2pe_src2_25_o;
output reg [31:0] sto2pe_src2_26_o;
output reg [31:0] sto2pe_src2_27_o;
output reg [31:0] sto2pe_src2_28_o;
output reg [31:0] sto2pe_src2_29_o;
output reg [31:0] sto2pe_src2_30_o;
output reg [31:0] sto2pe_src2_31_o;
output wire [31:0] sto2pe_src3_0_o;
output wire [31:0] sto2pe_src3_1_o;
output wire [31:0] sto2pe_src3_2_o;
output wire [31:0] sto2pe_src3_3_o;
output wire [31:0] sto2pe_src3_4_o;
output wire [31:0] sto2pe_src3_5_o;
output wire [31:0] sto2pe_src3_6_o;
output wire [31:0] sto2pe_src3_7_o;
output wire [31:0] sto2pe_src3_8_o;
output wire [31:0] sto2pe_src3_9_o;
output wire [31:0] sto2pe_src3_10_o;
output wire [31:0] sto2pe_src3_11_o;
output wire [31:0] sto2pe_src3_12_o;
output wire [31:0] sto2pe_src3_13_o;
output wire [31:0] sto2pe_src3_14_o;
output wire [31:0] sto2pe_src3_15_o;
output wire [31:0] sto2pe_src4_0_o;
output wire [31:0] sto2pe_src4_1_o;
output wire [31:0] sto2pe_src4_2_o;
output wire [31:0] sto2pe_src4_3_o;
output wire [31:0] sto2pe_src4_4_o;
output wire [31:0] sto2pe_src4_5_o;
output wire [31:0] sto2pe_src4_6_o;
output wire [31:0] sto2pe_src4_7_o;
output wire [31:0] sto2pe_src4_8_o;
output wire [31:0] sto2pe_src4_9_o;
output wire [31:0] sto2pe_src4_10_o;
output wire [31:0] sto2pe_src4_11_o;
output wire [31:0] sto2pe_src4_12_o;
output wire [31:0] sto2pe_src4_13_o;
output wire [31:0] sto2pe_src4_14_o;
output wire [31:0] sto2pe_src4_15_o;
output wire sto_src_ack_o;    
output wire sto_src_finish_o;
output wire sto_res_ack_o;    
output wire sto_res_finish_o; 
output wire sto_finish_o;
output wire mid_res_out_finish_o;

wire address_start_add;
wire address_start_mul;
wire [2:0] current_state_mul;
wire [2:0] current_state_add;
wire src_pp_finish;
wire mid_res_in_finish;
wire mid_res_out_finish;
wire res_pp_finish;
wire [1:0] bwmode_mid_in_ping;
wire [1:0] bwmode_mid_out_ping;
wire [1:0] bwmode_mid_in_pong;
wire [1:0] bwmode_mid_out_pong;
wire bce64_in;
wire bce65_in;
wire bce66_in;
wire bce67_in;
wire bce68_in;
wire bce69_in;
wire bce70_in;
wire bce71_in;
wire bce72_in;
wire bce73_in;
wire bce74_in;
wire bce75_in;
wire bce76_in;
wire bce77_in;
wire bce78_in;
wire bce79_in;
wire bce64_out;
wire bce65_out;
wire bce66_out;
wire bce67_out;
wire bce68_out;
wire bce69_out;
wire bce70_out;
wire bce71_out;
wire bce72_out;
wire bce73_out;
wire bce74_out;
wire bce75_out;
wire bce76_out;
wire bce77_out;
wire bce78_out;
wire bce79_out;
wire [3:0] braddr_src1;
wire [3:0] braddr_src2;
wire [3:0] braddr_src3;
wire [3:0] braddr_src4;
wire [3:0] bwaddr_src4;
wire [3:0] bwaddr_res;
wire src_pp_finish_sparse;

sto_fsm u_fsm(
    .clk                    (clk),
    .rst_n                  (rst_n),
    .sto_valid_i            (sto_valid_i),
    .sto_start_i            (sto_start_i),
    .sparse_mode_i          (sparse_mode_i),
    .mixed_mode_i           (mixed_mode_i),
    .dma_src_ack_i          (dma_src_ack_i),
    .dma_src_finish_i       (dma_src_finish_i),
    .dma_res_ack_i          (dma_res_ack_i),
    .dma_res_finish_i       (dma_res_finish_i),
    .matrix_mode_i          (matrix_mode_i[1:0]),
    .matrix_Bcol_i          (matrix_Bcol_i),
    .src_pp_finish_i        (src_pp_finish | src_pp_finish_sparse),
    .mid_res_in_finish_i    (mid_res_in_finish),
    .mid_res_out_finish_i   (mid_res_out_finish_o),
    .res_pp_finish_i        (res_pp_finish),
    .current_state_mul_o    (current_state_mul),
    .current_state_add_o    (current_state_add),
    .address_start_mul_o    (address_start_mul),
    .address_start_add_o    (address_start_add),
    .sto_src_ack_o          (sto_src_ack_o),
    .sto_src_finish_o       (sto_src_finish_o),
    .sto_res_ack_o          (sto_res_ack_o),
    .sto_res_finish_o       (sto_res_finish_o)
);

wire [127:0] pe_result0_mul;
wire [127:0] pe_result1_mul;
wire [127:0] pe_result2_mul;
wire [127:0] pe_result3_mul;
wire [127:0] pe_result4_mul;
wire [127:0] pe_result5_mul;
wire [127:0] pe_result6_mul;
wire [127:0] pe_result7_mul;
wire [127:0] pe_result8_mul;
wire [127:0] pe_result9_mul;
wire [127:0] pe_result10_mul;
wire [127:0] pe_result11_mul;
wire [127:0] pe_result12_mul;
wire [127:0] pe_result13_mul;
wire [127:0] pe_result14_mul;
wire [127:0] pe_result15_mul;
wire [31:0] pe_result0_add;
wire [31:0] pe_result1_add;
wire [31:0] pe_result2_add;
wire [31:0] pe_result3_add;
wire [31:0] pe_result4_add;
wire [31:0] pe_result5_add;
wire [31:0] pe_result6_add;
wire [31:0] pe_result7_add;
wire [31:0] pe_result8_add;
wire [31:0] pe_result9_add;
wire [31:0] pe_result10_add;
wire [31:0] pe_result11_add;
wire [31:0] pe_result12_add;
wire [31:0] pe_result13_add;
wire [31:0] pe_result14_add;
wire [31:0] pe_result15_add;
wire pe_finish_mul;

wire last_mul;
wire pe_req_mul;
wire [31:0] sto2pe_src1_0;
wire [31:0] sto2pe_src1_1;
wire [31:0] sto2pe_src1_2;
wire [31:0] sto2pe_src1_3;
wire [31:0] sto2pe_src1_4;
wire [31:0] sto2pe_src1_5;
wire [31:0] sto2pe_src1_6;
wire [31:0] sto2pe_src1_7;
wire [31:0] sto2pe_src1_8;
wire [31:0] sto2pe_src1_9;
wire [31:0] sto2pe_src1_10;
wire [31:0] sto2pe_src1_11;
wire [31:0] sto2pe_src1_12;
wire [31:0] sto2pe_src1_13;
wire [31:0] sto2pe_src1_14;
wire [31:0] sto2pe_src1_15;
wire [31:0] sto2pe_src1_16;
wire [31:0] sto2pe_src1_17;
wire [31:0] sto2pe_src1_18;
wire [31:0] sto2pe_src1_19;
wire [31:0] sto2pe_src1_20;
wire [31:0] sto2pe_src1_21;
wire [31:0] sto2pe_src1_22;
wire [31:0] sto2pe_src1_23;
wire [31:0] sto2pe_src1_24;
wire [31:0] sto2pe_src1_25;
wire [31:0] sto2pe_src1_26;
wire [31:0] sto2pe_src1_27;
wire [31:0] sto2pe_src1_28;
wire [31:0] sto2pe_src1_29;
wire [31:0] sto2pe_src1_30;
wire [31:0] sto2pe_src1_31;
wire [31:0] sto2pe_src2_0;
wire [31:0] sto2pe_src2_1;
wire [31:0] sto2pe_src2_2;
wire [31:0] sto2pe_src2_3;
wire [31:0] sto2pe_src2_4;
wire [31:0] sto2pe_src2_5;
wire [31:0] sto2pe_src2_6;
wire [31:0] sto2pe_src2_7;
wire [31:0] sto2pe_src2_8;
wire [31:0] sto2pe_src2_9;
wire [31:0] sto2pe_src2_10;
wire [31:0] sto2pe_src2_11;
wire [31:0] sto2pe_src2_12;
wire [31:0] sto2pe_src2_13;
wire [31:0] sto2pe_src2_14;
wire [31:0] sto2pe_src2_15;
wire [31:0] sto2pe_src2_16;
wire [31:0] sto2pe_src2_17;
wire [31:0] sto2pe_src2_18;
wire [31:0] sto2pe_src2_19;
wire [31:0] sto2pe_src2_20;
wire [31:0] sto2pe_src2_21;
wire [31:0] sto2pe_src2_22;
wire [31:0] sto2pe_src2_23;
wire [31:0] sto2pe_src2_24;
wire [31:0] sto2pe_src2_25;
wire [31:0] sto2pe_src2_26;
wire [31:0] sto2pe_src2_27;
wire [31:0] sto2pe_src2_28;
wire [31:0] sto2pe_src2_29;
wire [31:0] sto2pe_src2_30;
wire [31:0] sto2pe_src2_31;

wire last_mul_sparse;
wire pe_req_mul_sparse;
wire [31:0] sto2pe_src1_0_sparse;
wire [31:0] sto2pe_src1_1_sparse;
wire [31:0] sto2pe_src1_2_sparse;
wire [31:0] sto2pe_src1_3_sparse;
wire [31:0] sto2pe_src1_4_sparse;
wire [31:0] sto2pe_src1_5_sparse;
wire [31:0] sto2pe_src1_6_sparse;
wire [31:0] sto2pe_src1_7_sparse;
wire [31:0] sto2pe_src1_8_sparse;
wire [31:0] sto2pe_src1_9_sparse;
wire [31:0] sto2pe_src1_10_sparse;
wire [31:0] sto2pe_src1_11_sparse;
wire [31:0] sto2pe_src1_12_sparse;
wire [31:0] sto2pe_src1_13_sparse;
wire [31:0] sto2pe_src1_14_sparse;
wire [31:0] sto2pe_src1_15_sparse;
wire [31:0] sto2pe_src1_16_sparse;
wire [31:0] sto2pe_src1_17_sparse;
wire [31:0] sto2pe_src1_18_sparse;
wire [31:0] sto2pe_src1_19_sparse;
wire [31:0] sto2pe_src1_20_sparse;
wire [31:0] sto2pe_src1_21_sparse;
wire [31:0] sto2pe_src1_22_sparse;
wire [31:0] sto2pe_src1_23_sparse;
wire [31:0] sto2pe_src1_24_sparse;
wire [31:0] sto2pe_src1_25_sparse;
wire [31:0] sto2pe_src1_26_sparse;
wire [31:0] sto2pe_src1_27_sparse;
wire [31:0] sto2pe_src1_28_sparse;
wire [31:0] sto2pe_src1_29_sparse;
wire [31:0] sto2pe_src1_30_sparse;
wire [31:0] sto2pe_src1_31_sparse;
wire [31:0] sto2pe_src2_0_sparse;
wire [31:0] sto2pe_src2_1_sparse;
wire [31:0] sto2pe_src2_2_sparse;
wire [31:0] sto2pe_src2_3_sparse;
wire [31:0] sto2pe_src2_4_sparse;
wire [31:0] sto2pe_src2_5_sparse;
wire [31:0] sto2pe_src2_6_sparse;
wire [31:0] sto2pe_src2_7_sparse;
wire [31:0] sto2pe_src2_8_sparse;
wire [31:0] sto2pe_src2_9_sparse;
wire [31:0] sto2pe_src2_10_sparse;
wire [31:0] sto2pe_src2_11_sparse;
wire [31:0] sto2pe_src2_12_sparse;
wire [31:0] sto2pe_src2_13_sparse;
wire [31:0] sto2pe_src2_14_sparse;
wire [31:0] sto2pe_src2_15_sparse;
wire [31:0] sto2pe_src2_16_sparse;
wire [31:0] sto2pe_src2_17_sparse;
wire [31:0] sto2pe_src2_18_sparse;
wire [31:0] sto2pe_src2_19_sparse;
wire [31:0] sto2pe_src2_20_sparse;
wire [31:0] sto2pe_src2_21_sparse;
wire [31:0] sto2pe_src2_22_sparse;
wire [31:0] sto2pe_src2_23_sparse;
wire [31:0] sto2pe_src2_24_sparse;
wire [31:0] sto2pe_src2_25_sparse;
wire [31:0] sto2pe_src2_26_sparse;
wire [31:0] sto2pe_src2_27_sparse;
wire [31:0] sto2pe_src2_28_sparse;
wire [31:0] sto2pe_src2_29_sparse;
wire [31:0] sto2pe_src2_30_sparse;
wire [31:0] sto2pe_src2_31_sparse;

always @(*)
begin
    if(sparse_mode_i)
    begin
        pe_req_mul_o = pe_req_mul_sparse;
        last_mul_o = last_mul_sparse;
        sto2pe_src1_0_o = sto2pe_src1_0_sparse;
        sto2pe_src1_1_o = sto2pe_src1_1_sparse;
        sto2pe_src1_2_o = sto2pe_src1_2_sparse;
        sto2pe_src1_3_o = sto2pe_src1_3_sparse;
        sto2pe_src1_4_o = sto2pe_src1_4_sparse;
        sto2pe_src1_5_o = sto2pe_src1_5_sparse;
        sto2pe_src1_6_o = sto2pe_src1_6_sparse;
        sto2pe_src1_7_o = sto2pe_src1_7_sparse;
        sto2pe_src1_8_o = sto2pe_src1_8_sparse;
        sto2pe_src1_9_o = sto2pe_src1_9_sparse;
        sto2pe_src1_10_o = sto2pe_src1_10_sparse;
        sto2pe_src1_11_o = sto2pe_src1_11_sparse;
        sto2pe_src1_12_o = sto2pe_src1_12_sparse;
        sto2pe_src1_13_o = sto2pe_src1_13_sparse;
        sto2pe_src1_14_o = sto2pe_src1_14_sparse;
        sto2pe_src1_15_o = sto2pe_src1_15_sparse;
        sto2pe_src1_16_o = sto2pe_src1_16_sparse;
        sto2pe_src1_17_o = sto2pe_src1_17_sparse;
        sto2pe_src1_18_o = sto2pe_src1_18_sparse;
        sto2pe_src1_19_o = sto2pe_src1_19_sparse;
        sto2pe_src1_20_o = sto2pe_src1_20_sparse;
        sto2pe_src1_21_o = sto2pe_src1_21_sparse;
        sto2pe_src1_22_o = sto2pe_src1_22_sparse;
        sto2pe_src1_23_o = sto2pe_src1_23_sparse;
        sto2pe_src1_24_o = sto2pe_src1_24_sparse;
        sto2pe_src1_25_o = sto2pe_src1_25_sparse;
        sto2pe_src1_26_o = sto2pe_src1_26_sparse;
        sto2pe_src1_27_o = sto2pe_src1_27_sparse;
        sto2pe_src1_28_o = sto2pe_src1_28_sparse;
        sto2pe_src1_29_o = sto2pe_src1_29_sparse;
        sto2pe_src1_30_o = sto2pe_src1_30_sparse;
        sto2pe_src1_31_o = sto2pe_src1_31_sparse;
        sto2pe_src2_0_o = sto2pe_src2_0_sparse;
        sto2pe_src2_1_o = sto2pe_src2_1_sparse;
        sto2pe_src2_2_o = sto2pe_src2_2_sparse;
        sto2pe_src2_3_o = sto2pe_src2_3_sparse;
        sto2pe_src2_4_o = sto2pe_src2_4_sparse;
        sto2pe_src2_5_o = sto2pe_src2_5_sparse;
        sto2pe_src2_6_o = sto2pe_src2_6_sparse;
        sto2pe_src2_7_o = sto2pe_src2_7_sparse;
        sto2pe_src2_8_o = sto2pe_src2_8_sparse;
        sto2pe_src2_9_o = sto2pe_src2_9_sparse;
        sto2pe_src2_10_o = sto2pe_src2_10_sparse;
        sto2pe_src2_11_o = sto2pe_src2_11_sparse;
        sto2pe_src2_12_o = sto2pe_src2_12_sparse;
        sto2pe_src2_13_o = sto2pe_src2_13_sparse;
        sto2pe_src2_14_o = sto2pe_src2_14_sparse;
        sto2pe_src2_15_o = sto2pe_src2_15_sparse;
        sto2pe_src2_16_o = sto2pe_src2_16_sparse;
        sto2pe_src2_17_o = sto2pe_src2_17_sparse;
        sto2pe_src2_18_o = sto2pe_src2_18_sparse;
        sto2pe_src2_19_o = sto2pe_src2_19_sparse;
        sto2pe_src2_20_o = sto2pe_src2_20_sparse;
        sto2pe_src2_21_o = sto2pe_src2_21_sparse;
        sto2pe_src2_22_o = sto2pe_src2_22_sparse;
        sto2pe_src2_23_o = sto2pe_src2_23_sparse;
        sto2pe_src2_24_o = sto2pe_src2_24_sparse;
        sto2pe_src2_25_o = sto2pe_src2_25_sparse;
        sto2pe_src2_26_o = sto2pe_src2_26_sparse;
        sto2pe_src2_27_o = sto2pe_src2_27_sparse;
        sto2pe_src2_28_o = sto2pe_src2_28_sparse;
        sto2pe_src2_29_o = sto2pe_src2_29_sparse;
        sto2pe_src2_30_o = sto2pe_src2_30_sparse;
        sto2pe_src2_31_o = sto2pe_src2_31_sparse;
    end
    else
    begin
        pe_req_mul_o = pe_req_mul;
        last_mul_o = last_mul;
        sto2pe_src1_0_o = sto2pe_src1_0;
        sto2pe_src1_1_o = sto2pe_src1_1;
        sto2pe_src1_2_o = sto2pe_src1_2;
        sto2pe_src1_3_o = sto2pe_src1_3;
        sto2pe_src1_4_o = sto2pe_src1_4;
        sto2pe_src1_5_o = sto2pe_src1_5;
        sto2pe_src1_6_o = sto2pe_src1_6;
        sto2pe_src1_7_o = sto2pe_src1_7;
        sto2pe_src1_8_o = sto2pe_src1_8;
        sto2pe_src1_9_o = sto2pe_src1_9;
        sto2pe_src1_10_o = sto2pe_src1_10;
        sto2pe_src1_11_o = sto2pe_src1_11;
        sto2pe_src1_12_o = sto2pe_src1_12;
        sto2pe_src1_13_o = sto2pe_src1_13;
        sto2pe_src1_14_o = sto2pe_src1_14;
        sto2pe_src1_15_o = sto2pe_src1_15;
        sto2pe_src1_16_o = sto2pe_src1_16;
        sto2pe_src1_17_o = sto2pe_src1_17;
        sto2pe_src1_18_o = sto2pe_src1_18;
        sto2pe_src1_19_o = sto2pe_src1_19;
        sto2pe_src1_20_o = sto2pe_src1_20;
        sto2pe_src1_21_o = sto2pe_src1_21;
        sto2pe_src1_22_o = sto2pe_src1_22;
        sto2pe_src1_23_o = sto2pe_src1_23;
        sto2pe_src1_24_o = sto2pe_src1_24;
        sto2pe_src1_25_o = sto2pe_src1_25;
        sto2pe_src1_26_o = sto2pe_src1_26;
        sto2pe_src1_27_o = sto2pe_src1_27;
        sto2pe_src1_28_o = sto2pe_src1_28;
        sto2pe_src1_29_o = sto2pe_src1_29;
        sto2pe_src1_30_o = sto2pe_src1_30;
        sto2pe_src1_31_o = sto2pe_src1_31;
        sto2pe_src2_0_o = sto2pe_src2_0;
        sto2pe_src2_1_o = sto2pe_src2_1;
        sto2pe_src2_2_o = sto2pe_src2_2;
        sto2pe_src2_3_o = sto2pe_src2_3;
        sto2pe_src2_4_o = sto2pe_src2_4;
        sto2pe_src2_5_o = sto2pe_src2_5;
        sto2pe_src2_6_o = sto2pe_src2_6;
        sto2pe_src2_7_o = sto2pe_src2_7;
        sto2pe_src2_8_o = sto2pe_src2_8;
        sto2pe_src2_9_o = sto2pe_src2_9;
        sto2pe_src2_10_o = sto2pe_src2_10;
        sto2pe_src2_11_o = sto2pe_src2_11;
        sto2pe_src2_12_o = sto2pe_src2_12;
        sto2pe_src2_13_o = sto2pe_src2_13;
        sto2pe_src2_14_o = sto2pe_src2_14;
        sto2pe_src2_15_o = sto2pe_src2_15;
        sto2pe_src2_16_o = sto2pe_src2_16;
        sto2pe_src2_17_o = sto2pe_src2_17;
        sto2pe_src2_18_o = sto2pe_src2_18;
        sto2pe_src2_19_o = sto2pe_src2_19;
        sto2pe_src2_20_o = sto2pe_src2_20;
        sto2pe_src2_21_o = sto2pe_src2_21;
        sto2pe_src2_22_o = sto2pe_src2_22;
        sto2pe_src2_23_o = sto2pe_src2_23;
        sto2pe_src2_24_o = sto2pe_src2_24;
        sto2pe_src2_25_o = sto2pe_src2_25;
        sto2pe_src2_26_o = sto2pe_src2_26;
        sto2pe_src2_27_o = sto2pe_src2_27;
        sto2pe_src2_28_o = sto2pe_src2_28;
        sto2pe_src2_29_o = sto2pe_src2_29;
        sto2pe_src2_30_o = sto2pe_src2_30;
        sto2pe_src2_31_o = sto2pe_src2_31;
    end
end

pe_mux_sparse u_pe_mux_sparse(
    .clk                    (clk),
    .rst_n                  (rst_n),
    .A_pingpong_i           (A_pingpong_i),
    .sparse_mask0_i         (sparse_mask0_i),
    .sparse_mask1_i         (sparse_mask1_i),
    .brvalid0_i             (brvalid0_i),
    .brvalid4_i             (brvalid4_i),
    .brvalid8_i             (brvalid8_i),
    .brvalid12_i            (brvalid12_i),
    .brvalid16_i            (brvalid16_i),
    .brvalid20_i            (brvalid20_i),
    .brvalid24_i            (brvalid24_i),
    .brvalid28_i            (brvalid28_i),
    .brvalid32_i            (brvalid32_i),
    .brvalid40_i            (brvalid40_i),
    .brvalid96_i            (brvalid96_i),
    .brvalid104_i           (brvalid104_i),
    .brdata0_i              (brdata0_i),
    .brdata1_i              (brdata1_i),
    .brdata2_i              (brdata2_i),
    .brdata3_i              (brdata3_i),
    .brdata4_i              (brdata4_i),
    .brdata5_i              (brdata5_i),
    .brdata6_i              (brdata6_i),
    .brdata7_i              (brdata7_i),
    .brdata8_i              (brdata8_i),
    .brdata9_i              (brdata9_i),
    .brdata10_i             (brdata10_i),
    .brdata11_i             (brdata11_i),
    .brdata12_i             (brdata12_i),
    .brdata13_i             (brdata13_i),
    .brdata14_i             (brdata14_i),
    .brdata15_i             (brdata15_i),
    .brdata16_i             (brdata16_i),
    .brdata17_i             (brdata17_i),
    .brdata18_i             (brdata18_i),
    .brdata19_i             (brdata19_i),
    .brdata20_i             (brdata20_i), 
    .brdata21_i             (brdata21_i),
    .brdata22_i             (brdata22_i),
    .brdata23_i             (brdata23_i),
    .brdata24_i             (brdata24_i),
    .brdata25_i             (brdata25_i),
    .brdata26_i             (brdata26_i),
    .brdata27_i             (brdata27_i),
    .brdata28_i             (brdata28_i),
    .brdata29_i             (brdata29_i),
    .brdata30_i             (brdata30_i),
    .brdata31_i             (brdata31_i),
    .brdata32_i             (brdata32_i),
    .brdata33_i             (brdata33_i),
    .brdata34_i             (brdata34_i),
    .brdata35_i             (brdata35_i),
    .brdata36_i             (brdata36_i),
    .brdata37_i             (brdata37_i),
    .brdata38_i             (brdata38_i),
    .brdata39_i             (brdata39_i),
    .brdata40_i             (brdata40_i),
    .brdata41_i             (brdata41_i),
    .brdata42_i             (brdata42_i),
    .brdata43_i             (brdata43_i),
    .brdata44_i             (brdata44_i),
    .brdata45_i             (brdata45_i),
    .brdata46_i             (brdata46_i),
    .brdata47_i             (brdata47_i),
    .brdata96_i             (brdata96_i),
    .brdata97_i             (brdata97_i),
    .brdata98_i             (brdata98_i),
    .brdata99_i             (brdata99_i),
    .brdata100_i            (brdata100_i),
    .brdata101_i            (brdata101_i),
    .brdata102_i            (brdata102_i),
    .brdata103_i            (brdata103_i),
    .brdata104_i            (brdata104_i),
    .brdata105_i            (brdata105_i),
    .brdata106_i            (brdata106_i),
    .brdata107_i            (brdata107_i),
    .brdata108_i            (brdata108_i),
    .brdata109_i            (brdata109_i),
    .brdata110_i            (brdata110_i),
    .brdata111_i            (brdata111_i),     
    .pe_req_mul_o           (pe_req_mul_sparse),
    .last_mul_o             (last_mul_sparse),
    .sto2pe_src1_0_o        (sto2pe_src1_0_sparse),
    .sto2pe_src1_1_o        (sto2pe_src1_1_sparse),
    .sto2pe_src1_2_o        (sto2pe_src1_2_sparse),
    .sto2pe_src1_3_o        (sto2pe_src1_3_sparse),
    .sto2pe_src1_4_o        (sto2pe_src1_4_sparse),
    .sto2pe_src1_5_o        (sto2pe_src1_5_sparse),
    .sto2pe_src1_6_o        (sto2pe_src1_6_sparse),
    .sto2pe_src1_7_o        (sto2pe_src1_7_sparse),
    .sto2pe_src1_8_o        (sto2pe_src1_8_sparse),
    .sto2pe_src1_9_o        (sto2pe_src1_9_sparse),
    .sto2pe_src1_10_o       (sto2pe_src1_10_sparse),
    .sto2pe_src1_11_o       (sto2pe_src1_11_sparse),
    .sto2pe_src1_12_o       (sto2pe_src1_12_sparse),
    .sto2pe_src1_13_o       (sto2pe_src1_13_sparse),
    .sto2pe_src1_14_o       (sto2pe_src1_14_sparse),
    .sto2pe_src1_15_o       (sto2pe_src1_15_sparse),
    .sto2pe_src1_16_o       (sto2pe_src1_16_sparse),
    .sto2pe_src1_17_o       (sto2pe_src1_17_sparse),
    .sto2pe_src1_18_o       (sto2pe_src1_18_sparse),
    .sto2pe_src1_19_o       (sto2pe_src1_19_sparse),
    .sto2pe_src1_20_o       (sto2pe_src1_20_sparse),
    .sto2pe_src1_21_o       (sto2pe_src1_21_sparse),
    .sto2pe_src1_22_o       (sto2pe_src1_22_sparse),
    .sto2pe_src1_23_o       (sto2pe_src1_23_sparse),
    .sto2pe_src1_24_o       (sto2pe_src1_24_sparse),
    .sto2pe_src1_25_o       (sto2pe_src1_25_sparse),
    .sto2pe_src1_26_o       (sto2pe_src1_26_sparse),
    .sto2pe_src1_27_o       (sto2pe_src1_27_sparse),
    .sto2pe_src1_28_o       (sto2pe_src1_28_sparse),
    .sto2pe_src1_29_o       (sto2pe_src1_29_sparse),
    .sto2pe_src1_30_o       (sto2pe_src1_30_sparse),
    .sto2pe_src1_31_o       (sto2pe_src1_31_sparse),
    .sto2pe_src2_0_o        (sto2pe_src2_0_sparse),
    .sto2pe_src2_1_o        (sto2pe_src2_1_sparse),
    .sto2pe_src2_2_o        (sto2pe_src2_2_sparse),
    .sto2pe_src2_3_o        (sto2pe_src2_3_sparse),
    .sto2pe_src2_4_o        (sto2pe_src2_4_sparse),
    .sto2pe_src2_5_o        (sto2pe_src2_5_sparse),
    .sto2pe_src2_6_o        (sto2pe_src2_6_sparse),
    .sto2pe_src2_7_o        (sto2pe_src2_7_sparse),
    .sto2pe_src2_8_o        (sto2pe_src2_8_sparse),
    .sto2pe_src2_9_o        (sto2pe_src2_9_sparse),
    .sto2pe_src2_10_o       (sto2pe_src2_10_sparse),
    .sto2pe_src2_11_o       (sto2pe_src2_11_sparse),
    .sto2pe_src2_12_o       (sto2pe_src2_12_sparse),
    .sto2pe_src2_13_o       (sto2pe_src2_13_sparse),
    .sto2pe_src2_14_o       (sto2pe_src2_14_sparse),
    .sto2pe_src2_15_o       (sto2pe_src2_15_sparse),
    .sto2pe_src2_16_o       (sto2pe_src2_16_sparse),
    .sto2pe_src2_17_o       (sto2pe_src2_17_sparse),
    .sto2pe_src2_18_o       (sto2pe_src2_18_sparse),
    .sto2pe_src2_19_o       (sto2pe_src2_19_sparse),
    .sto2pe_src2_20_o       (sto2pe_src2_20_sparse),
    .sto2pe_src2_21_o       (sto2pe_src2_21_sparse),
    .sto2pe_src2_22_o       (sto2pe_src2_22_sparse),
    .sto2pe_src2_23_o       (sto2pe_src2_23_sparse),
    .sto2pe_src2_24_o       (sto2pe_src2_24_sparse),
    .sto2pe_src2_25_o       (sto2pe_src2_25_sparse),
    .sto2pe_src2_26_o       (sto2pe_src2_26_sparse),
    .sto2pe_src2_27_o       (sto2pe_src2_27_sparse),
    .sto2pe_src2_28_o       (sto2pe_src2_28_sparse),
    .sto2pe_src2_29_o       (sto2pe_src2_29_sparse),
    .sto2pe_src2_30_o       (sto2pe_src2_30_sparse),
    .sto2pe_src2_31_o       (sto2pe_src2_31_sparse)
);

pe_mux u_pe_mux(
    .clk                    (clk),
    .rst_n                  (rst_n),
    .matrix_mode_i          (matrix_mode_i),
    .mixed_mode_i           (mixed_mode_i),
    .matrix_Arow_i          (matrix_Arow_i),
    .A_pingpong_i           (A_pingpong_i),
    .B_pingpong_i           (B_pingpong_i),
    .pe_finish_mul_i        (pe_finish_mul_i),
    .pe_result0_mul_i       (pe_result0_mul_i),
    .pe_result1_mul_i       (pe_result1_mul_i),
    .pe_result2_mul_i       (pe_result2_mul_i),
    .pe_result3_mul_i       (pe_result3_mul_i),
    .pe_result4_mul_i       (pe_result4_mul_i),
    .pe_result5_mul_i       (pe_result5_mul_i),
    .pe_result6_mul_i       (pe_result6_mul_i),
    .pe_result7_mul_i       (pe_result7_mul_i),
    .pe_result8_mul_i       (pe_result8_mul_i),
    .pe_result9_mul_i       (pe_result9_mul_i),
    .pe_result10_mul_i      (pe_result10_mul_i),
    .pe_result11_mul_i      (pe_result11_mul_i),
    .pe_result12_mul_i      (pe_result12_mul_i),
    .pe_result13_mul_i      (pe_result13_mul_i),
    .pe_result14_mul_i      (pe_result14_mul_i),
    .pe_result15_mul_i      (pe_result15_mul_i),
    .pe_result16_mul_i      (pe_result16_mul_i),
    .pe_result17_mul_i      (pe_result17_mul_i),
    .pe_result18_mul_i      (pe_result18_mul_i),
    .pe_result19_mul_i      (pe_result19_mul_i),
    .pe_result20_mul_i      (pe_result20_mul_i),
    .pe_result21_mul_i      (pe_result21_mul_i),
    .pe_result22_mul_i      (pe_result22_mul_i),
    .pe_result23_mul_i      (pe_result23_mul_i),
    .pe_result24_mul_i      (pe_result24_mul_i),
    .pe_result25_mul_i      (pe_result25_mul_i),
    .pe_result26_mul_i      (pe_result26_mul_i),
    .pe_result27_mul_i      (pe_result27_mul_i),
    .pe_result28_mul_i      (pe_result28_mul_i),
    .pe_result29_mul_i      (pe_result29_mul_i),
    .pe_result30_mul_i      (pe_result30_mul_i),
    .pe_result31_mul_i      (pe_result31_mul_i),
    .pe_result0_add_i       (pe_result0_add_i),
    .pe_result1_add_i       (pe_result1_add_i),
    .pe_result2_add_i       (pe_result2_add_i),
    .pe_result3_add_i       (pe_result3_add_i),
    .pe_result4_add_i       (pe_result4_add_i),
    .pe_result5_add_i       (pe_result5_add_i),
    .pe_result6_add_i       (pe_result6_add_i),
    .pe_result7_add_i       (pe_result7_add_i),
    .pe_result8_add_i       (pe_result8_add_i),
    .pe_result9_add_i       (pe_result9_add_i),
    .pe_result10_add_i      (pe_result10_add_i),
    .pe_result11_add_i      (pe_result11_add_i),
    .pe_result12_add_i      (pe_result12_add_i),
    .pe_result13_add_i      (pe_result13_add_i),
    .pe_result14_add_i      (pe_result14_add_i),
    .pe_result15_add_i      (pe_result15_add_i),
    .brvalid0_i             (brvalid0_i),
    .brvalid1_i             (brvalid1_i),
    .brvalid2_i             (brvalid2_i),
    .brvalid3_i             (brvalid3_i),
    .brvalid4_i             (brvalid4_i),
    .brvalid5_i             (brvalid5_i),
    .brvalid6_i             (brvalid6_i),
    .brvalid7_i             (brvalid7_i),
    .brvalid8_i             (brvalid8_i),
    .brvalid9_i             (brvalid9_i),
    .brvalid10_i            (brvalid10_i),
    .brvalid11_i            (brvalid11_i),
    .brvalid12_i            (brvalid12_i),
    .brvalid13_i            (brvalid13_i),
    .brvalid14_i            (brvalid14_i),
    .brvalid15_i            (brvalid15_i),
    .brvalid16_i            (brvalid16_i),
    .brvalid17_i            (brvalid17_i),
    .brvalid18_i            (brvalid18_i),
    .brvalid19_i            (brvalid19_i),
    .brvalid20_i            (brvalid20_i),
    .brvalid21_i            (brvalid21_i),
    .brvalid22_i            (brvalid22_i),
    .brvalid23_i            (brvalid23_i),
    .brvalid24_i            (brvalid24_i),
    .brvalid25_i            (brvalid25_i),
    .brvalid26_i            (brvalid26_i),
    .brvalid27_i            (brvalid27_i),
    .brvalid28_i            (brvalid28_i),
    .brvalid29_i            (brvalid29_i),
    .brvalid30_i            (brvalid30_i),
    .brvalid31_i            (brvalid31_i),
    .brvalid32_i            (brvalid32_i),
    .brvalid33_i            (brvalid33_i),
    .brvalid34_i            (brvalid34_i),
    .brvalid35_i            (brvalid35_i),
    .brvalid36_i            (brvalid36_i),
    .brvalid37_i            (brvalid37_i),
    .brvalid38_i            (brvalid38_i),
    .brvalid39_i            (brvalid39_i),
    .brvalid40_i            (brvalid40_i),
    .brvalid41_i            (brvalid41_i),
    .brvalid42_i            (brvalid42_i),
    .brvalid43_i            (brvalid43_i),
    .brvalid44_i            (brvalid44_i),
    .brvalid45_i            (brvalid45_i),
    .brvalid46_i            (brvalid46_i),
    .brvalid47_i            (brvalid47_i),
    .brvalid48_i            (brvalid48_i),
    .brvalid50_i            (brvalid50_i),
    .brvalid52_i            (brvalid52_i),
    .brvalid54_i            (brvalid54_i),
    .brvalid56_i            (brvalid56_i),
    .brvalid60_i            (brvalid60_i),
    .brvalid64_i            (brvalid64_i),
    .brvalid72_i            (brvalid72_i),
    .brdata0_i              (brdata0_i),
    .brdata1_i              (brdata1_i),
    .brdata2_i              (brdata2_i),
    .brdata3_i              (brdata3_i),
    .brdata4_i              (brdata4_i),
    .brdata5_i              (brdata5_i),
    .brdata6_i              (brdata6_i),
    .brdata7_i              (brdata7_i),
    .brdata8_i              (brdata8_i),
    .brdata9_i              (brdata9_i),
    .brdata10_i             (brdata10_i),
    .brdata11_i             (brdata11_i),
    .brdata12_i             (brdata12_i),
    .brdata13_i             (brdata13_i),
    .brdata14_i             (brdata14_i),
    .brdata15_i             (brdata15_i),
    .brdata16_i             (brdata16_i),
    .brdata17_i             (brdata17_i),
    .brdata18_i             (brdata18_i),
    .brdata19_i             (brdata19_i),
    .brdata20_i             (brdata20_i),
    .brdata21_i             (brdata21_i),
    .brdata22_i             (brdata22_i),
    .brdata23_i             (brdata23_i),
    .brdata24_i             (brdata24_i),
    .brdata25_i             (brdata25_i),
    .brdata26_i             (brdata26_i),
    .brdata27_i             (brdata27_i),
    .brdata28_i             (brdata28_i),
    .brdata29_i             (brdata29_i),
    .brdata30_i             (brdata30_i),
    .brdata31_i             (brdata31_i),
    .brdata32_i             (brdata32_i),
    .brdata33_i             (brdata33_i),
    .brdata34_i             (brdata34_i),
    .brdata35_i             (brdata35_i),
    .brdata36_i             (brdata36_i),
    .brdata37_i             (brdata37_i),
    .brdata38_i             (brdata38_i),
    .brdata39_i             (brdata39_i),
    .brdata40_i             (brdata40_i),
    .brdata41_i             (brdata41_i),
    .brdata42_i             (brdata42_i),
    .brdata43_i             (brdata43_i),
    .brdata44_i             (brdata44_i),
    .brdata45_i             (brdata45_i),
    .brdata46_i             (brdata46_i),
    .brdata47_i             (brdata47_i),
    .brdata48_i             (brdata48_i),
    .brdata49_i             (brdata49_i),
    .brdata50_i             (brdata50_i),
    .brdata51_i             (brdata51_i),
    .brdata52_i             (brdata52_i),
    .brdata53_i             (brdata53_i),
    .brdata54_i             (brdata54_i),
    .brdata55_i             (brdata55_i),
    .brdata56_i             (brdata56_i),
    .brdata57_i             (brdata57_i),
    .brdata58_i             (brdata58_i),
    .brdata59_i             (brdata59_i),
    .brdata60_i             (brdata60_i),
    .brdata61_i             (brdata61_i),
    .brdata62_i             (brdata62_i),
    .brdata63_i             (brdata63_i),
    .brdata64_i             (brdata64_i),
    .brdata65_i             (brdata65_i),
    .brdata66_i             (brdata66_i),
    .brdata67_i             (brdata67_i),
    .brdata68_i             (brdata68_i),
    .brdata69_i             (brdata69_i),
    .brdata70_i             (brdata70_i),
    .brdata71_i             (brdata71_i),
    .brdata72_i             (brdata72_i),
    .brdata73_i             (brdata73_i),
    .brdata74_i             (brdata74_i),
    .brdata75_i             (brdata75_i),
    .brdata76_i             (brdata76_i),
    .brdata77_i             (brdata77_i),
    .brdata78_i             (brdata78_i),
    .brdata79_i             (brdata79_i),
    .pe_req_mul_o           (pe_req_mul),
    .pe_req_add_o           (pe_req_add_o),
    .last_mul_o             (last_mul),
    .sto2pe_src1_0_o        (sto2pe_src1_0),
    .sto2pe_src1_1_o        (sto2pe_src1_1),
    .sto2pe_src1_2_o        (sto2pe_src1_2),
    .sto2pe_src1_3_o        (sto2pe_src1_3),
    .sto2pe_src1_4_o        (sto2pe_src1_4),
    .sto2pe_src1_5_o        (sto2pe_src1_5),
    .sto2pe_src1_6_o        (sto2pe_src1_6),
    .sto2pe_src1_7_o        (sto2pe_src1_7),
    .sto2pe_src1_8_o        (sto2pe_src1_8),
    .sto2pe_src1_9_o        (sto2pe_src1_9),
    .sto2pe_src1_10_o       (sto2pe_src1_10),
    .sto2pe_src1_11_o       (sto2pe_src1_11),
    .sto2pe_src1_12_o       (sto2pe_src1_12),
    .sto2pe_src1_13_o       (sto2pe_src1_13),
    .sto2pe_src1_14_o       (sto2pe_src1_14),
    .sto2pe_src1_15_o       (sto2pe_src1_15),
    .sto2pe_src1_16_o       (sto2pe_src1_16),
    .sto2pe_src1_17_o       (sto2pe_src1_17),
    .sto2pe_src1_18_o       (sto2pe_src1_18),
    .sto2pe_src1_19_o       (sto2pe_src1_19),
    .sto2pe_src1_20_o       (sto2pe_src1_20),
    .sto2pe_src1_21_o       (sto2pe_src1_21),
    .sto2pe_src1_22_o       (sto2pe_src1_22),
    .sto2pe_src1_23_o       (sto2pe_src1_23),
    .sto2pe_src1_24_o       (sto2pe_src1_24),
    .sto2pe_src1_25_o       (sto2pe_src1_25),
    .sto2pe_src1_26_o       (sto2pe_src1_26),
    .sto2pe_src1_27_o       (sto2pe_src1_27),
    .sto2pe_src1_28_o       (sto2pe_src1_28),
    .sto2pe_src1_29_o       (sto2pe_src1_29),
    .sto2pe_src1_30_o       (sto2pe_src1_30),
    .sto2pe_src1_31_o       (sto2pe_src1_31),
    .sto2pe_src2_0_o        (sto2pe_src2_0),
    .sto2pe_src2_1_o        (sto2pe_src2_1),
    .sto2pe_src2_2_o        (sto2pe_src2_2),
    .sto2pe_src2_3_o        (sto2pe_src2_3),
    .sto2pe_src2_4_o        (sto2pe_src2_4),
    .sto2pe_src2_5_o        (sto2pe_src2_5),
    .sto2pe_src2_6_o        (sto2pe_src2_6),
    .sto2pe_src2_7_o        (sto2pe_src2_7),
    .sto2pe_src2_8_o        (sto2pe_src2_8),
    .sto2pe_src2_9_o        (sto2pe_src2_9),
    .sto2pe_src2_10_o       (sto2pe_src2_10),
    .sto2pe_src2_11_o       (sto2pe_src2_11),
    .sto2pe_src2_12_o       (sto2pe_src2_12),
    .sto2pe_src2_13_o       (sto2pe_src2_13),
    .sto2pe_src2_14_o       (sto2pe_src2_14),
    .sto2pe_src2_15_o       (sto2pe_src2_15),
    .sto2pe_src2_16_o       (sto2pe_src2_16),
    .sto2pe_src2_17_o       (sto2pe_src2_17),
    .sto2pe_src2_18_o       (sto2pe_src2_18),
    .sto2pe_src2_19_o       (sto2pe_src2_19),
    .sto2pe_src2_20_o       (sto2pe_src2_20),
    .sto2pe_src2_21_o       (sto2pe_src2_21),
    .sto2pe_src2_22_o       (sto2pe_src2_22),
    .sto2pe_src2_23_o       (sto2pe_src2_23),
    .sto2pe_src2_24_o       (sto2pe_src2_24),
    .sto2pe_src2_25_o       (sto2pe_src2_25),
    .sto2pe_src2_26_o       (sto2pe_src2_26),
    .sto2pe_src2_27_o       (sto2pe_src2_27),
    .sto2pe_src2_28_o       (sto2pe_src2_28),
    .sto2pe_src2_29_o       (sto2pe_src2_29),
    .sto2pe_src2_30_o       (sto2pe_src2_30),
    .sto2pe_src2_31_o       (sto2pe_src2_31),
    .sto2pe_src3_0_o        (sto2pe_src3_0_o),
    .sto2pe_src3_1_o        (sto2pe_src3_1_o),
    .sto2pe_src3_2_o        (sto2pe_src3_2_o),
    .sto2pe_src3_3_o        (sto2pe_src3_3_o),
    .sto2pe_src3_4_o        (sto2pe_src3_4_o),
    .sto2pe_src3_5_o        (sto2pe_src3_5_o),
    .sto2pe_src3_6_o        (sto2pe_src3_6_o),
    .sto2pe_src3_7_o        (sto2pe_src3_7_o),
    .sto2pe_src3_8_o        (sto2pe_src3_8_o),
    .sto2pe_src3_9_o        (sto2pe_src3_9_o),
    .sto2pe_src3_10_o       (sto2pe_src3_10_o),
    .sto2pe_src3_11_o       (sto2pe_src3_11_o),
    .sto2pe_src3_12_o       (sto2pe_src3_12_o),
    .sto2pe_src3_13_o       (sto2pe_src3_13_o),
    .sto2pe_src3_14_o       (sto2pe_src3_14_o),
    .sto2pe_src3_15_o       (sto2pe_src3_15_o),
    .sto2pe_src4_0_o        (sto2pe_src4_0_o),
    .sto2pe_src4_1_o        (sto2pe_src4_1_o),
    .sto2pe_src4_2_o        (sto2pe_src4_2_o),
    .sto2pe_src4_3_o        (sto2pe_src4_3_o),
    .sto2pe_src4_4_o        (sto2pe_src4_4_o),
    .sto2pe_src4_5_o        (sto2pe_src4_5_o),
    .sto2pe_src4_6_o        (sto2pe_src4_6_o),
    .sto2pe_src4_7_o        (sto2pe_src4_7_o),
    .sto2pe_src4_8_o        (sto2pe_src4_8_o),
    .sto2pe_src4_9_o        (sto2pe_src4_9_o),
    .sto2pe_src4_10_o       (sto2pe_src4_10_o),
    .sto2pe_src4_11_o       (sto2pe_src4_11_o),
    .sto2pe_src4_12_o       (sto2pe_src4_12_o),
    .sto2pe_src4_13_o       (sto2pe_src4_13_o),
    .sto2pe_src4_14_o       (sto2pe_src4_14_o),
    .sto2pe_src4_15_o       (sto2pe_src4_15_o),
    .pe_result0_mul       (pe_result0_mul),
    .pe_result1_mul       (pe_result1_mul),
    .pe_result2_mul       (pe_result2_mul),
    .pe_result3_mul       (pe_result3_mul),
    .pe_result4_mul       (pe_result4_mul),
    .pe_result5_mul       (pe_result5_mul),
    .pe_result6_mul       (pe_result6_mul),
    .pe_result7_mul       (pe_result7_mul),
    .pe_result8_mul       (pe_result8_mul),
    .pe_result9_mul       (pe_result9_mul),
    .pe_result10_mul      (pe_result10_mul),
    .pe_result11_mul      (pe_result11_mul),
    .pe_result12_mul      (pe_result12_mul),
    .pe_result13_mul      (pe_result13_mul),
    .pe_result14_mul      (pe_result14_mul),
    .pe_result15_mul      (pe_result15_mul),
    .pe_result0_add       (pe_result0_add),
    .pe_result1_add       (pe_result1_add),
    .pe_result2_add       (pe_result2_add),
    .pe_result3_add       (pe_result3_add),
    .pe_result4_add       (pe_result4_add),
    .pe_result5_add       (pe_result5_add),
    .pe_result6_add       (pe_result6_add),
    .pe_result7_add       (pe_result7_add),
    .pe_result8_add       (pe_result8_add),
    .pe_result9_add       (pe_result9_add),
    .pe_result10_add      (pe_result10_add),
    .pe_result11_add      (pe_result11_add),
    .pe_result12_add      (pe_result12_add),
    .pe_result13_add      (pe_result13_add),
    .pe_result14_add      (pe_result14_add),
    .pe_result15_add      (pe_result15_add),
    .pe_finish_mul        (pe_finish_mul)
);

//src1
wire bce0;  
wire bce1;  
wire bce2;  
wire bce3;  
wire bce4;  
wire bce5;  
wire bce6;  
wire bce7;  
wire bce8;  
wire bce9;  
wire bce10; 
wire bce11; 
wire bce12; 
wire bce13; 
wire bce14; 
wire bce15; 
wire bce16; 
wire bce17; 
wire bce18; 
wire bce19; 
wire bce20; 
wire bce21; 
wire bce22; 
wire bce23; 
wire bce24; 
wire bce25; 
wire bce26; 
wire bce27; 
wire bce28; 
wire bce29; 
wire bce30; 
wire bce31;
wire bce0_sparse;  
wire bce1_sparse;  
wire bce2_sparse;  
wire bce3_sparse;  
wire bce4_sparse;  
wire bce5_sparse;  
wire bce6_sparse;  
wire bce7_sparse;  
wire bce8_sparse;  
wire bce9_sparse;  
wire bce10_sparse; 
wire bce11_sparse; 
wire bce12_sparse; 
wire bce13_sparse; 
wire bce14_sparse; 
wire bce15_sparse; 
wire bce16_sparse; 
wire bce17_sparse; 
wire bce18_sparse; 
wire bce19_sparse; 
wire bce20_sparse; 
wire bce21_sparse; 
wire bce22_sparse; 
wire bce23_sparse; 
wire bce24_sparse; 
wire bce25_sparse; 
wire bce26_sparse; 
wire bce27_sparse; 
wire bce28_sparse; 
wire bce29_sparse; 
wire bce30_sparse; 
wire bce31_sparse; 
wire [3:0]braddr_src1_sparse;
wire [1:0]bwmode_src1_ping;
wire [1:0]bwmode_src1_pang;
wire [1:0]bwmode_src1_ping_sparse;
wire [1:0]bwmode_src1_pang_sparse;

assign bce0_o = sparse_mode_i ? bce0_sparse : bce0;
assign bce1_o = sparse_mode_i ? bce1_sparse : bce1;
assign bce2_o = sparse_mode_i ? bce2_sparse : bce2;
assign bce3_o = sparse_mode_i ? bce3_sparse : bce3;
assign bce4_o = sparse_mode_i ? bce4_sparse : bce4;
assign bce5_o = sparse_mode_i ? bce5_sparse : bce5;
assign bce6_o = sparse_mode_i ? bce6_sparse : bce6;
assign bce7_o = sparse_mode_i ? bce7_sparse : bce7;
assign bce8_o = sparse_mode_i ? bce8_sparse : bce8;
assign bce9_o = sparse_mode_i ? bce9_sparse : bce9;
assign bce10_o = sparse_mode_i ? bce10_sparse : bce10;
assign bce11_o = sparse_mode_i ? bce11_sparse : bce11;
assign bce12_o = sparse_mode_i ? bce12_sparse : bce12;
assign bce13_o = sparse_mode_i ? bce13_sparse : bce13;
assign bce14_o = sparse_mode_i ? bce14_sparse : bce14;
assign bce15_o = sparse_mode_i ? bce15_sparse : bce15;
assign bce16_o = sparse_mode_i ? bce16_sparse : bce16;
assign bce17_o = sparse_mode_i ? bce17_sparse : bce17;
assign bce18_o = sparse_mode_i ? bce18_sparse : bce18;
assign bce19_o = sparse_mode_i ? bce19_sparse : bce19;
assign bce20_o = sparse_mode_i ? bce20_sparse : bce20;
assign bce21_o = sparse_mode_i ? bce21_sparse : bce21;
assign bce22_o = sparse_mode_i ? bce22_sparse : bce22;
assign bce23_o = sparse_mode_i ? bce23_sparse : bce23;
assign bce24_o = sparse_mode_i ? bce24_sparse : bce24;
assign bce25_o = sparse_mode_i ? bce25_sparse : bce25;
assign bce26_o = sparse_mode_i ? bce26_sparse : bce26;
assign bce27_o = sparse_mode_i ? bce27_sparse : bce27;
assign bce28_o = sparse_mode_i ? bce28_sparse : bce28;
assign bce29_o = sparse_mode_i ? bce29_sparse : bce29;
assign bce30_o = sparse_mode_i ? bce30_sparse : bce30;
assign bce31_o = sparse_mode_i ? bce31_sparse : bce31;

assign braddr0_o = bce0_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr1_o = bce1_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr2_o = bce2_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr3_o = bce3_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr4_o = bce4_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr5_o = bce5_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr6_o = bce6_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr7_o = bce7_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr8_o = bce8_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr9_o = bce9_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr10_o = bce10_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr11_o = bce11_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr12_o = bce12_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr13_o = bce13_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr14_o = bce14_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr15_o = bce15_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr16_o = bce16_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr17_o = bce17_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr18_o = bce18_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr19_o = bce19_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr20_o = bce20_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr21_o = bce21_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr22_o = bce22_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr23_o = bce23_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr24_o = bce24_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr25_o = bce25_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr26_o = bce26_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr27_o = bce27_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr28_o = bce28_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr29_o = bce29_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr30_o = bce30_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;
assign braddr31_o = bce31_o ? (sparse_mode_i ? braddr_src1_sparse : braddr_src1) : 4'b0;

assign bwmode_src1_ping_o = sparse_mode_i ? bwmode_src1_ping_sparse : bwmode_src1_ping;
assign bwmode_src1_pang_o = sparse_mode_i ? bwmode_src1_pang_sparse : bwmode_src1_pang;

addrgen_src1 u_addrgen_src1(
    .clk                (clk),
    .rst_n              (rst_n),
    .sto_start_i        (sto_start_i & ~sparse_mode_i),
    .matrix_Arow_i      (matrix_Arow_i),
    .matrix_mode_i      (matrix_mode_i),
    .A_pingpong_i       (A_pingpong_i),
    .dma_src_ack_i      (dma_src_ack_i),
    .current_state_i    (current_state_mul),
    .address_start_i    (address_start_mul & ~sparse_mode_i),
    .bce0_o             (bce0),
    .bce1_o             (bce1),
    .bce2_o             (bce2),
    .bce3_o             (bce3),
    .bce4_o             (bce4),
    .bce5_o             (bce5),
    .bce6_o             (bce6),
    .bce7_o             (bce7),
    .bce8_o             (bce8),
    .bce9_o             (bce9),
    .bce10_o            (bce10),
    .bce11_o            (bce11),
    .bce12_o            (bce12),
    .bce13_o            (bce13),
    .bce14_o            (bce14),
    .bce15_o            (bce15),
    .bce16_o            (bce16),
    .bce17_o            (bce17),
    .bce18_o            (bce18),
    .bce19_o            (bce19),
    .bce20_o            (bce20),
    .bce21_o            (bce21),
    .bce22_o            (bce22),
    .bce23_o            (bce23),
    .bce24_o            (bce24),
    .bce25_o            (bce25),
    .bce26_o            (bce26),
    .bce27_o            (bce27),
    .bce28_o            (bce28),
    .bce29_o            (bce29),
    .bce30_o            (bce30),
    .bce31_o            (bce31),
    .braddr_o           (braddr_src1),
    .bwmode_ping_o      (bwmode_src1_ping),
    .bwmode_pang_o      (bwmode_src1_pang),
    .src_pp_finish_o    (src_pp_finish)
);

addrgen_src1_sparse u_addrgen_src1_sparse(
    .clk                (clk),
    .rst_n              (rst_n),
    .sto_start_i        (sto_start_i & sparse_mode_i),
    .matrix_Arow_i      (matrix_Arow_i),
    .A_pingpong_i       (A_pingpong_i),
    .dma_src_ack_i      (dma_src_ack_i),
    .current_state_i    (current_state_mul),
    .address_start_i    (address_start_mul & sparse_mode_i),
    .bce0_o             (bce0_sparse),
    .bce1_o             (bce1_sparse),
    .bce2_o             (bce2_sparse),
    .bce3_o             (bce3_sparse),
    .bce4_o             (bce4_sparse),
    .bce5_o             (bce5_sparse),
    .bce6_o             (bce6_sparse),
    .bce7_o             (bce7_sparse),
    .bce8_o             (bce8_sparse),
    .bce9_o             (bce9_sparse),
    .bce10_o            (bce10_sparse),
    .bce11_o            (bce11_sparse),
    .bce12_o            (bce12_sparse),
    .bce13_o            (bce13_sparse),
    .bce14_o            (bce14_sparse),
    .bce15_o            (bce15_sparse),
    .bce16_o            (bce16_sparse),
    .bce17_o            (bce17_sparse),
    .bce18_o            (bce18_sparse),
    .bce19_o            (bce19_sparse),
    .bce20_o            (bce20_sparse),
    .bce21_o            (bce21_sparse),
    .bce22_o            (bce22_sparse),
    .bce23_o            (bce23_sparse),
    .bce24_o            (bce24_sparse),
    .bce25_o            (bce25_sparse),
    .bce26_o            (bce26_sparse),
    .bce27_o            (bce27_sparse),
    .bce28_o            (bce28_sparse),
    .bce29_o            (bce29_sparse),
    .bce30_o            (bce30_sparse),
    .bce31_o            (bce31_sparse),
    .braddr_o           (braddr_src1_sparse),
    .bwmode_ping_o      (bwmode_src1_ping_sparse),
    .bwmode_pang_o      (bwmode_src1_pang_sparse),
    .src_pp_finish_o    (src_pp_finish_sparse)
);

//src2
wire bce32;
wire bce33;
wire bce34;
wire bce35;
wire bce36;
wire bce37;
wire bce38;
wire bce39;
wire bce40;
wire bce41;
wire bce42;
wire bce43;
wire bce44;
wire bce45;
wire bce46;
wire bce47;
wire bce32_sparse;
wire bce33_sparse;
wire bce34_sparse;
wire bce35_sparse;
wire bce36_sparse;
wire bce37_sparse;
wire bce38_sparse;
wire bce39_sparse;
wire bce40_sparse;
wire bce41_sparse;
wire bce42_sparse;
wire bce43_sparse;
wire bce44_sparse;
wire bce45_sparse;
wire bce46_sparse;
wire bce47_sparse;
wire bce96;
wire bce97;
wire bce98;
wire bce99;
wire bce100;
wire bce101;
wire bce102;
wire bce103;
wire bce104;
wire bce105;
wire bce106;
wire bce107;
wire bce108;
wire bce109;
wire bce110;
wire bce111;
wire bce96_sparse;
wire bce97_sparse;
wire bce98_sparse;
wire bce99_sparse;
wire bce100_sparse;
wire bce101_sparse;
wire bce102_sparse;
wire bce103_sparse;
wire bce104_sparse;
wire bce105_sparse;
wire bce106_sparse;
wire bce107_sparse;
wire bce108_sparse;
wire bce109_sparse;
wire bce110_sparse;
wire bce111_sparse;
wire [3:0]braddr_src2_sparse0;
wire [3:0]braddr_src2_sparse1;
wire [3:0]braddr_src2_sparse2;
wire [3:0]braddr_src2_sparse3;
wire [1:0]bwmode_src2;
wire [1:0]bwmode_src2_sparse;

assign bce32_o = sparse_mode_i ? bce32_sparse : bce32;
assign bce33_o = sparse_mode_i ? bce33_sparse : bce33;
assign bce34_o = sparse_mode_i ? bce34_sparse : bce34;
assign bce35_o = sparse_mode_i ? bce35_sparse : bce35;
assign bce36_o = sparse_mode_i ? bce36_sparse : bce36;
assign bce37_o = sparse_mode_i ? bce37_sparse : bce37;
assign bce38_o = sparse_mode_i ? bce38_sparse : bce38;
assign bce39_o = sparse_mode_i ? bce39_sparse : bce39;
assign bce40_o = sparse_mode_i ? bce40_sparse : bce40;
assign bce41_o = sparse_mode_i ? bce41_sparse : bce41;
assign bce42_o = sparse_mode_i ? bce42_sparse : bce42;
assign bce43_o = sparse_mode_i ? bce43_sparse : bce43;
assign bce44_o = sparse_mode_i ? bce44_sparse : bce44;
assign bce45_o = sparse_mode_i ? bce45_sparse : bce45;
assign bce46_o = sparse_mode_i ? bce46_sparse : bce46;
assign bce47_o = sparse_mode_i ? bce47_sparse : bce47;

assign bce96_o = bce96 | bce96_sparse;
assign bce97_o = bce97 | bce97_sparse;
assign bce98_o = bce98 | bce98_sparse;
assign bce99_o = bce99 | bce99_sparse;
assign bce100_o = bce100 | bce100_sparse;
assign bce101_o = bce101 | bce101_sparse;
assign bce102_o = bce102 | bce102_sparse;
assign bce103_o = bce103 | bce103_sparse;
assign bce104_o = bce104 | bce104_sparse;
assign bce105_o = bce105 | bce105_sparse;
assign bce106_o = bce106 | bce106_sparse;
assign bce107_o = bce107 | bce107_sparse;
assign bce108_o = bce108 | bce108_sparse;
assign bce109_o = bce109 | bce109_sparse;
assign bce110_o = bce110 | bce110_sparse;
assign bce111_o = bce111 | bce111_sparse;

assign braddr32_o = bce32_o ? (sparse_mode_i ? braddr_src2_sparse0 : braddr_src2) : 4'b0;
assign braddr33_o = bce33_o ? (sparse_mode_i ? braddr_src2_sparse0 : braddr_src2) : 4'b0;
assign braddr34_o = bce34_o ? (sparse_mode_i ? braddr_src2_sparse0 : braddr_src2) : 4'b0;
assign braddr35_o = bce35_o ? (sparse_mode_i ? braddr_src2_sparse0 : braddr_src2) : 4'b0;
assign braddr36_o = bce36_o ? (sparse_mode_i ? braddr_src2_sparse0 : braddr_src2) : 4'b0;
assign braddr37_o = bce37_o ? (sparse_mode_i ? braddr_src2_sparse0 : braddr_src2) : 4'b0;
assign braddr38_o = bce38_o ? (sparse_mode_i ? braddr_src2_sparse0 : braddr_src2) : 4'b0;
assign braddr39_o = bce39_o ? (sparse_mode_i ? braddr_src2_sparse0 : braddr_src2) : 4'b0;
assign braddr40_o = bce40_o ? (sparse_mode_i ? braddr_src2_sparse1 : braddr_src2) : 4'b0;
assign braddr41_o = bce41_o ? (sparse_mode_i ? braddr_src2_sparse1 : braddr_src2) : 4'b0;
assign braddr42_o = bce42_o ? (sparse_mode_i ? braddr_src2_sparse1 : braddr_src2) : 4'b0;
assign braddr43_o = bce43_o ? (sparse_mode_i ? braddr_src2_sparse1 : braddr_src2) : 4'b0;
assign braddr44_o = bce44_o ? (sparse_mode_i ? braddr_src2_sparse1 : braddr_src2) : 4'b0;
assign braddr45_o = bce45_o ? (sparse_mode_i ? braddr_src2_sparse1 : braddr_src2) : 4'b0;
assign braddr46_o = bce46_o ? (sparse_mode_i ? braddr_src2_sparse1 : braddr_src2) : 4'b0;
assign braddr47_o = bce47_o ? (sparse_mode_i ? braddr_src2_sparse1 : braddr_src2) : 4'b0;
assign braddr96_o = bce96_o ? braddr_src2_sparse2 : 4'b0;
assign braddr97_o = bce97_o ? braddr_src2_sparse2 : 4'b0;
assign braddr98_o = bce98_o ? braddr_src2_sparse2 : 4'b0;
assign braddr99_o = bce99_o ? braddr_src2_sparse2 : 4'b0;
assign braddr100_o = bce100_o ? braddr_src2_sparse2 : 4'b0;
assign braddr101_o = bce101_o ? braddr_src2_sparse2 : 4'b0;
assign braddr102_o = bce102_o ? braddr_src2_sparse2 : 4'b0;
assign braddr103_o = bce103_o ? braddr_src2_sparse2 : 4'b0;
assign braddr104_o = bce104_o ? braddr_src2_sparse3 : 4'b0;
assign braddr105_o = bce105_o ? braddr_src2_sparse3 : 4'b0;
assign braddr106_o = bce106_o ? braddr_src2_sparse3 : 4'b0;
assign braddr107_o = bce107_o ? braddr_src2_sparse3 : 4'b0;
assign braddr108_o = bce108_o ? braddr_src2_sparse3 : 4'b0;
assign braddr109_o = bce109_o ? braddr_src2_sparse3 : 4'b0;
assign braddr110_o = bce110_o ? braddr_src2_sparse3 : 4'b0;
assign braddr111_o = bce111_o ? braddr_src2_sparse3 : 4'b0;
assign bwmode_src2_o = sparse_mode_i ? bwmode_src2_sparse : bwmode_src2;


addrgen_src2 u_addrgen_src2(
    .clk                (clk),
    .rst_n              (rst_n),
    .sto_start_i        (sto_start_i & ~sparse_mode_i),
    .matrix_Bcol_i      (matrix_Bcol_i),
    .matrix_mode_i      (matrix_mode_i),
    .B_pingpong_i       (B_pingpong_i),
    .current_state_i    (current_state_mul),
    .address_start_i    (address_start_mul & ~sparse_mode_i),
    .bce0_o             (bce32),
    .bce1_o             (bce33),
    .bce2_o             (bce34),
    .bce3_o             (bce35),
    .bce4_o             (bce36),
    .bce5_o             (bce37),
    .bce6_o             (bce38),
    .bce7_o             (bce39),
    .bce8_o             (bce40),
    .bce9_o             (bce41),
    .bce10_o            (bce42),
    .bce11_o            (bce43),
    .bce12_o            (bce44),
    .bce13_o            (bce45),
    .bce14_o            (bce46),
    .bce15_o            (bce47),
    .braddr_o           (braddr_src2),
    .bwmode_o           (bwmode_src2)
);

addrgen_src2_sparse u_addrgen_src2_sparse(
    .clk                (clk),
    .rst_n              (rst_n),
    .sto_start_i        (sto_start_i & sparse_mode_i),
    .matrix_Bcol_i      (matrix_Bcol_i),
    .B_pingpong_i       (B_pingpong_i),
    .current_state_i    (current_state_mul),
    .address_start_i    (address_start_mul & sparse_mode_i),
    .bce0_o             (bce32_sparse),
    .bce1_o             (bce33_sparse),
    .bce2_o             (bce34_sparse),
    .bce3_o             (bce35_sparse),
    .bce4_o             (bce36_sparse),
    .bce5_o             (bce37_sparse),
    .bce6_o             (bce38_sparse),
    .bce7_o             (bce39_sparse),
    .bce8_o             (bce40_sparse),
    .bce9_o             (bce41_sparse),
    .bce10_o            (bce42_sparse),
    .bce11_o            (bce43_sparse),
    .bce12_o            (bce44_sparse),
    .bce13_o            (bce45_sparse),
    .bce14_o            (bce46_sparse),
    .bce15_o            (bce47_sparse),
    .bce16_o            (bce96_sparse),
    .bce17_o            (bce97_sparse),
    .bce18_o            (bce98_sparse),
    .bce19_o            (bce99_sparse),
    .bce20_o            (bce100_sparse),
    .bce21_o            (bce101_sparse),
    .bce22_o            (bce102_sparse),
    .bce23_o            (bce103_sparse),
    .bce24_o            (bce104_sparse),
    .bce25_o            (bce105_sparse),
    .bce26_o            (bce106_sparse),
    .bce27_o            (bce107_sparse),
    .bce28_o            (bce108_sparse),
    .bce29_o            (bce109_sparse),
    .bce30_o            (bce110_sparse),
    .bce31_o            (bce111_sparse),
    .braddr0_o          (braddr_src2_sparse0),
    .braddr1_o          (braddr_src2_sparse1),
    .braddr2_o          (braddr_src2_sparse2),
    .braddr3_o          (braddr_src2_sparse3),
    .bwmode_o           (bwmode_src2_sparse)
);

//src3
assign braddr48_o = bce48_o ? braddr_src3 : 4'b0;
assign braddr49_o = bce49_o ? braddr_src3 : 4'b0;
assign braddr50_o = bce50_o ? braddr_src3 : 4'b0;
assign braddr51_o = bce51_o ? braddr_src3 : 4'b0;
assign braddr52_o = bce52_o ? braddr_src3 : 4'b0;
assign braddr53_o = bce53_o ? braddr_src3 : 4'b0;
assign braddr54_o = bce54_o ? braddr_src3 : 4'b0;
assign braddr55_o = bce55_o ? braddr_src3 : 4'b0;
assign braddr56_o = bce56_o ? braddr_src3 : 4'b0;
assign braddr57_o = bce57_o ? braddr_src3 : 4'b0;
assign braddr58_o = bce58_o ? braddr_src3 : 4'b0;
assign braddr59_o = bce59_o ? braddr_src3 : 4'b0;
assign braddr60_o = bce60_o ? braddr_src3 : 4'b0;
assign braddr61_o = bce61_o ? braddr_src3 : 4'b0;
assign braddr62_o = bce62_o ? braddr_src3 : 4'b0;
assign braddr63_o = bce63_o ? braddr_src3 : 4'b0;


addrgen_src3 u_addrgen_src3(
    .clk                (clk),
    .rst_n              (rst_n),
    .matrix_Ccol_i      (matrix_Ccol_i),
    .matrix_mode_i      (matrix_mode_i),
    //.mid_res_pingpong_i (res_pingpong_i),
    .mixed_mode_i       (mixed_mode_i),
    .current_state_i    (current_state_add),
    .address_start_i    (address_start_add),
    .bce0_o             (bce48_o),
    .bce1_o             (bce49_o),
    .bce2_o             (bce50_o),
    .bce3_o             (bce51_o),
    .bce4_o             (bce52_o),
    .bce5_o             (bce53_o),
    .bce6_o             (bce54_o),
    .bce7_o             (bce55_o),
    .bce8_o             (bce56_o),
    .bce9_o             (bce57_o),
    .bce10_o            (bce58_o),
    .bce11_o            (bce59_o),
    .bce12_o            (bce60_o),
    .bce13_o            (bce61_o),
    .bce14_o            (bce62_o),
    .bce15_o            (bce63_o),
    .braddr_o           (braddr_src3),
    .bwmode_o           (bwmode_src3_o)
);

assign bwmode_src4_ping_o = bwmode_mid_in_ping | bwmode_mid_out_ping;
assign bwmode_src4_pong_o = bwmode_mid_in_pong | bwmode_mid_out_pong;

//mid in
assign bwaddr64_o = bce64_in ? bwaddr_src4 : 4'b0;
assign bwaddr65_o = bce65_in ? bwaddr_src4 : 4'b0;
assign bwaddr66_o = bce66_in ? bwaddr_src4 : 4'b0;
assign bwaddr67_o = bce67_in ? bwaddr_src4 : 4'b0;
assign bwaddr68_o = bce68_in ? bwaddr_src4 : 4'b0;
assign bwaddr69_o = bce69_in ? bwaddr_src4 : 4'b0;
assign bwaddr70_o = bce70_in ? bwaddr_src4 : 4'b0;
assign bwaddr71_o = bce71_in ? bwaddr_src4 : 4'b0;
assign bwaddr72_o = bce72_in ? bwaddr_src4 : 4'b0;
assign bwaddr73_o = bce73_in ? bwaddr_src4 : 4'b0;
assign bwaddr74_o = bce74_in ? bwaddr_src4 : 4'b0;
assign bwaddr75_o = bce75_in ? bwaddr_src4 : 4'b0;
assign bwaddr76_o = bce76_in ? bwaddr_src4 : 4'b0;
assign bwaddr77_o = bce77_in ? bwaddr_src4 : 4'b0;
assign bwaddr78_o = bce78_in ? bwaddr_src4 : 4'b0;
assign bwaddr79_o = bce79_in ? bwaddr_src4 : 4'b0;

addrgen_mid_in u_addrgen_mid_in(
    .clk                (clk),
    .rst_n              (rst_n),
    .matrix_mode_i      (matrix_mode_i),
    .matrix_Ccol_i      (matrix_Ccol_i),
    .current_state_i    (current_state_add),
    .address_start_i    (address_start_add),
    .pe_finish_i        (pe_finish_mul),
    .pe_result0_i       (pe_result0_mul),
    .pe_result1_i       (pe_result1_mul),
    .pe_result2_i       (pe_result2_mul),
    .pe_result3_i       (pe_result3_mul),
    .pe_result4_i       (pe_result4_mul),
    .pe_result5_i       (pe_result5_mul),
    .pe_result6_i       (pe_result6_mul),
    .pe_result7_i       (pe_result7_mul),
    .pe_result8_i       (pe_result8_mul),
    .pe_result9_i       (pe_result9_mul),
    .pe_result10_i      (pe_result10_mul),
    .pe_result11_i      (pe_result11_mul),
    .pe_result12_i      (pe_result12_mul),
    .pe_result13_i      (pe_result13_mul),
    .pe_result14_i      (pe_result14_mul),
    .pe_result15_i      (pe_result15_mul),
    .bce0_o             (bce64_in),
    .bce1_o             (bce65_in),
    .bce2_o             (bce66_in),
    .bce3_o             (bce67_in),
    .bce4_o             (bce68_in),
    .bce5_o             (bce69_in),
    .bce6_o             (bce70_in),
    .bce7_o             (bce71_in),
    .bce8_o             (bce72_in),
    .bce9_o             (bce73_in),
    .bce10_o            (bce74_in),
    .bce11_o            (bce75_in),
    .bce12_o            (bce76_in),
    .bce13_o            (bce77_in),
    .bce14_o            (bce78_in),
    .bce15_o            (bce79_in),
    .bwdata0_o          (bwdata64_o),
    .bwdata1_o          (bwdata65_o),
    .bwdata2_o          (bwdata66_o),
    .bwdata3_o          (bwdata67_o),
    .bwdata4_o          (bwdata68_o),
    .bwdata5_o          (bwdata69_o),
    .bwdata6_o          (bwdata70_o),
    .bwdata7_o          (bwdata71_o),
    .bwdata8_o          (bwdata72_o),
    .bwdata9_o          (bwdata73_o),
    .bwdata10_o         (bwdata74_o),
    .bwdata11_o         (bwdata75_o),
    .bwdata12_o         (bwdata76_o),
    .bwdata13_o         (bwdata77_o),
    .bwdata14_o         (bwdata78_o),
    .bwdata15_o         (bwdata79_o),
    .bwaddr_o           (bwaddr_src4),
    .bwmode_ping_o      (bwmode_mid_in_ping),
    .bwmode_pong_o      (bwmode_mid_in_pong),
    .bwren_ping_o       (bwren_mid_ping_o),
    .bwren_pong_o       (bwren_mid_pong_o),
    .mid_res_in_finish_o(mid_res_in_finish)
);

//src4
assign braddr64_o = bce64_out ? braddr_src4 : 4'b0;
assign braddr65_o = bce65_out ? braddr_src4 : 4'b0;
assign braddr66_o = bce66_out ? braddr_src4 : 4'b0;
assign braddr67_o = bce67_out ? braddr_src4 : 4'b0;
assign braddr68_o = bce68_out ? braddr_src4 : 4'b0;
assign braddr69_o = bce69_out ? braddr_src4 : 4'b0;
assign braddr70_o = bce70_out ? braddr_src4 : 4'b0;
assign braddr71_o = bce71_out ? braddr_src4 : 4'b0;
assign braddr72_o = bce72_out ? braddr_src4 : 4'b0;
assign braddr73_o = bce73_out ? braddr_src4 : 4'b0;
assign braddr74_o = bce74_out ? braddr_src4 : 4'b0;
assign braddr75_o = bce75_out ? braddr_src4 : 4'b0;
assign braddr76_o = bce76_out ? braddr_src4 : 4'b0;
assign braddr77_o = bce77_out ? braddr_src4 : 4'b0;
assign braddr78_o = bce78_out ? braddr_src4 : 4'b0;
assign braddr79_o = bce79_out ? braddr_src4 : 4'b0;

addrgen_mid_out u_addrgen_mid_out(
    .clk                (clk),
    .rst_n              (rst_n),
    .matrix_Ccol_i      (matrix_Ccol_i),
    .matrix_mode_i      (matrix_mode_i),
    .mixed_mode_i       (mixed_mode_i),
    .dma_src_ack_i      (dma_src_ack_i),
    //.mid_res_pingpong_i (res_pingpong_i),
    .current_state_i    (current_state_add),
    .address_start_i    (address_start_add),
    .bce0_o             (bce64_out),
    .bce1_o             (bce65_out),
    .bce2_o             (bce66_out),
    .bce3_o             (bce67_out),
    .bce4_o             (bce68_out),
    .bce5_o             (bce69_out),
    .bce6_o             (bce70_out),
    .bce7_o             (bce71_out),
    .bce8_o             (bce72_out),
    .bce9_o             (bce73_out),
    .bce10_o            (bce74_out),
    .bce11_o            (bce75_out),
    .bce12_o            (bce76_out),
    .bce13_o            (bce77_out),
    .bce14_o            (bce78_out),
    .bce15_o            (bce79_out),
    .braddr_o           (braddr_src4),
    .bwmode_ping_o           (bwmode_mid_out_ping),
    .bwmode_pong_o           (bwmode_mid_out_pong),
    .mid_res_out_finish_o(mid_res_out_finish_o)
);

assign bce64_o = bce64_in | bce64_out;
assign bce65_o = bce65_in | bce65_out;
assign bce66_o = bce66_in | bce66_out;
assign bce67_o = bce67_in | bce67_out;
assign bce68_o = bce68_in | bce68_out;
assign bce69_o = bce69_in | bce69_out;
assign bce70_o = bce70_in | bce70_out;
assign bce71_o = bce71_in | bce71_out;
assign bce72_o = bce72_in | bce72_out;
assign bce73_o = bce73_in | bce73_out;
assign bce74_o = bce74_in | bce74_out;
assign bce75_o = bce75_in | bce75_out;
assign bce76_o = bce76_in | bce76_out;
assign bce77_o = bce77_in | bce77_out;
assign bce78_o = bce78_in | bce78_out;
assign bce79_o = bce79_in | bce79_out;

//res
assign bwaddr80_o = bce80_o ? bwaddr_res : 4'b0;
assign bwaddr81_o = bce81_o ? bwaddr_res : 4'b0;
assign bwaddr82_o = bce82_o ? bwaddr_res : 4'b0;
assign bwaddr83_o = bce83_o ? bwaddr_res : 4'b0;
assign bwaddr84_o = bce84_o ? bwaddr_res : 4'b0;
assign bwaddr85_o = bce85_o ? bwaddr_res : 4'b0;
assign bwaddr86_o = bce86_o ? bwaddr_res : 4'b0;
assign bwaddr87_o = bce87_o ? bwaddr_res : 4'b0;
assign bwaddr88_o = bce88_o ? bwaddr_res : 4'b0;
assign bwaddr89_o = bce89_o ? bwaddr_res : 4'b0;
assign bwaddr90_o = bce90_o ? bwaddr_res : 4'b0;
assign bwaddr91_o = bce91_o ? bwaddr_res : 4'b0;
assign bwaddr92_o = bce92_o ? bwaddr_res : 4'b0;
assign bwaddr93_o = bce93_o ? bwaddr_res : 4'b0;
assign bwaddr94_o = bce94_o ? bwaddr_res : 4'b0;
assign bwaddr95_o = bce95_o ? bwaddr_res : 4'b0;
assign bwaddr96_o = (bce96_o && bwren_res2_o) ? bwaddr_res : 4'b0;
assign bwaddr97_o = (bce97_o && bwren_res2_o) ? bwaddr_res : 4'b0;
assign bwaddr98_o = (bce98_o && bwren_res2_o) ? bwaddr_res : 4'b0;
assign bwaddr99_o = (bce99_o && bwren_res2_o) ? bwaddr_res : 4'b0;
assign bwaddr100_o = (bce100_o && bwren_res2_o) ? bwaddr_res : 4'b0;
assign bwaddr101_o = (bce101_o && bwren_res2_o) ? bwaddr_res : 4'b0;
assign bwaddr102_o = (bce102_o && bwren_res2_o) ? bwaddr_res : 4'b0;
assign bwaddr103_o = (bce103_o && bwren_res2_o) ? bwaddr_res : 4'b0;
assign bwaddr104_o = (bce104_o && bwren_res3_o) ? bwaddr_res : 4'b0;
assign bwaddr105_o = (bce105_o && bwren_res3_o) ? bwaddr_res : 4'b0;
assign bwaddr106_o = (bce106_o && bwren_res3_o) ? bwaddr_res : 4'b0;
assign bwaddr107_o = (bce107_o && bwren_res3_o) ? bwaddr_res : 4'b0;
assign bwaddr108_o = (bce108_o && bwren_res3_o) ? bwaddr_res : 4'b0;
assign bwaddr109_o = (bce109_o && bwren_res3_o) ? bwaddr_res : 4'b0;
assign bwaddr110_o = (bce110_o && bwren_res3_o) ? bwaddr_res : 4'b0;
assign bwaddr111_o = (bce111_o && bwren_res3_o) ? bwaddr_res : 4'b0;

addrgen_res u_addrgen_res(
    .clk                (clk),
    .rst_n              (rst_n),
    .matrix_mode_i      (matrix_mode_i),
    .matrix_Ccol_i      (matrix_Ccol_i),
    .mixed_mode_i       (mixed_mode_i),
    //.res_pingpong_i     (res_pingpong_i),
    .current_state_i    (current_state_add),
    .dma_res_ack_i      (dma_res_ack_i),
    .pe_finish_i        (pe_finish_add_i),
    .pe_result0_i       (pe_result0_add),
    .pe_result1_i       (pe_result1_add),
    .pe_result2_i       (pe_result2_add),
    .pe_result3_i       (pe_result3_add),
    .pe_result4_i       (pe_result4_add),
    .pe_result5_i       (pe_result5_add),
    .pe_result6_i       (pe_result6_add),
    .pe_result7_i       (pe_result7_add),
    .pe_result8_i       (pe_result8_add),
    .pe_result9_i       (pe_result9_add),
    .pe_result10_i      (pe_result10_add),
    .pe_result11_i      (pe_result11_add),
    .pe_result12_i      (pe_result12_add),
    .pe_result13_i      (pe_result13_add),
    .pe_result14_i      (pe_result14_add),
    .pe_result15_i      (pe_result15_add),
    .bce0_o             (bce80_o),
    .bce1_o             (bce81_o),
    .bce2_o             (bce82_o),
    .bce3_o             (bce83_o),
    .bce4_o             (bce84_o),
    .bce5_o             (bce85_o),
    .bce6_o             (bce86_o),
    .bce7_o             (bce87_o),
    .bce8_o             (bce88_o),
    .bce9_o             (bce89_o),
    .bce10_o            (bce90_o),
    .bce11_o            (bce91_o),
    .bce12_o            (bce92_o),
    .bce13_o            (bce93_o),
    .bce14_o            (bce94_o),
    .bce15_o            (bce95_o),
    .bce16_o            (bce96),
    .bce17_o            (bce97),
    .bce18_o            (bce98),
    .bce19_o            (bce99),
    .bce20_o            (bce100),
    .bce21_o            (bce101),
    .bce22_o            (bce102),
    .bce23_o            (bce103),
    .bce24_o            (bce104),
    .bce25_o            (bce105),
    .bce26_o            (bce106),
    .bce27_o            (bce107),
    .bce28_o            (bce108),
    .bce29_o            (bce109),
    .bce30_o            (bce110),
    .bce31_o            (bce111),
    .bwdata0_o          (bwdata80_o),
    .bwdata1_o          (bwdata81_o),
    .bwdata2_o          (bwdata82_o),
    .bwdata3_o          (bwdata83_o),
    .bwdata4_o          (bwdata84_o),
    .bwdata5_o          (bwdata85_o),
    .bwdata6_o          (bwdata86_o),
    .bwdata7_o          (bwdata87_o),
    .bwdata8_o          (bwdata88_o),
    .bwdata9_o          (bwdata89_o),
    .bwdata10_o         (bwdata90_o),
    .bwdata11_o         (bwdata91_o),
    .bwdata12_o         (bwdata92_o),
    .bwdata13_o         (bwdata93_o),
    .bwdata14_o         (bwdata94_o),
    .bwdata15_o         (bwdata95_o),
    .bwdata16_o         (bwdata96_o),
    .bwdata17_o         (bwdata97_o),
    .bwdata18_o         (bwdata98_o),
    .bwdata19_o         (bwdata99_o),
    .bwdata20_o         (bwdata100_o),
    .bwdata21_o         (bwdata101_o),
    .bwdata22_o         (bwdata102_o),
    .bwdata23_o         (bwdata103_o),
    .bwdata24_o         (bwdata104_o),
    .bwdata25_o         (bwdata105_o),
    .bwdata26_o         (bwdata106_o),
    .bwdata27_o         (bwdata107_o),
    .bwdata28_o         (bwdata108_o),
    .bwdata29_o         (bwdata109_o),
    .bwdata30_o         (bwdata110_o),
    .bwdata31_o         (bwdata111_o),
    .bwaddr_o           (bwaddr_res),
    .bwmode_o           (bwmode_res_o),
    .bwren0_o            (bwren_res0_o),
    .bwren1_o            (bwren_res1_o),
    .bwren2_o            (bwren_res2_o),
    .bwren3_o            (bwren_res3_o),
    .res_pp_finish_o    (res_pp_finish)
);


endmodule