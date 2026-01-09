`timescale 1ns / 1ps


module dma_port_top(
    clk,
    rst_n,
    //INPUT
    res_en_i,
    src_start_i,
    res_start_i,
    src1_pingpang_i,
    src2_pingpang_i,
    src3_pingpang_i,
    res_pingpang_i,
    src_dma_trans_valid_i,
    src_data_i,
    res_trans_cnt,
    // dma_sram_mask_w_i,
    array_i,
    prec_i,
    mix_i,
    sparse_i,
    mask_i,
    src_state_i,
    
    
    //OUTPUT
    sparse_bwaddr_o,
    src_finish_o,
    res_finish_o,,
    fifo_wr_en_o,
    res_data_o,
    
    //brwen
    dma_data_mem_bwren00_o,
    dma_data_mem_bwren01_o,
    dma_data_mem_bwren02_o,
    dma_data_mem_bwren03_o,
    dma_data_mem_bwren04_o,
    dma_data_mem_bwren05_o,
    dma_data_mem_bwren06_o,
    dma_data_mem_bwren07_o,
    dma_data_mem_bwren08_o,
    dma_data_mem_bwren09_o,
    dma_data_mem_bwren10_o,
    dma_data_mem_bwren11_o,
    dma_data_mem_bwren12_o,
    dma_data_mem_bwren13_o,
    dma_data_mem_bwren14_o,
    dma_data_mem_bwren15_o,
    dma_data_mem_bwren16_o,
    dma_data_mem_bwren17_o,
    dma_data_mem_bwren18_o,
    dma_data_mem_bwren19_o,
    dma_data_mem_bwren20_o,
    dma_data_mem_bwren21_o,
    dma_data_mem_bwren22_o,
    dma_data_mem_bwren23_o,
    dma_data_mem_bwren24_o,
    dma_data_mem_bwren25_o,
    dma_data_mem_bwren26_o,
    dma_data_mem_bwren27_o,
    dma_data_mem_bwren28_o,
    dma_data_mem_bwren29_o,
    dma_data_mem_bwren30_o,
    dma_data_mem_bwren31_o,
    dma_data_mem_bwren32_o,
    dma_data_mem_bwren33_o,
    dma_data_mem_bwren34_o,
    dma_data_mem_bwren35_o,
    dma_data_mem_bwren36_o,
    dma_data_mem_bwren37_o,
    dma_data_mem_bwren38_o,
    dma_data_mem_bwren39_o,
    dma_data_mem_bwren40_o,
    dma_data_mem_bwren41_o,
    dma_data_mem_bwren42_o,
    dma_data_mem_bwren43_o,
    dma_data_mem_bwren44_o,
    dma_data_mem_bwren45_o,
    dma_data_mem_bwren46_o,
    dma_data_mem_bwren47_o,
    dma_data_mem_bwren48_o, 
    dma_data_mem_bwren49_o, 
    dma_data_mem_bwren50_o, 
    dma_data_mem_bwren51_o, 
    dma_data_mem_bwren52_o, 
    dma_data_mem_bwren53_o, 
    dma_data_mem_bwren54_o, 
    dma_data_mem_bwren55_o, 
    dma_data_mem_bwren56_o, 
    dma_data_mem_bwren57_o, 
    dma_data_mem_bwren58_o, 
    dma_data_mem_bwren59_o, 
    dma_data_mem_bwren60_o, 
    dma_data_mem_bwren61_o, 
    dma_data_mem_bwren62_o, 
    dma_data_mem_bwren63_o, 
    dma_data_mem_bwren80_o, 
    dma_data_mem_bwren81_o, 
    dma_data_mem_bwren82_o, 
    dma_data_mem_bwren83_o, 
    dma_data_mem_bwren84_o, 
    dma_data_mem_bwren85_o, 
    dma_data_mem_bwren86_o, 
    dma_data_mem_bwren87_o, 
    dma_data_mem_bwren88_o, 
    dma_data_mem_bwren89_o, 
    dma_data_mem_bwren90_o, 
    dma_data_mem_bwren91_o, 
    dma_data_mem_bwren92_o, 
    dma_data_mem_bwren93_o, 
    dma_data_mem_bwren94_o, 
    dma_data_mem_bwren95_o, 
    dma_data_mem_bwren96_o, 
    dma_data_mem_bwren97_o, 
    dma_data_mem_bwren98_o, 
    dma_data_mem_bwren99_o, 
    dma_data_mem_bwren100_o, 
    dma_data_mem_bwren101_o, 
    dma_data_mem_bwren102_o, 
    dma_data_mem_bwren103_o, 
    dma_data_mem_bwren104_o, 
    dma_data_mem_bwren105_o, 
    dma_data_mem_bwren106_o, 
    dma_data_mem_bwren107_o, 
    dma_data_mem_bwren108_o, 
    dma_data_mem_bwren109_o, 
    dma_data_mem_bwren110_o, 
    dma_data_mem_bwren111_o, 
    
    //bwmod
    dma_data_mem_bwmod00_o,
    dma_data_mem_bwmod01_o,
    dma_data_mem_bwmod02_o,
    dma_data_mem_bwmod03_o,
    dma_data_mem_bwmod04_o,
    dma_data_mem_bwmod05_o,
    dma_data_mem_bwmod06_o,
    dma_data_mem_bwmod07_o,
    dma_data_mem_bwmod08_o,
    dma_data_mem_bwmod09_o,
    dma_data_mem_bwmod10_o,
    dma_data_mem_bwmod11_o,
    dma_data_mem_bwmod12_o,
    dma_data_mem_bwmod13_o,
    dma_data_mem_bwmod14_o,
    dma_data_mem_bwmod15_o,
    dma_data_mem_bwmod16_o,
    dma_data_mem_bwmod17_o,
    dma_data_mem_bwmod18_o,
    dma_data_mem_bwmod19_o,
    dma_data_mem_bwmod20_o,
    dma_data_mem_bwmod21_o,
    dma_data_mem_bwmod22_o,
    dma_data_mem_bwmod23_o,
    dma_data_mem_bwmod24_o,
    dma_data_mem_bwmod25_o,
    dma_data_mem_bwmod26_o,
    dma_data_mem_bwmod27_o,
    dma_data_mem_bwmod28_o,
    dma_data_mem_bwmod29_o,
    dma_data_mem_bwmod30_o,
    dma_data_mem_bwmod31_o,
    dma_data_mem_bwmod32_o,
    dma_data_mem_bwmod33_o,
    dma_data_mem_bwmod34_o,
    dma_data_mem_bwmod35_o,
    dma_data_mem_bwmod36_o,
    dma_data_mem_bwmod37_o,
    dma_data_mem_bwmod38_o,
    dma_data_mem_bwmod39_o,
    
    

    //bce
    dma_data_mem_bce00_o,
    dma_data_mem_bce01_o,
    dma_data_mem_bce02_o,
    dma_data_mem_bce03_o,
    dma_data_mem_bce04_o,
    dma_data_mem_bce05_o,
    dma_data_mem_bce06_o,
    dma_data_mem_bce07_o,
    dma_data_mem_bce08_o,
    dma_data_mem_bce09_o,
    dma_data_mem_bce10_o,
    dma_data_mem_bce11_o,
    dma_data_mem_bce12_o,
    dma_data_mem_bce13_o,
    dma_data_mem_bce14_o,
    dma_data_mem_bce15_o,
    dma_data_mem_bce16_o,
    dma_data_mem_bce17_o,
    dma_data_mem_bce18_o,
    dma_data_mem_bce19_o,
    dma_data_mem_bce20_o,
    dma_data_mem_bce21_o,
    dma_data_mem_bce22_o,
    dma_data_mem_bce23_o,
    dma_data_mem_bce24_o,
    dma_data_mem_bce25_o,
    dma_data_mem_bce26_o,
    dma_data_mem_bce27_o,
    dma_data_mem_bce28_o,
    dma_data_mem_bce29_o,
    dma_data_mem_bce30_o,
    dma_data_mem_bce31_o,
    dma_data_mem_bce32_o,
    dma_data_mem_bce33_o,
    dma_data_mem_bce34_o,
    dma_data_mem_bce35_o,
    dma_data_mem_bce36_o,
    dma_data_mem_bce37_o,
    dma_data_mem_bce38_o,
    dma_data_mem_bce39_o,
    dma_data_mem_bce40_o,
    dma_data_mem_bce41_o,
    dma_data_mem_bce42_o,
    dma_data_mem_bce43_o,
    dma_data_mem_bce44_o,
    dma_data_mem_bce45_o,
    dma_data_mem_bce46_o,
    dma_data_mem_bce47_o,
    dma_data_mem_bce48_o, 
    dma_data_mem_bce49_o, 
    dma_data_mem_bce50_o, 
    dma_data_mem_bce51_o, 
    dma_data_mem_bce52_o, 
    dma_data_mem_bce53_o, 
    dma_data_mem_bce54_o, 
    dma_data_mem_bce55_o, 
    dma_data_mem_bce56_o, 
    dma_data_mem_bce57_o, 
    dma_data_mem_bce58_o, 
    dma_data_mem_bce59_o, 
    dma_data_mem_bce60_o, 
    dma_data_mem_bce61_o, 
    dma_data_mem_bce62_o, 
    dma_data_mem_bce63_o, 
    dma_data_mem_bce80_o, 
    dma_data_mem_bce81_o, 
    dma_data_mem_bce82_o, 
    dma_data_mem_bce83_o, 
    dma_data_mem_bce84_o, 
    dma_data_mem_bce85_o, 
    dma_data_mem_bce86_o, 
    dma_data_mem_bce87_o, 
    dma_data_mem_bce88_o, 
    dma_data_mem_bce89_o, 
    dma_data_mem_bce90_o, 
    dma_data_mem_bce91_o, 
    dma_data_mem_bce92_o, 
    dma_data_mem_bce93_o, 
    dma_data_mem_bce94_o, 
    dma_data_mem_bce95_o,
    dma_data_mem_bce96_o, 
    dma_data_mem_bce97_o, 
    dma_data_mem_bce98_o, 
    dma_data_mem_bce99_o, 
    dma_data_mem_bce100_o, 
    dma_data_mem_bce101_o, 
    dma_data_mem_bce102_o, 
    dma_data_mem_bce103_o, 
    dma_data_mem_bce104_o, 
    dma_data_mem_bce105_o, 
    dma_data_mem_bce106_o, 
    dma_data_mem_bce107_o, 
    dma_data_mem_bce108_o, 
    dma_data_mem_bce109_o, 
    dma_data_mem_bce110_o, 
    dma_data_mem_bce111_o, 

    //brvalid
    dma_data_mem_brvalid80_i,
    dma_data_mem_brvalid88_i,
    dma_data_mem_brvalid96_i,
    dma_data_mem_brvalid104_i,
    
    //bwaddr
    dma_data_mem_bwaddr00_o,
    dma_data_mem_bwaddr01_o,
    dma_data_mem_bwaddr02_o,
    dma_data_mem_bwaddr03_o,
    dma_data_mem_bwaddr04_o,
    dma_data_mem_bwaddr05_o,
    dma_data_mem_bwaddr06_o,
    dma_data_mem_bwaddr07_o,
    dma_data_mem_bwaddr08_o,
    dma_data_mem_bwaddr09_o,
    dma_data_mem_bwaddr10_o,
    dma_data_mem_bwaddr11_o,
    dma_data_mem_bwaddr12_o,
    dma_data_mem_bwaddr13_o,
    dma_data_mem_bwaddr14_o,
    dma_data_mem_bwaddr15_o,
    dma_data_mem_bwaddr16_o,
    dma_data_mem_bwaddr17_o,
    dma_data_mem_bwaddr18_o,
    dma_data_mem_bwaddr19_o,
    dma_data_mem_bwaddr20_o,
    dma_data_mem_bwaddr21_o,
    dma_data_mem_bwaddr22_o,
    dma_data_mem_bwaddr23_o,
    dma_data_mem_bwaddr24_o,
    dma_data_mem_bwaddr25_o,
    dma_data_mem_bwaddr26_o,
    dma_data_mem_bwaddr27_o,
    dma_data_mem_bwaddr28_o,
    dma_data_mem_bwaddr29_o,
    dma_data_mem_bwaddr30_o,
    dma_data_mem_bwaddr31_o,
    dma_data_mem_bwaddr32_o,
    dma_data_mem_bwaddr33_o,
    dma_data_mem_bwaddr34_o,
    dma_data_mem_bwaddr35_o,
    dma_data_mem_bwaddr36_o,
    dma_data_mem_bwaddr37_o,
    dma_data_mem_bwaddr38_o,
    dma_data_mem_bwaddr39_o,
    dma_data_mem_bwaddr40_o,
    dma_data_mem_bwaddr41_o,
    dma_data_mem_bwaddr42_o,
    dma_data_mem_bwaddr43_o,
    dma_data_mem_bwaddr44_o,
    dma_data_mem_bwaddr45_o,
    dma_data_mem_bwaddr46_o,
    dma_data_mem_bwaddr47_o,
    dma_data_mem_bwaddr48_o,
    dma_data_mem_bwaddr49_o,
    dma_data_mem_bwaddr50_o,
    dma_data_mem_bwaddr51_o,
    dma_data_mem_bwaddr52_o,
    dma_data_mem_bwaddr53_o,
    dma_data_mem_bwaddr54_o,
    dma_data_mem_bwaddr55_o,
    dma_data_mem_bwaddr56_o,
    dma_data_mem_bwaddr57_o,
    dma_data_mem_bwaddr58_o,
    dma_data_mem_bwaddr59_o,
    dma_data_mem_bwaddr60_o,
    dma_data_mem_bwaddr61_o,
    dma_data_mem_bwaddr62_o,
    dma_data_mem_bwaddr63_o,

    dma_data_mem_bwaddr96_o, 
    dma_data_mem_bwaddr97_o, 
    dma_data_mem_bwaddr98_o, 
    dma_data_mem_bwaddr99_o, 
    dma_data_mem_bwaddr100_o, 
    dma_data_mem_bwaddr101_o, 
    dma_data_mem_bwaddr102_o, 
    dma_data_mem_bwaddr103_o, 
    dma_data_mem_bwaddr104_o, 
    dma_data_mem_bwaddr105_o, 
    dma_data_mem_bwaddr106_o, 
    dma_data_mem_bwaddr107_o, 
    dma_data_mem_bwaddr108_o, 
    dma_data_mem_bwaddr109_o, 
    dma_data_mem_bwaddr110_o, 
    dma_data_mem_bwaddr111_o,
    

    //braddr
    dma_data_mem_braddr80_o, 
    dma_data_mem_braddr81_o, 
    dma_data_mem_braddr82_o, 
    dma_data_mem_braddr83_o, 
    dma_data_mem_braddr84_o, 
    dma_data_mem_braddr85_o, 
    dma_data_mem_braddr86_o, 
    dma_data_mem_braddr87_o, 
    dma_data_mem_braddr88_o, 
    dma_data_mem_braddr89_o, 
    dma_data_mem_braddr90_o, 
    dma_data_mem_braddr91_o, 
    dma_data_mem_braddr92_o, 
    dma_data_mem_braddr93_o, 
    dma_data_mem_braddr94_o, 
    dma_data_mem_braddr95_o,
    dma_data_mem_braddr96_o, 
    dma_data_mem_braddr97_o, 
    dma_data_mem_braddr98_o, 
    dma_data_mem_braddr99_o, 
    dma_data_mem_braddr100_o, 
    dma_data_mem_braddr101_o, 
    dma_data_mem_braddr102_o, 
    dma_data_mem_braddr103_o, 
    dma_data_mem_braddr104_o, 
    dma_data_mem_braddr105_o, 
    dma_data_mem_braddr106_o, 
    dma_data_mem_braddr107_o, 
    dma_data_mem_braddr108_o, 
    dma_data_mem_braddr109_o, 
    dma_data_mem_braddr110_o, 
    dma_data_mem_braddr111_o, 

    
    //bwdata
    dma_data_mem_bwdata00_o,
    dma_data_mem_bwdata01_o,
    dma_data_mem_bwdata02_o,
    dma_data_mem_bwdata03_o,
    dma_data_mem_bwdata04_o,
    dma_data_mem_bwdata05_o,
    dma_data_mem_bwdata06_o,
    dma_data_mem_bwdata07_o,
    dma_data_mem_bwdata08_o,
    dma_data_mem_bwdata09_o,
    dma_data_mem_bwdata10_o,
    dma_data_mem_bwdata11_o,
    dma_data_mem_bwdata12_o,
    dma_data_mem_bwdata13_o,
    dma_data_mem_bwdata14_o,
    dma_data_mem_bwdata15_o,
    dma_data_mem_bwdata16_o,
    dma_data_mem_bwdata17_o,
    dma_data_mem_bwdata18_o,
    dma_data_mem_bwdata19_o,
    dma_data_mem_bwdata20_o,
    dma_data_mem_bwdata21_o,
    dma_data_mem_bwdata22_o,
    dma_data_mem_bwdata23_o,
    dma_data_mem_bwdata24_o,
    dma_data_mem_bwdata25_o,
    dma_data_mem_bwdata26_o,
    dma_data_mem_bwdata27_o,
    dma_data_mem_bwdata28_o,
    dma_data_mem_bwdata29_o,
    dma_data_mem_bwdata30_o,
    dma_data_mem_bwdata31_o,
    dma_data_mem_bwdata32_o,
    dma_data_mem_bwdata33_o,
    dma_data_mem_bwdata34_o,
    dma_data_mem_bwdata35_o,
    dma_data_mem_bwdata36_o,
    dma_data_mem_bwdata37_o,
    dma_data_mem_bwdata38_o,
    dma_data_mem_bwdata39_o,
    dma_data_mem_bwdata40_o,
    dma_data_mem_bwdata41_o,
    dma_data_mem_bwdata42_o,
    dma_data_mem_bwdata43_o,
    dma_data_mem_bwdata44_o,
    dma_data_mem_bwdata45_o,
    dma_data_mem_bwdata46_o,
    dma_data_mem_bwdata47_o,
    dma_data_mem_bwdata48_o,
    dma_data_mem_bwdata49_o,
    dma_data_mem_bwdata50_o,
    dma_data_mem_bwdata51_o,
    dma_data_mem_bwdata52_o,
    dma_data_mem_bwdata53_o,
    dma_data_mem_bwdata54_o,
    dma_data_mem_bwdata55_o,
    dma_data_mem_bwdata56_o,
    dma_data_mem_bwdata57_o,
    dma_data_mem_bwdata58_o,
    dma_data_mem_bwdata59_o,
    dma_data_mem_bwdata60_o,
    dma_data_mem_bwdata61_o,
    dma_data_mem_bwdata62_o,
    dma_data_mem_bwdata63_o,

    dma_data_mem_bwdata96_o, 
    dma_data_mem_bwdata97_o, 
    dma_data_mem_bwdata98_o, 
    dma_data_mem_bwdata99_o, 
    dma_data_mem_bwdata100_o, 
    dma_data_mem_bwdata101_o, 
    dma_data_mem_bwdata102_o, 
    dma_data_mem_bwdata103_o, 
    dma_data_mem_bwdata104_o, 
    dma_data_mem_bwdata105_o, 
    dma_data_mem_bwdata106_o, 
    dma_data_mem_bwdata107_o, 
    dma_data_mem_bwdata108_o, 
    dma_data_mem_bwdata109_o, 
    dma_data_mem_bwdata110_o, 
    dma_data_mem_bwdata111_o,


    //brdata
    dma_data_mem_brdata80_i, 
    dma_data_mem_brdata81_i, 
    dma_data_mem_brdata82_i, 
    dma_data_mem_brdata83_i, 
    dma_data_mem_brdata84_i, 
    dma_data_mem_brdata85_i, 
    dma_data_mem_brdata86_i, 
    dma_data_mem_brdata87_i, 
    dma_data_mem_brdata88_i, 
    dma_data_mem_brdata89_i, 
    dma_data_mem_brdata90_i, 
    dma_data_mem_brdata91_i, 
    dma_data_mem_brdata92_i, 
    dma_data_mem_brdata93_i, 
    dma_data_mem_brdata94_i, 
    dma_data_mem_brdata95_i,
    dma_data_mem_brdata96_i, 
    dma_data_mem_brdata97_i, 
    dma_data_mem_brdata98_i, 
    dma_data_mem_brdata99_i, 
    dma_data_mem_brdata100_i, 
    dma_data_mem_brdata101_i, 
    dma_data_mem_brdata102_i, 
    dma_data_mem_brdata103_i, 
    dma_data_mem_brdata104_i, 
    dma_data_mem_brdata105_i, 
    dma_data_mem_brdata106_i, 
    dma_data_mem_brdata107_i, 
    dma_data_mem_brdata108_i, 
    dma_data_mem_brdata109_i, 
    dma_data_mem_brdata110_i, 
    dma_data_mem_brdata111_i
    );

//DEFINE PARAMETER
//each parameter represents a DMA port submodule,while M1/M2 represents a wiring method in different ping/pang divisions
parameter FP32 = 2'b00;  //FP32
parameter FP16 = 2'b01;  //FP16
parameter INT8 = 2'b10;  //INT8
parameter INT4 = 2'b11;  //INT4
parameter SRC1 = 2'b01;  //SRC1
parameter SRC2 = 2'b10;  //SRC2
parameter SRC3 = 2'b11;  //SRC3

//DEFINE INPUT
input wire         clk; //clock signal
input wire         rst_n; //reset, active low
//from dma
input wire         src_start_i; //start signal
input wire         res_en_i; //global enable signal
input wire         res_start_i; //start signal
input wire [1:0]   src1_pingpang_i; //pingpang signal
input wire [1:0]   src2_pingpang_i; //pingpang signal
input wire [1:0]   src3_pingpang_i; //pingpang signal
input wire [1:0]   res_pingpang_i;  //pingpang signal
input wire         src_dma_trans_valid_i; //transfer valid signal
input wire [255:0] src_data_i; //source data
input wire [2:0]   res_trans_cnt; //result transfer count
input wire [1:0]   array_i;
input wire [1:0]   prec_i;
input wire         mix_i;
input wire         sparse_i;
input wire [15:0]  mask_i;
input wire [1:0]   src_state_i;


//DEFINIE OUTPUT
//to dma
output wire [3:0]  sparse_bwaddr_o; //sparse address
output reg          src_finish_o; //transfer finished
output reg          res_finish_o; //transfer finished
output reg          fifo_wr_en_o; //fifo write enable
output reg [255:0]  res_data_o; //result data


//to sram
//bwren
output wire         dma_data_mem_bwren00_o; //write enable signal
output wire         dma_data_mem_bwren01_o;
output wire         dma_data_mem_bwren02_o;
output wire         dma_data_mem_bwren03_o;
output wire         dma_data_mem_bwren04_o;
output wire         dma_data_mem_bwren05_o;
output wire         dma_data_mem_bwren06_o;
output wire         dma_data_mem_bwren07_o;
output wire         dma_data_mem_bwren08_o;
output wire         dma_data_mem_bwren09_o;
output wire         dma_data_mem_bwren10_o;
output wire         dma_data_mem_bwren11_o;
output wire         dma_data_mem_bwren12_o;
output wire         dma_data_mem_bwren13_o;
output wire         dma_data_mem_bwren14_o;
output wire         dma_data_mem_bwren15_o;
output wire         dma_data_mem_bwren16_o;
output wire         dma_data_mem_bwren17_o;
output wire         dma_data_mem_bwren18_o;
output wire         dma_data_mem_bwren19_o;
output wire         dma_data_mem_bwren20_o;
output wire         dma_data_mem_bwren21_o;
output wire         dma_data_mem_bwren22_o;
output wire         dma_data_mem_bwren23_o;
output wire         dma_data_mem_bwren24_o;
output wire         dma_data_mem_bwren25_o;
output wire         dma_data_mem_bwren26_o;
output wire         dma_data_mem_bwren27_o;
output wire         dma_data_mem_bwren28_o;
output wire         dma_data_mem_bwren29_o;
output wire         dma_data_mem_bwren30_o;
output wire         dma_data_mem_bwren31_o;
output wire         dma_data_mem_bwren32_o;
output wire         dma_data_mem_bwren33_o;
output wire         dma_data_mem_bwren34_o;
output wire         dma_data_mem_bwren35_o;
output wire         dma_data_mem_bwren36_o;
output wire         dma_data_mem_bwren37_o;
output wire         dma_data_mem_bwren38_o;
output wire         dma_data_mem_bwren39_o;
output wire         dma_data_mem_bwren40_o;
output wire         dma_data_mem_bwren41_o;
output wire         dma_data_mem_bwren42_o;
output wire         dma_data_mem_bwren43_o;
output wire         dma_data_mem_bwren44_o;
output wire         dma_data_mem_bwren45_o;
output wire         dma_data_mem_bwren46_o;
output wire         dma_data_mem_bwren47_o;
output wire         dma_data_mem_bwren48_o;
output wire         dma_data_mem_bwren49_o;
output wire         dma_data_mem_bwren50_o;
output wire         dma_data_mem_bwren51_o;
output wire         dma_data_mem_bwren52_o;
output wire         dma_data_mem_bwren53_o;
output wire         dma_data_mem_bwren54_o;
output wire         dma_data_mem_bwren55_o;
output wire         dma_data_mem_bwren56_o;
output wire         dma_data_mem_bwren57_o;
output wire         dma_data_mem_bwren58_o;
output wire         dma_data_mem_bwren59_o;
output wire         dma_data_mem_bwren60_o;
output wire         dma_data_mem_bwren61_o;
output wire         dma_data_mem_bwren62_o;
output wire         dma_data_mem_bwren63_o;
output wire         dma_data_mem_bwren80_o;
output wire         dma_data_mem_bwren81_o;
output wire         dma_data_mem_bwren82_o;
output wire         dma_data_mem_bwren83_o;
output wire         dma_data_mem_bwren84_o;
output wire         dma_data_mem_bwren85_o;
output wire         dma_data_mem_bwren86_o;
output wire         dma_data_mem_bwren87_o;
output wire         dma_data_mem_bwren88_o;
output wire         dma_data_mem_bwren89_o;
output wire         dma_data_mem_bwren90_o;
output wire         dma_data_mem_bwren91_o;
output wire         dma_data_mem_bwren92_o;
output wire         dma_data_mem_bwren93_o;
output wire         dma_data_mem_bwren94_o;
output wire         dma_data_mem_bwren95_o;
output wire         dma_data_mem_bwren96_o;
output wire         dma_data_mem_bwren97_o;
output wire         dma_data_mem_bwren98_o;
output wire         dma_data_mem_bwren99_o;
output wire         dma_data_mem_bwren100_o;
output wire         dma_data_mem_bwren101_o;
output wire         dma_data_mem_bwren102_o;
output wire         dma_data_mem_bwren103_o;
output wire         dma_data_mem_bwren104_o;
output wire         dma_data_mem_bwren105_o;
output wire         dma_data_mem_bwren106_o;
output wire         dma_data_mem_bwren107_o;
output wire         dma_data_mem_bwren108_o;
output wire         dma_data_mem_bwren109_o;
output wire         dma_data_mem_bwren110_o;
output wire         dma_data_mem_bwren111_o;


//bwmod
output wire [1:0]   dma_data_mem_bwmod00_o; //write mode
output wire [1:0]   dma_data_mem_bwmod01_o;
output wire [1:0]   dma_data_mem_bwmod02_o;
output wire [1:0]   dma_data_mem_bwmod03_o;
output wire [1:0]   dma_data_mem_bwmod04_o;
output wire [1:0]   dma_data_mem_bwmod05_o;
output wire [1:0]   dma_data_mem_bwmod06_o;
output wire [1:0]   dma_data_mem_bwmod07_o;
output wire [1:0]   dma_data_mem_bwmod08_o;
output wire [1:0]   dma_data_mem_bwmod09_o;
output wire [1:0]   dma_data_mem_bwmod10_o;
output wire [1:0]   dma_data_mem_bwmod11_o;
output wire [1:0]   dma_data_mem_bwmod12_o;
output wire [1:0]   dma_data_mem_bwmod13_o;
output wire [1:0]   dma_data_mem_bwmod14_o;
output wire [1:0]   dma_data_mem_bwmod15_o;
output wire [1:0]   dma_data_mem_bwmod16_o;
output wire [1:0]   dma_data_mem_bwmod17_o;
output wire [1:0]   dma_data_mem_bwmod18_o;
output wire [1:0]   dma_data_mem_bwmod19_o;
output wire [1:0]   dma_data_mem_bwmod20_o;
output wire [1:0]   dma_data_mem_bwmod21_o;
output wire [1:0]   dma_data_mem_bwmod22_o;
output wire [1:0]   dma_data_mem_bwmod23_o;
output wire [1:0]   dma_data_mem_bwmod24_o;
output wire [1:0]   dma_data_mem_bwmod25_o;
output wire [1:0]   dma_data_mem_bwmod26_o;
output wire [1:0]   dma_data_mem_bwmod27_o;
output wire [1:0]   dma_data_mem_bwmod28_o;
output wire [1:0]   dma_data_mem_bwmod29_o;
output wire [1:0]   dma_data_mem_bwmod30_o;
output wire [1:0]   dma_data_mem_bwmod31_o;
output wire [1:0]   dma_data_mem_bwmod32_o;
output wire [1:0]   dma_data_mem_bwmod33_o;
output wire [1:0]   dma_data_mem_bwmod34_o;
output wire [1:0]   dma_data_mem_bwmod35_o;
output wire [1:0]   dma_data_mem_bwmod36_o;
output wire [1:0]   dma_data_mem_bwmod37_o;
output wire [1:0]   dma_data_mem_bwmod38_o;
output wire [1:0]   dma_data_mem_bwmod39_o;




//bce
output wire         dma_data_mem_bce00_o; //bank enable signal
output wire         dma_data_mem_bce01_o;
output wire         dma_data_mem_bce02_o;
output wire         dma_data_mem_bce03_o;
output wire         dma_data_mem_bce04_o;
output wire         dma_data_mem_bce05_o;
output wire         dma_data_mem_bce06_o;
output wire         dma_data_mem_bce07_o;
output wire         dma_data_mem_bce08_o;
output wire         dma_data_mem_bce09_o;
output wire         dma_data_mem_bce10_o;
output wire         dma_data_mem_bce11_o;
output wire         dma_data_mem_bce12_o;
output wire         dma_data_mem_bce13_o;
output wire         dma_data_mem_bce14_o;
output wire         dma_data_mem_bce15_o;
output wire         dma_data_mem_bce16_o;
output wire         dma_data_mem_bce17_o;
output wire         dma_data_mem_bce18_o;
output wire         dma_data_mem_bce19_o;
output wire         dma_data_mem_bce20_o;
output wire         dma_data_mem_bce21_o;
output wire         dma_data_mem_bce22_o;
output wire         dma_data_mem_bce23_o;
output wire         dma_data_mem_bce24_o;
output wire         dma_data_mem_bce25_o;
output wire         dma_data_mem_bce26_o;
output wire         dma_data_mem_bce27_o;
output wire         dma_data_mem_bce28_o;
output wire         dma_data_mem_bce29_o;
output wire         dma_data_mem_bce30_o;
output wire         dma_data_mem_bce31_o;
output wire         dma_data_mem_bce32_o;
output wire         dma_data_mem_bce33_o;
output wire         dma_data_mem_bce34_o;
output wire         dma_data_mem_bce35_o;
output wire         dma_data_mem_bce36_o;
output wire         dma_data_mem_bce37_o;
output wire         dma_data_mem_bce38_o;
output wire         dma_data_mem_bce39_o;
output wire         dma_data_mem_bce40_o;
output wire         dma_data_mem_bce41_o;
output wire         dma_data_mem_bce42_o;
output wire         dma_data_mem_bce43_o;
output wire         dma_data_mem_bce44_o;
output wire         dma_data_mem_bce45_o;
output wire         dma_data_mem_bce46_o;
output wire         dma_data_mem_bce47_o;
output wire         dma_data_mem_bce48_o;
output wire         dma_data_mem_bce49_o;
output wire         dma_data_mem_bce50_o;
output wire         dma_data_mem_bce51_o;
output wire         dma_data_mem_bce52_o;
output wire         dma_data_mem_bce53_o;
output wire         dma_data_mem_bce54_o;
output wire         dma_data_mem_bce55_o;
output wire         dma_data_mem_bce56_o;
output wire         dma_data_mem_bce57_o;
output wire         dma_data_mem_bce58_o;
output wire         dma_data_mem_bce59_o;
output wire         dma_data_mem_bce60_o;
output wire         dma_data_mem_bce61_o;
output wire         dma_data_mem_bce62_o;
output wire         dma_data_mem_bce63_o;
output wire         dma_data_mem_bce80_o;
output wire         dma_data_mem_bce81_o;
output wire         dma_data_mem_bce82_o;
output wire         dma_data_mem_bce83_o;
output wire         dma_data_mem_bce84_o;
output wire         dma_data_mem_bce85_o;
output wire         dma_data_mem_bce86_o;
output wire         dma_data_mem_bce87_o;
output wire         dma_data_mem_bce88_o;
output wire         dma_data_mem_bce89_o;
output wire         dma_data_mem_bce90_o;
output wire         dma_data_mem_bce91_o;
output wire         dma_data_mem_bce92_o;
output wire         dma_data_mem_bce93_o;
output wire         dma_data_mem_bce94_o;
output wire         dma_data_mem_bce95_o;
output wire         dma_data_mem_bce96_o;
output wire         dma_data_mem_bce97_o;
output wire         dma_data_mem_bce98_o;
output wire         dma_data_mem_bce99_o;
output wire         dma_data_mem_bce100_o;
output wire         dma_data_mem_bce101_o;
output wire         dma_data_mem_bce102_o;
output wire         dma_data_mem_bce103_o;
output wire         dma_data_mem_bce104_o;
output wire         dma_data_mem_bce105_o;
output wire         dma_data_mem_bce106_o;
output wire         dma_data_mem_bce107_o;
output wire         dma_data_mem_bce108_o;
output wire         dma_data_mem_bce109_o;
output wire         dma_data_mem_bce110_o;
output wire         dma_data_mem_bce111_o;

//brvalid
input wire         dma_data_mem_brvalid80_i; //read valid signal
input wire         dma_data_mem_brvalid88_i;
input wire         dma_data_mem_brvalid96_i;
input wire         dma_data_mem_brvalid104_i;

//bwaddr
output wire [3:0]  dma_data_mem_bwaddr00_o; //write address
output wire [3:0]  dma_data_mem_bwaddr01_o;
output wire [3:0]  dma_data_mem_bwaddr02_o;
output wire [3:0]  dma_data_mem_bwaddr03_o;
output wire [3:0]  dma_data_mem_bwaddr04_o;
output wire [3:0]  dma_data_mem_bwaddr05_o;
output wire [3:0]  dma_data_mem_bwaddr06_o;
output wire [3:0]  dma_data_mem_bwaddr07_o;
output wire [3:0]  dma_data_mem_bwaddr08_o;
output wire [3:0]  dma_data_mem_bwaddr09_o;
output wire [3:0]  dma_data_mem_bwaddr10_o;
output wire [3:0]  dma_data_mem_bwaddr11_o;
output wire [3:0]  dma_data_mem_bwaddr12_o;
output wire [3:0]  dma_data_mem_bwaddr13_o;
output wire [3:0]  dma_data_mem_bwaddr14_o;
output wire [3:0]  dma_data_mem_bwaddr15_o;
output wire [3:0]  dma_data_mem_bwaddr16_o;
output wire [3:0]  dma_data_mem_bwaddr17_o;
output wire [3:0]  dma_data_mem_bwaddr18_o;
output wire [3:0]  dma_data_mem_bwaddr19_o;
output wire [3:0]  dma_data_mem_bwaddr20_o;
output wire [3:0]  dma_data_mem_bwaddr21_o;
output wire [3:0]  dma_data_mem_bwaddr22_o;
output wire [3:0]  dma_data_mem_bwaddr23_o;
output wire [3:0]  dma_data_mem_bwaddr24_o;
output wire [3:0]  dma_data_mem_bwaddr25_o;
output wire [3:0]  dma_data_mem_bwaddr26_o;
output wire [3:0]  dma_data_mem_bwaddr27_o;
output wire [3:0]  dma_data_mem_bwaddr28_o;
output wire [3:0]  dma_data_mem_bwaddr29_o;
output wire [3:0]  dma_data_mem_bwaddr30_o;
output wire [3:0]  dma_data_mem_bwaddr31_o;
output wire [3:0]  dma_data_mem_bwaddr32_o;
output wire [3:0]  dma_data_mem_bwaddr33_o;
output wire [3:0]  dma_data_mem_bwaddr34_o;
output wire [3:0]  dma_data_mem_bwaddr35_o;
output wire [3:0]  dma_data_mem_bwaddr36_o;
output wire [3:0]  dma_data_mem_bwaddr37_o;
output wire [3:0]  dma_data_mem_bwaddr38_o;
output wire [3:0]  dma_data_mem_bwaddr39_o;
output wire [3:0]  dma_data_mem_bwaddr40_o;
output wire [3:0]  dma_data_mem_bwaddr41_o;
output wire [3:0]  dma_data_mem_bwaddr42_o;
output wire [3:0]  dma_data_mem_bwaddr43_o;
output wire [3:0]  dma_data_mem_bwaddr44_o;
output wire [3:0]  dma_data_mem_bwaddr45_o;
output wire [3:0]  dma_data_mem_bwaddr46_o;
output wire [3:0]  dma_data_mem_bwaddr47_o;
output wire [3:0]  dma_data_mem_bwaddr48_o;
output wire [3:0]  dma_data_mem_bwaddr49_o;
output wire [3:0]  dma_data_mem_bwaddr50_o;
output wire [3:0]  dma_data_mem_bwaddr51_o;
output wire [3:0]  dma_data_mem_bwaddr52_o;
output wire [3:0]  dma_data_mem_bwaddr53_o;
output wire [3:0]  dma_data_mem_bwaddr54_o;
output wire [3:0]  dma_data_mem_bwaddr55_o;
output wire [3:0]  dma_data_mem_bwaddr56_o;
output wire [3:0]  dma_data_mem_bwaddr57_o;
output wire [3:0]  dma_data_mem_bwaddr58_o;
output wire [3:0]  dma_data_mem_bwaddr59_o;
output wire [3:0]  dma_data_mem_bwaddr60_o;
output wire [3:0]  dma_data_mem_bwaddr61_o;
output wire [3:0]  dma_data_mem_bwaddr62_o;
output wire [3:0]  dma_data_mem_bwaddr63_o;
output wire [3:0]  dma_data_mem_bwaddr96_o;
output wire [3:0]  dma_data_mem_bwaddr97_o;
output wire [3:0]  dma_data_mem_bwaddr98_o;
output wire [3:0]  dma_data_mem_bwaddr99_o;
output wire [3:0]  dma_data_mem_bwaddr100_o;
output wire [3:0]  dma_data_mem_bwaddr101_o;
output wire [3:0]  dma_data_mem_bwaddr102_o;
output wire [3:0]  dma_data_mem_bwaddr103_o;
output wire [3:0]  dma_data_mem_bwaddr104_o;
output wire [3:0]  dma_data_mem_bwaddr105_o;
output wire [3:0]  dma_data_mem_bwaddr106_o;
output wire [3:0]  dma_data_mem_bwaddr107_o;
output wire [3:0]  dma_data_mem_bwaddr108_o;
output wire [3:0]  dma_data_mem_bwaddr109_o;
output wire [3:0]  dma_data_mem_bwaddr110_o;
output wire [3:0]  dma_data_mem_bwaddr111_o;


//braddr
output wire [3:0]  dma_data_mem_braddr80_o;
output wire [3:0]  dma_data_mem_braddr81_o;
output wire [3:0]  dma_data_mem_braddr82_o;
output wire [3:0]  dma_data_mem_braddr83_o;
output wire [3:0]  dma_data_mem_braddr84_o;
output wire [3:0]  dma_data_mem_braddr85_o;
output wire [3:0]  dma_data_mem_braddr86_o;
output wire [3:0]  dma_data_mem_braddr87_o;
output wire [3:0]  dma_data_mem_braddr88_o;
output wire [3:0]  dma_data_mem_braddr89_o;
output wire [3:0]  dma_data_mem_braddr90_o;
output wire [3:0]  dma_data_mem_braddr91_o;
output wire [3:0]  dma_data_mem_braddr92_o;
output wire [3:0]  dma_data_mem_braddr93_o;
output wire [3:0]  dma_data_mem_braddr94_o;
output wire [3:0]  dma_data_mem_braddr95_o;
output wire [3:0]  dma_data_mem_braddr96_o;
output wire [3:0]  dma_data_mem_braddr97_o;
output wire [3:0]  dma_data_mem_braddr98_o;
output wire [3:0]  dma_data_mem_braddr99_o;
output wire [3:0]  dma_data_mem_braddr100_o;
output wire [3:0]  dma_data_mem_braddr101_o;
output wire [3:0]  dma_data_mem_braddr102_o;
output wire [3:0]  dma_data_mem_braddr103_o;
output wire [3:0]  dma_data_mem_braddr104_o;
output wire [3:0]  dma_data_mem_braddr105_o;
output wire [3:0]  dma_data_mem_braddr106_o;
output wire [3:0]  dma_data_mem_braddr107_o;
output wire [3:0]  dma_data_mem_braddr108_o;
output wire [3:0]  dma_data_mem_braddr109_o;
output wire [3:0]  dma_data_mem_braddr110_o;
output wire [3:0]  dma_data_mem_braddr111_o;


//bwdata
output wire [31:0] dma_data_mem_bwdata00_o; //write data
output wire [31:0] dma_data_mem_bwdata01_o;
output wire [31:0] dma_data_mem_bwdata02_o;
output wire [31:0] dma_data_mem_bwdata03_o;
output wire [31:0] dma_data_mem_bwdata04_o;
output wire [31:0] dma_data_mem_bwdata05_o;
output wire [31:0] dma_data_mem_bwdata06_o;
output wire [31:0] dma_data_mem_bwdata07_o;
output wire [31:0] dma_data_mem_bwdata08_o;
output wire [31:0] dma_data_mem_bwdata09_o;
output wire [31:0] dma_data_mem_bwdata10_o;
output wire [31:0] dma_data_mem_bwdata11_o;
output wire [31:0] dma_data_mem_bwdata12_o;
output wire [31:0] dma_data_mem_bwdata13_o;
output wire [31:0] dma_data_mem_bwdata14_o;
output wire [31:0] dma_data_mem_bwdata15_o;
output wire [31:0] dma_data_mem_bwdata16_o;
output wire [31:0] dma_data_mem_bwdata17_o;
output wire [31:0] dma_data_mem_bwdata18_o;
output wire [31:0] dma_data_mem_bwdata19_o;
output wire [31:0] dma_data_mem_bwdata20_o;
output wire [31:0] dma_data_mem_bwdata21_o;
output wire [31:0] dma_data_mem_bwdata22_o;
output wire [31:0] dma_data_mem_bwdata23_o;
output wire [31:0] dma_data_mem_bwdata24_o;
output wire [31:0] dma_data_mem_bwdata25_o;
output wire [31:0] dma_data_mem_bwdata26_o;
output wire [31:0] dma_data_mem_bwdata27_o;
output wire [31:0] dma_data_mem_bwdata28_o;
output wire [31:0] dma_data_mem_bwdata29_o;
output wire [31:0] dma_data_mem_bwdata30_o;
output wire [31:0] dma_data_mem_bwdata31_o;   
output wire [63:0] dma_data_mem_bwdata32_o;
output wire [63:0] dma_data_mem_bwdata33_o;
output wire [63:0] dma_data_mem_bwdata34_o;
output wire [63:0] dma_data_mem_bwdata35_o;
output wire [63:0] dma_data_mem_bwdata36_o;
output wire [63:0] dma_data_mem_bwdata37_o;
output wire [63:0] dma_data_mem_bwdata38_o;
output wire [63:0] dma_data_mem_bwdata39_o;
output wire [31:0] dma_data_mem_bwdata40_o;
output wire [31:0] dma_data_mem_bwdata41_o;
output wire [31:0] dma_data_mem_bwdata42_o;
output wire [31:0] dma_data_mem_bwdata43_o;
output wire [31:0] dma_data_mem_bwdata44_o;
output wire [31:0] dma_data_mem_bwdata45_o;
output wire [31:0] dma_data_mem_bwdata46_o;
output wire [31:0] dma_data_mem_bwdata47_o;
output wire [31:0] dma_data_mem_bwdata48_o;
output wire [31:0] dma_data_mem_bwdata49_o;
output wire [31:0] dma_data_mem_bwdata50_o;
output wire [31:0] dma_data_mem_bwdata51_o;
output wire [31:0] dma_data_mem_bwdata52_o;
output wire [31:0] dma_data_mem_bwdata53_o;
output wire [31:0] dma_data_mem_bwdata54_o;
output wire [31:0] dma_data_mem_bwdata55_o;
output wire [31:0] dma_data_mem_bwdata56_o;
output wire [31:0] dma_data_mem_bwdata57_o;
output wire [31:0] dma_data_mem_bwdata58_o;
output wire [31:0] dma_data_mem_bwdata59_o;
output wire [31:0] dma_data_mem_bwdata60_o;
output wire [31:0] dma_data_mem_bwdata61_o;
output wire [31:0] dma_data_mem_bwdata62_o;
output wire [31:0] dma_data_mem_bwdata63_o;
output wire [31:0] dma_data_mem_bwdata96_o;
output wire [31:0] dma_data_mem_bwdata97_o;
output wire [31:0] dma_data_mem_bwdata98_o;
output wire [31:0] dma_data_mem_bwdata99_o;
output wire [31:0] dma_data_mem_bwdata100_o;
output wire [31:0] dma_data_mem_bwdata101_o;
output wire [31:0] dma_data_mem_bwdata102_o;
output wire [31:0] dma_data_mem_bwdata103_o;
output wire [31:0] dma_data_mem_bwdata104_o;
output wire [31:0] dma_data_mem_bwdata105_o;
output wire [31:0] dma_data_mem_bwdata106_o;
output wire [31:0] dma_data_mem_bwdata107_o;
output wire [31:0] dma_data_mem_bwdata108_o;
output wire [31:0] dma_data_mem_bwdata109_o;
output wire [31:0] dma_data_mem_bwdata110_o;
output wire [31:0] dma_data_mem_bwdata111_o;


//brdata
input wire [31:0] dma_data_mem_brdata80_i;
input wire [31:0] dma_data_mem_brdata81_i;
input wire [31:0] dma_data_mem_brdata82_i;
input wire [31:0] dma_data_mem_brdata83_i;
input wire [31:0] dma_data_mem_brdata84_i;
input wire [31:0] dma_data_mem_brdata85_i;
input wire [31:0] dma_data_mem_brdata86_i;
input wire [31:0] dma_data_mem_brdata87_i;
input wire [31:0] dma_data_mem_brdata88_i;
input wire [31:0] dma_data_mem_brdata89_i;
input wire [31:0] dma_data_mem_brdata90_i;
input wire [31:0] dma_data_mem_brdata91_i;
input wire [31:0] dma_data_mem_brdata92_i;
input wire [31:0] dma_data_mem_brdata93_i;
input wire [31:0] dma_data_mem_brdata94_i;
input wire [31:0] dma_data_mem_brdata95_i;
input wire [31:0] dma_data_mem_brdata96_i;
input wire [31:0] dma_data_mem_brdata97_i;
input wire [31:0] dma_data_mem_brdata98_i;
input wire [31:0] dma_data_mem_brdata99_i;
input wire [31:0] dma_data_mem_brdata100_i;
input wire [31:0] dma_data_mem_brdata101_i;
input wire [31:0] dma_data_mem_brdata102_i;
input wire [31:0] dma_data_mem_brdata103_i;
input wire [31:0] dma_data_mem_brdata104_i;
input wire [31:0] dma_data_mem_brdata105_i;
input wire [31:0] dma_data_mem_brdata106_i;
input wire [31:0] dma_data_mem_brdata107_i;
input wire [31:0] dma_data_mem_brdata108_i;
input wire [31:0] dma_data_mem_brdata109_i;
input wire [31:0] dma_data_mem_brdata110_i;
input wire [31:0] dma_data_mem_brdata111_i;


//to sram
//bwren
reg          dma_data_mem_bwren00; //write enable signal
reg          dma_data_mem_bwren01;
reg          dma_data_mem_bwren02;
reg          dma_data_mem_bwren03;
reg          dma_data_mem_bwren04;
reg          dma_data_mem_bwren05;
reg          dma_data_mem_bwren06;
reg          dma_data_mem_bwren07;
reg          dma_data_mem_bwren08;
reg          dma_data_mem_bwren09;
reg          dma_data_mem_bwren10;
reg          dma_data_mem_bwren11;
reg          dma_data_mem_bwren12;
reg          dma_data_mem_bwren13;
reg          dma_data_mem_bwren14;
reg          dma_data_mem_bwren15;
reg          dma_data_mem_bwren16;
reg          dma_data_mem_bwren17;
reg          dma_data_mem_bwren18;
reg          dma_data_mem_bwren19;
reg          dma_data_mem_bwren20;
reg          dma_data_mem_bwren21;
reg          dma_data_mem_bwren22;
reg          dma_data_mem_bwren23;
reg          dma_data_mem_bwren24;
reg          dma_data_mem_bwren25;
reg          dma_data_mem_bwren26;
reg          dma_data_mem_bwren27;
reg          dma_data_mem_bwren28;
reg          dma_data_mem_bwren29;
reg          dma_data_mem_bwren30;
reg          dma_data_mem_bwren31;
reg          dma_data_mem_bwren32;
reg          dma_data_mem_bwren33;
reg          dma_data_mem_bwren34;
reg          dma_data_mem_bwren35;
reg          dma_data_mem_bwren36;
reg          dma_data_mem_bwren37;
reg          dma_data_mem_bwren38;
reg          dma_data_mem_bwren39;
reg          dma_data_mem_bwren40;
reg          dma_data_mem_bwren41;
reg          dma_data_mem_bwren42;
reg          dma_data_mem_bwren43;
reg          dma_data_mem_bwren44;
reg          dma_data_mem_bwren45;
reg          dma_data_mem_bwren46;
reg          dma_data_mem_bwren47;
reg          dma_data_mem_bwren48;
reg          dma_data_mem_bwren49;
reg          dma_data_mem_bwren50;
reg          dma_data_mem_bwren51;
reg          dma_data_mem_bwren52;
reg          dma_data_mem_bwren53;
reg          dma_data_mem_bwren54;
reg          dma_data_mem_bwren55;
reg          dma_data_mem_bwren56;
reg          dma_data_mem_bwren57;
reg          dma_data_mem_bwren58;
reg          dma_data_mem_bwren59;
reg          dma_data_mem_bwren60;
reg          dma_data_mem_bwren61;
reg          dma_data_mem_bwren62;
reg          dma_data_mem_bwren63;
reg          dma_data_mem_bwren80;
reg          dma_data_mem_bwren81;
reg          dma_data_mem_bwren82;
reg          dma_data_mem_bwren83;
reg          dma_data_mem_bwren84;
reg          dma_data_mem_bwren85;
reg          dma_data_mem_bwren86;
reg          dma_data_mem_bwren87;
reg          dma_data_mem_bwren88;
reg          dma_data_mem_bwren89;
reg          dma_data_mem_bwren90;
reg          dma_data_mem_bwren91;
reg          dma_data_mem_bwren92;
reg          dma_data_mem_bwren93;
reg          dma_data_mem_bwren94;
reg          dma_data_mem_bwren95;
reg          dma_data_mem_bwren96;
reg          dma_data_mem_bwren97;
reg          dma_data_mem_bwren98;
reg          dma_data_mem_bwren99;
reg          dma_data_mem_bwren100;
reg          dma_data_mem_bwren101;
reg          dma_data_mem_bwren102;
reg          dma_data_mem_bwren103;
reg          dma_data_mem_bwren104;
reg          dma_data_mem_bwren105;
reg          dma_data_mem_bwren106;
reg          dma_data_mem_bwren107;
reg          dma_data_mem_bwren108;
reg          dma_data_mem_bwren109;
reg          dma_data_mem_bwren110;
reg          dma_data_mem_bwren111;

//bwmod
reg  [1:0]   dma_data_mem_bwmod00; //write mode
reg  [1:0]   dma_data_mem_bwmod01;
reg  [1:0]   dma_data_mem_bwmod02;
reg  [1:0]   dma_data_mem_bwmod03;
reg  [1:0]   dma_data_mem_bwmod04;
reg  [1:0]   dma_data_mem_bwmod05;
reg  [1:0]   dma_data_mem_bwmod06;
reg  [1:0]   dma_data_mem_bwmod07;
reg  [1:0]   dma_data_mem_bwmod08;
reg  [1:0]   dma_data_mem_bwmod09;
reg  [1:0]   dma_data_mem_bwmod10;
reg  [1:0]   dma_data_mem_bwmod11;
reg  [1:0]   dma_data_mem_bwmod12;
reg  [1:0]   dma_data_mem_bwmod13;
reg  [1:0]   dma_data_mem_bwmod14;
reg  [1:0]   dma_data_mem_bwmod15;
reg  [1:0]   dma_data_mem_bwmod16;
reg  [1:0]   dma_data_mem_bwmod17;
reg  [1:0]   dma_data_mem_bwmod18;
reg  [1:0]   dma_data_mem_bwmod19;
reg  [1:0]   dma_data_mem_bwmod20;
reg  [1:0]   dma_data_mem_bwmod21;
reg  [1:0]   dma_data_mem_bwmod22;
reg  [1:0]   dma_data_mem_bwmod23;
reg  [1:0]   dma_data_mem_bwmod24;
reg  [1:0]   dma_data_mem_bwmod25;
reg  [1:0]   dma_data_mem_bwmod26;
reg  [1:0]   dma_data_mem_bwmod27;
reg  [1:0]   dma_data_mem_bwmod28;
reg  [1:0]   dma_data_mem_bwmod29;
reg  [1:0]   dma_data_mem_bwmod30;
reg  [1:0]   dma_data_mem_bwmod31;
reg  [1:0]   dma_data_mem_bwmod32;
reg  [1:0]   dma_data_mem_bwmod33;
reg  [1:0]   dma_data_mem_bwmod34;
reg  [1:0]   dma_data_mem_bwmod35;
reg  [1:0]   dma_data_mem_bwmod36;
reg  [1:0]   dma_data_mem_bwmod37;
reg  [1:0]   dma_data_mem_bwmod38;
reg  [1:0]   dma_data_mem_bwmod39;



//bce
reg          dma_data_mem_bce00; //bank enable signal
reg          dma_data_mem_bce01;
reg          dma_data_mem_bce02;
reg          dma_data_mem_bce03;
reg          dma_data_mem_bce04;
reg          dma_data_mem_bce05;
reg          dma_data_mem_bce06;
reg          dma_data_mem_bce07;
reg          dma_data_mem_bce08;
reg          dma_data_mem_bce09;
reg          dma_data_mem_bce10;
reg          dma_data_mem_bce11;
reg          dma_data_mem_bce12;
reg          dma_data_mem_bce13;
reg          dma_data_mem_bce14;
reg          dma_data_mem_bce15;
reg          dma_data_mem_bce16;
reg          dma_data_mem_bce17;
reg          dma_data_mem_bce18;
reg          dma_data_mem_bce19;
reg          dma_data_mem_bce20;
reg          dma_data_mem_bce21;
reg          dma_data_mem_bce22;
reg          dma_data_mem_bce23;
reg          dma_data_mem_bce24;
reg          dma_data_mem_bce25;
reg          dma_data_mem_bce26;
reg          dma_data_mem_bce27;
reg          dma_data_mem_bce28;
reg          dma_data_mem_bce29;
reg          dma_data_mem_bce30;
reg          dma_data_mem_bce31;
reg          dma_data_mem_bce32;
reg          dma_data_mem_bce33;
reg          dma_data_mem_bce34;
reg          dma_data_mem_bce35;
reg          dma_data_mem_bce36;
reg          dma_data_mem_bce37;
reg          dma_data_mem_bce38;
reg          dma_data_mem_bce39;
reg          dma_data_mem_bce40;
reg          dma_data_mem_bce41;
reg          dma_data_mem_bce42;
reg          dma_data_mem_bce43;
reg          dma_data_mem_bce44;
reg          dma_data_mem_bce45;
reg          dma_data_mem_bce46;
reg          dma_data_mem_bce47;
reg          dma_data_mem_bce48;
reg          dma_data_mem_bce49;
reg          dma_data_mem_bce50;
reg          dma_data_mem_bce51;
reg          dma_data_mem_bce52;
reg          dma_data_mem_bce53;
reg          dma_data_mem_bce54;
reg          dma_data_mem_bce55;
reg          dma_data_mem_bce56;
reg          dma_data_mem_bce57;
reg          dma_data_mem_bce58;
reg          dma_data_mem_bce59;
reg          dma_data_mem_bce60;
reg          dma_data_mem_bce61;
reg          dma_data_mem_bce62;
reg          dma_data_mem_bce63;
reg          dma_data_mem_bce80;
reg          dma_data_mem_bce81;
reg          dma_data_mem_bce82;
reg          dma_data_mem_bce83;
reg          dma_data_mem_bce84;
reg          dma_data_mem_bce85;
reg          dma_data_mem_bce86;
reg          dma_data_mem_bce87;
reg          dma_data_mem_bce88;
reg          dma_data_mem_bce89;
reg          dma_data_mem_bce90;
reg          dma_data_mem_bce91;
reg          dma_data_mem_bce92;
reg          dma_data_mem_bce93;
reg          dma_data_mem_bce94;
reg          dma_data_mem_bce95;
reg          dma_data_mem_bce96;
reg          dma_data_mem_bce97;
reg          dma_data_mem_bce98;
reg          dma_data_mem_bce99;
reg          dma_data_mem_bce100;
reg          dma_data_mem_bce101;
reg          dma_data_mem_bce102;
reg          dma_data_mem_bce103;
reg          dma_data_mem_bce104;
reg          dma_data_mem_bce105;
reg          dma_data_mem_bce106;
reg          dma_data_mem_bce107;
reg          dma_data_mem_bce108;
reg          dma_data_mem_bce109;
reg          dma_data_mem_bce110;
reg          dma_data_mem_bce111;

//brvalid
// reg         dma_data_mem_brvalid80; //read valid signal
// reg         dma_data_mem_brvalid88;
// reg         dma_data_mem_brvalid96;
// reg         dma_data_mem_brvalid104;

//bwaddr
reg  [3:0]  dma_data_mem_bwaddr00; //write address
reg  [3:0]  dma_data_mem_bwaddr01;
reg  [3:0]  dma_data_mem_bwaddr02;
reg  [3:0]  dma_data_mem_bwaddr03;
reg  [3:0]  dma_data_mem_bwaddr04;
reg  [3:0]  dma_data_mem_bwaddr05;
reg  [3:0]  dma_data_mem_bwaddr06;
reg  [3:0]  dma_data_mem_bwaddr07;
reg  [3:0]  dma_data_mem_bwaddr08;
reg  [3:0]  dma_data_mem_bwaddr09;
reg  [3:0]  dma_data_mem_bwaddr10;
reg  [3:0]  dma_data_mem_bwaddr11;
reg  [3:0]  dma_data_mem_bwaddr12;
reg  [3:0]  dma_data_mem_bwaddr13;
reg  [3:0]  dma_data_mem_bwaddr14;
reg  [3:0]  dma_data_mem_bwaddr15;
reg  [3:0]  dma_data_mem_bwaddr16;
reg  [3:0]  dma_data_mem_bwaddr17;
reg  [3:0]  dma_data_mem_bwaddr18;
reg  [3:0]  dma_data_mem_bwaddr19;
reg  [3:0]  dma_data_mem_bwaddr20;
reg  [3:0]  dma_data_mem_bwaddr21;
reg  [3:0]  dma_data_mem_bwaddr22;
reg  [3:0]  dma_data_mem_bwaddr23;
reg  [3:0]  dma_data_mem_bwaddr24;
reg  [3:0]  dma_data_mem_bwaddr25;
reg  [3:0]  dma_data_mem_bwaddr26;
reg  [3:0]  dma_data_mem_bwaddr27;
reg  [3:0]  dma_data_mem_bwaddr28;
reg  [3:0]  dma_data_mem_bwaddr29;
reg  [3:0]  dma_data_mem_bwaddr30;
reg  [3:0]  dma_data_mem_bwaddr31;
reg  [3:0]  dma_data_mem_bwaddr32;
reg  [3:0]  dma_data_mem_bwaddr33;
reg  [3:0]  dma_data_mem_bwaddr34;
reg  [3:0]  dma_data_mem_bwaddr35;
reg  [3:0]  dma_data_mem_bwaddr36;
reg  [3:0]  dma_data_mem_bwaddr37;
reg  [3:0]  dma_data_mem_bwaddr38;
reg  [3:0]  dma_data_mem_bwaddr39;
reg  [3:0]  dma_data_mem_bwaddr40;
reg  [3:0]  dma_data_mem_bwaddr41;
reg  [3:0]  dma_data_mem_bwaddr42;
reg  [3:0]  dma_data_mem_bwaddr43;
reg  [3:0]  dma_data_mem_bwaddr44;
reg  [3:0]  dma_data_mem_bwaddr45;
reg  [3:0]  dma_data_mem_bwaddr46;
reg  [3:0]  dma_data_mem_bwaddr47;
reg  [3:0]  dma_data_mem_bwaddr48;
reg  [3:0]  dma_data_mem_bwaddr49;
reg  [3:0]  dma_data_mem_bwaddr50;
reg  [3:0]  dma_data_mem_bwaddr51;
reg  [3:0]  dma_data_mem_bwaddr52;
reg  [3:0]  dma_data_mem_bwaddr53;
reg  [3:0]  dma_data_mem_bwaddr54;
reg  [3:0]  dma_data_mem_bwaddr55;
reg  [3:0]  dma_data_mem_bwaddr56;
reg  [3:0]  dma_data_mem_bwaddr57;
reg  [3:0]  dma_data_mem_bwaddr58;
reg  [3:0]  dma_data_mem_bwaddr59;
reg  [3:0]  dma_data_mem_bwaddr60;
reg  [3:0]  dma_data_mem_bwaddr61;
reg  [3:0]  dma_data_mem_bwaddr62;
reg  [3:0]  dma_data_mem_bwaddr63;
reg  [3:0]  dma_data_mem_bwaddr96;
reg  [3:0]  dma_data_mem_bwaddr97;
reg  [3:0]  dma_data_mem_bwaddr98;
reg  [3:0]  dma_data_mem_bwaddr99;
reg  [3:0]  dma_data_mem_bwaddr100;
reg  [3:0]  dma_data_mem_bwaddr101;
reg  [3:0]  dma_data_mem_bwaddr102;
reg  [3:0]  dma_data_mem_bwaddr103;
reg  [3:0]  dma_data_mem_bwaddr104;
reg  [3:0]  dma_data_mem_bwaddr105;
reg  [3:0]  dma_data_mem_bwaddr106;
reg  [3:0]  dma_data_mem_bwaddr107;
reg  [3:0]  dma_data_mem_bwaddr108;
reg  [3:0]  dma_data_mem_bwaddr109;
reg  [3:0]  dma_data_mem_bwaddr110;
reg  [3:0]  dma_data_mem_bwaddr111;


//braddr
reg  [3:0]   dma_data_mem_braddr80;
reg  [3:0]   dma_data_mem_braddr81;
reg  [3:0]   dma_data_mem_braddr82;
reg  [3:0]   dma_data_mem_braddr83;
reg  [3:0]   dma_data_mem_braddr84;
reg  [3:0]   dma_data_mem_braddr85;
reg  [3:0]   dma_data_mem_braddr86;
reg  [3:0]   dma_data_mem_braddr87;
reg  [3:0]   dma_data_mem_braddr88;
reg  [3:0]   dma_data_mem_braddr89;
reg  [3:0]   dma_data_mem_braddr90;
reg  [3:0]   dma_data_mem_braddr91;
reg  [3:0]   dma_data_mem_braddr92;
reg  [3:0]   dma_data_mem_braddr93;
reg  [3:0]   dma_data_mem_braddr94;
reg  [3:0]   dma_data_mem_braddr95;
reg  [3:0]   dma_data_mem_braddr96;
reg  [3:0]   dma_data_mem_braddr97;
reg  [3:0]   dma_data_mem_braddr98;
reg  [3:0]   dma_data_mem_braddr99;
reg  [3:0]   dma_data_mem_braddr100;
reg  [3:0]   dma_data_mem_braddr101;
reg  [3:0]   dma_data_mem_braddr102;
reg  [3:0]   dma_data_mem_braddr103;
reg  [3:0]   dma_data_mem_braddr104;
reg  [3:0]   dma_data_mem_braddr105;
reg  [3:0]   dma_data_mem_braddr106;
reg  [3:0]   dma_data_mem_braddr107;
reg  [3:0]   dma_data_mem_braddr108;
reg  [3:0]   dma_data_mem_braddr109;
reg  [3:0]   dma_data_mem_braddr110;
reg  [3:0]   dma_data_mem_braddr111;


//bwdata
reg  [31:0] dma_data_mem_bwdata00; //write data
reg  [31:0] dma_data_mem_bwdata01;
reg  [31:0] dma_data_mem_bwdata02;
reg  [31:0] dma_data_mem_bwdata03;
reg  [31:0] dma_data_mem_bwdata04;
reg  [31:0] dma_data_mem_bwdata05;
reg  [31:0] dma_data_mem_bwdata06;
reg  [31:0] dma_data_mem_bwdata07;
reg  [31:0] dma_data_mem_bwdata08;
reg  [31:0] dma_data_mem_bwdata09;
reg  [31:0] dma_data_mem_bwdata10;
reg  [31:0] dma_data_mem_bwdata11;
reg  [31:0] dma_data_mem_bwdata12;
reg  [31:0] dma_data_mem_bwdata13;
reg  [31:0] dma_data_mem_bwdata14;
reg  [31:0] dma_data_mem_bwdata15;
reg  [31:0] dma_data_mem_bwdata16;
reg  [31:0] dma_data_mem_bwdata17;
reg  [31:0] dma_data_mem_bwdata18;
reg  [31:0] dma_data_mem_bwdata19;
reg  [31:0] dma_data_mem_bwdata20;
reg  [31:0] dma_data_mem_bwdata21;
reg  [31:0] dma_data_mem_bwdata22;
reg  [31:0] dma_data_mem_bwdata23;
reg  [31:0] dma_data_mem_bwdata24;
reg  [31:0] dma_data_mem_bwdata25;
reg  [31:0] dma_data_mem_bwdata26;
reg  [31:0] dma_data_mem_bwdata27;
reg  [31:0] dma_data_mem_bwdata28;
reg  [31:0] dma_data_mem_bwdata29;
reg  [31:0] dma_data_mem_bwdata30;
reg  [31:0] dma_data_mem_bwdata31;   
reg  [63:0] dma_data_mem_bwdata32;
reg  [63:0] dma_data_mem_bwdata33;
reg  [63:0] dma_data_mem_bwdata34;
reg  [63:0] dma_data_mem_bwdata35;
reg  [63:0] dma_data_mem_bwdata36;
reg  [63:0] dma_data_mem_bwdata37;
reg  [63:0] dma_data_mem_bwdata38;
reg  [63:0] dma_data_mem_bwdata39;
reg  [31:0] dma_data_mem_bwdata40;
reg  [31:0] dma_data_mem_bwdata41;
reg  [31:0] dma_data_mem_bwdata42;
reg  [31:0] dma_data_mem_bwdata43;
reg  [31:0] dma_data_mem_bwdata44;
reg  [31:0] dma_data_mem_bwdata45;
reg  [31:0] dma_data_mem_bwdata46;
reg  [31:0] dma_data_mem_bwdata47;
reg  [31:0] dma_data_mem_bwdata48;
reg  [31:0] dma_data_mem_bwdata49;
reg  [31:0] dma_data_mem_bwdata50;
reg  [31:0] dma_data_mem_bwdata51;
reg  [31:0] dma_data_mem_bwdata52;
reg  [31:0] dma_data_mem_bwdata53;
reg  [31:0] dma_data_mem_bwdata54;
reg  [31:0] dma_data_mem_bwdata55;
reg  [31:0] dma_data_mem_bwdata56;
reg  [31:0] dma_data_mem_bwdata57;
reg  [31:0] dma_data_mem_bwdata58;
reg  [31:0] dma_data_mem_bwdata59;
reg  [31:0] dma_data_mem_bwdata60;
reg  [31:0] dma_data_mem_bwdata61;
reg  [31:0] dma_data_mem_bwdata62;
reg  [31:0] dma_data_mem_bwdata63;
reg  [31:0] dma_data_mem_bwdata96;
reg  [31:0] dma_data_mem_bwdata97;
reg  [31:0] dma_data_mem_bwdata98;
reg  [31:0] dma_data_mem_bwdata99;
reg  [31:0] dma_data_mem_bwdata100;
reg  [31:0] dma_data_mem_bwdata101;
reg  [31:0] dma_data_mem_bwdata102;
reg  [31:0] dma_data_mem_bwdata103;
reg  [31:0] dma_data_mem_bwdata104;
reg  [31:0] dma_data_mem_bwdata105;
reg  [31:0] dma_data_mem_bwdata106;
reg  [31:0] dma_data_mem_bwdata107;
reg  [31:0] dma_data_mem_bwdata108;
reg  [31:0] dma_data_mem_bwdata109;
reg  [31:0] dma_data_mem_bwdata110;
reg  [31:0] dma_data_mem_bwdata111;





//REG
//from dma
//src1_32
reg         src1_32_start_i;
reg [1:0]   src1_32_pingpang_i;
reg         src1_32_dma_trans_valid_i;
reg [255:0] src1_32_data_i;
// reg [1:0]   src1_32_array_i;
// src1_16
reg         src1_16_start_i;
reg [1:0]   src1_16_pingpang_i;
reg         src1_16_dma_trans_valid_i;
reg [255:0] src1_16_data_i;
reg [1:0]   src1_16_array_i;
// src1_8
reg         src1_8_start_i;
reg [1:0]   src1_8_pingpang_i;
reg         src1_8_dma_trans_valid_i;
reg [255:0] src1_8_data_i;
reg [1:0]   src1_8_array_i;
// src1_4
reg         src1_4_start_i;
reg [1:0]   src1_4_pingpang_i;
reg         src1_4_dma_trans_valid_i;
reg [255:0] src1_4_data_i;
reg [1:0]   src1_4_array_i;
// src2
reg         src2_start_i;
reg [1:0]   src2_pingpang;
reg         src2_dma_trans_valid_i;
reg [255:0] src2_data_i;
reg [1:0]   src2_array_i;
reg [1:0]   src2_prec_i;
// src2_sparse
reg         src2_sparse_start_i;
reg [1:0]   src2_sparse_pingpang;
reg         src2_sparse_dma_trans_valid_i;
reg [255:0] src2_sparse_data_i;
reg [1:0]   src2_sparse_array_i;
// src3
reg         src3_start_i;
reg [1:0]   src3_pingpang;
reg         src3_dma_trans_valid_i;
reg [255:0] src3_data_i;
reg [1:0]   src3_array_i;
reg [1:0]   src3_prec_i;

//WIRE
//src1_32
wire         src1_32_finish_o;
wire         src1_32_bwren00; //write enable signal
wire         src1_32_bwren01;
wire         src1_32_bwren02;
wire         src1_32_bwren03;
wire         src1_32_bwren04;
wire         src1_32_bwren05;
wire         src1_32_bwren06;
wire         src1_32_bwren07;
wire         src1_32_bwren08;
wire         src1_32_bwren09;
wire         src1_32_bwren10;
wire         src1_32_bwren11;
wire         src1_32_bwren12;
wire         src1_32_bwren13;
wire         src1_32_bwren14;
wire         src1_32_bwren15;
wire         src1_32_bwren16;
wire         src1_32_bwren17;
wire         src1_32_bwren18;
wire         src1_32_bwren19;
wire         src1_32_bwren20;
wire         src1_32_bwren21;
wire         src1_32_bwren22;
wire         src1_32_bwren23;
wire         src1_32_bwren24;
wire         src1_32_bwren25;
wire         src1_32_bwren26;
wire         src1_32_bwren27;
wire         src1_32_bwren28;
wire         src1_32_bwren29;
wire         src1_32_bwren30;
wire         src1_32_bwren31;
wire [1:0]   src1_32_bwmod00;
wire [1:0]   src1_32_bwmod01;
wire [1:0]   src1_32_bwmod02;
wire [1:0]   src1_32_bwmod03;
wire [1:0]   src1_32_bwmod04;
wire [1:0]   src1_32_bwmod05;
wire [1:0]   src1_32_bwmod06;
wire [1:0]   src1_32_bwmod07;
wire [1:0]   src1_32_bwmod08;
wire [1:0]   src1_32_bwmod09;
wire [1:0]   src1_32_bwmod10;
wire [1:0]   src1_32_bwmod11;
wire [1:0]   src1_32_bwmod12;
wire [1:0]   src1_32_bwmod13;
wire [1:0]   src1_32_bwmod14;
wire [1:0]   src1_32_bwmod15;
wire [1:0]   src1_32_bwmod16;
wire [1:0]   src1_32_bwmod17;
wire [1:0]   src1_32_bwmod18;
wire [1:0]   src1_32_bwmod19;
wire [1:0]   src1_32_bwmod20;
wire [1:0]   src1_32_bwmod21;
wire [1:0]   src1_32_bwmod22;
wire [1:0]   src1_32_bwmod23;
wire [1:0]   src1_32_bwmod24;
wire [1:0]   src1_32_bwmod25;
wire [1:0]   src1_32_bwmod26;
wire [1:0]   src1_32_bwmod27;
wire [1:0]   src1_32_bwmod28;
wire [1:0]   src1_32_bwmod29;
wire [1:0]   src1_32_bwmod30;
wire [1:0]   src1_32_bwmod31;
wire         src1_32_bce00; //bank enable signal
wire         src1_32_bce01;
wire         src1_32_bce02;
wire         src1_32_bce03;
wire         src1_32_bce04;
wire         src1_32_bce05;
wire         src1_32_bce06;
wire         src1_32_bce07;
wire         src1_32_bce08;
wire         src1_32_bce09;
wire         src1_32_bce10;
wire         src1_32_bce11;
wire         src1_32_bce12;
wire         src1_32_bce13;
wire         src1_32_bce14;
wire         src1_32_bce15;
wire         src1_32_bce16;
wire         src1_32_bce17;
wire         src1_32_bce18;
wire         src1_32_bce19;
wire         src1_32_bce20;
wire         src1_32_bce21;
wire         src1_32_bce22;
wire         src1_32_bce23;
wire         src1_32_bce24;
wire         src1_32_bce25;
wire         src1_32_bce26;
wire         src1_32_bce27;
wire         src1_32_bce28;
wire         src1_32_bce29;
wire         src1_32_bce30;
wire         src1_32_bce31;
wire [3:0]   src1_32_bwaddr00; //write address
wire [3:0]   src1_32_bwaddr01;
wire [3:0]   src1_32_bwaddr02;
wire [3:0]   src1_32_bwaddr03;
wire [3:0]   src1_32_bwaddr04;
wire [3:0]   src1_32_bwaddr05;
wire [3:0]   src1_32_bwaddr06;
wire [3:0]   src1_32_bwaddr07;
wire [3:0]   src1_32_bwaddr08;
wire [3:0]   src1_32_bwaddr09;
wire [3:0]   src1_32_bwaddr10;
wire [3:0]   src1_32_bwaddr11;
wire [3:0]   src1_32_bwaddr12;
wire [3:0]   src1_32_bwaddr13;
wire [3:0]   src1_32_bwaddr14;
wire [3:0]   src1_32_bwaddr15;
wire [3:0]   src1_32_bwaddr16;
wire [3:0]   src1_32_bwaddr17;
wire [3:0]   src1_32_bwaddr18;
wire [3:0]   src1_32_bwaddr19;
wire [3:0]   src1_32_bwaddr20;
wire [3:0]   src1_32_bwaddr21;
wire [3:0]   src1_32_bwaddr22;
wire [3:0]   src1_32_bwaddr23;
wire [3:0]   src1_32_bwaddr24;
wire [3:0]   src1_32_bwaddr25;
wire [3:0]   src1_32_bwaddr26;
wire [3:0]   src1_32_bwaddr27;
wire [3:0]   src1_32_bwaddr28;
wire [3:0]   src1_32_bwaddr29;
wire [3:0]   src1_32_bwaddr30;
wire [3:0]   src1_32_bwaddr31;
wire [31:0]  src1_32_bwdata00; //write data
wire [31:0]  src1_32_bwdata01;
wire [31:0]  src1_32_bwdata02;
wire [31:0]  src1_32_bwdata03;
wire [31:0]  src1_32_bwdata04;
wire [31:0]  src1_32_bwdata05;
wire [31:0]  src1_32_bwdata06;
wire [31:0]  src1_32_bwdata07;
wire [31:0]  src1_32_bwdata08;
wire [31:0]  src1_32_bwdata09;
wire [31:0]  src1_32_bwdata10;
wire [31:0]  src1_32_bwdata11;
wire [31:0]  src1_32_bwdata12;
wire [31:0]  src1_32_bwdata13;
wire [31:0]  src1_32_bwdata14;
wire [31:0]  src1_32_bwdata15;
wire [31:0]  src1_32_bwdata16;
wire [31:0]  src1_32_bwdata17;
wire [31:0]  src1_32_bwdata18;
wire [31:0]  src1_32_bwdata19;
wire [31:0]  src1_32_bwdata20;
wire [31:0]  src1_32_bwdata21;
wire [31:0]  src1_32_bwdata22;
wire [31:0]  src1_32_bwdata23;
wire [31:0]  src1_32_bwdata24;
wire [31:0]  src1_32_bwdata25;
wire [31:0]  src1_32_bwdata26;
wire [31:0]  src1_32_bwdata27;
wire [31:0]  src1_32_bwdata28;
wire [31:0]  src1_32_bwdata29;
wire [31:0]  src1_32_bwdata30;
wire [31:0]  src1_32_bwdata31;
//src1_16
wire         src1_16_finish_o;
wire         src1_16_bwren00; //write enable signal
wire         src1_16_bwren01;
wire         src1_16_bwren02;
wire         src1_16_bwren03;
wire         src1_16_bwren04;
wire         src1_16_bwren05;
wire         src1_16_bwren06;
wire         src1_16_bwren07;
wire         src1_16_bwren08;
wire         src1_16_bwren09;
wire         src1_16_bwren10;
wire         src1_16_bwren11;
wire         src1_16_bwren12;
wire         src1_16_bwren13;
wire         src1_16_bwren14;
wire         src1_16_bwren15;
wire         src1_16_bwren16;
wire         src1_16_bwren17;
wire         src1_16_bwren18;
wire         src1_16_bwren19;
wire         src1_16_bwren20;
wire         src1_16_bwren21;
wire         src1_16_bwren22;
wire         src1_16_bwren23;
wire         src1_16_bwren24;
wire         src1_16_bwren25;
wire         src1_16_bwren26;
wire         src1_16_bwren27;
wire         src1_16_bwren28;
wire         src1_16_bwren29;
wire         src1_16_bwren30;
wire         src1_16_bwren31;
wire [1:0]   src1_16_bwmod00;
wire [1:0]   src1_16_bwmod01;
wire [1:0]   src1_16_bwmod02;
wire [1:0]   src1_16_bwmod03;
wire [1:0]   src1_16_bwmod04;
wire [1:0]   src1_16_bwmod05;
wire [1:0]   src1_16_bwmod06;
wire [1:0]   src1_16_bwmod07;
wire [1:0]   src1_16_bwmod08;
wire [1:0]   src1_16_bwmod09;
wire [1:0]   src1_16_bwmod10;
wire [1:0]   src1_16_bwmod11;
wire [1:0]   src1_16_bwmod12;
wire [1:0]   src1_16_bwmod13;
wire [1:0]   src1_16_bwmod14;
wire [1:0]   src1_16_bwmod15;
wire [1:0]   src1_16_bwmod16;
wire [1:0]   src1_16_bwmod17;
wire [1:0]   src1_16_bwmod18;
wire [1:0]   src1_16_bwmod19;
wire [1:0]   src1_16_bwmod20;
wire [1:0]   src1_16_bwmod21;
wire [1:0]   src1_16_bwmod22;
wire [1:0]   src1_16_bwmod23;
wire [1:0]   src1_16_bwmod24;
wire [1:0]   src1_16_bwmod25;
wire [1:0]   src1_16_bwmod26;
wire [1:0]   src1_16_bwmod27;
wire [1:0]   src1_16_bwmod28;
wire [1:0]   src1_16_bwmod29;
wire [1:0]   src1_16_bwmod30;
wire [1:0]   src1_16_bwmod31;
wire         src1_16_bce00; //bank enable signal
wire         src1_16_bce01;
wire         src1_16_bce02;
wire         src1_16_bce03;
wire         src1_16_bce04;
wire         src1_16_bce05;
wire         src1_16_bce06;
wire         src1_16_bce07;
wire         src1_16_bce08;
wire         src1_16_bce09;
wire         src1_16_bce10;
wire         src1_16_bce11;
wire         src1_16_bce12;
wire         src1_16_bce13;
wire         src1_16_bce14;
wire         src1_16_bce15;
wire         src1_16_bce16;
wire         src1_16_bce17;
wire         src1_16_bce18;
wire         src1_16_bce19;
wire         src1_16_bce20;
wire         src1_16_bce21;
wire         src1_16_bce22;
wire         src1_16_bce23;
wire         src1_16_bce24;
wire         src1_16_bce25;
wire         src1_16_bce26;
wire         src1_16_bce27;
wire         src1_16_bce28;
wire         src1_16_bce29;
wire         src1_16_bce30;
wire         src1_16_bce31;
wire [3:0]   src1_16_bwaddr00; //write address
wire [3:0]   src1_16_bwaddr01;
wire [3:0]   src1_16_bwaddr02;
wire [3:0]   src1_16_bwaddr03;
wire [3:0]   src1_16_bwaddr04;
wire [3:0]   src1_16_bwaddr05;
wire [3:0]   src1_16_bwaddr06;
wire [3:0]   src1_16_bwaddr07;
wire [3:0]   src1_16_bwaddr08;
wire [3:0]   src1_16_bwaddr09;
wire [3:0]   src1_16_bwaddr10;
wire [3:0]   src1_16_bwaddr11;
wire [3:0]   src1_16_bwaddr12;
wire [3:0]   src1_16_bwaddr13;
wire [3:0]   src1_16_bwaddr14;
wire [3:0]   src1_16_bwaddr15;
wire [3:0]   src1_16_bwaddr16;
wire [3:0]   src1_16_bwaddr17;
wire [3:0]   src1_16_bwaddr18;
wire [3:0]   src1_16_bwaddr19;
wire [3:0]   src1_16_bwaddr20;
wire [3:0]   src1_16_bwaddr21;
wire [3:0]   src1_16_bwaddr22;
wire [3:0]   src1_16_bwaddr23;
wire [3:0]   src1_16_bwaddr24;
wire [3:0]   src1_16_bwaddr25;
wire [3:0]   src1_16_bwaddr26;
wire [3:0]   src1_16_bwaddr27;
wire [3:0]   src1_16_bwaddr28;
wire [3:0]   src1_16_bwaddr29;
wire [3:0]   src1_16_bwaddr30;
wire [3:0]   src1_16_bwaddr31;
wire [15:0]  src1_16_bwdata00; //write data
wire [15:0]  src1_16_bwdata01;
wire [15:0]  src1_16_bwdata02;
wire [15:0]  src1_16_bwdata03;
wire [15:0]  src1_16_bwdata04;
wire [15:0]  src1_16_bwdata05;
wire [15:0]  src1_16_bwdata06;
wire [15:0]  src1_16_bwdata07;
wire [15:0]  src1_16_bwdata08;
wire [15:0]  src1_16_bwdata09;
wire [15:0]  src1_16_bwdata10;
wire [15:0]  src1_16_bwdata11;
wire [15:0]  src1_16_bwdata12;
wire [15:0]  src1_16_bwdata13;
wire [15:0]  src1_16_bwdata14;
wire [15:0]  src1_16_bwdata15;
wire [15:0]  src1_16_bwdata16;
wire [15:0]  src1_16_bwdata17;
wire [15:0]  src1_16_bwdata18;
wire [15:0]  src1_16_bwdata19;
wire [15:0]  src1_16_bwdata20;
wire [15:0]  src1_16_bwdata21;
wire [15:0]  src1_16_bwdata22;
wire [15:0]  src1_16_bwdata23;
wire [15:0]  src1_16_bwdata24;
wire [15:0]  src1_16_bwdata25;
wire [15:0]  src1_16_bwdata26;
wire [15:0]  src1_16_bwdata27;
wire [15:0]  src1_16_bwdata28;
wire [15:0]  src1_16_bwdata29;
wire [15:0]  src1_16_bwdata30;
wire [15:0]  src1_16_bwdata31;
//src1_8
wire         src1_8_finish_o;
wire         src1_8_bwren00; //write enable signal
wire         src1_8_bwren01;
wire         src1_8_bwren02;
wire         src1_8_bwren03;
wire         src1_8_bwren04;
wire         src1_8_bwren05;
wire         src1_8_bwren06;
wire         src1_8_bwren07;
wire         src1_8_bwren08;
wire         src1_8_bwren09;
wire         src1_8_bwren10;
wire         src1_8_bwren11;
wire         src1_8_bwren12;
wire         src1_8_bwren13;
wire         src1_8_bwren14;
wire         src1_8_bwren15;
wire [1:0]   src1_8_bwmod00;
wire [1:0]   src1_8_bwmod01;
wire [1:0]   src1_8_bwmod02;
wire [1:0]   src1_8_bwmod03;
wire [1:0]   src1_8_bwmod04;
wire [1:0]   src1_8_bwmod05;
wire [1:0]   src1_8_bwmod06;
wire [1:0]   src1_8_bwmod07;
wire [1:0]   src1_8_bwmod08;
wire [1:0]   src1_8_bwmod09;
wire [1:0]   src1_8_bwmod10;
wire [1:0]   src1_8_bwmod11;
wire [1:0]   src1_8_bwmod12;
wire [1:0]   src1_8_bwmod13;
wire [1:0]   src1_8_bwmod14;
wire [1:0]   src1_8_bwmod15;
wire         src1_8_bce00; //bank enable signal
wire         src1_8_bce01;
wire         src1_8_bce02;
wire         src1_8_bce03;
wire         src1_8_bce04;
wire         src1_8_bce05;
wire         src1_8_bce06;
wire         src1_8_bce07;
wire         src1_8_bce08;
wire         src1_8_bce09;
wire         src1_8_bce10;
wire         src1_8_bce11;
wire         src1_8_bce12;
wire         src1_8_bce13;
wire         src1_8_bce14;
wire         src1_8_bce15;
wire [3:0]   src1_8_bwaddr00; //write address
wire [3:0]   src1_8_bwaddr01;
wire [3:0]   src1_8_bwaddr02;
wire [3:0]   src1_8_bwaddr03;
wire [3:0]   src1_8_bwaddr04;
wire [3:0]   src1_8_bwaddr05;
wire [3:0]   src1_8_bwaddr06;
wire [3:0]   src1_8_bwaddr07;
wire [3:0]   src1_8_bwaddr08;
wire [3:0]   src1_8_bwaddr09;
wire [3:0]   src1_8_bwaddr10;
wire [3:0]   src1_8_bwaddr11;
wire [3:0]   src1_8_bwaddr12;
wire [3:0]   src1_8_bwaddr13;
wire [3:0]   src1_8_bwaddr14;
wire [3:0]   src1_8_bwaddr15;
wire [15:0]  src1_8_bwdata00; //write data
wire [15:0]  src1_8_bwdata01;
wire [15:0]  src1_8_bwdata02;
wire [15:0]  src1_8_bwdata03;
wire [15:0]  src1_8_bwdata04;
wire [15:0]  src1_8_bwdata05;
wire [15:0]  src1_8_bwdata06;
wire [15:0]  src1_8_bwdata07;
wire [15:0]  src1_8_bwdata08;
wire [15:0]  src1_8_bwdata09;
wire [15:0]  src1_8_bwdata10;
wire [15:0]  src1_8_bwdata11;
wire [15:0]  src1_8_bwdata12;
wire [15:0]  src1_8_bwdata13;
wire [15:0]  src1_8_bwdata14;
wire [15:0]  src1_8_bwdata15;
//src1_4
wire         src1_4_finish_o;
wire         src1_4_bwren00; //write enable signal
wire         src1_4_bwren01;
wire         src1_4_bwren02;
wire         src1_4_bwren03;
wire         src1_4_bwren04;
wire         src1_4_bwren05;
wire         src1_4_bwren06;
wire         src1_4_bwren07;
wire         src1_4_bwren08;
wire         src1_4_bwren09;
wire         src1_4_bwren10;
wire         src1_4_bwren11;
wire         src1_4_bwren12;
wire         src1_4_bwren13;
wire         src1_4_bwren14;
wire         src1_4_bwren15;
wire [1:0]   src1_4_bwmod00;
wire [1:0]   src1_4_bwmod01;
wire [1:0]   src1_4_bwmod02;
wire [1:0]   src1_4_bwmod03;
wire [1:0]   src1_4_bwmod04;
wire [1:0]   src1_4_bwmod05;
wire [1:0]   src1_4_bwmod06;
wire [1:0]   src1_4_bwmod07;
wire [1:0]   src1_4_bwmod08;
wire [1:0]   src1_4_bwmod09;
wire [1:0]   src1_4_bwmod10;
wire [1:0]   src1_4_bwmod11;
wire [1:0]   src1_4_bwmod12;
wire [1:0]   src1_4_bwmod13;
wire [1:0]   src1_4_bwmod14;
wire [1:0]   src1_4_bwmod15;
wire         src1_4_bce00; //bank enable signal
wire         src1_4_bce01;
wire         src1_4_bce02;
wire         src1_4_bce03;
wire         src1_4_bce04;
wire         src1_4_bce05;
wire         src1_4_bce06;
wire         src1_4_bce07;
wire         src1_4_bce08;
wire         src1_4_bce09;
wire         src1_4_bce10;
wire         src1_4_bce11;
wire         src1_4_bce12;
wire         src1_4_bce13;
wire         src1_4_bce14;
wire         src1_4_bce15;
wire [3:0]   src1_4_bwaddr00; //write address
wire [3:0]   src1_4_bwaddr01;
wire [3:0]   src1_4_bwaddr02;
wire [3:0]   src1_4_bwaddr03;
wire [3:0]   src1_4_bwaddr04;
wire [3:0]   src1_4_bwaddr05;
wire [3:0]   src1_4_bwaddr06;
wire [3:0]   src1_4_bwaddr07;
wire [3:0]   src1_4_bwaddr08;
wire [3:0]   src1_4_bwaddr09;
wire [3:0]   src1_4_bwaddr10;
wire [3:0]   src1_4_bwaddr11;
wire [3:0]   src1_4_bwaddr12;
wire [3:0]   src1_4_bwaddr13;
wire [3:0]   src1_4_bwaddr14;
wire [3:0]   src1_4_bwaddr15;
wire [15:0]  src1_4_bwdata00; //write data
wire [15:0]  src1_4_bwdata01;
wire [15:0]  src1_4_bwdata02;
wire [15:0]  src1_4_bwdata03;
wire [15:0]  src1_4_bwdata04;
wire [15:0]  src1_4_bwdata05;
wire [15:0]  src1_4_bwdata06;
wire [15:0]  src1_4_bwdata07;
wire [15:0]  src1_4_bwdata08;
wire [15:0]  src1_4_bwdata09;
wire [15:0]  src1_4_bwdata10;
wire [15:0]  src1_4_bwdata11;
wire [15:0]  src1_4_bwdata12;
wire [15:0]  src1_4_bwdata13;
wire [15:0]  src1_4_bwdata14;
wire [15:0]  src1_4_bwdata15;


//src2
wire         src2_finish_o;
wire [1:0]   src2_bwmod32; 
wire [1:0]   src2_bwmod33;  
wire [1:0]   src2_bwmod34;  
wire [1:0]   src2_bwmod35;  
wire [1:0]   src2_bwmod36;  
wire [1:0]   src2_bwmod37;  
wire [1:0]   src2_bwmod38;  
wire [1:0]   src2_bwmod39;
wire [31:0]  src2_bwdata32;  //read data
wire [31:0]  src2_bwdata33;  
wire [31:0]  src2_bwdata34;  
wire [31:0]  src2_bwdata35;  
wire [31:0]  src2_bwdata36;  
wire [31:0]  src2_bwdata37;  
wire [31:0]  src2_bwdata38;  
wire [31:0]  src2_bwdata39;  
wire [31:0]  src2_bwdata40;  
wire [31:0]  src2_bwdata41;  
wire [31:0]  src2_bwdata42;  
wire [31:0]  src2_bwdata43;  
wire [31:0]  src2_bwdata44;  
wire [31:0]  src2_bwdata45;  
wire [31:0]  src2_bwdata46;  
wire [31:0]  src2_bwdata47;   
wire         src2_bwren32; //read enable signal
wire         src2_bwren33;
wire         src2_bwren34;
wire         src2_bwren35;
wire         src2_bwren36;
wire         src2_bwren37;
wire         src2_bwren38;
wire         src2_bwren39;
wire         src2_bwren40;
wire         src2_bwren41;
wire         src2_bwren42;
wire         src2_bwren43;
wire         src2_bwren44;
wire         src2_bwren45;
wire         src2_bwren46;
wire         src2_bwren47;
wire         src2_bce32; //bank enable signal
wire         src2_bce33;
wire         src2_bce34;
wire         src2_bce35;
wire         src2_bce36;
wire         src2_bce37;
wire         src2_bce38;
wire         src2_bce39;
wire         src2_bce40;
wire         src2_bce41;
wire         src2_bce42;
wire         src2_bce43;
wire         src2_bce44;
wire         src2_bce45;
wire         src2_bce46;
wire         src2_bce47;
wire [3:0]   src2_bwaddr32; //read address
wire [3:0]   src2_bwaddr33;
wire [3:0]   src2_bwaddr34;
wire [3:0]   src2_bwaddr35;
wire [3:0]   src2_bwaddr36;
wire [3:0]   src2_bwaddr37;
wire [3:0]   src2_bwaddr38;
wire [3:0]   src2_bwaddr39;
wire [3:0]   src2_bwaddr40;
wire [3:0]   src2_bwaddr41;
wire [3:0]   src2_bwaddr42;
wire [3:0]   src2_bwaddr43;
wire [3:0]   src2_bwaddr44;
wire [3:0]   src2_bwaddr45;
wire [3:0]   src2_bwaddr46;
wire [3:0]   src2_bwaddr47;

//src2_sparse
wire         src2_sparse_finish_o;
wire [1:0]   src2_sparse_bwmod32; 
wire [1:0]   src2_sparse_bwmod33;  
wire [1:0]   src2_sparse_bwmod34;  
wire [1:0]   src2_sparse_bwmod35;  
wire [1:0]   src2_sparse_bwmod36;  
wire [1:0]   src2_sparse_bwmod37;  
wire [1:0]   src2_sparse_bwmod38;  
wire [1:0]   src2_sparse_bwmod39;
wire [63:0]  src2_sparse_bwdata32;  //read data
wire [63:0]  src2_sparse_bwdata33;  
wire [63:0]  src2_sparse_bwdata34;  
wire [63:0]  src2_sparse_bwdata35;  
wire [63:0]  src2_sparse_bwdata36;  
wire [63:0]  src2_sparse_bwdata37;  
wire [63:0]  src2_sparse_bwdata38;  
wire [63:0]  src2_sparse_bwdata39;  
wire [31:0]  src2_sparse_bwdata40;  
wire [31:0]  src2_sparse_bwdata41;  
wire [31:0]  src2_sparse_bwdata42;  
wire [31:0]  src2_sparse_bwdata43;  
wire [31:0]  src2_sparse_bwdata44;  
wire [31:0]  src2_sparse_bwdata45;  
wire [31:0]  src2_sparse_bwdata46;  
wire [31:0]  src2_sparse_bwdata47;   
wire [31:0]  src2_sparse_bwdata96;
wire [31:0]  src2_sparse_bwdata97;  
wire [31:0]  src2_sparse_bwdata98;  
wire [31:0]  src2_sparse_bwdata99;  
wire [31:0]  src2_sparse_bwdata100;  
wire [31:0]  src2_sparse_bwdata101;  
wire [31:0]  src2_sparse_bwdata102;  
wire [31:0]  src2_sparse_bwdata103;  
wire [31:0]  src2_sparse_bwdata104;  
wire [31:0]  src2_sparse_bwdata105;  
wire [31:0]  src2_sparse_bwdata106;  
wire [31:0]  src2_sparse_bwdata107;  
wire [31:0]  src2_sparse_bwdata108;  
wire [31:0]  src2_sparse_bwdata109;  
wire [31:0]  src2_sparse_bwdata110;  
wire [31:0]  src2_sparse_bwdata111;  
wire         src2_sparse_bwren32; //read enable signal
wire         src2_sparse_bwren33;
wire         src2_sparse_bwren34;
wire         src2_sparse_bwren35;
wire         src2_sparse_bwren36;
wire         src2_sparse_bwren37;
wire         src2_sparse_bwren38;
wire         src2_sparse_bwren39;
wire         src2_sparse_bwren40;
wire         src2_sparse_bwren41;
wire         src2_sparse_bwren42;
wire         src2_sparse_bwren43;
wire         src2_sparse_bwren44;
wire         src2_sparse_bwren45;
wire         src2_sparse_bwren46;
wire         src2_sparse_bwren47;
wire         src2_sparse_bwren96;
wire         src2_sparse_bwren97;  
wire         src2_sparse_bwren98;  
wire         src2_sparse_bwren99;  
wire         src2_sparse_bwren100;  
wire         src2_sparse_bwren101;  
wire         src2_sparse_bwren102;  
wire         src2_sparse_bwren103;  
wire         src2_sparse_bwren104;  
wire         src2_sparse_bwren105;  
wire         src2_sparse_bwren106;  
wire         src2_sparse_bwren107;  
wire         src2_sparse_bwren108;  
wire         src2_sparse_bwren109;  
wire         src2_sparse_bwren110;  
wire         src2_sparse_bwren111;  
wire         src2_sparse_bce32; //bank enable signal
wire         src2_sparse_bce33;
wire         src2_sparse_bce34;
wire         src2_sparse_bce35;
wire         src2_sparse_bce36;
wire         src2_sparse_bce37;
wire         src2_sparse_bce38;
wire         src2_sparse_bce39;
wire         src2_sparse_bce40;
wire         src2_sparse_bce41;
wire         src2_sparse_bce42;
wire         src2_sparse_bce43;
wire         src2_sparse_bce44;
wire         src2_sparse_bce45;
wire         src2_sparse_bce46;
wire         src2_sparse_bce47;
wire         src2_sparse_bce96;
wire         src2_sparse_bce97;  
wire         src2_sparse_bce98;  
wire         src2_sparse_bce99;  
wire         src2_sparse_bce100;  
wire         src2_sparse_bce101;  
wire         src2_sparse_bce102;  
wire         src2_sparse_bce103;  
wire         src2_sparse_bce104;  
wire         src2_sparse_bce105;  
wire         src2_sparse_bce106;  
wire         src2_sparse_bce107;  
wire         src2_sparse_bce108;  
wire         src2_sparse_bce109;  
wire         src2_sparse_bce110;  
wire         src2_sparse_bce111;  
wire [3:0]   src2_sparse_bwaddr32; //read address
wire [3:0]   src2_sparse_bwaddr33;
wire [3:0]   src2_sparse_bwaddr34;
wire [3:0]   src2_sparse_bwaddr35;
wire [3:0]   src2_sparse_bwaddr36;
wire [3:0]   src2_sparse_bwaddr37;
wire [3:0]   src2_sparse_bwaddr38;
wire [3:0]   src2_sparse_bwaddr39;
wire [3:0]   src2_sparse_bwaddr40;
wire [3:0]   src2_sparse_bwaddr41;
wire [3:0]   src2_sparse_bwaddr42;
wire [3:0]   src2_sparse_bwaddr43;
wire [3:0]   src2_sparse_bwaddr44;
wire [3:0]   src2_sparse_bwaddr45;
wire [3:0]   src2_sparse_bwaddr46;
wire [3:0]   src2_sparse_bwaddr47;
wire [3:0]   src2_sparse_bwaddr96;
wire [3:0]   src2_sparse_bwaddr97;  
wire [3:0]   src2_sparse_bwaddr98;  
wire [3:0]   src2_sparse_bwaddr99;  
wire [3:0]   src2_sparse_bwaddr100;  
wire [3:0]   src2_sparse_bwaddr101;  
wire [3:0]   src2_sparse_bwaddr102;  
wire [3:0]   src2_sparse_bwaddr103;  
wire [3:0]   src2_sparse_bwaddr104;  
wire [3:0]   src2_sparse_bwaddr105;  
wire [3:0]   src2_sparse_bwaddr106;  
wire [3:0]   src2_sparse_bwaddr107;  
wire [3:0]   src2_sparse_bwaddr108;  
wire [3:0]   src2_sparse_bwaddr109;  
wire [3:0]   src2_sparse_bwaddr110;  
wire [3:0]   src2_sparse_bwaddr111;  

//src3
wire         src3_finish_o;
wire [31:0]  src3_bwdata48;  //read data
wire [31:0]  src3_bwdata49;  
wire [31:0]  src3_bwdata50;  
wire [31:0]  src3_bwdata51;  
wire [31:0]  src3_bwdata52;  
wire [31:0]  src3_bwdata53;  
wire [31:0]  src3_bwdata54;  
wire [31:0]  src3_bwdata55;  
wire [31:0]  src3_bwdata56;  
wire [31:0]  src3_bwdata57;  
wire [31:0]  src3_bwdata58;  
wire [31:0]  src3_bwdata59;  
wire [31:0]  src3_bwdata60;  
wire [31:0]  src3_bwdata61;  
wire [31:0]  src3_bwdata62;  
wire [31:0]  src3_bwdata63;   
wire         src3_bwren48; //read enable signal
wire         src3_bwren49;
wire         src3_bwren50;
wire         src3_bwren51;
wire         src3_bwren52;
wire         src3_bwren53;
wire         src3_bwren54;
wire         src3_bwren55;
wire         src3_bwren56;
wire         src3_bwren57;
wire         src3_bwren58;
wire         src3_bwren59;
wire         src3_bwren60;
wire         src3_bwren61;
wire         src3_bwren62;
wire         src3_bwren63;
wire         src3_bce48; //bank enable signal
wire         src3_bce49;
wire         src3_bce50;
wire         src3_bce51;
wire         src3_bce52;
wire         src3_bce53;
wire         src3_bce54;
wire         src3_bce55;
wire         src3_bce56;
wire         src3_bce57;
wire         src3_bce58;
wire         src3_bce59;
wire         src3_bce60;
wire         src3_bce61;
wire         src3_bce62;
wire         src3_bce63;
wire [3:0]   src3_bwaddr48; //read address
wire [3:0]   src3_bwaddr49;
wire [3:0]   src3_bwaddr50;
wire [3:0]   src3_bwaddr51;
wire [3:0]   src3_bwaddr52;
wire [3:0]   src3_bwaddr53;
wire [3:0]   src3_bwaddr54;
wire [3:0]   src3_bwaddr55;
wire [3:0]   src3_bwaddr56;
wire [3:0]   src3_bwaddr57;
wire [3:0]   src3_bwaddr58;
wire [3:0]   src3_bwaddr59;
wire [3:0]   src3_bwaddr60;
wire [3:0]   src3_bwaddr61;
wire [3:0]   src3_bwaddr62;
wire [3:0]   src3_bwaddr63;

//res_32
reg          res32_en;
reg          res32_start;
reg [1:0]    res32_pingpang;
reg          res32_brvalid00;
reg          res32_brvalid08;
reg          res32_brvalid16;
reg          res32_brvalid24;
reg [31:0]   res32_brdata00;
reg [31:0]   res32_brdata01;
reg [31:0]   res32_brdata02;
reg [31:0]   res32_brdata03;
reg [31:0]   res32_brdata04;
reg [31:0]   res32_brdata05;
reg [31:0]   res32_brdata06;
reg [31:0]   res32_brdata07;
reg [31:0]   res32_brdata08;
reg [31:0]   res32_brdata09;
reg [31:0]   res32_brdata10;
reg [31:0]   res32_brdata11;
reg [31:0]   res32_brdata12;
reg [31:0]   res32_brdata13;
reg [31:0]   res32_brdata14;
reg [31:0]   res32_brdata15;
reg [31:0]   res32_brdata16;
reg [31:0]   res32_brdata17;
reg [31:0]   res32_brdata18;
reg [31:0]   res32_brdata19;
reg [31:0]   res32_brdata20;
reg [31:0]   res32_brdata21;
reg [31:0]   res32_brdata22;
reg [31:0]   res32_brdata23;
reg [31:0]   res32_brdata24;
reg [31:0]   res32_brdata25;
reg [31:0]   res32_brdata26;
reg [31:0]   res32_brdata27;
reg [31:0]   res32_brdata28;
reg [31:0]   res32_brdata29;
reg [31:0]   res32_brdata30;
reg [31:0]   res32_brdata31;
wire         res32_bwren00;
wire         res32_bwren01;
wire         res32_bwren02;
wire         res32_bwren03;
wire         res32_bwren04;
wire         res32_bwren05;
wire         res32_bwren06;
wire         res32_bwren07;
wire         res32_bwren08;
wire         res32_bwren09;
wire         res32_bwren10;
wire         res32_bwren11;
wire         res32_bwren12;
wire         res32_bwren13;
wire         res32_bwren14;
wire         res32_bwren15;
wire         res32_bwren16;
wire         res32_bwren17;
wire         res32_bwren18;
wire         res32_bwren19;
wire         res32_bwren20;
wire         res32_bwren21;
wire         res32_bwren22;
wire         res32_bwren23;
wire         res32_bwren24;
wire         res32_bwren25;
wire         res32_bwren26;
wire         res32_bwren27;
wire         res32_bwren28;
wire         res32_bwren29;
wire         res32_bwren30;
wire         res32_bwren31;
wire         res32_bce00;
wire         res32_bce01;
wire         res32_bce02;
wire         res32_bce03;
wire         res32_bce04;
wire         res32_bce05;
wire         res32_bce06;
wire         res32_bce07;
wire         res32_bce08;
wire         res32_bce09;
wire         res32_bce10;
wire         res32_bce11;
wire         res32_bce12;
wire         res32_bce13;
wire         res32_bce14;
wire         res32_bce15;
wire         res32_bce16;
wire         res32_bce17;
wire         res32_bce18;
wire         res32_bce19;
wire         res32_bce20;
wire         res32_bce21;
wire         res32_bce22;
wire         res32_bce23;
wire         res32_bce24;
wire         res32_bce25;
wire         res32_bce26;
wire         res32_bce27;
wire         res32_bce28;
wire         res32_bce29;
wire         res32_bce30;
wire         res32_bce31;
wire [3:0]   res32_braddr00;
wire [3:0]   res32_braddr01;
wire [3:0]   res32_braddr02;
wire [3:0]   res32_braddr03;
wire [3:0]   res32_braddr04;
wire [3:0]   res32_braddr05;
wire [3:0]   res32_braddr06;
wire [3:0]   res32_braddr07;
wire [3:0]   res32_braddr08;
wire [3:0]   res32_braddr09;
wire [3:0]   res32_braddr10;
wire [3:0]   res32_braddr11;
wire [3:0]   res32_braddr12;
wire [3:0]   res32_braddr13;
wire [3:0]   res32_braddr14;
wire [3:0]   res32_braddr15;
wire [3:0]   res32_braddr16;
wire [3:0]   res32_braddr17;
wire [3:0]   res32_braddr18;
wire [3:0]   res32_braddr19;
wire [3:0]   res32_braddr20;
wire [3:0]   res32_braddr21;
wire [3:0]   res32_braddr22;
wire [3:0]   res32_braddr23;
wire [3:0]   res32_braddr24;
wire [3:0]   res32_braddr25;
wire [3:0]   res32_braddr26;
wire [3:0]   res32_braddr27;
wire [3:0]   res32_braddr28;
wire [3:0]   res32_braddr29;
wire [3:0]   res32_braddr30;
wire [3:0]   res32_braddr31;
wire [255:0] res32_data;
wire         fifo_wr_en_32;
wire         res32_finish; 
//res_16
reg          res_en;
reg          res_start;
reg [1:0]    res_pingpang;
reg          res_brvalid00;
reg          res_brvalid08;
reg [31:0]   res_brdata00;
reg [31:0]   res_brdata01;
reg [31:0]   res_brdata02;
reg [31:0]   res_brdata03;
reg [31:0]   res_brdata04;
reg [31:0]   res_brdata05;
reg [31:0]   res_brdata06;
reg [31:0]   res_brdata07;
reg [31:0]   res_brdata08;
reg [31:0]   res_brdata09;
reg [31:0]   res_brdata10;
reg [31:0]   res_brdata11;
reg [31:0]   res_brdata12;
reg [31:0]   res_brdata13;
reg [31:0]   res_brdata14;
reg [31:0]   res_brdata15;
wire         res_bwren00;
wire         res_bwren01;
wire         res_bwren02;
wire         res_bwren03;
wire         res_bwren04;
wire         res_bwren05;
wire         res_bwren06;
wire         res_bwren07;
wire         res_bwren08;
wire         res_bwren09;
wire         res_bwren10;
wire         res_bwren11;
wire         res_bwren12;
wire         res_bwren13;
wire         res_bwren14;
wire         res_bwren15;
wire         res_bce00;
wire         res_bce01;
wire         res_bce02;
wire         res_bce03;
wire         res_bce04;
wire         res_bce05;
wire         res_bce06;
wire         res_bce07;
wire         res_bce08;
wire         res_bce09;
wire         res_bce10;
wire         res_bce11;
wire         res_bce12;
wire         res_bce13;
wire         res_bce14;
wire         res_bce15;
wire [3:0]   res_braddr00;
wire [3:0]   res_braddr01;
wire [3:0]   res_braddr02;
wire [3:0]   res_braddr03;
wire [3:0]   res_braddr04;
wire [3:0]   res_braddr05;
wire [3:0]   res_braddr06;
wire [3:0]   res_braddr07;
wire [3:0]   res_braddr08;
wire [3:0]   res_braddr09;
wire [3:0]   res_braddr10;
wire [3:0]   res_braddr11;
wire [3:0]   res_braddr12;
wire [3:0]   res_braddr13;
wire [3:0]   res_braddr14;
wire [3:0]   res_braddr15;
wire [255:0] res_data;
wire         fifo_wr_en;
wire         res_finish; 

always@(*)
begin
    if(~rst_n) begin
        src_finish_o = 1'b0;
    end else begin
        case(src_state_i)
            SRC1: begin
                case(prec_i)
                    FP32: begin
                        src_finish_o = src1_32_finish_o;
                    end
                    FP16: begin
                        src_finish_o = src1_16_finish_o;
                    end
                    INT8: begin
                        src_finish_o = src1_8_finish_o;
                    end
                    INT4: begin
                        src_finish_o = src1_4_finish_o;
                    end
                    default: begin
                        src_finish_o = 1'b0;
                    end
                endcase
            end
            SRC2: begin
                if(!sparse_i) begin
                    src_finish_o = src2_finish_o;
                end else begin
                    src_finish_o = src2_sparse_finish_o;
                end
            end
            SRC3: begin
                src_finish_o = src3_finish_o;
            end
            default: begin
                src_finish_o = 1'b0;
            end
        endcase
    end
end

always@(*)
begin
    case(src_state_i)
        SRC1:
        begin
            src2_start_i              = 1'b0;
            src2_pingpang             = 2'b0;
            src2_dma_trans_valid_i    = 1'b0;
            src2_data_i               = 256'b0;
            src2_array_i              = 2'b0;
            src2_prec_i               = 2'b0;
            src2_sparse_start_i              = 1'b0;
            src2_sparse_pingpang             = 2'b0;
            src2_sparse_dma_trans_valid_i    = 1'b0;
            src2_sparse_data_i               = 256'b0;
            src2_sparse_array_i              = 2'b0;
            src3_start_i              = 1'b0;
            src3_pingpang             = 2'b0;
            src3_dma_trans_valid_i    = 1'b0;
            src3_data_i               = 256'b0;
            src3_array_i              = 2'b0;
            src3_prec_i               = 2'b0;
            case(prec_i)
                FP32: 
                begin               
                    src1_32_start_i           = src_start_i;
                    src1_32_pingpang_i        = src1_pingpang_i;
                    src1_32_dma_trans_valid_i = src_dma_trans_valid_i;
                    src1_32_data_i            = src_data_i;
                    // src1_32_array_i           = array_i;
                    src1_16_start_i           = 1'b0;
                    src1_16_pingpang_i        = 2'b0;
                    src1_16_dma_trans_valid_i = 1'b0;
                    src1_16_data_i            = 256'b0;
                    src1_16_array_i           = 2'b0;   
                    src1_8_start_i            = 1'b0;
                    src1_8_pingpang_i         = 2'b0;
                    src1_8_dma_trans_valid_i  = 1'b0;
                    src1_8_data_i             = 256'b0;
                    src1_8_array_i            = 2'b0;  
                    src1_4_start_i            = 1'b0;
                    src1_4_pingpang_i         = 2'b0;
                    src1_4_dma_trans_valid_i  = 1'b0;
                    src1_4_data_i             = 256'b0;
                    src1_4_array_i            = 2'b0;
                end 
                FP16: 
                begin
                    src1_32_start_i           = 1'b0;
                    src1_32_pingpang_i        = 2'b0;
                    src1_32_dma_trans_valid_i = 1'b0;
                    src1_32_data_i            = 256'b0;
                    // src1_32_array_i           = 2'b0;
                    src1_16_start_i           = src_start_i;
                    src1_16_pingpang_i        = src1_pingpang_i;
                    src1_16_dma_trans_valid_i = src_dma_trans_valid_i;
                    src1_16_data_i            = src_data_i;
                    src1_16_array_i           = array_i;
                    src1_8_start_i            = 1'b0;
                    src1_8_pingpang_i         = 2'b0;
                    src1_8_dma_trans_valid_i  = 1'b0;
                    src1_8_data_i             = 256'b0;
                    src1_8_array_i            = 2'b0;  
                    src1_4_start_i            = 1'b0;
                    src1_4_pingpang_i         = 2'b0;
                    src1_4_dma_trans_valid_i  = 1'b0;
                    src1_4_data_i             = 256'b0;
                    src1_4_array_i            = 2'b0;
                end 
                INT8: 
                begin
                    src1_32_start_i           = 1'b0;
                    src1_32_pingpang_i        = 2'b0;
                    src1_32_dma_trans_valid_i = 1'b0;
                    src1_32_data_i            = 256'b0;
                    // src1_32_array_i           = 2'b0;
                    src1_16_start_i           = 1'b0;
                    src1_16_pingpang_i        = 2'b0;
                    src1_16_dma_trans_valid_i = 1'b0;
                    src1_16_data_i            = 256'b0;
                    src1_16_array_i           = 2'b0;   
                    src1_8_start_i            = src_start_i;
                    src1_8_pingpang_i         = src1_pingpang_i;
                    src1_8_dma_trans_valid_i  = src_dma_trans_valid_i;
                    src1_8_data_i             = src_data_i;
                    src1_8_array_i            = array_i;
                    src1_4_start_i            = 1'b0;
                    src1_4_pingpang_i         = 2'b0;
                    src1_4_dma_trans_valid_i  = 1'b0;
                    src1_4_data_i             = 256'b0;
                    src1_4_array_i            = 2'b0;
                end 
                INT4: 
                begin
                    src1_32_start_i           = 1'b0;
                    src1_32_pingpang_i        = 2'b0;
                    src1_32_dma_trans_valid_i = 1'b0;
                    src1_32_data_i            = 256'b0;
                    // src1_32_array_i           = 2'b0;
                    src1_16_start_i           = 1'b0;
                    src1_16_pingpang_i        = 2'b0;
                    src1_16_dma_trans_valid_i = 1'b0;
                    src1_16_data_i            = 256'b0;
                    src1_16_array_i           = 2'b0; 
                    src1_8_start_i            = 1'b0;
                    src1_8_pingpang_i         = 2'b0;
                    src1_8_dma_trans_valid_i  = 1'b0;
                    src1_8_data_i             = 256'b0;
                    src1_8_array_i             = 2'b0;   
                    src1_4_start_i            = src_start_i;
                    src1_4_pingpang_i         = src1_pingpang_i;
                    src1_4_dma_trans_valid_i  = src_dma_trans_valid_i;
                    src1_4_data_i             = src_data_i;
                    src1_4_array_i            = array_i;
                end 
                default:
                begin
                    src1_32_start_i           = 1'b0;
                    src1_32_pingpang_i        = 2'b0;
                    src1_32_dma_trans_valid_i = 1'b0;
                    src1_32_data_i            = 256'b0;
                    // src1_32_array_i           = 2'b0;
                    src1_16_start_i           = 1'b0;
                    src1_16_pingpang_i        = 2'b0;
                    src1_16_dma_trans_valid_i = 1'b0;
                    src1_16_data_i            = 256'b0;
                    src1_16_array_i           = 2'b0; 
                    src1_8_start_i            = 1'b0;
                    src1_8_pingpang_i         = 2'b0;
                    src1_8_dma_trans_valid_i  = 1'b0;
                    src1_8_data_i             = 256'b0;
                    src1_8_array_i            = 2'b0;  
                    src1_4_start_i            = 1'b0;
                    src1_4_pingpang_i         = 2'b0;
                    src1_4_dma_trans_valid_i  = 1'b0;
                    src1_4_data_i             = 256'b0;
                    src1_4_array_i            = 2'b0;
                end
            endcase
        end
        SRC2:
        begin
            if(!sparse_i) begin
                src1_32_start_i           = 1'b0;
                src1_32_pingpang_i        = 2'b0;
                src1_32_dma_trans_valid_i = 1'b0;
                src1_32_data_i            = 256'b0;
                // src1_32_array_i           = 2'b0;
                src1_16_start_i           = 1'b0;
                src1_16_pingpang_i        = 2'b0;
                src1_16_dma_trans_valid_i = 1'b0;
                src1_16_data_i            = 256'b0;
                src1_16_array_i           = 2'b0; 
                src1_8_start_i            = 1'b0;
                src1_8_pingpang_i         = 2'b0;
                src1_8_dma_trans_valid_i  = 1'b0;
                src1_8_data_i             = 256'b0;
                src1_8_array_i            = 2'b0;  
                src1_4_start_i            = 1'b0;
                src1_4_pingpang_i         = 2'b0;
                src1_4_dma_trans_valid_i  = 1'b0;
                src1_4_data_i             = 256'b0;
                src1_4_array_i            = 2'b0;
                src2_start_i              = src_start_i;
                src2_pingpang             = src2_pingpang_i;
                src2_dma_trans_valid_i    = src_dma_trans_valid_i;
                src2_data_i               = src_data_i;
                src2_array_i              = array_i;
                src2_prec_i               = prec_i;  
                src2_sparse_start_i              = 1'b0;
                src2_sparse_pingpang             = 2'b0;
                src2_sparse_dma_trans_valid_i    = 1'b0;
                src2_sparse_data_i               = 256'b0;
                src2_sparse_array_i              = 2'b0;
                src3_start_i              = 1'b0;
                src3_pingpang             = 2'b0;
                src3_dma_trans_valid_i    = 1'b0;
                src3_data_i               = 256'b0;
                src3_array_i              = 2'b0;
                src3_prec_i               = 2'b0;   
            end else begin
                src1_32_start_i           = 1'b0;
                src1_32_pingpang_i        = 2'b0;
                src1_32_dma_trans_valid_i = 1'b0;
                src1_32_data_i            = 256'b0;
                // src1_32_array_i           = 2'b0;
                src1_16_start_i           = 1'b0;
                src1_16_pingpang_i        = 2'b0;
                src1_16_dma_trans_valid_i = 1'b0;
                src1_16_data_i            = 256'b0;
                src1_16_array_i           = 2'b0; 
                src1_8_start_i            = 1'b0;
                src1_8_pingpang_i         = 2'b0;
                src1_8_dma_trans_valid_i  = 1'b0;
                src1_8_data_i             = 256'b0;
                src1_8_array_i            = 2'b0;  
                src1_4_start_i            = 1'b0;
                src1_4_pingpang_i         = 2'b0;
                src1_4_dma_trans_valid_i  = 1'b0;
                src1_4_data_i             = 256'b0;
                src1_4_array_i            = 2'b0;
                src2_start_i              = 1'b0;
                src2_pingpang             = 2'b0;
                src2_dma_trans_valid_i    = 1'b0;
                src2_data_i               = 256'b0;
                src2_array_i              = 2'b0;
                src2_prec_i               = 2'b0;
                src2_sparse_start_i              = src_start_i;
                src2_sparse_pingpang             = src2_pingpang_i;
                src2_sparse_dma_trans_valid_i    = src_dma_trans_valid_i;
                src2_sparse_data_i               = src_data_i;
                src2_sparse_array_i              = array_i;
                src3_start_i              = 1'b0;
                src3_pingpang             = 2'b0;
                src3_dma_trans_valid_i    = 1'b0;
                src3_data_i               = 256'b0;
                src3_array_i              = 2'b0;
                src3_prec_i               = 2'b0;   
            end
        end
        SRC3:
        begin
            src1_32_start_i           = 1'b0;
            src1_32_pingpang_i        = 2'b0;
            src1_32_dma_trans_valid_i = 1'b0;
            src1_32_data_i            = 256'b0;
            // src1_32_array_i           = 2'b0;
            src1_16_start_i           = 1'b0;
            src1_16_pingpang_i        = 2'b0;
            src1_16_dma_trans_valid_i = 1'b0;
            src1_16_data_i            = 256'b0;
            src1_16_array_i           = 2'b0;  
            src1_8_start_i            = 1'b0;
            src1_8_pingpang_i         = 2'b0;
            src1_8_dma_trans_valid_i  = 1'b0;
            src1_8_data_i             = 256'b0;
            src1_8_array_i            = 2'b0;  
            src1_4_start_i            = 1'b0;
            src1_4_pingpang_i         = 2'b0;
            src1_4_dma_trans_valid_i  = 1'b0;
            src1_4_data_i             = 256'b0;
            src1_4_array_i            = 2'b0;
            src2_start_i              = 1'b0;
            src2_pingpang             = 2'b0;
            src2_dma_trans_valid_i    = 1'b0;
            src2_data_i               = 256'b0;
            src2_array_i              = 2'b0;
            src2_prec_i               = 2'b0;
            src2_sparse_start_i              = 1'b0;
            src2_sparse_pingpang             = 2'b0;
            src2_sparse_dma_trans_valid_i    = 1'b0;
            src2_sparse_data_i               = 256'b0;
            src2_sparse_array_i              = 2'b0;
            src3_start_i              = src_start_i;
            src3_pingpang             = src3_pingpang_i;
            src3_dma_trans_valid_i    = src_dma_trans_valid_i;
            src3_data_i               = src_data_i;
            src3_array_i              = array_i;
            src3_prec_i               = prec_i;     
        end
        default:
        begin
            src1_32_start_i           = 1'b0;
            src1_32_pingpang_i        = 2'b0;
            src1_32_dma_trans_valid_i = 1'b0;
            src1_32_data_i            = 256'b0;
            // src1_32_array_i           = 2'b0;
            src1_16_start_i           = 1'b0;
            src1_16_pingpang_i        = 2'b0;
            src1_16_dma_trans_valid_i = 1'b0;
            src1_16_data_i            = 256'b0;
            src1_16_array_i           = 2'b0;  
            src1_8_start_i            = 1'b0;
            src1_8_pingpang_i         = 2'b0;
            src1_8_dma_trans_valid_i  = 1'b0;
            src1_8_data_i             = 256'b0;
            src1_8_array_i            = 2'b0;  
            src1_4_start_i            = 1'b0;
            src1_4_pingpang_i         = 2'b0;
            src1_4_dma_trans_valid_i  = 1'b0;
            src1_4_data_i             = 256'b0;
            src1_4_array_i            = 2'b0;
            src2_start_i              = 1'b0;
            src2_pingpang             = 2'b0;
            src2_dma_trans_valid_i    = 1'b0;
            src2_data_i               = 256'b0;
            src2_array_i              = 2'b0;
            src2_prec_i               = 2'b0;
            src2_sparse_start_i              = 1'b0;
            src2_sparse_pingpang             = 2'b0;
            src2_sparse_dma_trans_valid_i    = 1'b0;
            src2_sparse_data_i               = 256'b0;
            src2_sparse_array_i              = 2'b0;
            src3_start_i              = 1'b0;
            src3_pingpang             = 2'b0;
            src3_dma_trans_valid_i    = 1'b0;
            src3_data_i               = 256'b0;
            src3_array_i              = 2'b0;
            src3_prec_i               = 2'b0;
        end
    endcase
end



always@(*)
begin
    case(prec_i)
        FP32:
        begin
            dma_data_mem_bwren00 = src1_32_bwren00;
            dma_data_mem_bwren01 = src1_32_bwren01;
            dma_data_mem_bwren02 = src1_32_bwren02;
            dma_data_mem_bwren03 = src1_32_bwren03;
            dma_data_mem_bwren04 = src1_32_bwren04;
            dma_data_mem_bwren05 = src1_32_bwren05;
            dma_data_mem_bwren06 = src1_32_bwren06;
            dma_data_mem_bwren07 = src1_32_bwren07;
            dma_data_mem_bwren08 = src1_32_bwren08;
            dma_data_mem_bwren09 = src1_32_bwren09;
            dma_data_mem_bwren10 = src1_32_bwren10;
            dma_data_mem_bwren11 = src1_32_bwren11;
            dma_data_mem_bwren12 = src1_32_bwren12;
            dma_data_mem_bwren13 = src1_32_bwren13;
            dma_data_mem_bwren14 = src1_32_bwren14;
            dma_data_mem_bwren15 = src1_32_bwren15;
            dma_data_mem_bwren16 = src1_32_bwren16;
            dma_data_mem_bwren17 = src1_32_bwren17;
            dma_data_mem_bwren18 = src1_32_bwren18;
            dma_data_mem_bwren19 = src1_32_bwren19;
            dma_data_mem_bwren20 = src1_32_bwren20;
            dma_data_mem_bwren21 = src1_32_bwren21;
            dma_data_mem_bwren22 = src1_32_bwren22;
            dma_data_mem_bwren23 = src1_32_bwren23;
            dma_data_mem_bwren24 = src1_32_bwren24;
            dma_data_mem_bwren25 = src1_32_bwren25;
            dma_data_mem_bwren26 = src1_32_bwren26;
            dma_data_mem_bwren27 = src1_32_bwren27;
            dma_data_mem_bwren28 = src1_32_bwren28;
            dma_data_mem_bwren29 = src1_32_bwren29;
            dma_data_mem_bwren30 = src1_32_bwren30;
            dma_data_mem_bwren31 = src1_32_bwren31;
            dma_data_mem_bwmod00 = src1_32_bwmod00;
            dma_data_mem_bwmod01 = src1_32_bwmod01;
            dma_data_mem_bwmod02 = src1_32_bwmod02;
            dma_data_mem_bwmod03 = src1_32_bwmod03;
            dma_data_mem_bwmod04 = src1_32_bwmod04;
            dma_data_mem_bwmod05 = src1_32_bwmod05;
            dma_data_mem_bwmod06 = src1_32_bwmod06;
            dma_data_mem_bwmod07 = src1_32_bwmod07;
            dma_data_mem_bwmod08 = src1_32_bwmod08;
            dma_data_mem_bwmod09 = src1_32_bwmod09;
            dma_data_mem_bwmod10 = src1_32_bwmod10;
            dma_data_mem_bwmod11 = src1_32_bwmod11;
            dma_data_mem_bwmod12 = src1_32_bwmod12;
            dma_data_mem_bwmod13 = src1_32_bwmod13;
            dma_data_mem_bwmod14 = src1_32_bwmod14;
            dma_data_mem_bwmod15 = src1_32_bwmod15;
            dma_data_mem_bwmod16 = src1_32_bwmod16;
            dma_data_mem_bwmod17 = src1_32_bwmod17;
            dma_data_mem_bwmod18 = src1_32_bwmod18;
            dma_data_mem_bwmod19 = src1_32_bwmod19;
            dma_data_mem_bwmod20 = src1_32_bwmod20;
            dma_data_mem_bwmod21 = src1_32_bwmod21;
            dma_data_mem_bwmod22 = src1_32_bwmod22;
            dma_data_mem_bwmod23 = src1_32_bwmod23;
            dma_data_mem_bwmod24 = src1_32_bwmod24;
            dma_data_mem_bwmod25 = src1_32_bwmod25;
            dma_data_mem_bwmod26 = src1_32_bwmod26;
            dma_data_mem_bwmod27 = src1_32_bwmod27;
            dma_data_mem_bwmod28 = src1_32_bwmod28;
            dma_data_mem_bwmod29 = src1_32_bwmod29;
            dma_data_mem_bwmod30 = src1_32_bwmod30;
            dma_data_mem_bwmod31 = src1_32_bwmod31;
            dma_data_mem_bce00   = src1_32_bce00;
            dma_data_mem_bce01   = src1_32_bce01;
            dma_data_mem_bce02   = src1_32_bce02;
            dma_data_mem_bce03   = src1_32_bce03;
            dma_data_mem_bce04   = src1_32_bce04;
            dma_data_mem_bce05   = src1_32_bce05;
            dma_data_mem_bce06   = src1_32_bce06;
            dma_data_mem_bce07   = src1_32_bce07;
            dma_data_mem_bce08   = src1_32_bce08;
            dma_data_mem_bce09   = src1_32_bce09;
            dma_data_mem_bce10   = src1_32_bce10;
            dma_data_mem_bce11   = src1_32_bce11;
            dma_data_mem_bce12   = src1_32_bce12;
            dma_data_mem_bce13   = src1_32_bce13;
            dma_data_mem_bce14   = src1_32_bce14;
            dma_data_mem_bce15   = src1_32_bce15;
            dma_data_mem_bce16   = src1_32_bce16;
            dma_data_mem_bce17   = src1_32_bce17;
            dma_data_mem_bce18   = src1_32_bce18;
            dma_data_mem_bce19   = src1_32_bce19;
            dma_data_mem_bce20   = src1_32_bce20;
            dma_data_mem_bce21   = src1_32_bce21;
            dma_data_mem_bce22   = src1_32_bce22;
            dma_data_mem_bce23   = src1_32_bce23;
            dma_data_mem_bce24   = src1_32_bce24;
            dma_data_mem_bce25   = src1_32_bce25;
            dma_data_mem_bce26   = src1_32_bce26;
            dma_data_mem_bce27   = src1_32_bce27;
            dma_data_mem_bce28   = src1_32_bce28;
            dma_data_mem_bce29   = src1_32_bce29;
            dma_data_mem_bce30   = src1_32_bce30;
            dma_data_mem_bce31   = src1_32_bce31;
            dma_data_mem_bwaddr00 = src1_32_bwaddr00;
            dma_data_mem_bwaddr01 = src1_32_bwaddr01;
            dma_data_mem_bwaddr02 = src1_32_bwaddr02;
            dma_data_mem_bwaddr03 = src1_32_bwaddr03;
            dma_data_mem_bwaddr04 = src1_32_bwaddr04;
            dma_data_mem_bwaddr05 = src1_32_bwaddr05;
            dma_data_mem_bwaddr06 = src1_32_bwaddr06;
            dma_data_mem_bwaddr07 = src1_32_bwaddr07;
            dma_data_mem_bwaddr08 = src1_32_bwaddr08;
            dma_data_mem_bwaddr09 = src1_32_bwaddr09;
            dma_data_mem_bwaddr10 = src1_32_bwaddr10;
            dma_data_mem_bwaddr11 = src1_32_bwaddr11;
            dma_data_mem_bwaddr12 = src1_32_bwaddr12;
            dma_data_mem_bwaddr13 = src1_32_bwaddr13;
            dma_data_mem_bwaddr14 = src1_32_bwaddr14;
            dma_data_mem_bwaddr15 = src1_32_bwaddr15;
            dma_data_mem_bwaddr16 = src1_32_bwaddr16;
            dma_data_mem_bwaddr17 = src1_32_bwaddr17;
            dma_data_mem_bwaddr18 = src1_32_bwaddr18;
            dma_data_mem_bwaddr19 = src1_32_bwaddr19;
            dma_data_mem_bwaddr20 = src1_32_bwaddr20;
            dma_data_mem_bwaddr21 = src1_32_bwaddr21;
            dma_data_mem_bwaddr22 = src1_32_bwaddr22;
            dma_data_mem_bwaddr23 = src1_32_bwaddr23;
            dma_data_mem_bwaddr24 = src1_32_bwaddr24;
            dma_data_mem_bwaddr25 = src1_32_bwaddr25;
            dma_data_mem_bwaddr26 = src1_32_bwaddr26;
            dma_data_mem_bwaddr27 = src1_32_bwaddr27;
            dma_data_mem_bwaddr28 = src1_32_bwaddr28;
            dma_data_mem_bwaddr29 = src1_32_bwaddr29;
            dma_data_mem_bwaddr30 = src1_32_bwaddr30;
            dma_data_mem_bwaddr31 = src1_32_bwaddr31;
            dma_data_mem_bwdata00 = src1_32_bwdata00;
            dma_data_mem_bwdata01 = src1_32_bwdata01;
            dma_data_mem_bwdata02 = src1_32_bwdata02;
            dma_data_mem_bwdata03 = src1_32_bwdata03;
            dma_data_mem_bwdata04 = src1_32_bwdata04;
            dma_data_mem_bwdata05 = src1_32_bwdata05;
            dma_data_mem_bwdata06 = src1_32_bwdata06;
            dma_data_mem_bwdata07 = src1_32_bwdata07;
            dma_data_mem_bwdata08 = src1_32_bwdata08;
            dma_data_mem_bwdata09 = src1_32_bwdata09;
            dma_data_mem_bwdata10 = src1_32_bwdata10;
            dma_data_mem_bwdata11 = src1_32_bwdata11;
            dma_data_mem_bwdata12 = src1_32_bwdata12;
            dma_data_mem_bwdata13 = src1_32_bwdata13;
            dma_data_mem_bwdata14 = src1_32_bwdata14;
            dma_data_mem_bwdata15 = src1_32_bwdata15;
            dma_data_mem_bwdata16 = src1_32_bwdata16;
            dma_data_mem_bwdata17 = src1_32_bwdata17;
            dma_data_mem_bwdata18 = src1_32_bwdata18;
            dma_data_mem_bwdata19 = src1_32_bwdata19;
            dma_data_mem_bwdata20 = src1_32_bwdata20;
            dma_data_mem_bwdata21 = src1_32_bwdata21;
            dma_data_mem_bwdata22 = src1_32_bwdata22;
            dma_data_mem_bwdata23 = src1_32_bwdata23;
            dma_data_mem_bwdata24 = src1_32_bwdata24;
            dma_data_mem_bwdata25 = src1_32_bwdata25;
            dma_data_mem_bwdata26 = src1_32_bwdata26;
            dma_data_mem_bwdata27 = src1_32_bwdata27;
            dma_data_mem_bwdata28 = src1_32_bwdata28;
            dma_data_mem_bwdata29 = src1_32_bwdata29;
            dma_data_mem_bwdata30 = src1_32_bwdata30;
            dma_data_mem_bwdata31 = src1_32_bwdata31;
        end
        FP16:
        begin
            dma_data_mem_bwren00 = src1_16_bwren00;
            dma_data_mem_bwren01 = src1_16_bwren01;
            dma_data_mem_bwren02 = src1_16_bwren02;
            dma_data_mem_bwren03 = src1_16_bwren03;
            dma_data_mem_bwren04 = src1_16_bwren04;
            dma_data_mem_bwren05 = src1_16_bwren05;
            dma_data_mem_bwren06 = src1_16_bwren06;
            dma_data_mem_bwren07 = src1_16_bwren07;
            dma_data_mem_bwren08 = src1_16_bwren08;
            dma_data_mem_bwren09 = src1_16_bwren09;
            dma_data_mem_bwren10 = src1_16_bwren10;
            dma_data_mem_bwren11 = src1_16_bwren11;
            dma_data_mem_bwren12 = src1_16_bwren12;
            dma_data_mem_bwren13 = src1_16_bwren13;
            dma_data_mem_bwren14 = src1_16_bwren14;
            dma_data_mem_bwren15 = src1_16_bwren15;
            dma_data_mem_bwren16 = src1_16_bwren16;
            dma_data_mem_bwren17 = src1_16_bwren17;
            dma_data_mem_bwren18 = src1_16_bwren18;
            dma_data_mem_bwren19 = src1_16_bwren19;
            dma_data_mem_bwren20 = src1_16_bwren20;
            dma_data_mem_bwren21 = src1_16_bwren21;
            dma_data_mem_bwren22 = src1_16_bwren22;
            dma_data_mem_bwren23 = src1_16_bwren23;
            dma_data_mem_bwren24 = src1_16_bwren24;
            dma_data_mem_bwren25 = src1_16_bwren25;
            dma_data_mem_bwren26 = src1_16_bwren26;
            dma_data_mem_bwren27 = src1_16_bwren27;
            dma_data_mem_bwren28 = src1_16_bwren28;
            dma_data_mem_bwren29 = src1_16_bwren29;
            dma_data_mem_bwren30 = src1_16_bwren30;
            dma_data_mem_bwren31 = src1_16_bwren31;
            dma_data_mem_bwmod00 = src1_16_bwmod00;
            dma_data_mem_bwmod01 = src1_16_bwmod01;
            dma_data_mem_bwmod02 = src1_16_bwmod02;
            dma_data_mem_bwmod03 = src1_16_bwmod03;
            dma_data_mem_bwmod04 = src1_16_bwmod04;
            dma_data_mem_bwmod05 = src1_16_bwmod05;
            dma_data_mem_bwmod06 = src1_16_bwmod06;
            dma_data_mem_bwmod07 = src1_16_bwmod07;
            dma_data_mem_bwmod08 = src1_16_bwmod08;
            dma_data_mem_bwmod09 = src1_16_bwmod09;
            dma_data_mem_bwmod10 = src1_16_bwmod10;
            dma_data_mem_bwmod11 = src1_16_bwmod11;
            dma_data_mem_bwmod12 = src1_16_bwmod12;
            dma_data_mem_bwmod13 = src1_16_bwmod13;
            dma_data_mem_bwmod14 = src1_16_bwmod14;
            dma_data_mem_bwmod15 = src1_16_bwmod15;
            dma_data_mem_bwmod16 = src1_16_bwmod16;
            dma_data_mem_bwmod17 = src1_16_bwmod17;
            dma_data_mem_bwmod18 = src1_16_bwmod18;
            dma_data_mem_bwmod19 = src1_16_bwmod19;
            dma_data_mem_bwmod20 = src1_16_bwmod20;
            dma_data_mem_bwmod21 = src1_16_bwmod21;
            dma_data_mem_bwmod22 = src1_16_bwmod22;
            dma_data_mem_bwmod23 = src1_16_bwmod23;
            dma_data_mem_bwmod24 = src1_16_bwmod24;
            dma_data_mem_bwmod25 = src1_16_bwmod25;
            dma_data_mem_bwmod26 = src1_16_bwmod26;
            dma_data_mem_bwmod27 = src1_16_bwmod27;
            dma_data_mem_bwmod28 = src1_16_bwmod28;
            dma_data_mem_bwmod29 = src1_16_bwmod29;
            dma_data_mem_bwmod30 = src1_16_bwmod30;
            dma_data_mem_bwmod31 = src1_16_bwmod31;
            dma_data_mem_bce00   = src1_16_bce00;
            dma_data_mem_bce01   = src1_16_bce01;
            dma_data_mem_bce02   = src1_16_bce02;
            dma_data_mem_bce03   = src1_16_bce03;
            dma_data_mem_bce04   = src1_16_bce04;
            dma_data_mem_bce05   = src1_16_bce05;
            dma_data_mem_bce06   = src1_16_bce06;
            dma_data_mem_bce07   = src1_16_bce07;
            dma_data_mem_bce08   = src1_16_bce08;
            dma_data_mem_bce09   = src1_16_bce09;
            dma_data_mem_bce10   = src1_16_bce10;
            dma_data_mem_bce11   = src1_16_bce11;
            dma_data_mem_bce12   = src1_16_bce12;
            dma_data_mem_bce13   = src1_16_bce13;
            dma_data_mem_bce14   = src1_16_bce14;
            dma_data_mem_bce15   = src1_16_bce15;
            dma_data_mem_bce16   = src1_16_bce16;
            dma_data_mem_bce17   = src1_16_bce17;
            dma_data_mem_bce18   = src1_16_bce18;
            dma_data_mem_bce19   = src1_16_bce19;
            dma_data_mem_bce20   = src1_16_bce20;
            dma_data_mem_bce21   = src1_16_bce21;
            dma_data_mem_bce22   = src1_16_bce22;
            dma_data_mem_bce23   = src1_16_bce23;
            dma_data_mem_bce24   = src1_16_bce24;
            dma_data_mem_bce25   = src1_16_bce25;
            dma_data_mem_bce26   = src1_16_bce26;
            dma_data_mem_bce27   = src1_16_bce27;
            dma_data_mem_bce28   = src1_16_bce28;
            dma_data_mem_bce29   = src1_16_bce29;
            dma_data_mem_bce30   = src1_16_bce30;
            dma_data_mem_bce31   = src1_16_bce31;
            dma_data_mem_bwaddr00 = src1_16_bwaddr00;
            dma_data_mem_bwaddr01 = src1_16_bwaddr01;
            dma_data_mem_bwaddr02 = src1_16_bwaddr02;
            dma_data_mem_bwaddr03 = src1_16_bwaddr03;
            dma_data_mem_bwaddr04 = src1_16_bwaddr04;
            dma_data_mem_bwaddr05 = src1_16_bwaddr05;
            dma_data_mem_bwaddr06 = src1_16_bwaddr06;
            dma_data_mem_bwaddr07 = src1_16_bwaddr07;
            dma_data_mem_bwaddr08 = src1_16_bwaddr08;
            dma_data_mem_bwaddr09 = src1_16_bwaddr09;
            dma_data_mem_bwaddr10 = src1_16_bwaddr10;
            dma_data_mem_bwaddr11 = src1_16_bwaddr11;
            dma_data_mem_bwaddr12 = src1_16_bwaddr12;
            dma_data_mem_bwaddr13 = src1_16_bwaddr13;
            dma_data_mem_bwaddr14 = src1_16_bwaddr14;
            dma_data_mem_bwaddr15 = src1_16_bwaddr15;
            dma_data_mem_bwaddr16 = src1_16_bwaddr16;
            dma_data_mem_bwaddr17 = src1_16_bwaddr17;
            dma_data_mem_bwaddr18 = src1_16_bwaddr18;
            dma_data_mem_bwaddr19 = src1_16_bwaddr19;
            dma_data_mem_bwaddr20 = src1_16_bwaddr20;
            dma_data_mem_bwaddr21 = src1_16_bwaddr21;
            dma_data_mem_bwaddr22 = src1_16_bwaddr22;
            dma_data_mem_bwaddr23 = src1_16_bwaddr23;
            dma_data_mem_bwaddr24 = src1_16_bwaddr24;
            dma_data_mem_bwaddr25 = src1_16_bwaddr25;
            dma_data_mem_bwaddr26 = src1_16_bwaddr26;
            dma_data_mem_bwaddr27 = src1_16_bwaddr27;
            dma_data_mem_bwaddr28 = src1_16_bwaddr28;
            dma_data_mem_bwaddr29 = src1_16_bwaddr29;
            dma_data_mem_bwaddr30 = src1_16_bwaddr30;
            dma_data_mem_bwaddr31 = src1_16_bwaddr31;
            dma_data_mem_bwdata00 = {16'b0, src1_16_bwdata00};
            dma_data_mem_bwdata01 = {16'b0, src1_16_bwdata01};
            dma_data_mem_bwdata02 = {16'b0, src1_16_bwdata02};
            dma_data_mem_bwdata03 = {16'b0, src1_16_bwdata03};
            dma_data_mem_bwdata04 = {16'b0, src1_16_bwdata04};
            dma_data_mem_bwdata05 = {16'b0, src1_16_bwdata05};
            dma_data_mem_bwdata06 = {16'b0, src1_16_bwdata06};
            dma_data_mem_bwdata07 = {16'b0, src1_16_bwdata07};
            dma_data_mem_bwdata08 = {16'b0, src1_16_bwdata08};
            dma_data_mem_bwdata09 = {16'b0, src1_16_bwdata09};
            dma_data_mem_bwdata10 = {16'b0, src1_16_bwdata10};
            dma_data_mem_bwdata11 = {16'b0, src1_16_bwdata11};
            dma_data_mem_bwdata12 = {16'b0, src1_16_bwdata12};
            dma_data_mem_bwdata13 = {16'b0, src1_16_bwdata13};
            dma_data_mem_bwdata14 = {16'b0, src1_16_bwdata14};
            dma_data_mem_bwdata15 = {16'b0, src1_16_bwdata15};
            dma_data_mem_bwdata16 = {16'b0, src1_16_bwdata16};
            dma_data_mem_bwdata17 = {16'b0, src1_16_bwdata17};
            dma_data_mem_bwdata18 = {16'b0, src1_16_bwdata18};
            dma_data_mem_bwdata19 = {16'b0, src1_16_bwdata19};
            dma_data_mem_bwdata20 = {16'b0, src1_16_bwdata20};
            dma_data_mem_bwdata21 = {16'b0, src1_16_bwdata21};
            dma_data_mem_bwdata22 = {16'b0, src1_16_bwdata22};
            dma_data_mem_bwdata23 = {16'b0, src1_16_bwdata23};
            dma_data_mem_bwdata24 = {16'b0, src1_16_bwdata24};
            dma_data_mem_bwdata25 = {16'b0, src1_16_bwdata25};
            dma_data_mem_bwdata26 = {16'b0, src1_16_bwdata26};
            dma_data_mem_bwdata27 = {16'b0, src1_16_bwdata27};
            dma_data_mem_bwdata28 = {16'b0, src1_16_bwdata28};
            dma_data_mem_bwdata29 = {16'b0, src1_16_bwdata29};
            dma_data_mem_bwdata30 = {16'b0, src1_16_bwdata30};
            dma_data_mem_bwdata31 = {16'b0, src1_16_bwdata31};
        end
        INT8:
        begin
            dma_data_mem_bwren00 = src1_8_bwren00;
            dma_data_mem_bwren01 = src1_8_bwren01;
            dma_data_mem_bwren02 = src1_8_bwren02;
            dma_data_mem_bwren03 = src1_8_bwren03;
            dma_data_mem_bwren04 = src1_8_bwren04;
            dma_data_mem_bwren05 = src1_8_bwren05;
            dma_data_mem_bwren06 = src1_8_bwren06;
            dma_data_mem_bwren07 = src1_8_bwren07;
            dma_data_mem_bwren08 = src1_8_bwren08;
            dma_data_mem_bwren09 = src1_8_bwren09;
            dma_data_mem_bwren10 = src1_8_bwren10;
            dma_data_mem_bwren11 = src1_8_bwren11;
            dma_data_mem_bwren12 = src1_8_bwren12;
            dma_data_mem_bwren13 = src1_8_bwren13;
            dma_data_mem_bwren14 = src1_8_bwren14;
            dma_data_mem_bwren15 = src1_8_bwren15;
            dma_data_mem_bwren16 = 1'b0;
            dma_data_mem_bwren17 = 1'b0;
            dma_data_mem_bwren18 = 1'b0;
            dma_data_mem_bwren19 = 1'b0;
            dma_data_mem_bwren20 = 1'b0;
            dma_data_mem_bwren21 = 1'b0;
            dma_data_mem_bwren22 = 1'b0;
            dma_data_mem_bwren23 = 1'b0;
            dma_data_mem_bwren24 = 1'b0;
            dma_data_mem_bwren25 = 1'b0;
            dma_data_mem_bwren26 = 1'b0;
            dma_data_mem_bwren27 = 1'b0;
            dma_data_mem_bwren28 = 1'b0;
            dma_data_mem_bwren29 = 1'b0;
            dma_data_mem_bwren30 = 1'b0;
            dma_data_mem_bwren31 = 1'b0;
            dma_data_mem_bwmod00 = src1_8_bwmod00;
            dma_data_mem_bwmod01 = src1_8_bwmod01;
            dma_data_mem_bwmod02 = src1_8_bwmod02;
            dma_data_mem_bwmod03 = src1_8_bwmod03;
            dma_data_mem_bwmod04 = src1_8_bwmod04;
            dma_data_mem_bwmod05 = src1_8_bwmod05;
            dma_data_mem_bwmod06 = src1_8_bwmod06;
            dma_data_mem_bwmod07 = src1_8_bwmod07;
            dma_data_mem_bwmod08 = src1_8_bwmod08;
            dma_data_mem_bwmod09 = src1_8_bwmod09;
            dma_data_mem_bwmod10 = src1_8_bwmod10;
            dma_data_mem_bwmod11 = src1_8_bwmod11;
            dma_data_mem_bwmod12 = src1_8_bwmod12;
            dma_data_mem_bwmod13 = src1_8_bwmod13;
            dma_data_mem_bwmod14 = src1_8_bwmod14;
            dma_data_mem_bwmod15 = src1_8_bwmod15;
            dma_data_mem_bwmod16 = 2'b0;
            dma_data_mem_bwmod17 = 2'b0;
            dma_data_mem_bwmod18 = 2'b0;
            dma_data_mem_bwmod19 = 2'b0;
            dma_data_mem_bwmod20 = 2'b0;
            dma_data_mem_bwmod21 = 2'b0;
            dma_data_mem_bwmod22 = 2'b0;
            dma_data_mem_bwmod23 = 2'b0;
            dma_data_mem_bwmod24 = 2'b0;
            dma_data_mem_bwmod25 = 2'b0;
            dma_data_mem_bwmod26 = 2'b0;
            dma_data_mem_bwmod27 = 2'b0;
            dma_data_mem_bwmod28 = 2'b0;
            dma_data_mem_bwmod29 = 2'b0;
            dma_data_mem_bwmod30 = 2'b0;
            dma_data_mem_bwmod31 = 2'b0;
            dma_data_mem_bce00   = src1_8_bce00;
            dma_data_mem_bce01   = src1_8_bce01;
            dma_data_mem_bce02   = src1_8_bce02;
            dma_data_mem_bce03   = src1_8_bce03;
            dma_data_mem_bce04   = src1_8_bce04;
            dma_data_mem_bce05   = src1_8_bce05;
            dma_data_mem_bce06   = src1_8_bce06;
            dma_data_mem_bce07   = src1_8_bce07;
            dma_data_mem_bce08   = src1_8_bce08;
            dma_data_mem_bce09   = src1_8_bce09;
            dma_data_mem_bce10   = src1_8_bce10;
            dma_data_mem_bce11   = src1_8_bce11;
            dma_data_mem_bce12   = src1_8_bce12;
            dma_data_mem_bce13   = src1_8_bce13;
            dma_data_mem_bce14   = src1_8_bce14;
            dma_data_mem_bce15   = src1_8_bce15;
            dma_data_mem_bce16   = 1'b0;
            dma_data_mem_bce17   = 1'b0;
            dma_data_mem_bce18   = 1'b0;
            dma_data_mem_bce19   = 1'b0;
            dma_data_mem_bce20   = 1'b0;
            dma_data_mem_bce21   = 1'b0;
            dma_data_mem_bce22   = 1'b0;
            dma_data_mem_bce23   = 1'b0;
            dma_data_mem_bce24   = 1'b0;
            dma_data_mem_bce25   = 1'b0;
            dma_data_mem_bce26   = 1'b0;
            dma_data_mem_bce27   = 1'b0;
            dma_data_mem_bce28   = 1'b0;
            dma_data_mem_bce29   = 1'b0;
            dma_data_mem_bce30   = 1'b0;
            dma_data_mem_bce31   = 1'b0;
            dma_data_mem_bwaddr00 = src1_8_bwaddr00;
            dma_data_mem_bwaddr01 = src1_8_bwaddr01;
            dma_data_mem_bwaddr02 = src1_8_bwaddr02;
            dma_data_mem_bwaddr03 = src1_8_bwaddr03;
            dma_data_mem_bwaddr04 = src1_8_bwaddr04;
            dma_data_mem_bwaddr05 = src1_8_bwaddr05;
            dma_data_mem_bwaddr06 = src1_8_bwaddr06;
            dma_data_mem_bwaddr07 = src1_8_bwaddr07;
            dma_data_mem_bwaddr08 = src1_8_bwaddr08;
            dma_data_mem_bwaddr09 = src1_8_bwaddr09;
            dma_data_mem_bwaddr10 = src1_8_bwaddr10;
            dma_data_mem_bwaddr11 = src1_8_bwaddr11;
            dma_data_mem_bwaddr12 = src1_8_bwaddr12;
            dma_data_mem_bwaddr13 = src1_8_bwaddr13;
            dma_data_mem_bwaddr14 = src1_8_bwaddr14;
            dma_data_mem_bwaddr15 = src1_8_bwaddr15;
            dma_data_mem_bwaddr16 = 4'b0;
            dma_data_mem_bwaddr17 = 4'b0;
            dma_data_mem_bwaddr18 = 4'b0;
            dma_data_mem_bwaddr19 = 4'b0;
            dma_data_mem_bwaddr20 = 4'b0;
            dma_data_mem_bwaddr21 = 4'b0;
            dma_data_mem_bwaddr22 = 4'b0;
            dma_data_mem_bwaddr23 = 4'b0;
            dma_data_mem_bwaddr24 = 4'b0;
            dma_data_mem_bwaddr25 = 4'b0;
            dma_data_mem_bwaddr26 = 4'b0;
            dma_data_mem_bwaddr27 = 4'b0;
            dma_data_mem_bwaddr28 = 4'b0;
            dma_data_mem_bwaddr29 = 4'b0;
            dma_data_mem_bwaddr30 = 4'b0;
            dma_data_mem_bwaddr31 = 4'b0;
            dma_data_mem_bwdata00 = {16'b0, src1_8_bwdata00};
            dma_data_mem_bwdata01 = {16'b0, src1_8_bwdata01};
            dma_data_mem_bwdata02 = {16'b0, src1_8_bwdata02};
            dma_data_mem_bwdata03 = {16'b0, src1_8_bwdata03};
            dma_data_mem_bwdata04 = {16'b0, src1_8_bwdata04};
            dma_data_mem_bwdata05 = {16'b0, src1_8_bwdata05};
            dma_data_mem_bwdata06 = {16'b0, src1_8_bwdata06};
            dma_data_mem_bwdata07 = {16'b0, src1_8_bwdata07};
            dma_data_mem_bwdata08 = {16'b0, src1_8_bwdata08};
            dma_data_mem_bwdata09 = {16'b0, src1_8_bwdata09};
            dma_data_mem_bwdata10 = {16'b0, src1_8_bwdata10};
            dma_data_mem_bwdata11 = {16'b0, src1_8_bwdata11};
            dma_data_mem_bwdata12 = {16'b0, src1_8_bwdata12};
            dma_data_mem_bwdata13 = {16'b0, src1_8_bwdata13};
            dma_data_mem_bwdata14 = {16'b0, src1_8_bwdata14};
            dma_data_mem_bwdata15 = {16'b0, src1_8_bwdata15};
            dma_data_mem_bwdata16 = 32'b0;
            dma_data_mem_bwdata17 = 32'b0;
            dma_data_mem_bwdata18 = 32'b0;
            dma_data_mem_bwdata19 = 32'b0;
            dma_data_mem_bwdata20 = 32'b0;
            dma_data_mem_bwdata21 = 32'b0;
            dma_data_mem_bwdata22 = 32'b0;
            dma_data_mem_bwdata23 = 32'b0;
            dma_data_mem_bwdata24 = 32'b0;
            dma_data_mem_bwdata25 = 32'b0;
            dma_data_mem_bwdata26 = 32'b0;
            dma_data_mem_bwdata27 = 32'b0;
            dma_data_mem_bwdata28 = 32'b0;
            dma_data_mem_bwdata29 = 32'b0;
            dma_data_mem_bwdata30 = 32'b0;
            dma_data_mem_bwdata31 = 32'b0;
        end
        INT4:
        begin
            dma_data_mem_bwren00 = src1_4_bwren00;
            dma_data_mem_bwren01 = src1_4_bwren01;
            dma_data_mem_bwren02 = src1_4_bwren02;
            dma_data_mem_bwren03 = src1_4_bwren03;
            dma_data_mem_bwren04 = src1_4_bwren04;
            dma_data_mem_bwren05 = src1_4_bwren05;
            dma_data_mem_bwren06 = src1_4_bwren06;
            dma_data_mem_bwren07 = src1_4_bwren07;
            dma_data_mem_bwren08 = src1_4_bwren08;
            dma_data_mem_bwren09 = src1_4_bwren09;
            dma_data_mem_bwren10 = src1_4_bwren10;
            dma_data_mem_bwren11 = src1_4_bwren11;
            dma_data_mem_bwren12 = src1_4_bwren12;
            dma_data_mem_bwren13 = src1_4_bwren13;
            dma_data_mem_bwren14 = src1_4_bwren14;
            dma_data_mem_bwren15 = src1_4_bwren15;
            dma_data_mem_bwren16 = 1'b0;
            dma_data_mem_bwren17 = 1'b0;
            dma_data_mem_bwren18 = 1'b0;
            dma_data_mem_bwren19 = 1'b0;
            dma_data_mem_bwren20 = 1'b0;
            dma_data_mem_bwren21 = 1'b0;
            dma_data_mem_bwren22 = 1'b0;
            dma_data_mem_bwren23 = 1'b0;
            dma_data_mem_bwren24 = 1'b0;
            dma_data_mem_bwren25 = 1'b0;
            dma_data_mem_bwren26 = 1'b0;
            dma_data_mem_bwren27 = 1'b0;
            dma_data_mem_bwren28 = 1'b0;
            dma_data_mem_bwren29 = 1'b0;
            dma_data_mem_bwren30 = 1'b0;
            dma_data_mem_bwren31 = 1'b0;
            dma_data_mem_bwmod00 = src1_4_bwmod00;
            dma_data_mem_bwmod01 = src1_4_bwmod01;
            dma_data_mem_bwmod02 = src1_4_bwmod02;
            dma_data_mem_bwmod03 = src1_4_bwmod03;
            dma_data_mem_bwmod04 = src1_4_bwmod04;
            dma_data_mem_bwmod05 = src1_4_bwmod05;
            dma_data_mem_bwmod06 = src1_4_bwmod06;
            dma_data_mem_bwmod07 = src1_4_bwmod07;
            dma_data_mem_bwmod08 = src1_4_bwmod08;
            dma_data_mem_bwmod09 = src1_4_bwmod09;
            dma_data_mem_bwmod10 = src1_4_bwmod10;
            dma_data_mem_bwmod11 = src1_4_bwmod11;
            dma_data_mem_bwmod12 = src1_4_bwmod12;
            dma_data_mem_bwmod13 = src1_4_bwmod13;
            dma_data_mem_bwmod14 = src1_4_bwmod14;
            dma_data_mem_bwmod15 = src1_4_bwmod15;
            dma_data_mem_bwmod16 = 2'b0;
            dma_data_mem_bwmod17 = 2'b0;
            dma_data_mem_bwmod18 = 2'b0;
            dma_data_mem_bwmod19 = 2'b0;
            dma_data_mem_bwmod20 = 2'b0;
            dma_data_mem_bwmod21 = 2'b0;
            dma_data_mem_bwmod22 = 2'b0;
            dma_data_mem_bwmod23 = 2'b0;
            dma_data_mem_bwmod24 = 2'b0;
            dma_data_mem_bwmod25 = 2'b0;
            dma_data_mem_bwmod26 = 2'b0;
            dma_data_mem_bwmod27 = 2'b0;
            dma_data_mem_bwmod28 = 2'b0;
            dma_data_mem_bwmod29 = 2'b0;
            dma_data_mem_bwmod30 = 2'b0;
            dma_data_mem_bwmod31 = 2'b0;
            dma_data_mem_bce00   = src1_4_bce00;
            dma_data_mem_bce01   = src1_4_bce01;
            dma_data_mem_bce02   = src1_4_bce02;
            dma_data_mem_bce03   = src1_4_bce03;
            dma_data_mem_bce04   = src1_4_bce04;
            dma_data_mem_bce05   = src1_4_bce05;
            dma_data_mem_bce06   = src1_4_bce06;
            dma_data_mem_bce07   = src1_4_bce07;
            dma_data_mem_bce08   = src1_4_bce08;
            dma_data_mem_bce09   = src1_4_bce09;
            dma_data_mem_bce10   = src1_4_bce10;
            dma_data_mem_bce11   = src1_4_bce11;
            dma_data_mem_bce12   = src1_4_bce12;
            dma_data_mem_bce13   = src1_4_bce13;
            dma_data_mem_bce14   = src1_4_bce14;
            dma_data_mem_bce15   = src1_4_bce15;
            dma_data_mem_bce16   = 1'b0;
            dma_data_mem_bce17   = 1'b0;
            dma_data_mem_bce18   = 1'b0;
            dma_data_mem_bce19   = 1'b0;
            dma_data_mem_bce20   = 1'b0;
            dma_data_mem_bce21   = 1'b0;
            dma_data_mem_bce22   = 1'b0;
            dma_data_mem_bce23   = 1'b0;
            dma_data_mem_bce24   = 1'b0;
            dma_data_mem_bce25   = 1'b0;
            dma_data_mem_bce26   = 1'b0;
            dma_data_mem_bce27   = 1'b0;
            dma_data_mem_bce28   = 1'b0;
            dma_data_mem_bce29   = 1'b0;
            dma_data_mem_bce30   = 1'b0;
            dma_data_mem_bce31   = 1'b0;
            dma_data_mem_bwaddr00 = src1_4_bwaddr00;
            dma_data_mem_bwaddr01 = src1_4_bwaddr01;
            dma_data_mem_bwaddr02 = src1_4_bwaddr02;
            dma_data_mem_bwaddr03 = src1_4_bwaddr03;
            dma_data_mem_bwaddr04 = src1_4_bwaddr04;
            dma_data_mem_bwaddr05 = src1_4_bwaddr05;
            dma_data_mem_bwaddr06 = src1_4_bwaddr06;
            dma_data_mem_bwaddr07 = src1_4_bwaddr07;
            dma_data_mem_bwaddr08 = src1_4_bwaddr08;
            dma_data_mem_bwaddr09 = src1_4_bwaddr09;
            dma_data_mem_bwaddr10 = src1_4_bwaddr10;
            dma_data_mem_bwaddr11 = src1_4_bwaddr11;
            dma_data_mem_bwaddr12 = src1_4_bwaddr12;
            dma_data_mem_bwaddr13 = src1_4_bwaddr13;
            dma_data_mem_bwaddr14 = src1_4_bwaddr14;
            dma_data_mem_bwaddr15 = src1_4_bwaddr15;
            dma_data_mem_bwaddr16 = 4'b0;
            dma_data_mem_bwaddr17 = 4'b0;
            dma_data_mem_bwaddr18 = 4'b0;
            dma_data_mem_bwaddr19 = 4'b0;
            dma_data_mem_bwaddr20 = 4'b0;
            dma_data_mem_bwaddr21 = 4'b0;
            dma_data_mem_bwaddr22 = 4'b0;
            dma_data_mem_bwaddr23 = 4'b0;
            dma_data_mem_bwaddr24 = 4'b0;
            dma_data_mem_bwaddr25 = 4'b0;
            dma_data_mem_bwaddr26 = 4'b0;
            dma_data_mem_bwaddr27 = 4'b0;
            dma_data_mem_bwaddr28 = 4'b0;
            dma_data_mem_bwaddr29 = 4'b0;
            dma_data_mem_bwaddr30 = 4'b0;
            dma_data_mem_bwaddr31 = 4'b0;
            dma_data_mem_bwdata00 = {16'b0, src1_4_bwdata00};
            dma_data_mem_bwdata01 = {16'b0, src1_4_bwdata01};
            dma_data_mem_bwdata02 = {16'b0, src1_4_bwdata02};
            dma_data_mem_bwdata03 = {16'b0, src1_4_bwdata03};
            dma_data_mem_bwdata04 = {16'b0, src1_4_bwdata04};
            dma_data_mem_bwdata05 = {16'b0, src1_4_bwdata05};
            dma_data_mem_bwdata06 = {16'b0, src1_4_bwdata06};
            dma_data_mem_bwdata07 = {16'b0, src1_4_bwdata07};
            dma_data_mem_bwdata08 = {16'b0, src1_4_bwdata08};
            dma_data_mem_bwdata09 = {16'b0, src1_4_bwdata09};
            dma_data_mem_bwdata10 = {16'b0, src1_4_bwdata10};
            dma_data_mem_bwdata11 = {16'b0, src1_4_bwdata11};
            dma_data_mem_bwdata12 = {16'b0, src1_4_bwdata12};
            dma_data_mem_bwdata13 = {16'b0, src1_4_bwdata13};
            dma_data_mem_bwdata14 = {16'b0, src1_4_bwdata14};
            dma_data_mem_bwdata15 = {16'b0, src1_4_bwdata15};
            dma_data_mem_bwdata16 = 32'b0;
            dma_data_mem_bwdata17 = 32'b0;
            dma_data_mem_bwdata18 = 32'b0;
            dma_data_mem_bwdata19 = 32'b0;
            dma_data_mem_bwdata20 = 32'b0;
            dma_data_mem_bwdata21 = 32'b0;
            dma_data_mem_bwdata22 = 32'b0;
            dma_data_mem_bwdata23 = 32'b0;
            dma_data_mem_bwdata24 = 32'b0;
            dma_data_mem_bwdata25 = 32'b0;
            dma_data_mem_bwdata26 = 32'b0;
            dma_data_mem_bwdata27 = 32'b0;
            dma_data_mem_bwdata28 = 32'b0;
            dma_data_mem_bwdata29 = 32'b0;
            dma_data_mem_bwdata30 = 32'b0;
            dma_data_mem_bwdata31 = 32'b0;
        end
        default:
        begin
            dma_data_mem_bwren00 = 2'b0;
            dma_data_mem_bwren01 = 2'b0;
            dma_data_mem_bwren02 = 2'b0;
            dma_data_mem_bwren03 = 2'b0;
            dma_data_mem_bwren04 = 2'b0;
            dma_data_mem_bwren05 = 2'b0;
            dma_data_mem_bwren06 = 2'b0;
            dma_data_mem_bwren07 = 2'b0;
            dma_data_mem_bwren08 = 2'b0;
            dma_data_mem_bwren09 = 2'b0;
            dma_data_mem_bwren10 = 2'b0;
            dma_data_mem_bwren11 = 2'b0;
            dma_data_mem_bwren12 = 2'b0;
            dma_data_mem_bwren13 = 2'b0;
            dma_data_mem_bwren14 = 2'b0;
            dma_data_mem_bwren15 = 2'b0;
            dma_data_mem_bwren16 = 2'b0;
            dma_data_mem_bwren17 = 2'b0;
            dma_data_mem_bwren18 = 2'b0;
            dma_data_mem_bwren19 = 2'b0;
            dma_data_mem_bwren20 = 2'b0;
            dma_data_mem_bwren21 = 2'b0;
            dma_data_mem_bwren22 = 2'b0;
            dma_data_mem_bwren23 = 2'b0;
            dma_data_mem_bwren24 = 2'b0;
            dma_data_mem_bwren25 = 2'b0;
            dma_data_mem_bwren26 = 2'b0;
            dma_data_mem_bwren27 = 2'b0;
            dma_data_mem_bwren28 = 2'b0;
            dma_data_mem_bwren29 = 2'b0;
            dma_data_mem_bwren30 = 2'b0;
            dma_data_mem_bwren31 = 2'b0;
            dma_data_mem_bwmod00 = 2'b0;
            dma_data_mem_bwmod01 = 2'b0;
            dma_data_mem_bwmod02 = 2'b0;
            dma_data_mem_bwmod03 = 2'b0;
            dma_data_mem_bwmod04 = 2'b0;
            dma_data_mem_bwmod05 = 2'b0;
            dma_data_mem_bwmod06 = 2'b0;
            dma_data_mem_bwmod07 = 2'b0;
            dma_data_mem_bwmod08 = 2'b0;
            dma_data_mem_bwmod09 = 2'b0;
            dma_data_mem_bwmod10 = 2'b0;
            dma_data_mem_bwmod11 = 2'b0;
            dma_data_mem_bwmod12 = 2'b0;
            dma_data_mem_bwmod13 = 2'b0;
            dma_data_mem_bwmod14 = 2'b0;
            dma_data_mem_bwmod15 = 2'b0;
            dma_data_mem_bwmod16 = 2'b0;
            dma_data_mem_bwmod17 = 2'b0;
            dma_data_mem_bwmod18 = 2'b0;
            dma_data_mem_bwmod19 = 2'b0;
            dma_data_mem_bwmod20 = 2'b0;
            dma_data_mem_bwmod21 = 2'b0;
            dma_data_mem_bwmod22 = 2'b0;
            dma_data_mem_bwmod23 = 2'b0;
            dma_data_mem_bwmod24 = 2'b0;
            dma_data_mem_bwmod25 = 2'b0;
            dma_data_mem_bwmod26 = 2'b0;
            dma_data_mem_bwmod27 = 2'b0;
            dma_data_mem_bwmod28 = 2'b0;
            dma_data_mem_bwmod29 = 2'b0;
            dma_data_mem_bwmod30 = 2'b0;
            dma_data_mem_bwmod31 = 2'b0;
            dma_data_mem_bce00   = 1'b0;
            dma_data_mem_bce01   = 1'b0;
            dma_data_mem_bce02   = 1'b0;
            dma_data_mem_bce03   = 1'b0;
            dma_data_mem_bce04   = 1'b0;
            dma_data_mem_bce05   = 1'b0;
            dma_data_mem_bce06   = 1'b0;
            dma_data_mem_bce07   = 1'b0;
            dma_data_mem_bce08   = 1'b0;
            dma_data_mem_bce09   = 1'b0;
            dma_data_mem_bce10   = 1'b0;
            dma_data_mem_bce11   = 1'b0;
            dma_data_mem_bce12   = 1'b0;
            dma_data_mem_bce13   = 1'b0;
            dma_data_mem_bce14   = 1'b0;
            dma_data_mem_bce15   = 1'b0;
            dma_data_mem_bce16   = 1'b0;
            dma_data_mem_bce17   = 1'b0;
            dma_data_mem_bce18   = 1'b0;
            dma_data_mem_bce19   = 1'b0;
            dma_data_mem_bce20   = 1'b0;
            dma_data_mem_bce21   = 1'b0;
            dma_data_mem_bce22   = 1'b0;
            dma_data_mem_bce23   = 1'b0;
            dma_data_mem_bce24   = 1'b0;
            dma_data_mem_bce25   = 1'b0;
            dma_data_mem_bce26   = 1'b0;
            dma_data_mem_bce27   = 1'b0;
            dma_data_mem_bce28   = 1'b0;
            dma_data_mem_bce29   = 1'b0;
            dma_data_mem_bce30   = 1'b0;
            dma_data_mem_bce31   = 1'b0;
            dma_data_mem_bwaddr00 = 4'b0;
            dma_data_mem_bwaddr01 = 4'b0;
            dma_data_mem_bwaddr02 = 4'b0;
            dma_data_mem_bwaddr03 = 4'b0;
            dma_data_mem_bwaddr04 = 4'b0;
            dma_data_mem_bwaddr05 = 4'b0;
            dma_data_mem_bwaddr06 = 4'b0;
            dma_data_mem_bwaddr07 = 4'b0;
            dma_data_mem_bwaddr08 = 4'b0;
            dma_data_mem_bwaddr09 = 4'b0;
            dma_data_mem_bwaddr10 = 4'b0;
            dma_data_mem_bwaddr11 = 4'b0;
            dma_data_mem_bwaddr12 = 4'b0;
            dma_data_mem_bwaddr13 = 4'b0;
            dma_data_mem_bwaddr14 = 4'b0;
            dma_data_mem_bwaddr15 = 4'b0;
            dma_data_mem_bwaddr16 = 4'b0;
            dma_data_mem_bwaddr17 = 4'b0;
            dma_data_mem_bwaddr18 = 4'b0;
            dma_data_mem_bwaddr19 = 4'b0;
            dma_data_mem_bwaddr20 = 4'b0;
            dma_data_mem_bwaddr21 = 4'b0;
            dma_data_mem_bwaddr22 = 4'b0;
            dma_data_mem_bwaddr23 = 4'b0;
            dma_data_mem_bwaddr24 = 4'b0;
            dma_data_mem_bwaddr25 = 4'b0;
            dma_data_mem_bwaddr26 = 4'b0;
            dma_data_mem_bwaddr27 = 4'b0;
            dma_data_mem_bwaddr28 = 4'b0;
            dma_data_mem_bwaddr29 = 4'b0;
            dma_data_mem_bwaddr30 = 4'b0;
            dma_data_mem_bwaddr31 = 4'b0;
            dma_data_mem_bwdata00 = 32'b0;
            dma_data_mem_bwdata01 = 32'b0;
            dma_data_mem_bwdata02 = 32'b0;
            dma_data_mem_bwdata03 = 32'b0;
            dma_data_mem_bwdata04 = 32'b0;
            dma_data_mem_bwdata05 = 32'b0;
            dma_data_mem_bwdata06 = 32'b0;
            dma_data_mem_bwdata07 = 32'b0;
            dma_data_mem_bwdata08 = 32'b0;
            dma_data_mem_bwdata09 = 32'b0;
            dma_data_mem_bwdata10 = 32'b0;
            dma_data_mem_bwdata11 = 32'b0;
            dma_data_mem_bwdata12 = 32'b0;
            dma_data_mem_bwdata13 = 32'b0;
            dma_data_mem_bwdata14 = 32'b0;
            dma_data_mem_bwdata15 = 32'b0;
            dma_data_mem_bwdata16 = 32'b0;
            dma_data_mem_bwdata17 = 32'b0;
            dma_data_mem_bwdata18 = 32'b0;
            dma_data_mem_bwdata19 = 32'b0;
            dma_data_mem_bwdata20 = 32'b0;
            dma_data_mem_bwdata21 = 32'b0;
            dma_data_mem_bwdata22 = 32'b0;
            dma_data_mem_bwdata23 = 32'b0;
            dma_data_mem_bwdata24 = 32'b0;
            dma_data_mem_bwdata25 = 32'b0;
            dma_data_mem_bwdata26 = 32'b0;
            dma_data_mem_bwdata27 = 32'b0;
            dma_data_mem_bwdata28 = 32'b0;
            dma_data_mem_bwdata29 = 32'b0;
            dma_data_mem_bwdata30 = 32'b0;
            dma_data_mem_bwdata31 = 32'b0;
        end
    endcase
end

always @(*) begin
    if(!rst_n) begin
        dma_data_mem_bwmod32  = 2'b0;
        dma_data_mem_bwmod33  = 2'b0;
        dma_data_mem_bwmod34  = 2'b0;
        dma_data_mem_bwmod35  = 2'b0;
        dma_data_mem_bwmod36  = 2'b0;
        dma_data_mem_bwmod37  = 2'b0;
        dma_data_mem_bwmod38  = 2'b0;
        dma_data_mem_bwmod39  = 2'b0;
        dma_data_mem_bwren32  = 1'b0;
        dma_data_mem_bwren33  = 1'b0;
        dma_data_mem_bwren34  = 1'b0;
        dma_data_mem_bwren35  = 1'b0;
        dma_data_mem_bwren36  = 1'b0;
        dma_data_mem_bwren37  = 1'b0;
        dma_data_mem_bwren38  = 1'b0;
        dma_data_mem_bwren39  = 1'b0;
        dma_data_mem_bwren40  = 1'b0;
        dma_data_mem_bwren41  = 1'b0;
        dma_data_mem_bwren42  = 1'b0;
        dma_data_mem_bwren43  = 1'b0;
        dma_data_mem_bwren44  = 1'b0;
        dma_data_mem_bwren45  = 1'b0;
        dma_data_mem_bwren46  = 1'b0;
        dma_data_mem_bwren47  = 1'b0;
        dma_data_mem_bce32    = 1'b0;
        dma_data_mem_bce33    = 1'b0;
        dma_data_mem_bce34    = 1'b0;
        dma_data_mem_bce35    = 1'b0;
        dma_data_mem_bce36    = 1'b0;
        dma_data_mem_bce37    = 1'b0;
        dma_data_mem_bce38    = 1'b0;
        dma_data_mem_bce39    = 1'b0;
        dma_data_mem_bce40    = 1'b0;
        dma_data_mem_bce41    = 1'b0;
        dma_data_mem_bce42    = 1'b0;
        dma_data_mem_bce43    = 1'b0;
        dma_data_mem_bce44    = 1'b0;
        dma_data_mem_bce45    = 1'b0;
        dma_data_mem_bce46    = 1'b0;
        dma_data_mem_bce47    = 1'b0;
        dma_data_mem_bwaddr32 = 4'b0;
        dma_data_mem_bwaddr33 = 4'b0;
        dma_data_mem_bwaddr34 = 4'b0;
        dma_data_mem_bwaddr35 = 4'b0;
        dma_data_mem_bwaddr36 = 4'b0;
        dma_data_mem_bwaddr37 = 4'b0;
        dma_data_mem_bwaddr38 = 4'b0;
        dma_data_mem_bwaddr39 = 4'b0;
        dma_data_mem_bwaddr40 = 4'b0;
        dma_data_mem_bwaddr41 = 4'b0;
        dma_data_mem_bwaddr42 = 4'b0;
        dma_data_mem_bwaddr43 = 4'b0;
        dma_data_mem_bwaddr44 = 4'b0;
        dma_data_mem_bwaddr45 = 4'b0;
        dma_data_mem_bwaddr46 = 4'b0;
        dma_data_mem_bwaddr47 = 4'b0;
        dma_data_mem_bwaddr96 = 4'b0;
        dma_data_mem_bwaddr97 = 4'b0;
        dma_data_mem_bwaddr98 = 4'b0;
        dma_data_mem_bwaddr99 = 4'b0;
        dma_data_mem_bwaddr100 = 4'b0;
        dma_data_mem_bwaddr101 = 4'b0;
        dma_data_mem_bwaddr102 = 4'b0;
        dma_data_mem_bwaddr103 = 4'b0;
        dma_data_mem_bwaddr104 = 4'b0;
        dma_data_mem_bwaddr105 = 4'b0;
        dma_data_mem_bwaddr106 = 4'b0;
        dma_data_mem_bwaddr107 = 4'b0;
        dma_data_mem_bwaddr108 = 4'b0;
        dma_data_mem_bwaddr109 = 4'b0;
        dma_data_mem_bwaddr110 = 4'b0;
        dma_data_mem_bwaddr111 = 4'b0;
        dma_data_mem_bwdata32 = 64'b0;
        dma_data_mem_bwdata33 = 64'b0;
        dma_data_mem_bwdata34 = 64'b0;
        dma_data_mem_bwdata35 = 64'b0;
        dma_data_mem_bwdata36 = 64'b0;
        dma_data_mem_bwdata37 = 64'b0;
        dma_data_mem_bwdata38 = 64'b0;
        dma_data_mem_bwdata39 = 64'b0;
        dma_data_mem_bwdata40 = 32'b0;
        dma_data_mem_bwdata41 = 32'b0;
        dma_data_mem_bwdata42 = 32'b0;
        dma_data_mem_bwdata43 = 32'b0;
        dma_data_mem_bwdata44 = 32'b0;
        dma_data_mem_bwdata45 = 32'b0;
        dma_data_mem_bwdata46 = 32'b0;
        dma_data_mem_bwdata47 = 32'b0;
        dma_data_mem_bwdata96 = 32'b0;
        dma_data_mem_bwdata97 = 32'b0;
        dma_data_mem_bwdata98 = 32'b0;
        dma_data_mem_bwdata99 = 32'b0;
        dma_data_mem_bwdata100 = 32'b0;
        dma_data_mem_bwdata101 = 32'b0;
        dma_data_mem_bwdata102 = 32'b0;
        dma_data_mem_bwdata103 = 32'b0;
        dma_data_mem_bwdata104 = 32'b0;
        dma_data_mem_bwdata105 = 32'b0;
        dma_data_mem_bwdata106 = 32'b0;
        dma_data_mem_bwdata107 = 32'b0;
        dma_data_mem_bwdata108 = 32'b0;
        dma_data_mem_bwdata109 = 32'b0;
        dma_data_mem_bwdata110 = 32'b0;
        dma_data_mem_bwdata111 = 32'b0;
    end else begin
        if(!sparse_i) begin
            dma_data_mem_bwmod32  = src2_bwmod32;
            dma_data_mem_bwmod33  = src2_bwmod33;
            dma_data_mem_bwmod34  = src2_bwmod34;
            dma_data_mem_bwmod35  = src2_bwmod35;
            dma_data_mem_bwmod36  = src2_bwmod36;
            dma_data_mem_bwmod37  = src2_bwmod37;
            dma_data_mem_bwmod38  = src2_bwmod38;
            dma_data_mem_bwmod39  = src2_bwmod39;
            dma_data_mem_bwren32  = src2_bwren32;
            dma_data_mem_bwren33  = src2_bwren33;
            dma_data_mem_bwren34  = src2_bwren34;
            dma_data_mem_bwren35  = src2_bwren35;
            dma_data_mem_bwren36  = src2_bwren36;
            dma_data_mem_bwren37  = src2_bwren37;
            dma_data_mem_bwren38  = src2_bwren38;
            dma_data_mem_bwren39  = src2_bwren39;
            dma_data_mem_bwren40  = src2_bwren40;
            dma_data_mem_bwren41  = src2_bwren41;
            dma_data_mem_bwren42  = src2_bwren42;
            dma_data_mem_bwren43  = src2_bwren43;
            dma_data_mem_bwren44  = src2_bwren44;
            dma_data_mem_bwren45  = src2_bwren45;
            dma_data_mem_bwren46  = src2_bwren46;
            dma_data_mem_bwren47  = src2_bwren47;
            dma_data_mem_bce32    = src2_bce32; 
            dma_data_mem_bce33    = src2_bce33;
            dma_data_mem_bce34    = src2_bce34;
            dma_data_mem_bce35    = src2_bce35;
            dma_data_mem_bce36    = src2_bce36;
            dma_data_mem_bce37    = src2_bce37;
            dma_data_mem_bce38    = src2_bce38;
            dma_data_mem_bce39    = src2_bce39;
            dma_data_mem_bce40    = src2_bce40;
            dma_data_mem_bce41    = src2_bce41;
            dma_data_mem_bce42    = src2_bce42;
            dma_data_mem_bce43    = src2_bce43;
            dma_data_mem_bce44    = src2_bce44;
            dma_data_mem_bce45    = src2_bce45;
            dma_data_mem_bce46    = src2_bce46;
            dma_data_mem_bce47    = src2_bce47;
            dma_data_mem_bwaddr32 = src2_bwaddr32; 
            dma_data_mem_bwaddr33 = src2_bwaddr33;
            dma_data_mem_bwaddr34 = src2_bwaddr34;
            dma_data_mem_bwaddr35 = src2_bwaddr35;
            dma_data_mem_bwaddr36 = src2_bwaddr36;
            dma_data_mem_bwaddr37 = src2_bwaddr37;
            dma_data_mem_bwaddr38 = src2_bwaddr38;
            dma_data_mem_bwaddr39 = src2_bwaddr39;
            dma_data_mem_bwaddr40 = src2_bwaddr40;
            dma_data_mem_bwaddr41 = src2_bwaddr41;
            dma_data_mem_bwaddr42 = src2_bwaddr42;
            dma_data_mem_bwaddr43 = src2_bwaddr43;
            dma_data_mem_bwaddr44 = src2_bwaddr44;
            dma_data_mem_bwaddr45 = src2_bwaddr45;
            dma_data_mem_bwaddr46 = src2_bwaddr46;
            dma_data_mem_bwaddr47 = src2_bwaddr47;
            dma_data_mem_bwaddr96 = 4'b0;
            dma_data_mem_bwaddr97 = 4'b0;
            dma_data_mem_bwaddr98 = 4'b0;
            dma_data_mem_bwaddr99 = 4'b0;
            dma_data_mem_bwaddr100 = 4'b0;
            dma_data_mem_bwaddr101 = 4'b0;
            dma_data_mem_bwaddr102 = 4'b0;
            dma_data_mem_bwaddr103 = 4'b0;
            dma_data_mem_bwaddr104 = 4'b0;
            dma_data_mem_bwaddr105 = 4'b0;
            dma_data_mem_bwaddr106 = 4'b0;
            dma_data_mem_bwaddr107 = 4'b0;
            dma_data_mem_bwaddr108 = 4'b0;
            dma_data_mem_bwaddr109 = 4'b0;
            dma_data_mem_bwaddr110 = 4'b0;
            dma_data_mem_bwaddr111 = 4'b0;
            dma_data_mem_bwdata32 = {32'd0, src2_bwdata32};
            dma_data_mem_bwdata33 = {32'd0, src2_bwdata33};
            dma_data_mem_bwdata34 = {32'd0, src2_bwdata34};
            dma_data_mem_bwdata35 = {32'd0, src2_bwdata35};
            dma_data_mem_bwdata36 = {32'd0, src2_bwdata36};
            dma_data_mem_bwdata37 = {32'd0, src2_bwdata37};
            dma_data_mem_bwdata38 = {32'd0, src2_bwdata38};
            dma_data_mem_bwdata39 = {32'd0, src2_bwdata39};
            dma_data_mem_bwdata40 = src2_bwdata40;
            dma_data_mem_bwdata41 = src2_bwdata41;
            dma_data_mem_bwdata42 = src2_bwdata42;
            dma_data_mem_bwdata43 = src2_bwdata43;
            dma_data_mem_bwdata44 = src2_bwdata44;
            dma_data_mem_bwdata45 = src2_bwdata45;
            dma_data_mem_bwdata46 = src2_bwdata46;
            dma_data_mem_bwdata47 = src2_bwdata47;
            dma_data_mem_bwdata96 = 32'b0;
            dma_data_mem_bwdata97 = 32'b0;
            dma_data_mem_bwdata98 = 32'b0;
            dma_data_mem_bwdata99 = 32'b0;
            dma_data_mem_bwdata100 = 32'b0;
            dma_data_mem_bwdata101 = 32'b0;
            dma_data_mem_bwdata102 = 32'b0;
            dma_data_mem_bwdata103 = 32'b0;
            dma_data_mem_bwdata104 = 32'b0;
            dma_data_mem_bwdata105 = 32'b0;
            dma_data_mem_bwdata106 = 32'b0;
            dma_data_mem_bwdata107 = 32'b0;
            dma_data_mem_bwdata108 = 32'b0;
            dma_data_mem_bwdata109 = 32'b0;
            dma_data_mem_bwdata110 = 32'b0;
            dma_data_mem_bwdata111 = 32'b0;
        end else begin
            dma_data_mem_bwmod32  = src2_sparse_bwmod32;
            dma_data_mem_bwmod33  = src2_sparse_bwmod33;
            dma_data_mem_bwmod34  = src2_sparse_bwmod34;
            dma_data_mem_bwmod35  = src2_sparse_bwmod35;
            dma_data_mem_bwmod36  = src2_sparse_bwmod36;
            dma_data_mem_bwmod37  = src2_sparse_bwmod37;
            dma_data_mem_bwmod38  = src2_sparse_bwmod38;
            dma_data_mem_bwmod39  = src2_sparse_bwmod39;
            dma_data_mem_bwren32  = src2_sparse_bwren32;
            dma_data_mem_bwren33  = src2_sparse_bwren33;
            dma_data_mem_bwren34  = src2_sparse_bwren34;
            dma_data_mem_bwren35  = src2_sparse_bwren35;
            dma_data_mem_bwren36  = src2_sparse_bwren36;
            dma_data_mem_bwren37  = src2_sparse_bwren37;
            dma_data_mem_bwren38  = src2_sparse_bwren38;
            dma_data_mem_bwren39  = src2_sparse_bwren39;
            dma_data_mem_bwren40  = src2_sparse_bwren40;
            dma_data_mem_bwren41  = src2_sparse_bwren41;
            dma_data_mem_bwren42  = src2_sparse_bwren42;
            dma_data_mem_bwren43  = src2_sparse_bwren43;
            dma_data_mem_bwren44  = src2_sparse_bwren44;
            dma_data_mem_bwren45  = src2_sparse_bwren45;
            dma_data_mem_bwren46  = src2_sparse_bwren46;
            dma_data_mem_bwren47  = src2_sparse_bwren47;
            dma_data_mem_bce32    = src2_sparse_bce32; 
            dma_data_mem_bce33    = src2_sparse_bce33;
            dma_data_mem_bce34    = src2_sparse_bce34;
            dma_data_mem_bce35    = src2_sparse_bce35;
            dma_data_mem_bce36    = src2_sparse_bce36;
            dma_data_mem_bce37    = src2_sparse_bce37;
            dma_data_mem_bce38    = src2_sparse_bce38;
            dma_data_mem_bce39    = src2_sparse_bce39;
            dma_data_mem_bce40    = src2_sparse_bce40;
            dma_data_mem_bce41    = src2_sparse_bce41;
            dma_data_mem_bce42    = src2_sparse_bce42;
            dma_data_mem_bce43    = src2_sparse_bce43;
            dma_data_mem_bce44    = src2_sparse_bce44;
            dma_data_mem_bce45    = src2_sparse_bce45;
            dma_data_mem_bce46    = src2_sparse_bce46;
            dma_data_mem_bce47    = src2_sparse_bce47;
            dma_data_mem_bwaddr32 = src2_sparse_bwaddr32; 
            dma_data_mem_bwaddr33 = src2_sparse_bwaddr33;
            dma_data_mem_bwaddr34 = src2_sparse_bwaddr34;
            dma_data_mem_bwaddr35 = src2_sparse_bwaddr35;
            dma_data_mem_bwaddr36 = src2_sparse_bwaddr36;
            dma_data_mem_bwaddr37 = src2_sparse_bwaddr37;
            dma_data_mem_bwaddr38 = src2_sparse_bwaddr38;
            dma_data_mem_bwaddr39 = src2_sparse_bwaddr39;
            dma_data_mem_bwaddr40 = src2_sparse_bwaddr40;
            dma_data_mem_bwaddr41 = src2_sparse_bwaddr41;
            dma_data_mem_bwaddr42 = src2_sparse_bwaddr42;
            dma_data_mem_bwaddr43 = src2_sparse_bwaddr43;
            dma_data_mem_bwaddr44 = src2_sparse_bwaddr44;
            dma_data_mem_bwaddr45 = src2_sparse_bwaddr45;
            dma_data_mem_bwaddr46 = src2_sparse_bwaddr46;
            dma_data_mem_bwaddr47 = src2_sparse_bwaddr47;
            dma_data_mem_bwaddr96 =  src2_sparse_bwaddr96 ; 
            dma_data_mem_bwaddr97 =  src2_sparse_bwaddr97 ;
            dma_data_mem_bwaddr98 =  src2_sparse_bwaddr98 ;
            dma_data_mem_bwaddr99 =  src2_sparse_bwaddr99 ;
            dma_data_mem_bwaddr100 = src2_sparse_bwaddr100;
            dma_data_mem_bwaddr101 = src2_sparse_bwaddr101;
            dma_data_mem_bwaddr102 = src2_sparse_bwaddr102;
            dma_data_mem_bwaddr103 = src2_sparse_bwaddr103;
            dma_data_mem_bwaddr104 = src2_sparse_bwaddr104;
            dma_data_mem_bwaddr105 = src2_sparse_bwaddr105;
            dma_data_mem_bwaddr106 = src2_sparse_bwaddr106;
            dma_data_mem_bwaddr107 = src2_sparse_bwaddr107;
            dma_data_mem_bwaddr108 = src2_sparse_bwaddr108;
            dma_data_mem_bwaddr109 = src2_sparse_bwaddr109;
            dma_data_mem_bwaddr110 = src2_sparse_bwaddr110;
            dma_data_mem_bwaddr111 = src2_sparse_bwaddr111;
            dma_data_mem_bwdata32 = src2_sparse_bwdata32;
            dma_data_mem_bwdata33 = src2_sparse_bwdata33;
            dma_data_mem_bwdata34 = src2_sparse_bwdata34;
            dma_data_mem_bwdata35 = src2_sparse_bwdata35;
            dma_data_mem_bwdata36 = src2_sparse_bwdata36;
            dma_data_mem_bwdata37 = src2_sparse_bwdata37;
            dma_data_mem_bwdata38 = src2_sparse_bwdata38;
            dma_data_mem_bwdata39 = src2_sparse_bwdata39;
            dma_data_mem_bwdata40 = src2_sparse_bwdata40;
            dma_data_mem_bwdata41 = src2_sparse_bwdata41;
            dma_data_mem_bwdata42 = src2_sparse_bwdata42;
            dma_data_mem_bwdata43 = src2_sparse_bwdata43;
            dma_data_mem_bwdata44 = src2_sparse_bwdata44;
            dma_data_mem_bwdata45 = src2_sparse_bwdata45;
            dma_data_mem_bwdata46 = src2_sparse_bwdata46;
            dma_data_mem_bwdata47 = src2_sparse_bwdata47;
            dma_data_mem_bwdata96  = src2_sparse_bwdata96 ; 
            dma_data_mem_bwdata97  = src2_sparse_bwdata97 ;
            dma_data_mem_bwdata98  = src2_sparse_bwdata98 ;
            dma_data_mem_bwdata99  = src2_sparse_bwdata99 ;
            dma_data_mem_bwdata100 = src2_sparse_bwdata100;
            dma_data_mem_bwdata101 = src2_sparse_bwdata101;
            dma_data_mem_bwdata102 = src2_sparse_bwdata102;
            dma_data_mem_bwdata103 = src2_sparse_bwdata103;
            dma_data_mem_bwdata104 = src2_sparse_bwdata104;
            dma_data_mem_bwdata105 = src2_sparse_bwdata105;
            dma_data_mem_bwdata106 = src2_sparse_bwdata106;
            dma_data_mem_bwdata107 = src2_sparse_bwdata107;
            dma_data_mem_bwdata108 = src2_sparse_bwdata108;
            dma_data_mem_bwdata109 = src2_sparse_bwdata109;
            dma_data_mem_bwdata110 = src2_sparse_bwdata110;
            dma_data_mem_bwdata111 = src2_sparse_bwdata111;
        end
    end
end

always @(*) begin
    if(!rst_n) begin
        dma_data_mem_bwren48  = 1'b0;
        dma_data_mem_bwren49  = 1'b0;
        dma_data_mem_bwren50  = 1'b0;
        dma_data_mem_bwren51  = 1'b0;
        dma_data_mem_bwren52  = 1'b0;
        dma_data_mem_bwren53  = 1'b0;
        dma_data_mem_bwren54  = 1'b0;
        dma_data_mem_bwren55  = 1'b0;
        dma_data_mem_bwren56  = 1'b0;
        dma_data_mem_bwren57  = 1'b0;
        dma_data_mem_bwren58  = 1'b0;
        dma_data_mem_bwren59  = 1'b0;
        dma_data_mem_bwren60  = 1'b0;
        dma_data_mem_bwren61  = 1'b0;
        dma_data_mem_bwren62  = 1'b0;
        dma_data_mem_bwren63  = 1'b0;
        dma_data_mem_bce48    = 1'b0;
        dma_data_mem_bce49    = 1'b0;
        dma_data_mem_bce50    = 1'b0;
        dma_data_mem_bce51    = 1'b0;
        dma_data_mem_bce52    = 1'b0;
        dma_data_mem_bce53    = 1'b0;
        dma_data_mem_bce54    = 1'b0;
        dma_data_mem_bce55    = 1'b0;
        dma_data_mem_bce56    = 1'b0;
        dma_data_mem_bce57    = 1'b0;
        dma_data_mem_bce58    = 1'b0;
        dma_data_mem_bce59    = 1'b0;
        dma_data_mem_bce60    = 1'b0;
        dma_data_mem_bce61    = 1'b0;
        dma_data_mem_bce62    = 1'b0;
        dma_data_mem_bce63    = 1'b0;
        dma_data_mem_bwaddr48 = 4'b0;
        dma_data_mem_bwaddr49 = 4'b0;
        dma_data_mem_bwaddr50 = 4'b0;
        dma_data_mem_bwaddr51 = 4'b0;
        dma_data_mem_bwaddr52 = 4'b0;
        dma_data_mem_bwaddr53 = 4'b0;
        dma_data_mem_bwaddr54 = 4'b0;
        dma_data_mem_bwaddr55 = 4'b0;
        dma_data_mem_bwaddr56 = 4'b0;
        dma_data_mem_bwaddr57 = 4'b0;
        dma_data_mem_bwaddr58 = 4'b0;
        dma_data_mem_bwaddr59 = 4'b0;
        dma_data_mem_bwaddr60 = 4'b0;
        dma_data_mem_bwaddr61 = 4'b0;
        dma_data_mem_bwaddr62 = 4'b0;
        dma_data_mem_bwaddr63 = 4'b0;
        dma_data_mem_bwdata48 = 32'b0;
        dma_data_mem_bwdata49 = 32'b0;
        dma_data_mem_bwdata50 = 32'b0;
        dma_data_mem_bwdata51 = 32'b0;
        dma_data_mem_bwdata52 = 32'b0;
        dma_data_mem_bwdata53 = 32'b0;
        dma_data_mem_bwdata54 = 32'b0;
        dma_data_mem_bwdata55 = 32'b0;
        dma_data_mem_bwdata56 = 32'b0;
        dma_data_mem_bwdata57 = 32'b0;
        dma_data_mem_bwdata58 = 32'b0;
        dma_data_mem_bwdata59 = 32'b0;
        dma_data_mem_bwdata60 = 32'b0;
        dma_data_mem_bwdata61 = 32'b0;
        dma_data_mem_bwdata62 = 32'b0;
        dma_data_mem_bwdata63 = 32'b0;
    end else begin
        dma_data_mem_bwren48  = src3_bwren48;
        dma_data_mem_bwren49  = src3_bwren49;
        dma_data_mem_bwren50  = src3_bwren50;
        dma_data_mem_bwren51  = src3_bwren51;
        dma_data_mem_bwren52  = src3_bwren52;
        dma_data_mem_bwren53  = src3_bwren53;
        dma_data_mem_bwren54  = src3_bwren54;
        dma_data_mem_bwren55  = src3_bwren55;
        dma_data_mem_bwren56  = src3_bwren56;
        dma_data_mem_bwren57  = src3_bwren57;
        dma_data_mem_bwren58  = src3_bwren58;
        dma_data_mem_bwren59  = src3_bwren59;
        dma_data_mem_bwren60  = src3_bwren60;
        dma_data_mem_bwren61  = src3_bwren61;
        dma_data_mem_bwren62  = src3_bwren62;
        dma_data_mem_bwren63  = src3_bwren63;
        dma_data_mem_bce48    = src3_bce48; 
        dma_data_mem_bce49    = src3_bce49;
        dma_data_mem_bce50    = src3_bce50;
        dma_data_mem_bce51    = src3_bce51;
        dma_data_mem_bce52    = src3_bce52;
        dma_data_mem_bce53    = src3_bce53;
        dma_data_mem_bce54    = src3_bce54;
        dma_data_mem_bce55    = src3_bce55;
        dma_data_mem_bce56    = src3_bce56;
        dma_data_mem_bce57    = src3_bce57;
        dma_data_mem_bce58    = src3_bce58;
        dma_data_mem_bce59    = src3_bce59;
        dma_data_mem_bce60    = src3_bce60;
        dma_data_mem_bce61    = src3_bce61;
        dma_data_mem_bce62    = src3_bce62;
        dma_data_mem_bce63    = src3_bce63;
        dma_data_mem_bwaddr48 = src3_bwaddr48; 
        dma_data_mem_bwaddr49 = src3_bwaddr49;
        dma_data_mem_bwaddr50 = src3_bwaddr50;
        dma_data_mem_bwaddr51 = src3_bwaddr51;
        dma_data_mem_bwaddr52 = src3_bwaddr52;
        dma_data_mem_bwaddr53 = src3_bwaddr53;
        dma_data_mem_bwaddr54 = src3_bwaddr54;
        dma_data_mem_bwaddr55 = src3_bwaddr55;
        dma_data_mem_bwaddr56 = src3_bwaddr56;
        dma_data_mem_bwaddr57 = src3_bwaddr57;
        dma_data_mem_bwaddr58 = src3_bwaddr58;
        dma_data_mem_bwaddr59 = src3_bwaddr59;
        dma_data_mem_bwaddr60 = src3_bwaddr60;
        dma_data_mem_bwaddr61 = src3_bwaddr61;
        dma_data_mem_bwaddr62 = src3_bwaddr62;
        dma_data_mem_bwaddr63 = src3_bwaddr63;
        dma_data_mem_bwdata48 = src3_bwdata48;
        dma_data_mem_bwdata49 = src3_bwdata49;
        dma_data_mem_bwdata50 = src3_bwdata50;
        dma_data_mem_bwdata51 = src3_bwdata51;
        dma_data_mem_bwdata52 = src3_bwdata52;
        dma_data_mem_bwdata53 = src3_bwdata53;
        dma_data_mem_bwdata54 = src3_bwdata54;
        dma_data_mem_bwdata55 = src3_bwdata55;
        dma_data_mem_bwdata56 = src3_bwdata56;
        dma_data_mem_bwdata57 = src3_bwdata57;
        dma_data_mem_bwdata58 = src3_bwdata58;
        dma_data_mem_bwdata59 = src3_bwdata59;
        dma_data_mem_bwdata60 = src3_bwdata60;
        dma_data_mem_bwdata61 = src3_bwdata61;
        dma_data_mem_bwdata62 = src3_bwdata62;
        dma_data_mem_bwdata63 = src3_bwdata63;
    end
end


always @(*) begin
    if(!rst_n) begin
        res_en               = 1'b0;
        res_start            = 1'b0;
        res_pingpang         = 2'b0;
        res_brvalid00        = 1'b0;
        res_brvalid08        = 1'b0;
        res_brdata00         = 32'b0;
        res_brdata01         = 32'b0;
        res_brdata02         = 32'b0;
        res_brdata03         = 32'b0;
        res_brdata04         = 32'b0;
        res_brdata05         = 32'b0;
        res_brdata06         = 32'b0;
        res_brdata07         = 32'b0;
        res_brdata08         = 32'b0;
        res_brdata09         = 32'b0;
        res_brdata10         = 32'b0;
        res_brdata11         = 32'b0;
        res_brdata12         = 32'b0;
        res_brdata13         = 32'b0;
        res_brdata14         = 32'b0;
        res_brdata15         = 32'b0;
        res32_en             = 1'b0;
        res32_start          = 1'b0;
        res32_pingpang       = 2'b0;
        res32_brvalid00      = 1'b0;
        res32_brvalid08      = 1'b0;
        res32_brvalid16      = 1'b0;
        res32_brvalid24      = 1'b0;
        res32_brdata00       = 32'b0;
        res32_brdata01       = 32'b0;
        res32_brdata02       = 32'b0;
        res32_brdata03       = 32'b0;
        res32_brdata04       = 32'b0;
        res32_brdata05       = 32'b0;
        res32_brdata06       = 32'b0;
        res32_brdata07       = 32'b0;
        res32_brdata08       = 32'b0;
        res32_brdata09       = 32'b0;
        res32_brdata10       = 32'b0;
        res32_brdata11       = 32'b0;
        res32_brdata12       = 32'b0;
        res32_brdata13       = 32'b0;
        res32_brdata14       = 32'b0;
        res32_brdata15       = 32'b0;
        res32_brdata16       = 32'b0;
        res32_brdata17       = 32'b0;
        res32_brdata18       = 32'b0;
        res32_brdata19       = 32'b0;
        res32_brdata20       = 32'b0;
        res32_brdata21       = 32'b0;
        res32_brdata22       = 32'b0;
        res32_brdata23       = 32'b0;
        res32_brdata24       = 32'b0;
        res32_brdata25       = 32'b0;
        res32_brdata26       = 32'b0;
        res32_brdata27       = 32'b0;
        res32_brdata28       = 32'b0;
        res32_brdata29       = 32'b0;
        res32_brdata30       = 32'b0;
        res32_brdata31       = 32'b0;
        dma_data_mem_bwren80 = 1'b0;
        dma_data_mem_bwren81 = 1'b0;
        dma_data_mem_bwren82 = 1'b0;
        dma_data_mem_bwren83 = 1'b0;
        dma_data_mem_bwren84 = 1'b0;
        dma_data_mem_bwren85 = 1'b0;
        dma_data_mem_bwren86 = 1'b0;
        dma_data_mem_bwren87 = 1'b0;
        dma_data_mem_bwren88 = 1'b0;
        dma_data_mem_bwren89 = 1'b0;
        dma_data_mem_bwren90 = 1'b0;
        dma_data_mem_bwren91 = 1'b0;
        dma_data_mem_bwren92 = 1'b0;
        dma_data_mem_bwren93 = 1'b0;
        dma_data_mem_bwren94 = 1'b0;
        dma_data_mem_bwren95 = 1'b0;
        dma_data_mem_bwren96  = 1'b0;
        dma_data_mem_bwren97  = 1'b0;
        dma_data_mem_bwren98  = 1'b0;
        dma_data_mem_bwren99  = 1'b0;
        dma_data_mem_bwren100 = 1'b0;
        dma_data_mem_bwren101 = 1'b0;
        dma_data_mem_bwren102 = 1'b0;
        dma_data_mem_bwren103 = 1'b0;
        dma_data_mem_bwren104 = 1'b0;
        dma_data_mem_bwren105 = 1'b0;
        dma_data_mem_bwren106 = 1'b0;
        dma_data_mem_bwren107 = 1'b0;
        dma_data_mem_bwren108 = 1'b0;
        dma_data_mem_bwren109 = 1'b0;
        dma_data_mem_bwren110 = 1'b0;
        dma_data_mem_bwren111 = 1'b0;
        dma_data_mem_bce80   = 1'b0;
        dma_data_mem_bce81   = 1'b0;
        dma_data_mem_bce82   = 1'b0;
        dma_data_mem_bce83   = 1'b0;
        dma_data_mem_bce84   = 1'b0;
        dma_data_mem_bce85   = 1'b0;
        dma_data_mem_bce86   = 1'b0;
        dma_data_mem_bce87   = 1'b0;
        dma_data_mem_bce88   = 1'b0;
        dma_data_mem_bce89   = 1'b0;
        dma_data_mem_bce90   = 1'b0;
        dma_data_mem_bce91   = 1'b0;
        dma_data_mem_bce92   = 1'b0;
        dma_data_mem_bce93   = 1'b0;
        dma_data_mem_bce94   = 1'b0;
        dma_data_mem_bce95   = 1'b0;
        dma_data_mem_bce96   = 1'b0;
        dma_data_mem_bce97   = 1'b0;
        dma_data_mem_bce98   = 1'b0;
        dma_data_mem_bce99   = 1'b0;
        dma_data_mem_bce100  = 1'b0;
        dma_data_mem_bce101  = 1'b0;
        dma_data_mem_bce102  = 1'b0;
        dma_data_mem_bce103  = 1'b0;
        dma_data_mem_bce104  = 1'b0;
        dma_data_mem_bce105  = 1'b0;
        dma_data_mem_bce106  = 1'b0;
        dma_data_mem_bce107  = 1'b0;
        dma_data_mem_bce108  = 1'b0;
        dma_data_mem_bce109  = 1'b0;
        dma_data_mem_bce110  = 1'b0;
        dma_data_mem_bce111  = 1'b0;
        dma_data_mem_braddr80 = 4'b0;
        dma_data_mem_braddr81 = 4'b0;
        dma_data_mem_braddr82 = 4'b0;
        dma_data_mem_braddr83 = 4'b0;
        dma_data_mem_braddr84 = 4'b0;
        dma_data_mem_braddr85 = 4'b0;
        dma_data_mem_braddr86 = 4'b0;
        dma_data_mem_braddr87 = 4'b0;
        dma_data_mem_braddr88 = 4'b0;
        dma_data_mem_braddr89 = 4'b0;
        dma_data_mem_braddr90 = 4'b0;
        dma_data_mem_braddr91 = 4'b0;
        dma_data_mem_braddr92 = 4'b0;
        dma_data_mem_braddr93 = 4'b0;
        dma_data_mem_braddr94 = 4'b0;
        dma_data_mem_braddr95 = 4'b0;
        dma_data_mem_braddr96  = 4'b0;
        dma_data_mem_braddr97  = 4'b0;
        dma_data_mem_braddr98  = 4'b0;
        dma_data_mem_braddr99  = 4'b0;
        dma_data_mem_braddr100 = 4'b0;
        dma_data_mem_braddr101 = 4'b0;
        dma_data_mem_braddr102 = 4'b0;
        dma_data_mem_braddr103 = 4'b0;
        dma_data_mem_braddr104 = 4'b0;
        dma_data_mem_braddr105 = 4'b0;
        dma_data_mem_braddr106 = 4'b0;
        dma_data_mem_braddr107 = 4'b0;
        dma_data_mem_braddr108 = 4'b0;
        dma_data_mem_braddr109 = 4'b0;
        dma_data_mem_braddr110 = 4'b0;
        dma_data_mem_braddr111 = 4'b0;
        res_data_o            = 256'b0;
        fifo_wr_en_o          = 1'b0;
        res_finish_o          = 1'b0;
    end else if((prec_i == 2'd1) && ~mix_i) begin
        res32_en             = 1'b0;
        res32_start          = 1'b0;
        res32_pingpang       = 2'b0;
        res32_brvalid00      = 1'b0;
        res32_brvalid08      = 1'b0;
        res32_brvalid16      = 1'b0;
        res32_brvalid24      = 1'b0;
        res32_brdata00       = 32'b0;
        res32_brdata01       = 32'b0;
        res32_brdata02       = 32'b0;
        res32_brdata03       = 32'b0;
        res32_brdata04       = 32'b0;
        res32_brdata05       = 32'b0;
        res32_brdata06       = 32'b0;
        res32_brdata07       = 32'b0;
        res32_brdata08       = 32'b0;
        res32_brdata09       = 32'b0;
        res32_brdata10       = 32'b0;
        res32_brdata11       = 32'b0;
        res32_brdata12       = 32'b0;
        res32_brdata13       = 32'b0;
        res32_brdata14       = 32'b0;
        res32_brdata15       = 32'b0;
        res32_brdata16       = 32'b0;
        res32_brdata17       = 32'b0;
        res32_brdata18       = 32'b0;
        res32_brdata19       = 32'b0;
        res32_brdata20       = 32'b0;
        res32_brdata21       = 32'b0;
        res32_brdata22       = 32'b0;
        res32_brdata23       = 32'b0;
        res32_brdata24       = 32'b0;
        res32_brdata25       = 32'b0;
        res32_brdata26       = 32'b0;
        res32_brdata27       = 32'b0;
        res32_brdata28       = 32'b0;
        res32_brdata29       = 32'b0;
        res32_brdata30       = 32'b0;
        res32_brdata31       = 32'b0;
        res_en                = res_en_i;
        res_start             = res_start_i;
        res_pingpang          = res_pingpang_i;
        res_brvalid00         = dma_data_mem_brvalid80_i;
        res_brvalid08         = dma_data_mem_brvalid88_i;
        res_brdata00          = dma_data_mem_brdata80_i;
        res_brdata01          = dma_data_mem_brdata81_i;
        res_brdata02          = dma_data_mem_brdata82_i;
        res_brdata03          = dma_data_mem_brdata83_i;
        res_brdata04          = dma_data_mem_brdata84_i;
        res_brdata05          = dma_data_mem_brdata85_i;
        res_brdata06          = dma_data_mem_brdata86_i;
        res_brdata07          = dma_data_mem_brdata87_i;
        res_brdata08          = dma_data_mem_brdata88_i;
        res_brdata09          = dma_data_mem_brdata89_i;
        res_brdata10          = dma_data_mem_brdata90_i;
        res_brdata11          = dma_data_mem_brdata91_i;
        res_brdata12          = dma_data_mem_brdata92_i;
        res_brdata13          = dma_data_mem_brdata93_i;
        res_brdata14          = dma_data_mem_brdata94_i;
        res_brdata15          = dma_data_mem_brdata95_i;
        dma_data_mem_bwren80  = res_bwren00;
        dma_data_mem_bwren81  = res_bwren01;
        dma_data_mem_bwren82  = res_bwren02;
        dma_data_mem_bwren83  = res_bwren03;
        dma_data_mem_bwren84  = res_bwren04;
        dma_data_mem_bwren85  = res_bwren05;
        dma_data_mem_bwren86  = res_bwren06;
        dma_data_mem_bwren87  = res_bwren07;
        dma_data_mem_bwren88  = res_bwren08;
        dma_data_mem_bwren89  = res_bwren09;
        dma_data_mem_bwren90  = res_bwren10;
        dma_data_mem_bwren91  = res_bwren11;
        dma_data_mem_bwren92  = res_bwren12;
        dma_data_mem_bwren93  = res_bwren13;
        dma_data_mem_bwren94  = res_bwren14;
        dma_data_mem_bwren95  = res_bwren15;
        if(sparse_i) begin
            dma_data_mem_bwren96  = src2_sparse_bwren96;
            dma_data_mem_bwren97  = src2_sparse_bwren97;
            dma_data_mem_bwren98  = src2_sparse_bwren98;
            dma_data_mem_bwren99  = src2_sparse_bwren99;
            dma_data_mem_bwren100 = src2_sparse_bwren100;
            dma_data_mem_bwren101 = src2_sparse_bwren101;
            dma_data_mem_bwren102 = src2_sparse_bwren102;
            dma_data_mem_bwren103 = src2_sparse_bwren103;
            dma_data_mem_bwren104 = src2_sparse_bwren104;
            dma_data_mem_bwren105 = src2_sparse_bwren105;
            dma_data_mem_bwren106 = src2_sparse_bwren106;
            dma_data_mem_bwren107 = src2_sparse_bwren107;
            dma_data_mem_bwren108 = src2_sparse_bwren108;
            dma_data_mem_bwren109 = src2_sparse_bwren109;
            dma_data_mem_bwren110 = src2_sparse_bwren110;
            dma_data_mem_bwren111 = src2_sparse_bwren111;
        end else begin
            dma_data_mem_bwren96  = 1'b0;
            dma_data_mem_bwren97  = 1'b0;
            dma_data_mem_bwren98  = 1'b0;
            dma_data_mem_bwren99  = 1'b0;
            dma_data_mem_bwren100 = 1'b0;
            dma_data_mem_bwren101 = 1'b0;
            dma_data_mem_bwren102 = 1'b0;
            dma_data_mem_bwren103 = 1'b0;
            dma_data_mem_bwren104 = 1'b0;
            dma_data_mem_bwren105 = 1'b0;
            dma_data_mem_bwren106 = 1'b0;
            dma_data_mem_bwren107 = 1'b0;
            dma_data_mem_bwren108 = 1'b0;
            dma_data_mem_bwren109 = 1'b0;
            dma_data_mem_bwren110 = 1'b0;
            dma_data_mem_bwren111 = 1'b0;
        end
        dma_data_mem_bce80    = res_bce00;
        dma_data_mem_bce81    = res_bce01;
        dma_data_mem_bce82    = res_bce02;
        dma_data_mem_bce83    = res_bce03;
        dma_data_mem_bce84    = res_bce04;
        dma_data_mem_bce85    = res_bce05;
        dma_data_mem_bce86    = res_bce06;
        dma_data_mem_bce87    = res_bce07;
        dma_data_mem_bce88    = res_bce08;
        dma_data_mem_bce89    = res_bce09;
        dma_data_mem_bce90    = res_bce10;
        dma_data_mem_bce91    = res_bce11;
        dma_data_mem_bce92    = res_bce12;
        dma_data_mem_bce93    = res_bce13;
        dma_data_mem_bce94    = res_bce14;
        dma_data_mem_bce95    = res_bce15;
        if(sparse_i) begin
            dma_data_mem_bce96   = src2_sparse_bce96;
            dma_data_mem_bce97   = src2_sparse_bce97;
            dma_data_mem_bce98   = src2_sparse_bce98;
            dma_data_mem_bce99   = src2_sparse_bce99;
            dma_data_mem_bce100  = src2_sparse_bce100;
            dma_data_mem_bce101  = src2_sparse_bce101;
            dma_data_mem_bce102  = src2_sparse_bce102;
            dma_data_mem_bce103  = src2_sparse_bce103;
            dma_data_mem_bce104  = src2_sparse_bce104;
            dma_data_mem_bce105  = src2_sparse_bce105;
            dma_data_mem_bce106  = src2_sparse_bce106;
            dma_data_mem_bce107  = src2_sparse_bce107;
            dma_data_mem_bce108  = src2_sparse_bce108;
            dma_data_mem_bce109  = src2_sparse_bce109;
            dma_data_mem_bce110  = src2_sparse_bce110;
            dma_data_mem_bce111  = src2_sparse_bce111;
        end else begin
            dma_data_mem_bce96   = 1'b0;
            dma_data_mem_bce97   = 1'b0;
            dma_data_mem_bce98   = 1'b0;
            dma_data_mem_bce99   = 1'b0;
            dma_data_mem_bce100  = 1'b0;
            dma_data_mem_bce101  = 1'b0;
            dma_data_mem_bce102  = 1'b0;
            dma_data_mem_bce103  = 1'b0;
            dma_data_mem_bce104  = 1'b0;
            dma_data_mem_bce105  = 1'b0;
            dma_data_mem_bce106  = 1'b0;
            dma_data_mem_bce107  = 1'b0;
            dma_data_mem_bce108  = 1'b0;
            dma_data_mem_bce109  = 1'b0;
            dma_data_mem_bce110  = 1'b0;
            dma_data_mem_bce111  = 1'b0;
        end
        dma_data_mem_braddr80 = res_braddr00;
        dma_data_mem_braddr81 = res_braddr01;
        dma_data_mem_braddr82 = res_braddr02;
        dma_data_mem_braddr83 = res_braddr03;
        dma_data_mem_braddr84 = res_braddr04;
        dma_data_mem_braddr85 = res_braddr05;
        dma_data_mem_braddr86 = res_braddr06;
        dma_data_mem_braddr87 = res_braddr07;
        dma_data_mem_braddr88 = res_braddr08;
        dma_data_mem_braddr89 = res_braddr09;
        dma_data_mem_braddr90 = res_braddr10;
        dma_data_mem_braddr91 = res_braddr11;
        dma_data_mem_braddr92 = res_braddr12;
        dma_data_mem_braddr93 = res_braddr13;
        dma_data_mem_braddr94 = res_braddr14;
        dma_data_mem_braddr95 = res_braddr15;
        dma_data_mem_braddr96  = 4'b0;
        dma_data_mem_braddr97  = 4'b0;
        dma_data_mem_braddr98  = 4'b0;
        dma_data_mem_braddr99  = 4'b0;
        dma_data_mem_braddr100 = 4'b0;
        dma_data_mem_braddr101 = 4'b0;
        dma_data_mem_braddr102 = 4'b0;
        dma_data_mem_braddr103 = 4'b0;
        dma_data_mem_braddr104 = 4'b0;
        dma_data_mem_braddr105 = 4'b0;
        dma_data_mem_braddr106 = 4'b0;
        dma_data_mem_braddr107 = 4'b0;
        dma_data_mem_braddr108 = 4'b0;
        dma_data_mem_braddr109 = 4'b0;
        dma_data_mem_braddr110 = 4'b0;
        dma_data_mem_braddr111 = 4'b0;
        res_data_o            = res_data;
        fifo_wr_en_o          = fifo_wr_en;
        res_finish_o          = res_finish;
    end else begin
        res_en               = 1'b0;
        res_start            = 1'b0;
        res_pingpang         = 2'b0;
        res_brvalid00        = 1'b0;
        res_brvalid08        = 1'b0;
        res_brdata00         = 32'b0;
        res_brdata01         = 32'b0;
        res_brdata02         = 32'b0;
        res_brdata03         = 32'b0;
        res_brdata04         = 32'b0;
        res_brdata05         = 32'b0;
        res_brdata06         = 32'b0;
        res_brdata07         = 32'b0;
        res_brdata08         = 32'b0;
        res_brdata09         = 32'b0;
        res_brdata10         = 32'b0;
        res_brdata11         = 32'b0;
        res_brdata12         = 32'b0;
        res_brdata13         = 32'b0;
        res_brdata14         = 32'b0;
        res_brdata15         = 32'b0;
        res32_en              = res_en_i;
        res32_start           = res_start_i;
        res32_pingpang        = res_pingpang_i;
        res32_brvalid00       = dma_data_mem_brvalid80_i;
        res32_brvalid08       = dma_data_mem_brvalid88_i;
        res32_brvalid16       = dma_data_mem_brvalid96_i;
        res32_brvalid24       = dma_data_mem_brvalid104_i;
        res32_brdata00        = dma_data_mem_brdata80_i;
        res32_brdata01        = dma_data_mem_brdata81_i;
        res32_brdata02        = dma_data_mem_brdata82_i;
        res32_brdata03        = dma_data_mem_brdata83_i;
        res32_brdata04        = dma_data_mem_brdata84_i;
        res32_brdata05        = dma_data_mem_brdata85_i;
        res32_brdata06        = dma_data_mem_brdata86_i;
        res32_brdata07        = dma_data_mem_brdata87_i;
        res32_brdata08        = dma_data_mem_brdata88_i;
        res32_brdata09        = dma_data_mem_brdata89_i;
        res32_brdata10        = dma_data_mem_brdata90_i;
        res32_brdata11        = dma_data_mem_brdata91_i;
        res32_brdata12        = dma_data_mem_brdata92_i;
        res32_brdata13        = dma_data_mem_brdata93_i;
        res32_brdata14        = dma_data_mem_brdata94_i;
        res32_brdata15        = dma_data_mem_brdata95_i;
        res32_brdata16        = dma_data_mem_brdata96_i;
        res32_brdata17        = dma_data_mem_brdata97_i;
        res32_brdata18        = dma_data_mem_brdata98_i;
        res32_brdata19        = dma_data_mem_brdata99_i;
        res32_brdata20        = dma_data_mem_brdata100_i;
        res32_brdata21        = dma_data_mem_brdata101_i;
        res32_brdata22        = dma_data_mem_brdata102_i;
        res32_brdata23        = dma_data_mem_brdata103_i;
        res32_brdata24        = dma_data_mem_brdata104_i;
        res32_brdata25        = dma_data_mem_brdata105_i;
        res32_brdata26        = dma_data_mem_brdata106_i;
        res32_brdata27        = dma_data_mem_brdata107_i;
        res32_brdata28        = dma_data_mem_brdata108_i;
        res32_brdata29        = dma_data_mem_brdata109_i;
        res32_brdata30        = dma_data_mem_brdata110_i;
        res32_brdata31        = dma_data_mem_brdata111_i;
        dma_data_mem_bwren80  = res32_bwren00;
        dma_data_mem_bwren81  = res32_bwren01;
        dma_data_mem_bwren82  = res32_bwren02;
        dma_data_mem_bwren83  = res32_bwren03;
        dma_data_mem_bwren84  = res32_bwren04;
        dma_data_mem_bwren85  = res32_bwren05;
        dma_data_mem_bwren86  = res32_bwren06;
        dma_data_mem_bwren87  = res32_bwren07;
        dma_data_mem_bwren88  = res32_bwren08;
        dma_data_mem_bwren89  = res32_bwren09;
        dma_data_mem_bwren90  = res32_bwren10;
        dma_data_mem_bwren91  = res32_bwren11;
        dma_data_mem_bwren92  = res32_bwren12;
        dma_data_mem_bwren93  = res32_bwren13;
        dma_data_mem_bwren94  = res32_bwren14;
        dma_data_mem_bwren95  = res32_bwren15;
        dma_data_mem_bwren96  = res32_bwren16 || src2_sparse_bwren96;
        dma_data_mem_bwren97  = res32_bwren17 || src2_sparse_bwren97;
        dma_data_mem_bwren98  = res32_bwren18 || src2_sparse_bwren98;
        dma_data_mem_bwren99  = res32_bwren19 || src2_sparse_bwren99;
        dma_data_mem_bwren100 = res32_bwren20 || src2_sparse_bwren100;
        dma_data_mem_bwren101 = res32_bwren21 || src2_sparse_bwren101;
        dma_data_mem_bwren102 = res32_bwren22 || src2_sparse_bwren102;
        dma_data_mem_bwren103 = res32_bwren23 || src2_sparse_bwren103;
        dma_data_mem_bwren104 = res32_bwren24 || src2_sparse_bwren104;
        dma_data_mem_bwren105 = res32_bwren25 || src2_sparse_bwren105;
        dma_data_mem_bwren106 = res32_bwren26 || src2_sparse_bwren106;
        dma_data_mem_bwren107 = res32_bwren27 || src2_sparse_bwren107;
        dma_data_mem_bwren108 = res32_bwren28 || src2_sparse_bwren108;
        dma_data_mem_bwren109 = res32_bwren29 || src2_sparse_bwren109;
        dma_data_mem_bwren110 = res32_bwren30 || src2_sparse_bwren110;
        dma_data_mem_bwren111 = res32_bwren31 || src2_sparse_bwren111;
        dma_data_mem_bce80    = res32_bce00;
        dma_data_mem_bce81    = res32_bce01;
        dma_data_mem_bce82    = res32_bce02;
        dma_data_mem_bce83    = res32_bce03;
        dma_data_mem_bce84    = res32_bce04;
        dma_data_mem_bce85    = res32_bce05;
        dma_data_mem_bce86    = res32_bce06;
        dma_data_mem_bce87    = res32_bce07;
        dma_data_mem_bce88    = res32_bce08;
        dma_data_mem_bce89    = res32_bce09;
        dma_data_mem_bce90    = res32_bce10;
        dma_data_mem_bce91    = res32_bce11;
        dma_data_mem_bce92    = res32_bce12;
        dma_data_mem_bce93    = res32_bce13;
        dma_data_mem_bce94    = res32_bce14;
        dma_data_mem_bce95    = res32_bce15;       
        dma_data_mem_bce96    = res32_bce16 || src2_sparse_bce96;
        dma_data_mem_bce97    = res32_bce17 || src2_sparse_bce97;
        dma_data_mem_bce98    = res32_bce18 || src2_sparse_bce98;
        dma_data_mem_bce99    = res32_bce19 || src2_sparse_bce99;
        dma_data_mem_bce100   = res32_bce20 || src2_sparse_bce100;
        dma_data_mem_bce101   = res32_bce21 || src2_sparse_bce101;
        dma_data_mem_bce102   = res32_bce22 || src2_sparse_bce102;
        dma_data_mem_bce103   = res32_bce23 || src2_sparse_bce103;
        dma_data_mem_bce104   = res32_bce24 || src2_sparse_bce104;
        dma_data_mem_bce105   = res32_bce25 || src2_sparse_bce105;
        dma_data_mem_bce106   = res32_bce26 || src2_sparse_bce106;
        dma_data_mem_bce107   = res32_bce27 || src2_sparse_bce107;
        dma_data_mem_bce108   = res32_bce28 || src2_sparse_bce108;
        dma_data_mem_bce109   = res32_bce29 || src2_sparse_bce109;
        dma_data_mem_bce110   = res32_bce30 || src2_sparse_bce110;
        dma_data_mem_bce111   = res32_bce31 || src2_sparse_bce111;
        dma_data_mem_braddr80 = res32_braddr00;
        dma_data_mem_braddr81 = res32_braddr01;
        dma_data_mem_braddr82 = res32_braddr02;
        dma_data_mem_braddr83 = res32_braddr03;
        dma_data_mem_braddr84 = res32_braddr04;
        dma_data_mem_braddr85 = res32_braddr05;
        dma_data_mem_braddr86 = res32_braddr06;
        dma_data_mem_braddr87 = res32_braddr07;
        dma_data_mem_braddr88 = res32_braddr08;
        dma_data_mem_braddr89 = res32_braddr09;
        dma_data_mem_braddr90 = res32_braddr10;
        dma_data_mem_braddr91 = res32_braddr11;
        dma_data_mem_braddr92 = res32_braddr12;
        dma_data_mem_braddr93 = res32_braddr13;
        dma_data_mem_braddr94 = res32_braddr14;
        dma_data_mem_braddr95 = res32_braddr15;       
        dma_data_mem_braddr96  = res32_braddr16;
        dma_data_mem_braddr97  = res32_braddr17;
        dma_data_mem_braddr98  = res32_braddr18;
        dma_data_mem_braddr99  = res32_braddr19;
        dma_data_mem_braddr100 = res32_braddr20;
        dma_data_mem_braddr101 = res32_braddr21;
        dma_data_mem_braddr102 = res32_braddr22;
        dma_data_mem_braddr103 = res32_braddr23;
        dma_data_mem_braddr104 = res32_braddr24;
        dma_data_mem_braddr105 = res32_braddr25;
        dma_data_mem_braddr106 = res32_braddr26;
        dma_data_mem_braddr107 = res32_braddr27;
        dma_data_mem_braddr108 = res32_braddr28;
        dma_data_mem_braddr109 = res32_braddr29;
        dma_data_mem_braddr110 = res32_braddr30;
        dma_data_mem_braddr111 = res32_braddr31;
        res_data_o            = res32_data;
        fifo_wr_en_o          = fifo_wr_en_32;
        res_finish_o          = res32_finish;
    end
end


//*********************************** COMBINATORIAL LOGIC    END **************************************************//

// ************************************************************** //

//INSTANCE MODULE
bank_reg u_bank_reg(
                     .clk                      (clk                         ),                    
                     .rst_n                    (rst_n                       ),                      
                      
                     .dma_data_mem_bwren00_i   (dma_data_mem_bwren00        ),                    
                     .dma_data_mem_bwren01_i   (dma_data_mem_bwren01        ),                    
                     .dma_data_mem_bwren02_i   (dma_data_mem_bwren02        ),                    
                     .dma_data_mem_bwren03_i   (dma_data_mem_bwren03        ),                    
                     .dma_data_mem_bwren04_i   (dma_data_mem_bwren04        ),                    
                     .dma_data_mem_bwren05_i   (dma_data_mem_bwren05        ),                    
                     .dma_data_mem_bwren06_i   (dma_data_mem_bwren06        ),                    
                     .dma_data_mem_bwren07_i   (dma_data_mem_bwren07        ),                    
                     .dma_data_mem_bwren08_i   (dma_data_mem_bwren08        ),                    
                     .dma_data_mem_bwren09_i   (dma_data_mem_bwren09        ),                    
                     .dma_data_mem_bwren10_i   (dma_data_mem_bwren10        ),                    
                     .dma_data_mem_bwren11_i   (dma_data_mem_bwren11        ),                    
                     .dma_data_mem_bwren12_i   (dma_data_mem_bwren12        ),                    
                     .dma_data_mem_bwren13_i   (dma_data_mem_bwren13        ),                    
                     .dma_data_mem_bwren14_i   (dma_data_mem_bwren14        ),                    
                     .dma_data_mem_bwren15_i   (dma_data_mem_bwren15        ),                    
                     .dma_data_mem_bwren16_i   (dma_data_mem_bwren16        ),                    
                     .dma_data_mem_bwren17_i   (dma_data_mem_bwren17        ),                    
                     .dma_data_mem_bwren18_i   (dma_data_mem_bwren18        ),                    
                     .dma_data_mem_bwren19_i   (dma_data_mem_bwren19        ),                    
                     .dma_data_mem_bwren20_i   (dma_data_mem_bwren20        ),                    
                     .dma_data_mem_bwren21_i   (dma_data_mem_bwren21        ),                    
                     .dma_data_mem_bwren22_i   (dma_data_mem_bwren22        ),                    
                     .dma_data_mem_bwren23_i   (dma_data_mem_bwren23        ),                    
                     .dma_data_mem_bwren24_i   (dma_data_mem_bwren24        ),                    
                     .dma_data_mem_bwren25_i   (dma_data_mem_bwren25        ),                    
                     .dma_data_mem_bwren26_i   (dma_data_mem_bwren26        ),                    
                     .dma_data_mem_bwren27_i   (dma_data_mem_bwren27        ),                    
                     .dma_data_mem_bwren28_i   (dma_data_mem_bwren28        ),                    
                     .dma_data_mem_bwren29_i   (dma_data_mem_bwren29        ),                    
                     .dma_data_mem_bwren30_i   (dma_data_mem_bwren30        ),                    
                     .dma_data_mem_bwren31_i   (dma_data_mem_bwren31        ),                    
                     .dma_data_mem_bwren32_i   (dma_data_mem_bwren32        ),                    
                     .dma_data_mem_bwren33_i   (dma_data_mem_bwren33        ),                    
                     .dma_data_mem_bwren34_i   (dma_data_mem_bwren34        ),                    
                     .dma_data_mem_bwren35_i   (dma_data_mem_bwren35        ),                    
                     .dma_data_mem_bwren36_i   (dma_data_mem_bwren36        ),                    
                     .dma_data_mem_bwren37_i   (dma_data_mem_bwren37        ),                    
                     .dma_data_mem_bwren38_i   (dma_data_mem_bwren38        ),                    
                     .dma_data_mem_bwren39_i   (dma_data_mem_bwren39        ),                    
                     .dma_data_mem_bwren40_i   (dma_data_mem_bwren40        ),                    
                     .dma_data_mem_bwren41_i   (dma_data_mem_bwren41        ),                    
                     .dma_data_mem_bwren42_i   (dma_data_mem_bwren42        ),                    
                     .dma_data_mem_bwren43_i   (dma_data_mem_bwren43        ),                    
                     .dma_data_mem_bwren44_i   (dma_data_mem_bwren44        ),                    
                     .dma_data_mem_bwren45_i   (dma_data_mem_bwren45        ),                    
                     .dma_data_mem_bwren46_i   (dma_data_mem_bwren46        ),                    
                     .dma_data_mem_bwren47_i   (dma_data_mem_bwren47        ),                    
                     .dma_data_mem_bwren48_i   (dma_data_mem_bwren48        ),                    
                     .dma_data_mem_bwren49_i   (dma_data_mem_bwren49        ),                    
                     .dma_data_mem_bwren50_i   (dma_data_mem_bwren50        ),                    
                     .dma_data_mem_bwren51_i   (dma_data_mem_bwren51        ),                    
                     .dma_data_mem_bwren52_i   (dma_data_mem_bwren52        ),                    
                     .dma_data_mem_bwren53_i   (dma_data_mem_bwren53        ),                    
                     .dma_data_mem_bwren54_i   (dma_data_mem_bwren54        ),                    
                     .dma_data_mem_bwren55_i   (dma_data_mem_bwren55        ),                    
                     .dma_data_mem_bwren56_i   (dma_data_mem_bwren56        ),                    
                     .dma_data_mem_bwren57_i   (dma_data_mem_bwren57        ),                    
                     .dma_data_mem_bwren58_i   (dma_data_mem_bwren58        ),                    
                     .dma_data_mem_bwren59_i   (dma_data_mem_bwren59        ),                    
                     .dma_data_mem_bwren60_i   (dma_data_mem_bwren60        ),                    
                     .dma_data_mem_bwren61_i   (dma_data_mem_bwren61        ),                    
                     .dma_data_mem_bwren62_i   (dma_data_mem_bwren62        ),                    
                     .dma_data_mem_bwren63_i   (dma_data_mem_bwren63        ),   
                     .dma_data_mem_bwren80_i   (dma_data_mem_bwren80        ),                    
                     .dma_data_mem_bwren81_i   (dma_data_mem_bwren81        ),                    
                     .dma_data_mem_bwren82_i   (dma_data_mem_bwren82        ),                    
                     .dma_data_mem_bwren83_i   (dma_data_mem_bwren83        ),                    
                     .dma_data_mem_bwren84_i   (dma_data_mem_bwren84        ),                    
                     .dma_data_mem_bwren85_i   (dma_data_mem_bwren85        ),                    
                     .dma_data_mem_bwren86_i   (dma_data_mem_bwren86        ),                    
                     .dma_data_mem_bwren87_i   (dma_data_mem_bwren87        ),                    
                     .dma_data_mem_bwren88_i   (dma_data_mem_bwren88        ),                    
                     .dma_data_mem_bwren89_i   (dma_data_mem_bwren89        ),                    
                     .dma_data_mem_bwren90_i   (dma_data_mem_bwren90        ),                    
                     .dma_data_mem_bwren91_i   (dma_data_mem_bwren91        ),                    
                     .dma_data_mem_bwren92_i   (dma_data_mem_bwren92        ),                    
                     .dma_data_mem_bwren93_i   (dma_data_mem_bwren93        ),                    
                     .dma_data_mem_bwren94_i   (dma_data_mem_bwren94        ),                    
                     .dma_data_mem_bwren95_i   (dma_data_mem_bwren95        ),    
                     .dma_data_mem_bwren96_i   (dma_data_mem_bwren96        ),                    
                     .dma_data_mem_bwren97_i   (dma_data_mem_bwren97        ),                    
                     .dma_data_mem_bwren98_i   (dma_data_mem_bwren98        ),                    
                     .dma_data_mem_bwren99_i   (dma_data_mem_bwren99        ),                    
                     .dma_data_mem_bwren100_i  (dma_data_mem_bwren100       ),                    
                     .dma_data_mem_bwren101_i  (dma_data_mem_bwren101       ),                    
                     .dma_data_mem_bwren102_i  (dma_data_mem_bwren102       ),                    
                     .dma_data_mem_bwren103_i  (dma_data_mem_bwren103       ),                    
                     .dma_data_mem_bwren104_i  (dma_data_mem_bwren104       ),                    
                     .dma_data_mem_bwren105_i  (dma_data_mem_bwren105       ),                    
                     .dma_data_mem_bwren106_i  (dma_data_mem_bwren106       ),                    
                     .dma_data_mem_bwren107_i  (dma_data_mem_bwren107       ),                    
                     .dma_data_mem_bwren108_i  (dma_data_mem_bwren108       ),                    
                     .dma_data_mem_bwren109_i  (dma_data_mem_bwren109       ),                    
                     .dma_data_mem_bwren110_i  (dma_data_mem_bwren110       ),                    
                     .dma_data_mem_bwren111_i  (dma_data_mem_bwren111       ),                 
                                                                                                  
                     .dma_data_mem_bwmod00_i   (dma_data_mem_bwmod00        ),                    
                     .dma_data_mem_bwmod01_i   (dma_data_mem_bwmod01        ),                    
                     .dma_data_mem_bwmod02_i   (dma_data_mem_bwmod02        ),                    
                     .dma_data_mem_bwmod03_i   (dma_data_mem_bwmod03        ),                    
                     .dma_data_mem_bwmod04_i   (dma_data_mem_bwmod04        ),                    
                     .dma_data_mem_bwmod05_i   (dma_data_mem_bwmod05        ),                    
                     .dma_data_mem_bwmod06_i   (dma_data_mem_bwmod06        ),                    
                     .dma_data_mem_bwmod07_i   (dma_data_mem_bwmod07        ),                    
                     .dma_data_mem_bwmod08_i   (dma_data_mem_bwmod08        ),                    
                     .dma_data_mem_bwmod09_i   (dma_data_mem_bwmod09        ),                    
                     .dma_data_mem_bwmod10_i   (dma_data_mem_bwmod10        ),                    
                     .dma_data_mem_bwmod11_i   (dma_data_mem_bwmod11        ),                    
                     .dma_data_mem_bwmod12_i   (dma_data_mem_bwmod12        ),                    
                     .dma_data_mem_bwmod13_i   (dma_data_mem_bwmod13        ),                    
                     .dma_data_mem_bwmod14_i   (dma_data_mem_bwmod14        ),                    
                     .dma_data_mem_bwmod15_i   (dma_data_mem_bwmod15        ),                    
                     .dma_data_mem_bwmod16_i   (dma_data_mem_bwmod16        ),                    
                     .dma_data_mem_bwmod17_i   (dma_data_mem_bwmod17        ),                    
                     .dma_data_mem_bwmod18_i   (dma_data_mem_bwmod18        ),                    
                     .dma_data_mem_bwmod19_i   (dma_data_mem_bwmod19        ),                    
                     .dma_data_mem_bwmod20_i   (dma_data_mem_bwmod20        ),                    
                     .dma_data_mem_bwmod21_i   (dma_data_mem_bwmod21        ),                    
                     .dma_data_mem_bwmod22_i   (dma_data_mem_bwmod22        ),                    
                     .dma_data_mem_bwmod23_i   (dma_data_mem_bwmod23        ),                    
                     .dma_data_mem_bwmod24_i   (dma_data_mem_bwmod24        ),                    
                     .dma_data_mem_bwmod25_i   (dma_data_mem_bwmod25        ),                    
                     .dma_data_mem_bwmod26_i   (dma_data_mem_bwmod26        ),                    
                     .dma_data_mem_bwmod27_i   (dma_data_mem_bwmod27        ),                    
                     .dma_data_mem_bwmod28_i   (dma_data_mem_bwmod28        ),                    
                     .dma_data_mem_bwmod29_i   (dma_data_mem_bwmod29        ),                    
                     .dma_data_mem_bwmod30_i   (dma_data_mem_bwmod30        ),                    
                     .dma_data_mem_bwmod31_i   (dma_data_mem_bwmod31        ),
                     .dma_data_mem_bwmod32_i   (dma_data_mem_bwmod32        ),
                     .dma_data_mem_bwmod33_i   (dma_data_mem_bwmod33        ),
                     .dma_data_mem_bwmod34_i   (dma_data_mem_bwmod34        ),
                     .dma_data_mem_bwmod35_i   (dma_data_mem_bwmod35        ),
                     .dma_data_mem_bwmod36_i   (dma_data_mem_bwmod36        ),
                     .dma_data_mem_bwmod37_i   (dma_data_mem_bwmod37        ),
                     .dma_data_mem_bwmod38_i   (dma_data_mem_bwmod38        ),
                     .dma_data_mem_bwmod39_i   (dma_data_mem_bwmod39        ),                    
                       
                    
                     .dma_data_mem_bce00_i     (dma_data_mem_bce00          ),                    
                     .dma_data_mem_bce01_i     (dma_data_mem_bce01          ),                    
                     .dma_data_mem_bce02_i     (dma_data_mem_bce02          ),                    
                     .dma_data_mem_bce03_i     (dma_data_mem_bce03          ),                    
                     .dma_data_mem_bce04_i     (dma_data_mem_bce04          ),                    
                     .dma_data_mem_bce05_i     (dma_data_mem_bce05          ),                    
                     .dma_data_mem_bce06_i     (dma_data_mem_bce06          ),                    
                     .dma_data_mem_bce07_i     (dma_data_mem_bce07          ),                    
                     .dma_data_mem_bce08_i     (dma_data_mem_bce08          ),                    
                     .dma_data_mem_bce09_i     (dma_data_mem_bce09          ),                    
                     .dma_data_mem_bce10_i     (dma_data_mem_bce10          ),                    
                     .dma_data_mem_bce11_i     (dma_data_mem_bce11          ),                    
                     .dma_data_mem_bce12_i     (dma_data_mem_bce12          ),                    
                     .dma_data_mem_bce13_i     (dma_data_mem_bce13          ),                    
                     .dma_data_mem_bce14_i     (dma_data_mem_bce14          ),                    
                     .dma_data_mem_bce15_i     (dma_data_mem_bce15          ),                    
                     .dma_data_mem_bce16_i     (dma_data_mem_bce16          ),                    
                     .dma_data_mem_bce17_i     (dma_data_mem_bce17          ),                    
                     .dma_data_mem_bce18_i     (dma_data_mem_bce18          ),                    
                     .dma_data_mem_bce19_i     (dma_data_mem_bce19          ),                    
                     .dma_data_mem_bce20_i     (dma_data_mem_bce20          ),                    
                     .dma_data_mem_bce21_i     (dma_data_mem_bce21          ),                    
                     .dma_data_mem_bce22_i     (dma_data_mem_bce22          ),                    
                     .dma_data_mem_bce23_i     (dma_data_mem_bce23          ),                    
                     .dma_data_mem_bce24_i     (dma_data_mem_bce24          ),                    
                     .dma_data_mem_bce25_i     (dma_data_mem_bce25          ),                    
                     .dma_data_mem_bce26_i     (dma_data_mem_bce26          ),                    
                     .dma_data_mem_bce27_i     (dma_data_mem_bce27          ),                    
                     .dma_data_mem_bce28_i     (dma_data_mem_bce28          ),                    
                     .dma_data_mem_bce29_i     (dma_data_mem_bce29          ),                    
                     .dma_data_mem_bce30_i     (dma_data_mem_bce30          ),                    
                     .dma_data_mem_bce31_i     (dma_data_mem_bce31          ),                    
                     .dma_data_mem_bce32_i     (dma_data_mem_bce32          ),                    
                     .dma_data_mem_bce33_i     (dma_data_mem_bce33          ),                    
                     .dma_data_mem_bce34_i     (dma_data_mem_bce34          ),                    
                     .dma_data_mem_bce35_i     (dma_data_mem_bce35          ),                    
                     .dma_data_mem_bce36_i     (dma_data_mem_bce36          ),                    
                     .dma_data_mem_bce37_i     (dma_data_mem_bce37          ),                    
                     .dma_data_mem_bce38_i     (dma_data_mem_bce38          ),                    
                     .dma_data_mem_bce39_i     (dma_data_mem_bce39          ),                    
                     .dma_data_mem_bce40_i     (dma_data_mem_bce40          ),                    
                     .dma_data_mem_bce41_i     (dma_data_mem_bce41          ),                    
                     .dma_data_mem_bce42_i     (dma_data_mem_bce42          ),                    
                     .dma_data_mem_bce43_i     (dma_data_mem_bce43          ),                    
                     .dma_data_mem_bce44_i     (dma_data_mem_bce44          ),                    
                     .dma_data_mem_bce45_i     (dma_data_mem_bce45          ),                    
                     .dma_data_mem_bce46_i     (dma_data_mem_bce46          ),                    
                     .dma_data_mem_bce47_i     (dma_data_mem_bce47          ),                    
                     .dma_data_mem_bce48_i     (dma_data_mem_bce48          ),                    
                     .dma_data_mem_bce49_i     (dma_data_mem_bce49          ),                    
                     .dma_data_mem_bce50_i     (dma_data_mem_bce50          ),                    
                     .dma_data_mem_bce51_i     (dma_data_mem_bce51          ),                    
                     .dma_data_mem_bce52_i     (dma_data_mem_bce52          ),                    
                     .dma_data_mem_bce53_i     (dma_data_mem_bce53          ),                    
                     .dma_data_mem_bce54_i     (dma_data_mem_bce54          ),                    
                     .dma_data_mem_bce55_i     (dma_data_mem_bce55          ),                    
                     .dma_data_mem_bce56_i     (dma_data_mem_bce56          ),                    
                     .dma_data_mem_bce57_i     (dma_data_mem_bce57          ),                    
                     .dma_data_mem_bce58_i     (dma_data_mem_bce58          ),                    
                     .dma_data_mem_bce59_i     (dma_data_mem_bce59          ),                    
                     .dma_data_mem_bce60_i     (dma_data_mem_bce60          ),                    
                     .dma_data_mem_bce61_i     (dma_data_mem_bce61          ),                    
                     .dma_data_mem_bce62_i     (dma_data_mem_bce62          ),                    
                     .dma_data_mem_bce63_i     (dma_data_mem_bce63          ),  
                     .dma_data_mem_bce80_i     (dma_data_mem_bce80          ),                    
                     .dma_data_mem_bce81_i     (dma_data_mem_bce81          ),                    
                     .dma_data_mem_bce82_i     (dma_data_mem_bce82          ),                    
                     .dma_data_mem_bce83_i     (dma_data_mem_bce83          ),                    
                     .dma_data_mem_bce84_i     (dma_data_mem_bce84          ),                    
                     .dma_data_mem_bce85_i     (dma_data_mem_bce85          ),                    
                     .dma_data_mem_bce86_i     (dma_data_mem_bce86          ),                    
                     .dma_data_mem_bce87_i     (dma_data_mem_bce87          ),                    
                     .dma_data_mem_bce88_i     (dma_data_mem_bce88          ),                    
                     .dma_data_mem_bce89_i     (dma_data_mem_bce89          ),                    
                     .dma_data_mem_bce90_i     (dma_data_mem_bce90          ),                    
                     .dma_data_mem_bce91_i     (dma_data_mem_bce91          ),                    
                     .dma_data_mem_bce92_i     (dma_data_mem_bce92          ),                    
                     .dma_data_mem_bce93_i     (dma_data_mem_bce93          ),                    
                     .dma_data_mem_bce94_i     (dma_data_mem_bce94          ),                    
                     .dma_data_mem_bce95_i     (dma_data_mem_bce95          ),  
                     .dma_data_mem_bce96_i     (dma_data_mem_bce96          ),                    
                     .dma_data_mem_bce97_i     (dma_data_mem_bce97          ),                    
                     .dma_data_mem_bce98_i     (dma_data_mem_bce98          ),                    
                     .dma_data_mem_bce99_i     (dma_data_mem_bce99          ),                    
                     .dma_data_mem_bce100_i    (dma_data_mem_bce100         ),                    
                     .dma_data_mem_bce101_i    (dma_data_mem_bce101         ),                    
                     .dma_data_mem_bce102_i    (dma_data_mem_bce102         ),                    
                     .dma_data_mem_bce103_i    (dma_data_mem_bce103         ),                    
                     .dma_data_mem_bce104_i    (dma_data_mem_bce104         ),                    
                     .dma_data_mem_bce105_i    (dma_data_mem_bce105         ),                    
                     .dma_data_mem_bce106_i    (dma_data_mem_bce106         ),                    
                     .dma_data_mem_bce107_i    (dma_data_mem_bce107         ),                    
                     .dma_data_mem_bce108_i    (dma_data_mem_bce108         ),                    
                     .dma_data_mem_bce109_i    (dma_data_mem_bce109         ),                    
                     .dma_data_mem_bce110_i    (dma_data_mem_bce110         ),                    
                     .dma_data_mem_bce111_i    (dma_data_mem_bce111         ), 

                    //  .dma_data_mem_brvalid80_i (dma_data_mem_brvalid80_i    ),
                    //  .dma_data_mem_brvalid88_i (dma_data_mem_brvalid88_i    ),
                    //  .dma_data_mem_brvalid96_i (dma_data_mem_brvalid96_i    ),
                    //  .dma_data_mem_brvalid104_i(dma_data_mem_brvalid104_i   ),                   
                                                                                                  
                     .dma_data_mem_bwaddr00_i  (dma_data_mem_bwaddr00       ),                    
                     .dma_data_mem_bwaddr01_i  (dma_data_mem_bwaddr01       ),                    
                     .dma_data_mem_bwaddr02_i  (dma_data_mem_bwaddr02       ),                    
                     .dma_data_mem_bwaddr03_i  (dma_data_mem_bwaddr03       ),                    
                     .dma_data_mem_bwaddr04_i  (dma_data_mem_bwaddr04       ),                    
                     .dma_data_mem_bwaddr05_i  (dma_data_mem_bwaddr05       ),                    
                     .dma_data_mem_bwaddr06_i  (dma_data_mem_bwaddr06       ),                    
                     .dma_data_mem_bwaddr07_i  (dma_data_mem_bwaddr07       ),                    
                     .dma_data_mem_bwaddr08_i  (dma_data_mem_bwaddr08       ),                    
                     .dma_data_mem_bwaddr09_i  (dma_data_mem_bwaddr09       ),                    
                     .dma_data_mem_bwaddr10_i  (dma_data_mem_bwaddr10       ),                    
                     .dma_data_mem_bwaddr11_i  (dma_data_mem_bwaddr11       ),                    
                     .dma_data_mem_bwaddr12_i  (dma_data_mem_bwaddr12       ),                    
                     .dma_data_mem_bwaddr13_i  (dma_data_mem_bwaddr13       ),                    
                     .dma_data_mem_bwaddr14_i  (dma_data_mem_bwaddr14       ),                    
                     .dma_data_mem_bwaddr15_i  (dma_data_mem_bwaddr15       ),                    
                     .dma_data_mem_bwaddr16_i  (dma_data_mem_bwaddr16       ),                    
                     .dma_data_mem_bwaddr17_i  (dma_data_mem_bwaddr17       ),                    
                     .dma_data_mem_bwaddr18_i  (dma_data_mem_bwaddr18       ),                    
                     .dma_data_mem_bwaddr19_i  (dma_data_mem_bwaddr19       ),                    
                     .dma_data_mem_bwaddr20_i  (dma_data_mem_bwaddr20       ),                    
                     .dma_data_mem_bwaddr21_i  (dma_data_mem_bwaddr21       ),                    
                     .dma_data_mem_bwaddr22_i  (dma_data_mem_bwaddr22       ),                    
                     .dma_data_mem_bwaddr23_i  (dma_data_mem_bwaddr23       ),                    
                     .dma_data_mem_bwaddr24_i  (dma_data_mem_bwaddr24       ),                    
                     .dma_data_mem_bwaddr25_i  (dma_data_mem_bwaddr25       ),                    
                     .dma_data_mem_bwaddr26_i  (dma_data_mem_bwaddr26       ),                    
                     .dma_data_mem_bwaddr27_i  (dma_data_mem_bwaddr27       ),                    
                     .dma_data_mem_bwaddr28_i  (dma_data_mem_bwaddr28       ),                    
                     .dma_data_mem_bwaddr29_i  (dma_data_mem_bwaddr29       ),                    
                     .dma_data_mem_bwaddr30_i  (dma_data_mem_bwaddr30       ),                    
                     .dma_data_mem_bwaddr31_i  (dma_data_mem_bwaddr31       ),                    
                     .dma_data_mem_bwaddr32_i  (dma_data_mem_bwaddr32       ),                    
                     .dma_data_mem_bwaddr33_i  (dma_data_mem_bwaddr33       ),                    
                     .dma_data_mem_bwaddr34_i  (dma_data_mem_bwaddr34       ),                    
                     .dma_data_mem_bwaddr35_i  (dma_data_mem_bwaddr35       ),                    
                     .dma_data_mem_bwaddr36_i  (dma_data_mem_bwaddr36       ),                    
                     .dma_data_mem_bwaddr37_i  (dma_data_mem_bwaddr37       ),                    
                     .dma_data_mem_bwaddr38_i  (dma_data_mem_bwaddr38       ),                    
                     .dma_data_mem_bwaddr39_i  (dma_data_mem_bwaddr39       ),                    
                     .dma_data_mem_bwaddr40_i  (dma_data_mem_bwaddr40       ),                    
                     .dma_data_mem_bwaddr41_i  (dma_data_mem_bwaddr41       ),                    
                     .dma_data_mem_bwaddr42_i  (dma_data_mem_bwaddr42       ),                    
                     .dma_data_mem_bwaddr43_i  (dma_data_mem_bwaddr43       ),                    
                     .dma_data_mem_bwaddr44_i  (dma_data_mem_bwaddr44       ),                    
                     .dma_data_mem_bwaddr45_i  (dma_data_mem_bwaddr45       ),                    
                     .dma_data_mem_bwaddr46_i  (dma_data_mem_bwaddr46       ),                    
                     .dma_data_mem_bwaddr47_i  (dma_data_mem_bwaddr47       ),                    
                     .dma_data_mem_bwaddr48_i  (dma_data_mem_bwaddr48       ),                    
                     .dma_data_mem_bwaddr49_i  (dma_data_mem_bwaddr49       ),                    
                     .dma_data_mem_bwaddr50_i  (dma_data_mem_bwaddr50       ),                    
                     .dma_data_mem_bwaddr51_i  (dma_data_mem_bwaddr51       ),                    
                     .dma_data_mem_bwaddr52_i  (dma_data_mem_bwaddr52       ),                    
                     .dma_data_mem_bwaddr53_i  (dma_data_mem_bwaddr53       ),                    
                     .dma_data_mem_bwaddr54_i  (dma_data_mem_bwaddr54       ),                    
                     .dma_data_mem_bwaddr55_i  (dma_data_mem_bwaddr55       ),                    
                     .dma_data_mem_bwaddr56_i  (dma_data_mem_bwaddr56       ),                    
                     .dma_data_mem_bwaddr57_i  (dma_data_mem_bwaddr57       ),                    
                     .dma_data_mem_bwaddr58_i  (dma_data_mem_bwaddr58       ),                    
                     .dma_data_mem_bwaddr59_i  (dma_data_mem_bwaddr59       ),                    
                     .dma_data_mem_bwaddr60_i  (dma_data_mem_bwaddr60       ),                    
                     .dma_data_mem_bwaddr61_i  (dma_data_mem_bwaddr61       ),                    
                     .dma_data_mem_bwaddr62_i  (dma_data_mem_bwaddr62       ),                    
                     .dma_data_mem_bwaddr63_i  (dma_data_mem_bwaddr63       ),
                     .dma_data_mem_bwaddr96_i  (dma_data_mem_bwaddr96       ), 
                     .dma_data_mem_bwaddr97_i  (dma_data_mem_bwaddr97       ),
                     .dma_data_mem_bwaddr98_i  (dma_data_mem_bwaddr98       ),
                     .dma_data_mem_bwaddr99_i  (dma_data_mem_bwaddr99       ),
                     .dma_data_mem_bwaddr100_i (dma_data_mem_bwaddr100      ),
                     .dma_data_mem_bwaddr101_i (dma_data_mem_bwaddr101      ),
                     .dma_data_mem_bwaddr102_i (dma_data_mem_bwaddr102      ),
                     .dma_data_mem_bwaddr103_i (dma_data_mem_bwaddr103      ),
                     .dma_data_mem_bwaddr104_i (dma_data_mem_bwaddr104      ),
                     .dma_data_mem_bwaddr105_i (dma_data_mem_bwaddr105      ),
                     .dma_data_mem_bwaddr106_i (dma_data_mem_bwaddr106      ),
                     .dma_data_mem_bwaddr107_i (dma_data_mem_bwaddr107      ),
                     .dma_data_mem_bwaddr108_i (dma_data_mem_bwaddr108      ),
                     .dma_data_mem_bwaddr109_i (dma_data_mem_bwaddr109      ),
                     .dma_data_mem_bwaddr110_i (dma_data_mem_bwaddr110      ),
                     .dma_data_mem_bwaddr111_i (dma_data_mem_bwaddr111      ),


                     .dma_data_mem_braddr80_i  (dma_data_mem_braddr80       ),                    
                     .dma_data_mem_braddr81_i  (dma_data_mem_braddr81       ),                    
                     .dma_data_mem_braddr82_i  (dma_data_mem_braddr82       ),                    
                     .dma_data_mem_braddr83_i  (dma_data_mem_braddr83       ),                    
                     .dma_data_mem_braddr84_i  (dma_data_mem_braddr84       ),                    
                     .dma_data_mem_braddr85_i  (dma_data_mem_braddr85       ),                    
                     .dma_data_mem_braddr86_i  (dma_data_mem_braddr86       ),                    
                     .dma_data_mem_braddr87_i  (dma_data_mem_braddr87       ),                    
                     .dma_data_mem_braddr88_i  (dma_data_mem_braddr88       ),                    
                     .dma_data_mem_braddr89_i  (dma_data_mem_braddr89       ),                    
                     .dma_data_mem_braddr90_i  (dma_data_mem_braddr90       ),                    
                     .dma_data_mem_braddr91_i  (dma_data_mem_braddr91       ),                    
                     .dma_data_mem_braddr92_i  (dma_data_mem_braddr92       ),                    
                     .dma_data_mem_braddr93_i  (dma_data_mem_braddr93       ),                    
                     .dma_data_mem_braddr94_i  (dma_data_mem_braddr94       ),                    
                     .dma_data_mem_braddr95_i  (dma_data_mem_braddr95       ),  
                     .dma_data_mem_braddr96_i  (dma_data_mem_braddr96       ),                    
                     .dma_data_mem_braddr97_i  (dma_data_mem_braddr97       ),                    
                     .dma_data_mem_braddr98_i  (dma_data_mem_braddr98       ),                    
                     .dma_data_mem_braddr99_i  (dma_data_mem_braddr99       ),                    
                     .dma_data_mem_braddr100_i (dma_data_mem_braddr100      ),                    
                     .dma_data_mem_braddr101_i (dma_data_mem_braddr101      ),                    
                     .dma_data_mem_braddr102_i (dma_data_mem_braddr102      ),                    
                     .dma_data_mem_braddr103_i (dma_data_mem_braddr103      ),                    
                     .dma_data_mem_braddr104_i (dma_data_mem_braddr104      ),                    
                     .dma_data_mem_braddr105_i (dma_data_mem_braddr105      ),                    
                     .dma_data_mem_braddr106_i (dma_data_mem_braddr106      ),                    
                     .dma_data_mem_braddr107_i (dma_data_mem_braddr107      ),                    
                     .dma_data_mem_braddr108_i (dma_data_mem_braddr108      ),                    
                     .dma_data_mem_braddr109_i (dma_data_mem_braddr109      ),                    
                     .dma_data_mem_braddr110_i (dma_data_mem_braddr110      ),                    
                     .dma_data_mem_braddr111_i (dma_data_mem_braddr111      ),                  
                     
                     .dma_data_mem_bwdata00_i  (dma_data_mem_bwdata00       ),                    
                     .dma_data_mem_bwdata01_i  (dma_data_mem_bwdata01       ),                    
                     .dma_data_mem_bwdata02_i  (dma_data_mem_bwdata02       ),                    
                     .dma_data_mem_bwdata03_i  (dma_data_mem_bwdata03       ),                    
                     .dma_data_mem_bwdata04_i  (dma_data_mem_bwdata04       ),                    
                     .dma_data_mem_bwdata05_i  (dma_data_mem_bwdata05       ),                    
                     .dma_data_mem_bwdata06_i  (dma_data_mem_bwdata06       ),                    
                     .dma_data_mem_bwdata07_i  (dma_data_mem_bwdata07       ),                    
                     .dma_data_mem_bwdata08_i  (dma_data_mem_bwdata08       ),                    
                     .dma_data_mem_bwdata09_i  (dma_data_mem_bwdata09       ),                    
                     .dma_data_mem_bwdata10_i  (dma_data_mem_bwdata10       ),                    
                     .dma_data_mem_bwdata11_i  (dma_data_mem_bwdata11       ),                    
                     .dma_data_mem_bwdata12_i  (dma_data_mem_bwdata12       ),                    
                     .dma_data_mem_bwdata13_i  (dma_data_mem_bwdata13       ),                    
                     .dma_data_mem_bwdata14_i  (dma_data_mem_bwdata14       ),                    
                     .dma_data_mem_bwdata15_i  (dma_data_mem_bwdata15       ),                    
                     .dma_data_mem_bwdata16_i  (dma_data_mem_bwdata16       ),                    
                     .dma_data_mem_bwdata17_i  (dma_data_mem_bwdata17       ),                    
                     .dma_data_mem_bwdata18_i  (dma_data_mem_bwdata18       ),                    
                     .dma_data_mem_bwdata19_i  (dma_data_mem_bwdata19       ),                    
                     .dma_data_mem_bwdata20_i  (dma_data_mem_bwdata20       ),                    
                     .dma_data_mem_bwdata21_i  (dma_data_mem_bwdata21       ),                    
                     .dma_data_mem_bwdata22_i  (dma_data_mem_bwdata22       ),                    
                     .dma_data_mem_bwdata23_i  (dma_data_mem_bwdata23       ),                    
                     .dma_data_mem_bwdata24_i  (dma_data_mem_bwdata24       ),                    
                     .dma_data_mem_bwdata25_i  (dma_data_mem_bwdata25       ),                    
                     .dma_data_mem_bwdata26_i  (dma_data_mem_bwdata26       ),                    
                     .dma_data_mem_bwdata27_i  (dma_data_mem_bwdata27       ),                    
                     .dma_data_mem_bwdata28_i  (dma_data_mem_bwdata28       ),                    
                     .dma_data_mem_bwdata29_i  (dma_data_mem_bwdata29       ),                    
                     .dma_data_mem_bwdata30_i  (dma_data_mem_bwdata30       ),                    
                     .dma_data_mem_bwdata31_i  (dma_data_mem_bwdata31       ),                    
                     .dma_data_mem_bwdata32_i  (dma_data_mem_bwdata32       ),                    
                     .dma_data_mem_bwdata33_i  (dma_data_mem_bwdata33       ),                    
                     .dma_data_mem_bwdata34_i  (dma_data_mem_bwdata34       ),                    
                     .dma_data_mem_bwdata35_i  (dma_data_mem_bwdata35       ),                    
                     .dma_data_mem_bwdata36_i  (dma_data_mem_bwdata36       ),                    
                     .dma_data_mem_bwdata37_i  (dma_data_mem_bwdata37       ),                    
                     .dma_data_mem_bwdata38_i  (dma_data_mem_bwdata38       ),                    
                     .dma_data_mem_bwdata39_i  (dma_data_mem_bwdata39       ),                    
                     .dma_data_mem_bwdata40_i  (dma_data_mem_bwdata40       ),                    
                     .dma_data_mem_bwdata41_i  (dma_data_mem_bwdata41       ),                    
                     .dma_data_mem_bwdata42_i  (dma_data_mem_bwdata42       ),                    
                     .dma_data_mem_bwdata43_i  (dma_data_mem_bwdata43       ),                    
                     .dma_data_mem_bwdata44_i  (dma_data_mem_bwdata44       ),                    
                     .dma_data_mem_bwdata45_i  (dma_data_mem_bwdata45       ),                    
                     .dma_data_mem_bwdata46_i  (dma_data_mem_bwdata46       ),                    
                     .dma_data_mem_bwdata47_i  (dma_data_mem_bwdata47       ),                    
                     .dma_data_mem_bwdata48_i  (dma_data_mem_bwdata48       ),                    
                     .dma_data_mem_bwdata49_i  (dma_data_mem_bwdata49       ),                    
                     .dma_data_mem_bwdata50_i  (dma_data_mem_bwdata50       ),                    
                     .dma_data_mem_bwdata51_i  (dma_data_mem_bwdata51       ),                    
                     .dma_data_mem_bwdata52_i  (dma_data_mem_bwdata52       ),                    
                     .dma_data_mem_bwdata53_i  (dma_data_mem_bwdata53       ),                    
                     .dma_data_mem_bwdata54_i  (dma_data_mem_bwdata54       ),                    
                     .dma_data_mem_bwdata55_i  (dma_data_mem_bwdata55       ),                    
                     .dma_data_mem_bwdata56_i  (dma_data_mem_bwdata56       ),                    
                     .dma_data_mem_bwdata57_i  (dma_data_mem_bwdata57       ),                    
                     .dma_data_mem_bwdata58_i  (dma_data_mem_bwdata58       ),                    
                     .dma_data_mem_bwdata59_i  (dma_data_mem_bwdata59       ),                    
                     .dma_data_mem_bwdata60_i  (dma_data_mem_bwdata60       ),                    
                     .dma_data_mem_bwdata61_i  (dma_data_mem_bwdata61       ),                    
                     .dma_data_mem_bwdata62_i  (dma_data_mem_bwdata62       ),                    
                     .dma_data_mem_bwdata63_i  (dma_data_mem_bwdata63       ),
                     .dma_data_mem_bwdata96_i  (dma_data_mem_bwdata96       ),     
                     .dma_data_mem_bwdata97_i  (dma_data_mem_bwdata97       ),
                     .dma_data_mem_bwdata98_i  (dma_data_mem_bwdata98       ),
                     .dma_data_mem_bwdata99_i  (dma_data_mem_bwdata99       ),
                     .dma_data_mem_bwdata100_i (dma_data_mem_bwdata100      ),
                     .dma_data_mem_bwdata101_i (dma_data_mem_bwdata101      ),
                     .dma_data_mem_bwdata102_i (dma_data_mem_bwdata102      ),
                     .dma_data_mem_bwdata103_i (dma_data_mem_bwdata103      ),
                     .dma_data_mem_bwdata104_i (dma_data_mem_bwdata104      ),
                     .dma_data_mem_bwdata105_i (dma_data_mem_bwdata105      ),
                     .dma_data_mem_bwdata106_i (dma_data_mem_bwdata106      ),
                     .dma_data_mem_bwdata107_i (dma_data_mem_bwdata107      ),
                     .dma_data_mem_bwdata108_i (dma_data_mem_bwdata108      ),
                     .dma_data_mem_bwdata109_i (dma_data_mem_bwdata109      ),
                     .dma_data_mem_bwdata110_i (dma_data_mem_bwdata110      ),
                     .dma_data_mem_bwdata111_i (dma_data_mem_bwdata111      ),

                    //  .dma_data_mem_brdata80  (dma_data_mem_brdata80       ),                    
                    //  .dma_data_mem_brdata81  (dma_data_mem_brdata81       ),                    
                    //  .dma_data_mem_brdata82  (dma_data_mem_brdata82       ),                    
                    //  .dma_data_mem_brdata83  (dma_data_mem_brdata83       ),                    
                    //  .dma_data_mem_brdata84  (dma_data_mem_brdata84       ),                    
                    //  .dma_data_mem_brdata85  (dma_data_mem_brdata85       ),                    
                    //  .dma_data_mem_brdata86  (dma_data_mem_brdata86       ),                    
                    //  .dma_data_mem_brdata87  (dma_data_mem_brdata87       ),                    
                    //  .dma_data_mem_brdata88  (dma_data_mem_brdata88       ),                    
                    //  .dma_data_mem_brdata89  (dma_data_mem_brdata89       ),                    
                    //  .dma_data_mem_brdata90  (dma_data_mem_brdata90       ),                    
                    //  .dma_data_mem_brdata91  (dma_data_mem_brdata91       ),                    
                    //  .dma_data_mem_brdata92  (dma_data_mem_brdata92       ),                    
                    //  .dma_data_mem_brdata93  (dma_data_mem_brdata93       ),                    
                    //  .dma_data_mem_brdata94  (dma_data_mem_brdata94       ),                    
                    //  .dma_data_mem_brdata95  (dma_data_mem_brdata95       ),   
                    //  .dma_data_mem_brdata96  (dma_data_mem_brdata96       ),                    
                    //  .dma_data_mem_brdata97  (dma_data_mem_brdata97       ),                    
                    //  .dma_data_mem_brdata98  (dma_data_mem_brdata98       ),                    
                    //  .dma_data_mem_brdata99  (dma_data_mem_brdata99       ),                    
                    //  .dma_data_mem_brdata100 (dma_data_mem_brdata100      ),                    
                    //  .dma_data_mem_brdata101 (dma_data_mem_brdata101      ),                    
                    //  .dma_data_mem_brdata102 (dma_data_mem_brdata102      ),                    
                    //  .dma_data_mem_brdata103 (dma_data_mem_brdata103      ),                    
                    //  .dma_data_mem_brdata104 (dma_data_mem_brdata104      ),                    
                    //  .dma_data_mem_brdata105 (dma_data_mem_brdata105      ),                    
                    //  .dma_data_mem_brdata106 (dma_data_mem_brdata106      ),                    
                    //  .dma_data_mem_brdata107 (dma_data_mem_brdata107      ),                    
                    //  .dma_data_mem_brdata108 (dma_data_mem_brdata108      ),                    
                    //  .dma_data_mem_brdata109 (dma_data_mem_brdata109      ),                    
                    //  .dma_data_mem_brdata110 (dma_data_mem_brdata110      ),                    
                    //  .dma_data_mem_brdata111 (dma_data_mem_brdata111      ),                
                          
                                                                                                  
                     .dma_data_mem_bwren00_o   (dma_data_mem_bwren00_o      ),                    
                     .dma_data_mem_bwren01_o   (dma_data_mem_bwren01_o      ),                    
                     .dma_data_mem_bwren02_o   (dma_data_mem_bwren02_o      ),                    
                     .dma_data_mem_bwren03_o   (dma_data_mem_bwren03_o      ),                    
                     .dma_data_mem_bwren04_o   (dma_data_mem_bwren04_o      ),                    
                     .dma_data_mem_bwren05_o   (dma_data_mem_bwren05_o      ),                    
                     .dma_data_mem_bwren06_o   (dma_data_mem_bwren06_o      ),                    
                     .dma_data_mem_bwren07_o   (dma_data_mem_bwren07_o      ),                    
                     .dma_data_mem_bwren08_o   (dma_data_mem_bwren08_o      ),                    
                     .dma_data_mem_bwren09_o   (dma_data_mem_bwren09_o      ),                    
                     .dma_data_mem_bwren10_o   (dma_data_mem_bwren10_o      ),                    
                     .dma_data_mem_bwren11_o   (dma_data_mem_bwren11_o      ),                    
                     .dma_data_mem_bwren12_o   (dma_data_mem_bwren12_o      ),                    
                     .dma_data_mem_bwren13_o   (dma_data_mem_bwren13_o      ),                    
                     .dma_data_mem_bwren14_o   (dma_data_mem_bwren14_o      ),                    
                     .dma_data_mem_bwren15_o   (dma_data_mem_bwren15_o      ),                    
                     .dma_data_mem_bwren16_o   (dma_data_mem_bwren16_o      ),                    
                     .dma_data_mem_bwren17_o   (dma_data_mem_bwren17_o      ),                    
                     .dma_data_mem_bwren18_o   (dma_data_mem_bwren18_o      ),                    
                     .dma_data_mem_bwren19_o   (dma_data_mem_bwren19_o      ),                    
                     .dma_data_mem_bwren20_o   (dma_data_mem_bwren20_o      ),                    
                     .dma_data_mem_bwren21_o   (dma_data_mem_bwren21_o      ),                    
                     .dma_data_mem_bwren22_o   (dma_data_mem_bwren22_o      ),                    
                     .dma_data_mem_bwren23_o   (dma_data_mem_bwren23_o      ),                    
                     .dma_data_mem_bwren24_o   (dma_data_mem_bwren24_o      ),                    
                     .dma_data_mem_bwren25_o   (dma_data_mem_bwren25_o      ),                    
                     .dma_data_mem_bwren26_o   (dma_data_mem_bwren26_o      ),                    
                     .dma_data_mem_bwren27_o   (dma_data_mem_bwren27_o      ),                    
                     .dma_data_mem_bwren28_o   (dma_data_mem_bwren28_o      ),                    
                     .dma_data_mem_bwren29_o   (dma_data_mem_bwren29_o      ),                    
                     .dma_data_mem_bwren30_o   (dma_data_mem_bwren30_o      ),                    
                     .dma_data_mem_bwren31_o   (dma_data_mem_bwren31_o      ),                    
                     .dma_data_mem_bwren32_o   (dma_data_mem_bwren32_o      ),                    
                     .dma_data_mem_bwren33_o   (dma_data_mem_bwren33_o      ),                    
                     .dma_data_mem_bwren34_o   (dma_data_mem_bwren34_o      ),                    
                     .dma_data_mem_bwren35_o   (dma_data_mem_bwren35_o      ),                    
                     .dma_data_mem_bwren36_o   (dma_data_mem_bwren36_o      ),                    
                     .dma_data_mem_bwren37_o   (dma_data_mem_bwren37_o      ),                    
                     .dma_data_mem_bwren38_o   (dma_data_mem_bwren38_o      ),                    
                     .dma_data_mem_bwren39_o   (dma_data_mem_bwren39_o      ),                    
                     .dma_data_mem_bwren40_o   (dma_data_mem_bwren40_o      ),                    
                     .dma_data_mem_bwren41_o   (dma_data_mem_bwren41_o      ),                    
                     .dma_data_mem_bwren42_o   (dma_data_mem_bwren42_o      ),                    
                     .dma_data_mem_bwren43_o   (dma_data_mem_bwren43_o      ),                    
                     .dma_data_mem_bwren44_o   (dma_data_mem_bwren44_o      ),                    
                     .dma_data_mem_bwren45_o   (dma_data_mem_bwren45_o      ),                    
                     .dma_data_mem_bwren46_o   (dma_data_mem_bwren46_o      ),                    
                     .dma_data_mem_bwren47_o   (dma_data_mem_bwren47_o      ),                    
                     .dma_data_mem_bwren48_o   (dma_data_mem_bwren48_o      ),                    
                     .dma_data_mem_bwren49_o   (dma_data_mem_bwren49_o      ),                    
                     .dma_data_mem_bwren50_o   (dma_data_mem_bwren50_o      ),                    
                     .dma_data_mem_bwren51_o   (dma_data_mem_bwren51_o      ),                    
                     .dma_data_mem_bwren52_o   (dma_data_mem_bwren52_o      ),                    
                     .dma_data_mem_bwren53_o   (dma_data_mem_bwren53_o      ),                    
                     .dma_data_mem_bwren54_o   (dma_data_mem_bwren54_o      ),                    
                     .dma_data_mem_bwren55_o   (dma_data_mem_bwren55_o      ),                    
                     .dma_data_mem_bwren56_o   (dma_data_mem_bwren56_o      ),                    
                     .dma_data_mem_bwren57_o   (dma_data_mem_bwren57_o      ),                    
                     .dma_data_mem_bwren58_o   (dma_data_mem_bwren58_o      ),                    
                     .dma_data_mem_bwren59_o   (dma_data_mem_bwren59_o      ),                    
                     .dma_data_mem_bwren60_o   (dma_data_mem_bwren60_o      ),                    
                     .dma_data_mem_bwren61_o   (dma_data_mem_bwren61_o      ),                    
                     .dma_data_mem_bwren62_o   (dma_data_mem_bwren62_o      ),                    
                     .dma_data_mem_bwren63_o   (dma_data_mem_bwren63_o      ),  
                     .dma_data_mem_bwren80_o   (dma_data_mem_bwren80_o      ),                    
                     .dma_data_mem_bwren81_o   (dma_data_mem_bwren81_o      ),                    
                     .dma_data_mem_bwren82_o   (dma_data_mem_bwren82_o      ),                    
                     .dma_data_mem_bwren83_o   (dma_data_mem_bwren83_o      ),                    
                     .dma_data_mem_bwren84_o   (dma_data_mem_bwren84_o      ),                    
                     .dma_data_mem_bwren85_o   (dma_data_mem_bwren85_o      ),                    
                     .dma_data_mem_bwren86_o   (dma_data_mem_bwren86_o      ),                    
                     .dma_data_mem_bwren87_o   (dma_data_mem_bwren87_o      ),                    
                     .dma_data_mem_bwren88_o   (dma_data_mem_bwren88_o      ),                    
                     .dma_data_mem_bwren89_o   (dma_data_mem_bwren89_o      ),                    
                     .dma_data_mem_bwren90_o   (dma_data_mem_bwren90_o      ),                    
                     .dma_data_mem_bwren91_o   (dma_data_mem_bwren91_o      ),                    
                     .dma_data_mem_bwren92_o   (dma_data_mem_bwren92_o      ),                    
                     .dma_data_mem_bwren93_o   (dma_data_mem_bwren93_o      ),                    
                     .dma_data_mem_bwren94_o   (dma_data_mem_bwren94_o      ),                    
                     .dma_data_mem_bwren95_o   (dma_data_mem_bwren95_o      ),   
                     .dma_data_mem_bwren96_o   (dma_data_mem_bwren96_o      ),                    
                     .dma_data_mem_bwren97_o   (dma_data_mem_bwren97_o      ),                    
                     .dma_data_mem_bwren98_o   (dma_data_mem_bwren98_o      ),                    
                     .dma_data_mem_bwren99_o   (dma_data_mem_bwren99_o      ),                    
                     .dma_data_mem_bwren100_o  (dma_data_mem_bwren100_o     ),                    
                     .dma_data_mem_bwren101_o  (dma_data_mem_bwren101_o     ),                    
                     .dma_data_mem_bwren102_o  (dma_data_mem_bwren102_o     ),                    
                     .dma_data_mem_bwren103_o  (dma_data_mem_bwren103_o     ),                    
                     .dma_data_mem_bwren104_o  (dma_data_mem_bwren104_o     ),                    
                     .dma_data_mem_bwren105_o  (dma_data_mem_bwren105_o     ),                    
                     .dma_data_mem_bwren106_o  (dma_data_mem_bwren106_o     ),                    
                     .dma_data_mem_bwren107_o  (dma_data_mem_bwren107_o     ),                    
                     .dma_data_mem_bwren108_o  (dma_data_mem_bwren108_o     ),                    
                     .dma_data_mem_bwren109_o  (dma_data_mem_bwren109_o     ),                    
                     .dma_data_mem_bwren110_o  (dma_data_mem_bwren110_o     ),                    
                     .dma_data_mem_bwren111_o  (dma_data_mem_bwren111_o     ),   

                                                                                                  
                     .dma_data_mem_bwmod00_o   (dma_data_mem_bwmod00_o      ),                    
                     .dma_data_mem_bwmod01_o   (dma_data_mem_bwmod01_o      ),                    
                     .dma_data_mem_bwmod02_o   (dma_data_mem_bwmod02_o      ),                    
                     .dma_data_mem_bwmod03_o   (dma_data_mem_bwmod03_o      ),                    
                     .dma_data_mem_bwmod04_o   (dma_data_mem_bwmod04_o      ),                    
                     .dma_data_mem_bwmod05_o   (dma_data_mem_bwmod05_o      ),                    
                     .dma_data_mem_bwmod06_o   (dma_data_mem_bwmod06_o      ),                    
                     .dma_data_mem_bwmod07_o   (dma_data_mem_bwmod07_o      ),                    
                     .dma_data_mem_bwmod08_o   (dma_data_mem_bwmod08_o      ),                    
                     .dma_data_mem_bwmod09_o   (dma_data_mem_bwmod09_o      ),                    
                     .dma_data_mem_bwmod10_o   (dma_data_mem_bwmod10_o      ),                    
                     .dma_data_mem_bwmod11_o   (dma_data_mem_bwmod11_o      ),                    
                     .dma_data_mem_bwmod12_o   (dma_data_mem_bwmod12_o      ),                    
                     .dma_data_mem_bwmod13_o   (dma_data_mem_bwmod13_o      ),                    
                     .dma_data_mem_bwmod14_o   (dma_data_mem_bwmod14_o      ),                    
                     .dma_data_mem_bwmod15_o   (dma_data_mem_bwmod15_o      ),                    
                     .dma_data_mem_bwmod16_o   (dma_data_mem_bwmod16_o      ),                    
                     .dma_data_mem_bwmod17_o   (dma_data_mem_bwmod17_o      ),                    
                     .dma_data_mem_bwmod18_o   (dma_data_mem_bwmod18_o      ),                    
                     .dma_data_mem_bwmod19_o   (dma_data_mem_bwmod19_o      ),                    
                     .dma_data_mem_bwmod20_o   (dma_data_mem_bwmod20_o      ),                    
                     .dma_data_mem_bwmod21_o   (dma_data_mem_bwmod21_o      ),                    
                     .dma_data_mem_bwmod22_o   (dma_data_mem_bwmod22_o      ),                    
                     .dma_data_mem_bwmod23_o   (dma_data_mem_bwmod23_o      ),                    
                     .dma_data_mem_bwmod24_o   (dma_data_mem_bwmod24_o      ),                    
                     .dma_data_mem_bwmod25_o   (dma_data_mem_bwmod25_o      ),                    
                     .dma_data_mem_bwmod26_o   (dma_data_mem_bwmod26_o      ),                    
                     .dma_data_mem_bwmod27_o   (dma_data_mem_bwmod27_o      ),                    
                     .dma_data_mem_bwmod28_o   (dma_data_mem_bwmod28_o      ),                    
                     .dma_data_mem_bwmod29_o   (dma_data_mem_bwmod29_o      ),                    
                     .dma_data_mem_bwmod30_o   (dma_data_mem_bwmod30_o      ),                    
                     .dma_data_mem_bwmod31_o   (dma_data_mem_bwmod31_o      ),  
                     .dma_data_mem_bwmod32_o   (dma_data_mem_bwmod32_o      ),
                     .dma_data_mem_bwmod33_o   (dma_data_mem_bwmod33_o      ),
                     .dma_data_mem_bwmod34_o   (dma_data_mem_bwmod34_o      ),
                     .dma_data_mem_bwmod35_o   (dma_data_mem_bwmod35_o      ),
                     .dma_data_mem_bwmod36_o   (dma_data_mem_bwmod36_o      ),
                     .dma_data_mem_bwmod37_o   (dma_data_mem_bwmod37_o      ),
                     .dma_data_mem_bwmod38_o   (dma_data_mem_bwmod38_o      ),
                     .dma_data_mem_bwmod39_o   (dma_data_mem_bwmod39_o      ),                  
                                   
                       
                     .dma_data_mem_bce00_o     (dma_data_mem_bce00_o        ),                    
                     .dma_data_mem_bce01_o     (dma_data_mem_bce01_o        ),                    
                     .dma_data_mem_bce02_o     (dma_data_mem_bce02_o        ),                    
                     .dma_data_mem_bce03_o     (dma_data_mem_bce03_o        ),                    
                     .dma_data_mem_bce04_o     (dma_data_mem_bce04_o        ),                    
                     .dma_data_mem_bce05_o     (dma_data_mem_bce05_o        ),                    
                     .dma_data_mem_bce06_o     (dma_data_mem_bce06_o        ),                    
                     .dma_data_mem_bce07_o     (dma_data_mem_bce07_o        ),                    
                     .dma_data_mem_bce08_o     (dma_data_mem_bce08_o        ),                    
                     .dma_data_mem_bce09_o     (dma_data_mem_bce09_o        ),                    
                     .dma_data_mem_bce10_o     (dma_data_mem_bce10_o        ),                    
                     .dma_data_mem_bce11_o     (dma_data_mem_bce11_o        ),                    
                     .dma_data_mem_bce12_o     (dma_data_mem_bce12_o        ),                    
                     .dma_data_mem_bce13_o     (dma_data_mem_bce13_o        ),                    
                     .dma_data_mem_bce14_o     (dma_data_mem_bce14_o        ),                    
                     .dma_data_mem_bce15_o     (dma_data_mem_bce15_o        ),                    
                     .dma_data_mem_bce16_o     (dma_data_mem_bce16_o        ),                    
                     .dma_data_mem_bce17_o     (dma_data_mem_bce17_o        ),                    
                     .dma_data_mem_bce18_o     (dma_data_mem_bce18_o        ),                    
                     .dma_data_mem_bce19_o     (dma_data_mem_bce19_o        ),                    
                     .dma_data_mem_bce20_o     (dma_data_mem_bce20_o        ),                    
                     .dma_data_mem_bce21_o     (dma_data_mem_bce21_o        ),                    
                     .dma_data_mem_bce22_o     (dma_data_mem_bce22_o        ),                    
                     .dma_data_mem_bce23_o     (dma_data_mem_bce23_o        ),                    
                     .dma_data_mem_bce24_o     (dma_data_mem_bce24_o        ),                    
                     .dma_data_mem_bce25_o     (dma_data_mem_bce25_o        ),                    
                     .dma_data_mem_bce26_o     (dma_data_mem_bce26_o        ),                    
                     .dma_data_mem_bce27_o     (dma_data_mem_bce27_o        ),                    
                     .dma_data_mem_bce28_o     (dma_data_mem_bce28_o        ),                    
                     .dma_data_mem_bce29_o     (dma_data_mem_bce29_o        ),                    
                     .dma_data_mem_bce30_o     (dma_data_mem_bce30_o        ),                    
                     .dma_data_mem_bce31_o     (dma_data_mem_bce31_o        ),                    
                     .dma_data_mem_bce32_o     (dma_data_mem_bce32_o        ),                    
                     .dma_data_mem_bce33_o     (dma_data_mem_bce33_o        ),                    
                     .dma_data_mem_bce34_o     (dma_data_mem_bce34_o        ),                    
                     .dma_data_mem_bce35_o     (dma_data_mem_bce35_o        ),                    
                     .dma_data_mem_bce36_o     (dma_data_mem_bce36_o        ),                    
                     .dma_data_mem_bce37_o     (dma_data_mem_bce37_o        ),                    
                     .dma_data_mem_bce38_o     (dma_data_mem_bce38_o        ),                    
                     .dma_data_mem_bce39_o     (dma_data_mem_bce39_o        ),                    
                     .dma_data_mem_bce40_o     (dma_data_mem_bce40_o        ),                    
                     .dma_data_mem_bce41_o     (dma_data_mem_bce41_o        ),                    
                     .dma_data_mem_bce42_o     (dma_data_mem_bce42_o        ),                    
                     .dma_data_mem_bce43_o     (dma_data_mem_bce43_o        ),                    
                     .dma_data_mem_bce44_o     (dma_data_mem_bce44_o        ),                    
                     .dma_data_mem_bce45_o     (dma_data_mem_bce45_o        ),                    
                     .dma_data_mem_bce46_o     (dma_data_mem_bce46_o        ),                    
                     .dma_data_mem_bce47_o     (dma_data_mem_bce47_o        ),                    
                     .dma_data_mem_bce48_o     (dma_data_mem_bce48_o        ),                    
                     .dma_data_mem_bce49_o     (dma_data_mem_bce49_o        ),                    
                     .dma_data_mem_bce50_o     (dma_data_mem_bce50_o        ),                    
                     .dma_data_mem_bce51_o     (dma_data_mem_bce51_o        ),                    
                     .dma_data_mem_bce52_o     (dma_data_mem_bce52_o        ),                    
                     .dma_data_mem_bce53_o     (dma_data_mem_bce53_o        ),                    
                     .dma_data_mem_bce54_o     (dma_data_mem_bce54_o        ),                    
                     .dma_data_mem_bce55_o     (dma_data_mem_bce55_o        ),                    
                     .dma_data_mem_bce56_o     (dma_data_mem_bce56_o        ),                    
                     .dma_data_mem_bce57_o     (dma_data_mem_bce57_o        ),                    
                     .dma_data_mem_bce58_o     (dma_data_mem_bce58_o        ),                    
                     .dma_data_mem_bce59_o     (dma_data_mem_bce59_o        ),                    
                     .dma_data_mem_bce60_o     (dma_data_mem_bce60_o        ),                    
                     .dma_data_mem_bce61_o     (dma_data_mem_bce61_o        ),                    
                     .dma_data_mem_bce62_o     (dma_data_mem_bce62_o        ),                    
                     .dma_data_mem_bce63_o     (dma_data_mem_bce63_o        ),            
                     .dma_data_mem_bce80_o     (dma_data_mem_bce80_o        ),                    
                     .dma_data_mem_bce81_o     (dma_data_mem_bce81_o        ),                    
                     .dma_data_mem_bce82_o     (dma_data_mem_bce82_o        ),                    
                     .dma_data_mem_bce83_o     (dma_data_mem_bce83_o        ),                    
                     .dma_data_mem_bce84_o     (dma_data_mem_bce84_o        ),                    
                     .dma_data_mem_bce85_o     (dma_data_mem_bce85_o        ),                    
                     .dma_data_mem_bce86_o     (dma_data_mem_bce86_o        ),                    
                     .dma_data_mem_bce87_o     (dma_data_mem_bce87_o        ),                    
                     .dma_data_mem_bce88_o     (dma_data_mem_bce88_o        ),                    
                     .dma_data_mem_bce89_o     (dma_data_mem_bce89_o        ),                    
                     .dma_data_mem_bce90_o     (dma_data_mem_bce90_o        ),                    
                     .dma_data_mem_bce91_o     (dma_data_mem_bce91_o        ),                    
                     .dma_data_mem_bce92_o     (dma_data_mem_bce92_o        ),                    
                     .dma_data_mem_bce93_o     (dma_data_mem_bce93_o        ),                    
                     .dma_data_mem_bce94_o     (dma_data_mem_bce94_o        ),                    
                     .dma_data_mem_bce95_o     (dma_data_mem_bce95_o        ), 
                     .dma_data_mem_bce96_o     (dma_data_mem_bce96_o        ),                    
                     .dma_data_mem_bce97_o     (dma_data_mem_bce97_o        ),                    
                     .dma_data_mem_bce98_o     (dma_data_mem_bce98_o        ),                    
                     .dma_data_mem_bce99_o     (dma_data_mem_bce99_o        ),                    
                     .dma_data_mem_bce100_o    (dma_data_mem_bce100_o       ),                    
                     .dma_data_mem_bce101_o    (dma_data_mem_bce101_o       ),                    
                     .dma_data_mem_bce102_o    (dma_data_mem_bce102_o       ),                    
                     .dma_data_mem_bce103_o    (dma_data_mem_bce103_o       ),                    
                     .dma_data_mem_bce104_o    (dma_data_mem_bce104_o       ),                    
                     .dma_data_mem_bce105_o    (dma_data_mem_bce105_o       ),                    
                     .dma_data_mem_bce106_o    (dma_data_mem_bce106_o       ),                    
                     .dma_data_mem_bce107_o    (dma_data_mem_bce107_o       ),                    
                     .dma_data_mem_bce108_o    (dma_data_mem_bce108_o       ),                    
                     .dma_data_mem_bce109_o    (dma_data_mem_bce109_o       ),                    
                     .dma_data_mem_bce110_o    (dma_data_mem_bce110_o       ),                    
                     .dma_data_mem_bce111_o    (dma_data_mem_bce111_o       ), 

                    //  .dma_data_mem_brvalid80   (dma_data_mem_brvalid80      ),
                    //  .dma_data_mem_brvalid88   (dma_data_mem_brvalid88      ),
                    //  .dma_data_mem_brvalid96   (dma_data_mem_brvalid96      ),
                    //  .dma_data_mem_brvalid104  (dma_data_mem_brvalid104     ),
                                                                                                  
                     .dma_data_mem_bwaddr00_o  (dma_data_mem_bwaddr00_o     ),                    
                     .dma_data_mem_bwaddr01_o  (dma_data_mem_bwaddr01_o     ),                    
                     .dma_data_mem_bwaddr02_o  (dma_data_mem_bwaddr02_o     ),                    
                     .dma_data_mem_bwaddr03_o  (dma_data_mem_bwaddr03_o     ),                    
                     .dma_data_mem_bwaddr04_o  (dma_data_mem_bwaddr04_o     ),                    
                     .dma_data_mem_bwaddr05_o  (dma_data_mem_bwaddr05_o     ),                    
                     .dma_data_mem_bwaddr06_o  (dma_data_mem_bwaddr06_o     ),                    
                     .dma_data_mem_bwaddr07_o  (dma_data_mem_bwaddr07_o     ),                    
                     .dma_data_mem_bwaddr08_o  (dma_data_mem_bwaddr08_o     ),                    
                     .dma_data_mem_bwaddr09_o  (dma_data_mem_bwaddr09_o     ),                    
                     .dma_data_mem_bwaddr10_o  (dma_data_mem_bwaddr10_o     ),                    
                     .dma_data_mem_bwaddr11_o  (dma_data_mem_bwaddr11_o     ),                    
                     .dma_data_mem_bwaddr12_o  (dma_data_mem_bwaddr12_o     ),                    
                     .dma_data_mem_bwaddr13_o  (dma_data_mem_bwaddr13_o     ),                    
                     .dma_data_mem_bwaddr14_o  (dma_data_mem_bwaddr14_o     ),                    
                     .dma_data_mem_bwaddr15_o  (dma_data_mem_bwaddr15_o     ),                    
                     .dma_data_mem_bwaddr16_o  (dma_data_mem_bwaddr16_o     ),                    
                     .dma_data_mem_bwaddr17_o  (dma_data_mem_bwaddr17_o     ),                    
                     .dma_data_mem_bwaddr18_o  (dma_data_mem_bwaddr18_o     ),                    
                     .dma_data_mem_bwaddr19_o  (dma_data_mem_bwaddr19_o     ),                    
                     .dma_data_mem_bwaddr20_o  (dma_data_mem_bwaddr20_o     ),                    
                     .dma_data_mem_bwaddr21_o  (dma_data_mem_bwaddr21_o     ),                    
                     .dma_data_mem_bwaddr22_o  (dma_data_mem_bwaddr22_o     ),                    
                     .dma_data_mem_bwaddr23_o  (dma_data_mem_bwaddr23_o     ),                    
                     .dma_data_mem_bwaddr24_o  (dma_data_mem_bwaddr24_o     ),                    
                     .dma_data_mem_bwaddr25_o  (dma_data_mem_bwaddr25_o     ),                    
                     .dma_data_mem_bwaddr26_o  (dma_data_mem_bwaddr26_o     ),                    
                     .dma_data_mem_bwaddr27_o  (dma_data_mem_bwaddr27_o     ),                    
                     .dma_data_mem_bwaddr28_o  (dma_data_mem_bwaddr28_o     ),                    
                     .dma_data_mem_bwaddr29_o  (dma_data_mem_bwaddr29_o     ),                    
                     .dma_data_mem_bwaddr30_o  (dma_data_mem_bwaddr30_o     ),                    
                     .dma_data_mem_bwaddr31_o  (dma_data_mem_bwaddr31_o     ),                    
                     .dma_data_mem_bwaddr32_o  (dma_data_mem_bwaddr32_o     ),                    
                     .dma_data_mem_bwaddr33_o  (dma_data_mem_bwaddr33_o     ),                    
                     .dma_data_mem_bwaddr34_o  (dma_data_mem_bwaddr34_o     ),                    
                     .dma_data_mem_bwaddr35_o  (dma_data_mem_bwaddr35_o     ),                    
                     .dma_data_mem_bwaddr36_o  (dma_data_mem_bwaddr36_o     ),                    
                     .dma_data_mem_bwaddr37_o  (dma_data_mem_bwaddr37_o     ),                    
                     .dma_data_mem_bwaddr38_o  (dma_data_mem_bwaddr38_o     ),                    
                     .dma_data_mem_bwaddr39_o  (dma_data_mem_bwaddr39_o     ),                    
                     .dma_data_mem_bwaddr40_o  (dma_data_mem_bwaddr40_o     ),                    
                     .dma_data_mem_bwaddr41_o  (dma_data_mem_bwaddr41_o     ),                    
                     .dma_data_mem_bwaddr42_o  (dma_data_mem_bwaddr42_o     ),                    
                     .dma_data_mem_bwaddr43_o  (dma_data_mem_bwaddr43_o     ),                    
                     .dma_data_mem_bwaddr44_o  (dma_data_mem_bwaddr44_o     ),                    
                     .dma_data_mem_bwaddr45_o  (dma_data_mem_bwaddr45_o     ),                    
                     .dma_data_mem_bwaddr46_o  (dma_data_mem_bwaddr46_o     ),                    
                     .dma_data_mem_bwaddr47_o  (dma_data_mem_bwaddr47_o     ),                    
                     .dma_data_mem_bwaddr48_o  (dma_data_mem_bwaddr48_o     ),                    
                     .dma_data_mem_bwaddr49_o  (dma_data_mem_bwaddr49_o     ),                    
                     .dma_data_mem_bwaddr50_o  (dma_data_mem_bwaddr50_o     ),                    
                     .dma_data_mem_bwaddr51_o  (dma_data_mem_bwaddr51_o     ),                    
                     .dma_data_mem_bwaddr52_o  (dma_data_mem_bwaddr52_o     ),                    
                     .dma_data_mem_bwaddr53_o  (dma_data_mem_bwaddr53_o     ),                    
                     .dma_data_mem_bwaddr54_o  (dma_data_mem_bwaddr54_o     ),                    
                     .dma_data_mem_bwaddr55_o  (dma_data_mem_bwaddr55_o     ),                    
                     .dma_data_mem_bwaddr56_o  (dma_data_mem_bwaddr56_o     ),                    
                     .dma_data_mem_bwaddr57_o  (dma_data_mem_bwaddr57_o     ),                    
                     .dma_data_mem_bwaddr58_o  (dma_data_mem_bwaddr58_o     ),                    
                     .dma_data_mem_bwaddr59_o  (dma_data_mem_bwaddr59_o     ),                    
                     .dma_data_mem_bwaddr60_o  (dma_data_mem_bwaddr60_o     ),                    
                     .dma_data_mem_bwaddr61_o  (dma_data_mem_bwaddr61_o     ),                    
                     .dma_data_mem_bwaddr62_o  (dma_data_mem_bwaddr62_o     ),                    
                     .dma_data_mem_bwaddr63_o  (dma_data_mem_bwaddr63_o     ),
                     .dma_data_mem_bwaddr96_o  (dma_data_mem_bwaddr96_o     ),
                     .dma_data_mem_bwaddr97_o  (dma_data_mem_bwaddr97_o     ),
                     .dma_data_mem_bwaddr98_o  (dma_data_mem_bwaddr98_o     ),
                     .dma_data_mem_bwaddr99_o  (dma_data_mem_bwaddr99_o     ),
                     .dma_data_mem_bwaddr100_o (dma_data_mem_bwaddr100_o    ),
                     .dma_data_mem_bwaddr101_o (dma_data_mem_bwaddr101_o    ),
                     .dma_data_mem_bwaddr102_o (dma_data_mem_bwaddr102_o    ),
                     .dma_data_mem_bwaddr103_o (dma_data_mem_bwaddr103_o    ),
                     .dma_data_mem_bwaddr104_o (dma_data_mem_bwaddr104_o    ),
                     .dma_data_mem_bwaddr105_o (dma_data_mem_bwaddr105_o    ),
                     .dma_data_mem_bwaddr106_o (dma_data_mem_bwaddr106_o    ),
                     .dma_data_mem_bwaddr107_o (dma_data_mem_bwaddr107_o    ),
                     .dma_data_mem_bwaddr108_o (dma_data_mem_bwaddr108_o    ),
                     .dma_data_mem_bwaddr109_o (dma_data_mem_bwaddr109_o    ),
                     .dma_data_mem_bwaddr110_o (dma_data_mem_bwaddr110_o    ),
                     .dma_data_mem_bwaddr111_o (dma_data_mem_bwaddr111_o    ),

                     .dma_data_mem_braddr80_o  (dma_data_mem_braddr80_o     ),                    
                     .dma_data_mem_braddr81_o  (dma_data_mem_braddr81_o     ),                    
                     .dma_data_mem_braddr82_o  (dma_data_mem_braddr82_o     ),                    
                     .dma_data_mem_braddr83_o  (dma_data_mem_braddr83_o     ),                    
                     .dma_data_mem_braddr84_o  (dma_data_mem_braddr84_o     ),                    
                     .dma_data_mem_braddr85_o  (dma_data_mem_braddr85_o     ),                    
                     .dma_data_mem_braddr86_o  (dma_data_mem_braddr86_o     ),                    
                     .dma_data_mem_braddr87_o  (dma_data_mem_braddr87_o     ),                    
                     .dma_data_mem_braddr88_o  (dma_data_mem_braddr88_o     ),                    
                     .dma_data_mem_braddr89_o  (dma_data_mem_braddr89_o     ),                    
                     .dma_data_mem_braddr90_o  (dma_data_mem_braddr90_o     ),                    
                     .dma_data_mem_braddr91_o  (dma_data_mem_braddr91_o     ),                    
                     .dma_data_mem_braddr92_o  (dma_data_mem_braddr92_o     ),                    
                     .dma_data_mem_braddr93_o  (dma_data_mem_braddr93_o     ),                    
                     .dma_data_mem_braddr94_o  (dma_data_mem_braddr94_o     ),                    
                     .dma_data_mem_braddr95_o  (dma_data_mem_braddr95_o     ),  
                     .dma_data_mem_braddr96_o  (dma_data_mem_braddr96_o     ),                    
                     .dma_data_mem_braddr97_o  (dma_data_mem_braddr97_o     ),                    
                     .dma_data_mem_braddr98_o  (dma_data_mem_braddr98_o     ),                    
                     .dma_data_mem_braddr99_o  (dma_data_mem_braddr99_o     ),                    
                     .dma_data_mem_braddr100_o (dma_data_mem_braddr100_o    ),                    
                     .dma_data_mem_braddr101_o (dma_data_mem_braddr101_o    ),                    
                     .dma_data_mem_braddr102_o (dma_data_mem_braddr102_o    ),                    
                     .dma_data_mem_braddr103_o (dma_data_mem_braddr103_o    ),                    
                     .dma_data_mem_braddr104_o (dma_data_mem_braddr104_o    ),                    
                     .dma_data_mem_braddr105_o (dma_data_mem_braddr105_o    ),                    
                     .dma_data_mem_braddr106_o (dma_data_mem_braddr106_o    ),                    
                     .dma_data_mem_braddr107_o (dma_data_mem_braddr107_o    ),                    
                     .dma_data_mem_braddr108_o (dma_data_mem_braddr108_o    ),                    
                     .dma_data_mem_braddr109_o (dma_data_mem_braddr109_o    ),                    
                     .dma_data_mem_braddr110_o (dma_data_mem_braddr110_o    ),                    
                     .dma_data_mem_braddr111_o (dma_data_mem_braddr111_o    ),                 
                     
                     .dma_data_mem_bwdata00_o  (dma_data_mem_bwdata00_o     ),                    
                     .dma_data_mem_bwdata01_o  (dma_data_mem_bwdata01_o     ),                    
                     .dma_data_mem_bwdata02_o  (dma_data_mem_bwdata02_o     ),                    
                     .dma_data_mem_bwdata03_o  (dma_data_mem_bwdata03_o     ),                    
                     .dma_data_mem_bwdata04_o  (dma_data_mem_bwdata04_o     ),                    
                     .dma_data_mem_bwdata05_o  (dma_data_mem_bwdata05_o     ),                    
                     .dma_data_mem_bwdata06_o  (dma_data_mem_bwdata06_o     ),                    
                     .dma_data_mem_bwdata07_o  (dma_data_mem_bwdata07_o     ),                    
                     .dma_data_mem_bwdata08_o  (dma_data_mem_bwdata08_o     ),                    
                     .dma_data_mem_bwdata09_o  (dma_data_mem_bwdata09_o     ),                    
                     .dma_data_mem_bwdata10_o  (dma_data_mem_bwdata10_o     ),                    
                     .dma_data_mem_bwdata11_o  (dma_data_mem_bwdata11_o     ),                    
                     .dma_data_mem_bwdata12_o  (dma_data_mem_bwdata12_o     ),                    
                     .dma_data_mem_bwdata13_o  (dma_data_mem_bwdata13_o     ),                    
                     .dma_data_mem_bwdata14_o  (dma_data_mem_bwdata14_o     ),                    
                     .dma_data_mem_bwdata15_o  (dma_data_mem_bwdata15_o     ),                    
                     .dma_data_mem_bwdata16_o  (dma_data_mem_bwdata16_o     ),                    
                     .dma_data_mem_bwdata17_o  (dma_data_mem_bwdata17_o     ),                    
                     .dma_data_mem_bwdata18_o  (dma_data_mem_bwdata18_o     ),                    
                     .dma_data_mem_bwdata19_o  (dma_data_mem_bwdata19_o     ),                    
                     .dma_data_mem_bwdata20_o  (dma_data_mem_bwdata20_o     ),                    
                     .dma_data_mem_bwdata21_o  (dma_data_mem_bwdata21_o     ),                    
                     .dma_data_mem_bwdata22_o  (dma_data_mem_bwdata22_o     ),                    
                     .dma_data_mem_bwdata23_o  (dma_data_mem_bwdata23_o     ),                    
                     .dma_data_mem_bwdata24_o  (dma_data_mem_bwdata24_o     ),                    
                     .dma_data_mem_bwdata25_o  (dma_data_mem_bwdata25_o     ),                    
                     .dma_data_mem_bwdata26_o  (dma_data_mem_bwdata26_o     ),                    
                     .dma_data_mem_bwdata27_o  (dma_data_mem_bwdata27_o     ),                    
                     .dma_data_mem_bwdata28_o  (dma_data_mem_bwdata28_o     ),                    
                     .dma_data_mem_bwdata29_o  (dma_data_mem_bwdata29_o     ),                    
                     .dma_data_mem_bwdata30_o  (dma_data_mem_bwdata30_o     ),                    
                     .dma_data_mem_bwdata31_o  (dma_data_mem_bwdata31_o     ),                    
                     .dma_data_mem_bwdata32_o  (dma_data_mem_bwdata32_o     ),                    
                     .dma_data_mem_bwdata33_o  (dma_data_mem_bwdata33_o     ),                    
                     .dma_data_mem_bwdata34_o  (dma_data_mem_bwdata34_o     ),                    
                     .dma_data_mem_bwdata35_o  (dma_data_mem_bwdata35_o     ),                    
                     .dma_data_mem_bwdata36_o  (dma_data_mem_bwdata36_o     ),                    
                     .dma_data_mem_bwdata37_o  (dma_data_mem_bwdata37_o     ),                    
                     .dma_data_mem_bwdata38_o  (dma_data_mem_bwdata38_o     ),                    
                     .dma_data_mem_bwdata39_o  (dma_data_mem_bwdata39_o     ),                    
                     .dma_data_mem_bwdata40_o  (dma_data_mem_bwdata40_o     ),                    
                     .dma_data_mem_bwdata41_o  (dma_data_mem_bwdata41_o     ),                    
                     .dma_data_mem_bwdata42_o  (dma_data_mem_bwdata42_o     ),                    
                     .dma_data_mem_bwdata43_o  (dma_data_mem_bwdata43_o     ),                    
                     .dma_data_mem_bwdata44_o  (dma_data_mem_bwdata44_o     ),                    
                     .dma_data_mem_bwdata45_o  (dma_data_mem_bwdata45_o     ),                    
                     .dma_data_mem_bwdata46_o  (dma_data_mem_bwdata46_o     ),                    
                     .dma_data_mem_bwdata47_o  (dma_data_mem_bwdata47_o     ),                    
                     .dma_data_mem_bwdata48_o  (dma_data_mem_bwdata48_o     ),                    
                     .dma_data_mem_bwdata49_o  (dma_data_mem_bwdata49_o     ),                    
                     .dma_data_mem_bwdata50_o  (dma_data_mem_bwdata50_o     ),                    
                     .dma_data_mem_bwdata51_o  (dma_data_mem_bwdata51_o     ),                    
                     .dma_data_mem_bwdata52_o  (dma_data_mem_bwdata52_o     ),                    
                     .dma_data_mem_bwdata53_o  (dma_data_mem_bwdata53_o     ),                    
                     .dma_data_mem_bwdata54_o  (dma_data_mem_bwdata54_o     ),                    
                     .dma_data_mem_bwdata55_o  (dma_data_mem_bwdata55_o     ),                    
                     .dma_data_mem_bwdata56_o  (dma_data_mem_bwdata56_o     ),                    
                     .dma_data_mem_bwdata57_o  (dma_data_mem_bwdata57_o     ),                    
                     .dma_data_mem_bwdata58_o  (dma_data_mem_bwdata58_o     ),                    
                     .dma_data_mem_bwdata59_o  (dma_data_mem_bwdata59_o     ),                    
                     .dma_data_mem_bwdata60_o  (dma_data_mem_bwdata60_o     ),                    
                     .dma_data_mem_bwdata61_o  (dma_data_mem_bwdata61_o     ),                    
                     .dma_data_mem_bwdata62_o  (dma_data_mem_bwdata62_o     ),                    
                     .dma_data_mem_bwdata63_o  (dma_data_mem_bwdata63_o     ),
                     .dma_data_mem_bwdata96_o  (dma_data_mem_bwdata96_o     ),
                     .dma_data_mem_bwdata97_o  (dma_data_mem_bwdata97_o     ),
                     .dma_data_mem_bwdata98_o  (dma_data_mem_bwdata98_o     ),
                     .dma_data_mem_bwdata99_o  (dma_data_mem_bwdata99_o     ),
                     .dma_data_mem_bwdata100_o (dma_data_mem_bwdata100_o    ),
                     .dma_data_mem_bwdata101_o (dma_data_mem_bwdata101_o    ),
                     .dma_data_mem_bwdata102_o (dma_data_mem_bwdata102_o    ),
                     .dma_data_mem_bwdata103_o (dma_data_mem_bwdata103_o    ),
                     .dma_data_mem_bwdata104_o (dma_data_mem_bwdata104_o    ),
                     .dma_data_mem_bwdata105_o (dma_data_mem_bwdata105_o    ),
                     .dma_data_mem_bwdata106_o (dma_data_mem_bwdata106_o    ),
                     .dma_data_mem_bwdata107_o (dma_data_mem_bwdata107_o    ),
                     .dma_data_mem_bwdata108_o (dma_data_mem_bwdata108_o    ),
                     .dma_data_mem_bwdata109_o (dma_data_mem_bwdata109_o    ),
                     .dma_data_mem_bwdata110_o (dma_data_mem_bwdata110_o    ),
                     .dma_data_mem_bwdata111_o (dma_data_mem_bwdata111_o    )

                    //  .dma_data_mem_brdata80_i  (dma_data_mem_brdata80_i     ),                    
                    //  .dma_data_mem_brdata81_i  (dma_data_mem_brdata81_i     ),                    
                    //  .dma_data_mem_brdata82_i  (dma_data_mem_brdata82_i     ),                    
                    //  .dma_data_mem_brdata83_i  (dma_data_mem_brdata83_i     ),                    
                    //  .dma_data_mem_brdata84_i  (dma_data_mem_brdata84_i     ),                    
                    //  .dma_data_mem_brdata85_i  (dma_data_mem_brdata85_i     ),                    
                    //  .dma_data_mem_brdata86_i  (dma_data_mem_brdata86_i     ),                    
                    //  .dma_data_mem_brdata87_i  (dma_data_mem_brdata87_i     ),                    
                    //  .dma_data_mem_brdata88_i  (dma_data_mem_brdata88_i     ),                    
                    //  .dma_data_mem_brdata89_i  (dma_data_mem_brdata89_i     ),                    
                    //  .dma_data_mem_brdata90_i  (dma_data_mem_brdata90_i     ),                    
                    //  .dma_data_mem_brdata91_i  (dma_data_mem_brdata91_i     ),                    
                    //  .dma_data_mem_brdata92_i  (dma_data_mem_brdata92_i     ),                    
                    //  .dma_data_mem_brdata93_i  (dma_data_mem_brdata93_i     ),                    
                    //  .dma_data_mem_brdata94_i  (dma_data_mem_brdata94_i     ),                    
                    //  .dma_data_mem_brdata95_i  (dma_data_mem_brdata95_i     ),
                    //  .dma_data_mem_brdata96_i  (dma_data_mem_brdata96_i     ),                    
                    //  .dma_data_mem_brdata97_i  (dma_data_mem_brdata97_i     ),                    
                    //  .dma_data_mem_brdata98_i  (dma_data_mem_brdata98_i     ),                    
                    //  .dma_data_mem_brdata99_i  (dma_data_mem_brdata99_i     ),                    
                    //  .dma_data_mem_brdata100_i (dma_data_mem_brdata100_i    ),                    
                    //  .dma_data_mem_brdata101_i (dma_data_mem_brdata101_i    ),                    
                    //  .dma_data_mem_brdata102_i (dma_data_mem_brdata102_i    ),                    
                    //  .dma_data_mem_brdata103_i (dma_data_mem_brdata103_i    ),                    
                    //  .dma_data_mem_brdata104_i (dma_data_mem_brdata104_i    ),                    
                    //  .dma_data_mem_brdata105_i (dma_data_mem_brdata105_i    ),                    
                    //  .dma_data_mem_brdata106_i (dma_data_mem_brdata106_i    ),                    
                    //  .dma_data_mem_brdata107_i (dma_data_mem_brdata107_i    ),                    
                    //  .dma_data_mem_brdata108_i (dma_data_mem_brdata108_i    ),                    
                    //  .dma_data_mem_brdata109_i (dma_data_mem_brdata109_i    ),                    
                    //  .dma_data_mem_brdata110_i (dma_data_mem_brdata110_i    ),                    
                    //  .dma_data_mem_brdata111_i (dma_data_mem_brdata111_i    )                   
);

dma_in_32bank_fp32 u_src_dma_in_32bank_fp32(
                                   .clk                  (clk                             ),
                                   .rst_n                (rst_n                           ),

                                //    .en_i                 (src1_32_en_i                    ),     
                                   .start_i              (src1_32_start_i                 ),      
                                   .pingpang_i           (src1_32_pingpang_i              ),     
                                   .dma_trans_valid_i    (src1_32_dma_trans_valid_i          ),      
                                   .data_i               (src1_32_data_i                  ),      
                                //    .array_i              (src1_32_array_i                 ),

                                   .finish_o             (src1_32_finish_o                ),        
                                   .bwren00_o            (src1_32_bwren00                 ),      
                                   .bwren01_o            (src1_32_bwren01                 ),      
                                   .bwren02_o            (src1_32_bwren02                 ),      
                                   .bwren03_o            (src1_32_bwren03                 ),      
                                   .bwren04_o            (src1_32_bwren04                 ),      
                                   .bwren05_o            (src1_32_bwren05                 ),      
                                   .bwren06_o            (src1_32_bwren06                 ),      
                                   .bwren07_o            (src1_32_bwren07                 ),      
                                   .bwren08_o            (src1_32_bwren08                 ),      
                                   .bwren09_o            (src1_32_bwren09                 ),      
                                   .bwren10_o            (src1_32_bwren10                 ),      
                                   .bwren11_o            (src1_32_bwren11                 ),      
                                   .bwren12_o            (src1_32_bwren12                 ),      
                                   .bwren13_o            (src1_32_bwren13                 ),      
                                   .bwren14_o            (src1_32_bwren14                 ),      
                                   .bwren15_o            (src1_32_bwren15                 ),      
                                   .bwren16_o            (src1_32_bwren16                 ),      
                                   .bwren17_o            (src1_32_bwren17                 ),      
                                   .bwren18_o            (src1_32_bwren18                 ),      
                                   .bwren19_o            (src1_32_bwren19                 ),      
                                   .bwren20_o            (src1_32_bwren20                 ),      
                                   .bwren21_o            (src1_32_bwren21                 ),      
                                   .bwren22_o            (src1_32_bwren22                 ),      
                                   .bwren23_o            (src1_32_bwren23                 ),      
                                   .bwren24_o            (src1_32_bwren24                 ),      
                                   .bwren25_o            (src1_32_bwren25                 ),      
                                   .bwren26_o            (src1_32_bwren26                 ),      
                                   .bwren27_o            (src1_32_bwren27                 ),      
                                   .bwren28_o            (src1_32_bwren28                 ),      
                                   .bwren29_o            (src1_32_bwren29                 ),      
                                   .bwren30_o            (src1_32_bwren30                 ),      
                                   .bwren31_o            (src1_32_bwren31                 ),      
                                   .bwmod00_o            (src1_32_bwmod00                 ),      
                                   .bwmod01_o            (src1_32_bwmod01                 ),      
                                   .bwmod02_o            (src1_32_bwmod02                 ),      
                                   .bwmod03_o            (src1_32_bwmod03                 ),      
                                   .bwmod04_o            (src1_32_bwmod04                 ),      
                                   .bwmod05_o            (src1_32_bwmod05                 ),      
                                   .bwmod06_o            (src1_32_bwmod06                 ),      
                                   .bwmod07_o            (src1_32_bwmod07                 ),      
                                   .bwmod08_o            (src1_32_bwmod08                 ),      
                                   .bwmod09_o            (src1_32_bwmod09                 ),      
                                   .bwmod10_o            (src1_32_bwmod10                 ),      
                                   .bwmod11_o            (src1_32_bwmod11                 ),      
                                   .bwmod12_o            (src1_32_bwmod12                 ),      
                                   .bwmod13_o            (src1_32_bwmod13                 ),      
                                   .bwmod14_o            (src1_32_bwmod14                 ),      
                                   .bwmod15_o            (src1_32_bwmod15                 ),      
                                   .bwmod16_o            (src1_32_bwmod16                 ),      
                                   .bwmod17_o            (src1_32_bwmod17                 ),      
                                   .bwmod18_o            (src1_32_bwmod18                 ),      
                                   .bwmod19_o            (src1_32_bwmod19                 ),      
                                   .bwmod20_o            (src1_32_bwmod20                 ),      
                                   .bwmod21_o            (src1_32_bwmod21                 ),      
                                   .bwmod22_o            (src1_32_bwmod22                 ),      
                                   .bwmod23_o            (src1_32_bwmod23                 ),      
                                   .bwmod24_o            (src1_32_bwmod24                 ),      
                                   .bwmod25_o            (src1_32_bwmod25                 ),      
                                   .bwmod26_o            (src1_32_bwmod26                 ),      
                                   .bwmod27_o            (src1_32_bwmod27                 ),      
                                   .bwmod28_o            (src1_32_bwmod28                 ),      
                                   .bwmod29_o            (src1_32_bwmod29                 ),      
                                   .bwmod30_o            (src1_32_bwmod30                 ),      
                                   .bwmod31_o            (src1_32_bwmod31                 ),      
                                   .bce00_o              (src1_32_bce00                   ),      
                                   .bce01_o              (src1_32_bce01                   ),      
                                   .bce02_o              (src1_32_bce02                   ),      
                                   .bce03_o              (src1_32_bce03                   ),      
                                   .bce04_o              (src1_32_bce04                   ),      
                                   .bce05_o              (src1_32_bce05                   ),      
                                   .bce06_o              (src1_32_bce06                   ),      
                                   .bce07_o              (src1_32_bce07                   ),      
                                   .bce08_o              (src1_32_bce08                   ),      
                                   .bce09_o              (src1_32_bce09                   ),      
                                   .bce10_o              (src1_32_bce10                   ),      
                                   .bce11_o              (src1_32_bce11                   ),      
                                   .bce12_o              (src1_32_bce12                   ),      
                                   .bce13_o              (src1_32_bce13                   ),      
                                   .bce14_o              (src1_32_bce14                   ),      
                                   .bce15_o              (src1_32_bce15                   ),  
                                   .bce16_o              (src1_32_bce16                   ),      
                                   .bce17_o              (src1_32_bce17                   ),      
                                   .bce18_o              (src1_32_bce18                   ),      
                                   .bce19_o              (src1_32_bce19                   ),      
                                   .bce20_o              (src1_32_bce20                   ),      
                                   .bce21_o              (src1_32_bce21                   ),      
                                   .bce22_o              (src1_32_bce22                   ),      
                                   .bce23_o              (src1_32_bce23                   ),      
                                   .bce24_o              (src1_32_bce24                   ),      
                                   .bce25_o              (src1_32_bce25                   ),      
                                   .bce26_o              (src1_32_bce26                   ),      
                                   .bce27_o              (src1_32_bce27                   ),      
                                   .bce28_o              (src1_32_bce28                   ),      
                                   .bce29_o              (src1_32_bce29                   ),      
                                   .bce30_o              (src1_32_bce30                   ),      
                                   .bce31_o              (src1_32_bce31                   ),          
                                   .bwaddr00_o           (src1_32_bwaddr00                ),      
                                   .bwaddr01_o           (src1_32_bwaddr01                ),      
                                   .bwaddr02_o           (src1_32_bwaddr02                ),      
                                   .bwaddr03_o           (src1_32_bwaddr03                ),      
                                   .bwaddr04_o           (src1_32_bwaddr04                ),      
                                   .bwaddr05_o           (src1_32_bwaddr05                ),      
                                   .bwaddr06_o           (src1_32_bwaddr06                ),      
                                   .bwaddr07_o           (src1_32_bwaddr07                ),      
                                   .bwaddr08_o           (src1_32_bwaddr08                ),      
                                   .bwaddr09_o           (src1_32_bwaddr09                ),      
                                   .bwaddr10_o           (src1_32_bwaddr10                ),      
                                   .bwaddr11_o           (src1_32_bwaddr11                ),      
                                   .bwaddr12_o           (src1_32_bwaddr12                ),      
                                   .bwaddr13_o           (src1_32_bwaddr13                ),      
                                   .bwaddr14_o           (src1_32_bwaddr14                ),      
                                   .bwaddr15_o           (src1_32_bwaddr15                ), 
                                   .bwaddr16_o           (src1_32_bwaddr16                ),      
                                   .bwaddr17_o           (src1_32_bwaddr17                ),      
                                   .bwaddr18_o           (src1_32_bwaddr18                ),      
                                   .bwaddr19_o           (src1_32_bwaddr19                ),      
                                   .bwaddr20_o           (src1_32_bwaddr20                ),      
                                   .bwaddr21_o           (src1_32_bwaddr21                ),      
                                   .bwaddr22_o           (src1_32_bwaddr22                ),      
                                   .bwaddr23_o           (src1_32_bwaddr23                ),      
                                   .bwaddr24_o           (src1_32_bwaddr24                ),      
                                   .bwaddr25_o           (src1_32_bwaddr25                ),      
                                   .bwaddr26_o           (src1_32_bwaddr26                ),      
                                   .bwaddr27_o           (src1_32_bwaddr27                ),      
                                   .bwaddr28_o           (src1_32_bwaddr28                ),      
                                   .bwaddr29_o           (src1_32_bwaddr29                ),      
                                   .bwaddr30_o           (src1_32_bwaddr30                ),      
                                   .bwaddr31_o           (src1_32_bwaddr31                ),           
                                   .bwdata00_o           (src1_32_bwdata00                ),      
                                   .bwdata01_o           (src1_32_bwdata01                ),      
                                   .bwdata02_o           (src1_32_bwdata02                ),      
                                   .bwdata03_o           (src1_32_bwdata03                ),      
                                   .bwdata04_o           (src1_32_bwdata04                ),      
                                   .bwdata05_o           (src1_32_bwdata05                ),      
                                   .bwdata06_o           (src1_32_bwdata06                ),      
                                   .bwdata07_o           (src1_32_bwdata07                ),      
                                   .bwdata08_o           (src1_32_bwdata08                ),      
                                   .bwdata09_o           (src1_32_bwdata09                ),      
                                   .bwdata10_o           (src1_32_bwdata10                ),      
                                   .bwdata11_o           (src1_32_bwdata11                ),      
                                   .bwdata12_o           (src1_32_bwdata12                ),      
                                   .bwdata13_o           (src1_32_bwdata13                ),      
                                   .bwdata14_o           (src1_32_bwdata14                ),      
                                   .bwdata15_o           (src1_32_bwdata15                ),
                                   .bwdata16_o           (src1_32_bwdata16                ),      
                                   .bwdata17_o           (src1_32_bwdata17                ),      
                                   .bwdata18_o           (src1_32_bwdata18                ),      
                                   .bwdata19_o           (src1_32_bwdata19                ),      
                                   .bwdata20_o           (src1_32_bwdata20                ),      
                                   .bwdata21_o           (src1_32_bwdata21                ),      
                                   .bwdata22_o           (src1_32_bwdata22                ),      
                                   .bwdata23_o           (src1_32_bwdata23                ),      
                                   .bwdata24_o           (src1_32_bwdata24                ),      
                                   .bwdata25_o           (src1_32_bwdata25                ),      
                                   .bwdata26_o           (src1_32_bwdata26                ),      
                                   .bwdata27_o           (src1_32_bwdata27                ),      
                                   .bwdata28_o           (src1_32_bwdata28                ),      
                                   .bwdata29_o           (src1_32_bwdata29                ),      
                                   .bwdata30_o           (src1_32_bwdata30                ),      
                                   .bwdata31_o           (src1_32_bwdata31                )   
);

dma_in_32bank_fp16 u_src_dma_in_32bank_fp16(
                                   .clk                  (clk                             ),
                                   .rst_n                (rst_n                           ),

                                   //.en_i                 (src1_16_en_i                    ),     
                                   .start_i              (src1_16_start_i                 ),     
                                   .pingpang_i           (src1_16_pingpang_i              ),     
                                   .dma_trans_valid_i    (src1_16_dma_trans_valid_i       ),      
                                   .data_i               (src1_16_data_i                  ),      
                                   //.dma_sram_mask_w_i    (src1_16_dma_sram_mask_w_i       ), 
                                   .array_i              (src1_16_array_i                 ),

                                   .finish_o             (src1_16_finish_o                ),        
                                   .bwren00_o            (src1_16_bwren00                 ),      
                                   .bwren01_o            (src1_16_bwren01                 ),      
                                   .bwren02_o            (src1_16_bwren02                 ),      
                                   .bwren03_o            (src1_16_bwren03                 ),      
                                   .bwren04_o            (src1_16_bwren04                 ),      
                                   .bwren05_o            (src1_16_bwren05                 ),      
                                   .bwren06_o            (src1_16_bwren06                 ),      
                                   .bwren07_o            (src1_16_bwren07                 ),      
                                   .bwren08_o            (src1_16_bwren08                 ),      
                                   .bwren09_o            (src1_16_bwren09                 ),      
                                   .bwren10_o            (src1_16_bwren10                 ),      
                                   .bwren11_o            (src1_16_bwren11                 ),      
                                   .bwren12_o            (src1_16_bwren12                 ),      
                                   .bwren13_o            (src1_16_bwren13                 ),      
                                   .bwren14_o            (src1_16_bwren14                 ),      
                                   .bwren15_o            (src1_16_bwren15                 ),      
                                   .bwren16_o            (src1_16_bwren16                 ),      
                                   .bwren17_o            (src1_16_bwren17                 ),      
                                   .bwren18_o            (src1_16_bwren18                 ),      
                                   .bwren19_o            (src1_16_bwren19                 ),      
                                   .bwren20_o            (src1_16_bwren20                 ),      
                                   .bwren21_o            (src1_16_bwren21                 ),      
                                   .bwren22_o            (src1_16_bwren22                 ),      
                                   .bwren23_o            (src1_16_bwren23                 ),      
                                   .bwren24_o            (src1_16_bwren24                 ),      
                                   .bwren25_o            (src1_16_bwren25                 ),      
                                   .bwren26_o            (src1_16_bwren26                 ),      
                                   .bwren27_o            (src1_16_bwren27                 ),      
                                   .bwren28_o            (src1_16_bwren28                 ),      
                                   .bwren29_o            (src1_16_bwren29                 ),      
                                   .bwren30_o            (src1_16_bwren30                 ),      
                                   .bwren31_o            (src1_16_bwren31                 ),      
                                   .bwmod00_o            (src1_16_bwmod00                 ),      
                                   .bwmod01_o            (src1_16_bwmod01                 ),      
                                   .bwmod02_o            (src1_16_bwmod02                 ),      
                                   .bwmod03_o            (src1_16_bwmod03                 ),      
                                   .bwmod04_o            (src1_16_bwmod04                 ),      
                                   .bwmod05_o            (src1_16_bwmod05                 ),      
                                   .bwmod06_o            (src1_16_bwmod06                 ),      
                                   .bwmod07_o            (src1_16_bwmod07                 ),      
                                   .bwmod08_o            (src1_16_bwmod08                 ),      
                                   .bwmod09_o            (src1_16_bwmod09                 ),      
                                   .bwmod10_o            (src1_16_bwmod10                 ),      
                                   .bwmod11_o            (src1_16_bwmod11                 ),      
                                   .bwmod12_o            (src1_16_bwmod12                 ),      
                                   .bwmod13_o            (src1_16_bwmod13                 ),      
                                   .bwmod14_o            (src1_16_bwmod14                 ),      
                                   .bwmod15_o            (src1_16_bwmod15                 ),      
                                   .bwmod16_o            (src1_16_bwmod16                 ),      
                                   .bwmod17_o            (src1_16_bwmod17                 ),      
                                   .bwmod18_o            (src1_16_bwmod18                 ),      
                                   .bwmod19_o            (src1_16_bwmod19                 ),      
                                   .bwmod20_o            (src1_16_bwmod20                 ),      
                                   .bwmod21_o            (src1_16_bwmod21                 ),      
                                   .bwmod22_o            (src1_16_bwmod22                 ),      
                                   .bwmod23_o            (src1_16_bwmod23                 ),      
                                   .bwmod24_o            (src1_16_bwmod24                 ),      
                                   .bwmod25_o            (src1_16_bwmod25                 ),      
                                   .bwmod26_o            (src1_16_bwmod26                 ),      
                                   .bwmod27_o            (src1_16_bwmod27                 ),      
                                   .bwmod28_o            (src1_16_bwmod28                 ),      
                                   .bwmod29_o            (src1_16_bwmod29                 ),      
                                   .bwmod30_o            (src1_16_bwmod30                 ),      
                                   .bwmod31_o            (src1_16_bwmod31                 ),      
                                   .bce00_o              (src1_16_bce00                   ),      
                                   .bce01_o              (src1_16_bce01                   ),      
                                   .bce02_o              (src1_16_bce02                   ),      
                                   .bce03_o              (src1_16_bce03                   ),      
                                   .bce04_o              (src1_16_bce04                   ),      
                                   .bce05_o              (src1_16_bce05                   ),      
                                   .bce06_o              (src1_16_bce06                   ),      
                                   .bce07_o              (src1_16_bce07                   ),      
                                   .bce08_o              (src1_16_bce08                   ),      
                                   .bce09_o              (src1_16_bce09                   ),      
                                   .bce10_o              (src1_16_bce10                   ),      
                                   .bce11_o              (src1_16_bce11                   ),      
                                   .bce12_o              (src1_16_bce12                   ),      
                                   .bce13_o              (src1_16_bce13                   ),      
                                   .bce14_o              (src1_16_bce14                   ),      
                                   .bce15_o              (src1_16_bce15                   ),  
                                   .bce16_o              (src1_16_bce16                   ),      
                                   .bce17_o              (src1_16_bce17                   ),      
                                   .bce18_o              (src1_16_bce18                   ),      
                                   .bce19_o              (src1_16_bce19                   ),      
                                   .bce20_o              (src1_16_bce20                   ),      
                                   .bce21_o              (src1_16_bce21                   ),      
                                   .bce22_o              (src1_16_bce22                   ),      
                                   .bce23_o              (src1_16_bce23                   ),      
                                   .bce24_o              (src1_16_bce24                   ),      
                                   .bce25_o              (src1_16_bce25                   ),      
                                   .bce26_o              (src1_16_bce26                   ),      
                                   .bce27_o              (src1_16_bce27                   ),      
                                   .bce28_o              (src1_16_bce28                   ),      
                                   .bce29_o              (src1_16_bce29                   ),      
                                   .bce30_o              (src1_16_bce30                   ),      
                                   .bce31_o              (src1_16_bce31                   ),          
                                   .bwaddr00_o           (src1_16_bwaddr00                ),      
                                   .bwaddr01_o           (src1_16_bwaddr01                ),      
                                   .bwaddr02_o           (src1_16_bwaddr02                ),      
                                   .bwaddr03_o           (src1_16_bwaddr03                ),      
                                   .bwaddr04_o           (src1_16_bwaddr04                ),      
                                   .bwaddr05_o           (src1_16_bwaddr05                ),      
                                   .bwaddr06_o           (src1_16_bwaddr06                ),      
                                   .bwaddr07_o           (src1_16_bwaddr07                ),      
                                   .bwaddr08_o           (src1_16_bwaddr08                ),      
                                   .bwaddr09_o           (src1_16_bwaddr09                ),      
                                   .bwaddr10_o           (src1_16_bwaddr10                ),      
                                   .bwaddr11_o           (src1_16_bwaddr11                ),      
                                   .bwaddr12_o           (src1_16_bwaddr12                ),      
                                   .bwaddr13_o           (src1_16_bwaddr13                ),      
                                   .bwaddr14_o           (src1_16_bwaddr14                ),      
                                   .bwaddr15_o           (src1_16_bwaddr15                ), 
                                   .bwaddr16_o           (src1_16_bwaddr16                ),      
                                   .bwaddr17_o           (src1_16_bwaddr17                ),      
                                   .bwaddr18_o           (src1_16_bwaddr18                ),      
                                   .bwaddr19_o           (src1_16_bwaddr19                ),      
                                   .bwaddr20_o           (src1_16_bwaddr20                ),      
                                   .bwaddr21_o           (src1_16_bwaddr21                ),      
                                   .bwaddr22_o           (src1_16_bwaddr22                ),      
                                   .bwaddr23_o           (src1_16_bwaddr23                ),      
                                   .bwaddr24_o           (src1_16_bwaddr24                ),      
                                   .bwaddr25_o           (src1_16_bwaddr25                ),      
                                   .bwaddr26_o           (src1_16_bwaddr26                ),      
                                   .bwaddr27_o           (src1_16_bwaddr27                ),      
                                   .bwaddr28_o           (src1_16_bwaddr28                ),      
                                   .bwaddr29_o           (src1_16_bwaddr29                ),      
                                   .bwaddr30_o           (src1_16_bwaddr30                ),      
                                   .bwaddr31_o           (src1_16_bwaddr31                ),           
                                   .bwdata00_o           (src1_16_bwdata00                ),      
                                   .bwdata01_o           (src1_16_bwdata01                ),      
                                   .bwdata02_o           (src1_16_bwdata02                ),      
                                   .bwdata03_o           (src1_16_bwdata03                ),      
                                   .bwdata04_o           (src1_16_bwdata04                ),      
                                   .bwdata05_o           (src1_16_bwdata05                ),      
                                   .bwdata06_o           (src1_16_bwdata06                ),      
                                   .bwdata07_o           (src1_16_bwdata07                ),      
                                   .bwdata08_o           (src1_16_bwdata08                ),      
                                   .bwdata09_o           (src1_16_bwdata09                ),      
                                   .bwdata10_o           (src1_16_bwdata10                ),      
                                   .bwdata11_o           (src1_16_bwdata11                ),      
                                   .bwdata12_o           (src1_16_bwdata12                ),      
                                   .bwdata13_o           (src1_16_bwdata13                ),      
                                   .bwdata14_o           (src1_16_bwdata14                ),      
                                   .bwdata15_o           (src1_16_bwdata15                ),
                                   .bwdata16_o           (src1_16_bwdata16                ),      
                                   .bwdata17_o           (src1_16_bwdata17                ),      
                                   .bwdata18_o           (src1_16_bwdata18                ),      
                                   .bwdata19_o           (src1_16_bwdata19                ),      
                                   .bwdata20_o           (src1_16_bwdata20                ),      
                                   .bwdata21_o           (src1_16_bwdata21                ),      
                                   .bwdata22_o           (src1_16_bwdata22                ),      
                                   .bwdata23_o           (src1_16_bwdata23                ),      
                                   .bwdata24_o           (src1_16_bwdata24                ),      
                                   .bwdata25_o           (src1_16_bwdata25                ),      
                                   .bwdata26_o           (src1_16_bwdata26                ),      
                                   .bwdata27_o           (src1_16_bwdata27                ),      
                                   .bwdata28_o           (src1_16_bwdata28                ),      
                                   .bwdata29_o           (src1_16_bwdata29                ),      
                                   .bwdata30_o           (src1_16_bwdata30                ),      
                                   .bwdata31_o           (src1_16_bwdata31                )   
);

dma_in_32bank_int8 u_src_dma_in_32bank_int8(
                                   .clk                  (clk                             ),
                                   .rst_n                (rst_n                           ),

                                   //.en_i                 (src1_8_en_i                    ),     
                                   .start_i              (src1_8_start_i                 ),     
                                   //.pingpang_i           (src1_8_pingpang_i              ),     
                                   .dma_trans_valid_i    (src1_8_dma_trans_valid_i        ),      
                                   .data_i               (src1_8_data_i                  ),      
                                   //.dma_sram_mask_w_i    (src1_8_dma_sram_mask_w_i       ), 
                                   .array_i              (src1_8_array_i                 ),

                                   .finish_o             (src1_8_finish_o                ),       
                                   .bwren00_o            (src1_8_bwren00                 ),      
                                   .bwren01_o            (src1_8_bwren01                 ),      
                                   .bwren02_o            (src1_8_bwren02                 ),      
                                   .bwren03_o            (src1_8_bwren03                 ),      
                                   .bwren04_o            (src1_8_bwren04                 ),      
                                   .bwren05_o            (src1_8_bwren05                 ),      
                                   .bwren06_o            (src1_8_bwren06                 ),      
                                   .bwren07_o            (src1_8_bwren07                 ),      
                                   .bwren08_o            (src1_8_bwren08                 ),      
                                   .bwren09_o            (src1_8_bwren09                 ),      
                                   .bwren10_o            (src1_8_bwren10                 ),      
                                   .bwren11_o            (src1_8_bwren11                 ),      
                                   .bwren12_o            (src1_8_bwren12                 ),      
                                   .bwren13_o            (src1_8_bwren13                 ),      
                                   .bwren14_o            (src1_8_bwren14                 ),      
                                   .bwren15_o            (src1_8_bwren15                 ),    
                                   .bwmod00_o            (src1_8_bwmod00                 ),      
                                   .bwmod01_o            (src1_8_bwmod01                 ),      
                                   .bwmod02_o            (src1_8_bwmod02                 ),      
                                   .bwmod03_o            (src1_8_bwmod03                 ),      
                                   .bwmod04_o            (src1_8_bwmod04                 ),      
                                   .bwmod05_o            (src1_8_bwmod05                 ),      
                                   .bwmod06_o            (src1_8_bwmod06                 ),      
                                   .bwmod07_o            (src1_8_bwmod07                 ),      
                                   .bwmod08_o            (src1_8_bwmod08                 ),      
                                   .bwmod09_o            (src1_8_bwmod09                 ),      
                                   .bwmod10_o            (src1_8_bwmod10                 ),      
                                   .bwmod11_o            (src1_8_bwmod11                 ),      
                                   .bwmod12_o            (src1_8_bwmod12                 ),      
                                   .bwmod13_o            (src1_8_bwmod13                 ),      
                                   .bwmod14_o            (src1_8_bwmod14                 ),      
                                   .bwmod15_o            (src1_8_bwmod15                 ),    
                                   .bce00_o              (src1_8_bce00                   ),      
                                   .bce01_o              (src1_8_bce01                   ),      
                                   .bce02_o              (src1_8_bce02                   ),      
                                   .bce03_o              (src1_8_bce03                   ),      
                                   .bce04_o              (src1_8_bce04                   ),      
                                   .bce05_o              (src1_8_bce05                   ),      
                                   .bce06_o              (src1_8_bce06                   ),      
                                   .bce07_o              (src1_8_bce07                   ),      
                                   .bce08_o              (src1_8_bce08                   ),      
                                   .bce09_o              (src1_8_bce09                   ),      
                                   .bce10_o              (src1_8_bce10                   ),      
                                   .bce11_o              (src1_8_bce11                   ),      
                                   .bce12_o              (src1_8_bce12                   ),      
                                   .bce13_o              (src1_8_bce13                   ),      
                                   .bce14_o              (src1_8_bce14                   ),      
                                   .bce15_o              (src1_8_bce15                   ),           
                                   .bwaddr00_o           (src1_8_bwaddr00                ),      
                                   .bwaddr01_o           (src1_8_bwaddr01                ),      
                                   .bwaddr02_o           (src1_8_bwaddr02                ),      
                                   .bwaddr03_o           (src1_8_bwaddr03                ),      
                                   .bwaddr04_o           (src1_8_bwaddr04                ),      
                                   .bwaddr05_o           (src1_8_bwaddr05                ),      
                                   .bwaddr06_o           (src1_8_bwaddr06                ),      
                                   .bwaddr07_o           (src1_8_bwaddr07                ),      
                                   .bwaddr08_o           (src1_8_bwaddr08                ),      
                                   .bwaddr09_o           (src1_8_bwaddr09                ),      
                                   .bwaddr10_o           (src1_8_bwaddr10                ),      
                                   .bwaddr11_o           (src1_8_bwaddr11                ),      
                                   .bwaddr12_o           (src1_8_bwaddr12                ),      
                                   .bwaddr13_o           (src1_8_bwaddr13                ),      
                                   .bwaddr14_o           (src1_8_bwaddr14                ),      
                                   .bwaddr15_o           (src1_8_bwaddr15                ),          
                                   .bwdata00_o           (src1_8_bwdata00                ),      
                                   .bwdata01_o           (src1_8_bwdata01                ),      
                                   .bwdata02_o           (src1_8_bwdata02                ),      
                                   .bwdata03_o           (src1_8_bwdata03                ),      
                                   .bwdata04_o           (src1_8_bwdata04                ),      
                                   .bwdata05_o           (src1_8_bwdata05                ),      
                                   .bwdata06_o           (src1_8_bwdata06                ),      
                                   .bwdata07_o           (src1_8_bwdata07                ),      
                                   .bwdata08_o           (src1_8_bwdata08                ),      
                                   .bwdata09_o           (src1_8_bwdata09                ),      
                                   .bwdata10_o           (src1_8_bwdata10                ),      
                                   .bwdata11_o           (src1_8_bwdata11                ),      
                                   .bwdata12_o           (src1_8_bwdata12                ),      
                                   .bwdata13_o           (src1_8_bwdata13                ),      
                                   .bwdata14_o           (src1_8_bwdata14                ),      
                                   .bwdata15_o           (src1_8_bwdata15                )
);

dma_in_32bank_int4 u_src_dma_in_32bank_int4(
                                   .clk                  (clk                             ),
                                   .rst_n                (rst_n                           ),

                                   //.en_i                 (src1_4_en_i                    ),     
                                   .start_i              (src1_4_start_i                 ),     
                                   //.pingpang_i           (src1_4_pingpang_i              ),     
                                   .dma_trans_valid_i    (src1_4_dma_trans_valid_i       ),      
                                   .data_i               (src1_4_data_i                  ),      
                                   //.dma_sram_mask_w_i    (src1_4_dma_sram_mask_w_i       ), 
                                   .array_i              (src1_4_array_i                 ),
                                   //.prec_i               (src1_4_prec_i                  ), 

                                   .finish_o             (src1_4_finish_o                ),        
                                   .bwren00_o            (src1_4_bwren00                 ),      
                                   .bwren01_o            (src1_4_bwren01                 ),      
                                   .bwren02_o            (src1_4_bwren02                 ),      
                                   .bwren03_o            (src1_4_bwren03                 ),      
                                   .bwren04_o            (src1_4_bwren04                 ),      
                                   .bwren05_o            (src1_4_bwren05                 ),      
                                   .bwren06_o            (src1_4_bwren06                 ),      
                                   .bwren07_o            (src1_4_bwren07                 ),      
                                   .bwren08_o            (src1_4_bwren08                 ),      
                                   .bwren09_o            (src1_4_bwren09                 ),      
                                   .bwren10_o            (src1_4_bwren10                 ),      
                                   .bwren11_o            (src1_4_bwren11                 ),      
                                   .bwren12_o            (src1_4_bwren12                 ),      
                                   .bwren13_o            (src1_4_bwren13                 ),      
                                   .bwren14_o            (src1_4_bwren14                 ),      
                                   .bwren15_o            (src1_4_bwren15                 ),    
                                   .bwmod00_o            (src1_4_bwmod00                 ),      
                                   .bwmod01_o            (src1_4_bwmod01                 ),      
                                   .bwmod02_o            (src1_4_bwmod02                 ),      
                                   .bwmod03_o            (src1_4_bwmod03                 ),      
                                   .bwmod04_o            (src1_4_bwmod04                 ),      
                                   .bwmod05_o            (src1_4_bwmod05                 ),      
                                   .bwmod06_o            (src1_4_bwmod06                 ),      
                                   .bwmod07_o            (src1_4_bwmod07                 ),      
                                   .bwmod08_o            (src1_4_bwmod08                 ),      
                                   .bwmod09_o            (src1_4_bwmod09                 ),      
                                   .bwmod10_o            (src1_4_bwmod10                 ),      
                                   .bwmod11_o            (src1_4_bwmod11                 ),      
                                   .bwmod12_o            (src1_4_bwmod12                 ),      
                                   .bwmod13_o            (src1_4_bwmod13                 ),      
                                   .bwmod14_o            (src1_4_bwmod14                 ),      
                                   .bwmod15_o            (src1_4_bwmod15                 ),       
                                   .bce00_o              (src1_4_bce00                   ),      
                                   .bce01_o              (src1_4_bce01                   ),      
                                   .bce02_o              (src1_4_bce02                   ),      
                                   .bce03_o              (src1_4_bce03                   ),      
                                   .bce04_o              (src1_4_bce04                   ),      
                                   .bce05_o              (src1_4_bce05                   ),      
                                   .bce06_o              (src1_4_bce06                   ),      
                                   .bce07_o              (src1_4_bce07                   ),      
                                   .bce08_o              (src1_4_bce08                   ),      
                                   .bce09_o              (src1_4_bce09                   ),      
                                   .bce10_o              (src1_4_bce10                   ),      
                                   .bce11_o              (src1_4_bce11                   ),      
                                   .bce12_o              (src1_4_bce12                   ),      
                                   .bce13_o              (src1_4_bce13                   ),      
                                   .bce14_o              (src1_4_bce14                   ),      
                                   .bce15_o              (src1_4_bce15                   ),        
                                   .bwaddr00_o           (src1_4_bwaddr00                ),      
                                   .bwaddr01_o           (src1_4_bwaddr01                ),      
                                   .bwaddr02_o           (src1_4_bwaddr02                ),      
                                   .bwaddr03_o           (src1_4_bwaddr03                ),      
                                   .bwaddr04_o           (src1_4_bwaddr04                ),      
                                   .bwaddr05_o           (src1_4_bwaddr05                ),      
                                   .bwaddr06_o           (src1_4_bwaddr06                ),      
                                   .bwaddr07_o           (src1_4_bwaddr07                ),      
                                   .bwaddr08_o           (src1_4_bwaddr08                ),      
                                   .bwaddr09_o           (src1_4_bwaddr09                ),      
                                   .bwaddr10_o           (src1_4_bwaddr10                ),      
                                   .bwaddr11_o           (src1_4_bwaddr11                ),      
                                   .bwaddr12_o           (src1_4_bwaddr12                ),      
                                   .bwaddr13_o           (src1_4_bwaddr13                ),      
                                   .bwaddr14_o           (src1_4_bwaddr14                ),      
                                   .bwaddr15_o           (src1_4_bwaddr15                ),       
                                   .bwdata00_o           (src1_4_bwdata00                ),      
                                   .bwdata01_o           (src1_4_bwdata01                ),      
                                   .bwdata02_o           (src1_4_bwdata02                ),      
                                   .bwdata03_o           (src1_4_bwdata03                ),      
                                   .bwdata04_o           (src1_4_bwdata04                ),      
                                   .bwdata05_o           (src1_4_bwdata05                ),      
                                   .bwdata06_o           (src1_4_bwdata06                ),      
                                   .bwdata07_o           (src1_4_bwdata07                ),      
                                   .bwdata08_o           (src1_4_bwdata08                ),      
                                   .bwdata09_o           (src1_4_bwdata09                ),      
                                   .bwdata10_o           (src1_4_bwdata10                ),      
                                   .bwdata11_o           (src1_4_bwdata11                ),      
                                   .bwdata12_o           (src1_4_bwdata12                ),      
                                   .bwdata13_o           (src1_4_bwdata13                ),      
                                   .bwdata14_o           (src1_4_bwdata14                ),      
                                   .bwdata15_o           (src1_4_bwdata15                )
);

dma_in_16bank_src2 u_src_dma_in_16bank_src2(
                                   .clk                  (clk                          ),
                                   .rst_n                (rst_n                        ),

                                   //.en_i                 (src2_en_i                    ),     
                                   .start_i              (src2_start_i                 ),     
                                   .pingpang_i           (src2_pingpang                ),     
                                   .dma_trans_valid_i    (src2_dma_trans_valid_i          ),      
                                   .data_i               (src2_data_i                  ),      
                                   //.dma_sram_mask_w_i    (src2_dma_sram_mask_w_i       ), 
                                   .array_i              (src2_array_i                 ),
                                   .prec_i               (src2_prec_i                  ), 

                                   .finish_o             (src2_finish_o                ),  

                                   .bwmod00_o            (src2_bwmod32         ),      
                                   .bwmod01_o            (src2_bwmod33         ),      
                                   .bwmod02_o            (src2_bwmod34         ),      
                                   .bwmod03_o            (src2_bwmod35         ),      
                                   .bwmod04_o            (src2_bwmod36         ),      
                                   .bwmod05_o            (src2_bwmod37         ),      
                                   .bwmod06_o            (src2_bwmod38         ),      
                                   .bwmod07_o            (src2_bwmod39         ),      

                                   .bwren00_o            (src2_bwren32         ),      
                                   .bwren01_o            (src2_bwren33         ),      
                                   .bwren02_o            (src2_bwren34         ),      
                                   .bwren03_o            (src2_bwren35         ),      
                                   .bwren04_o            (src2_bwren36         ),      
                                   .bwren05_o            (src2_bwren37         ),      
                                   .bwren06_o            (src2_bwren38         ),      
                                   .bwren07_o            (src2_bwren39         ),      
                                   .bwren08_o            (src2_bwren40         ),      
                                   .bwren09_o            (src2_bwren41         ),      
                                   .bwren10_o            (src2_bwren42         ),      
                                   .bwren11_o            (src2_bwren43         ),      
                                   .bwren12_o            (src2_bwren44         ),      
                                   .bwren13_o            (src2_bwren45         ),      
                                   .bwren14_o            (src2_bwren46         ),      
                                   .bwren15_o            (src2_bwren47         ),       
                                   .bce00_o              (src2_bce32           ),      
                                   .bce01_o              (src2_bce33           ),      
                                   .bce02_o              (src2_bce34           ),      
                                   .bce03_o              (src2_bce35           ),      
                                   .bce04_o              (src2_bce36           ),      
                                   .bce05_o              (src2_bce37           ),      
                                   .bce06_o              (src2_bce38           ),      
                                   .bce07_o              (src2_bce39           ),      
                                   .bce08_o              (src2_bce40           ),      
                                   .bce09_o              (src2_bce41           ),      
                                   .bce10_o              (src2_bce42           ),      
                                   .bce11_o              (src2_bce43           ),      
                                   .bce12_o              (src2_bce44           ),      
                                   .bce13_o              (src2_bce45           ),      
                                   .bce14_o              (src2_bce46           ),      
                                   .bce15_o              (src2_bce47           ),           
                                   .bwaddr00_o           (src2_bwaddr32        ),      
                                   .bwaddr01_o           (src2_bwaddr33        ),      
                                   .bwaddr02_o           (src2_bwaddr34        ),      
                                   .bwaddr03_o           (src2_bwaddr35        ),      
                                   .bwaddr04_o           (src2_bwaddr36        ),      
                                   .bwaddr05_o           (src2_bwaddr37        ),      
                                   .bwaddr06_o           (src2_bwaddr38        ),      
                                   .bwaddr07_o           (src2_bwaddr39        ),      
                                   .bwaddr08_o           (src2_bwaddr40        ),      
                                   .bwaddr09_o           (src2_bwaddr41        ),      
                                   .bwaddr10_o           (src2_bwaddr42        ),      
                                   .bwaddr11_o           (src2_bwaddr43        ),      
                                   .bwaddr12_o           (src2_bwaddr44        ),      
                                   .bwaddr13_o           (src2_bwaddr45        ),      
                                   .bwaddr14_o           (src2_bwaddr46        ),      
                                   .bwaddr15_o           (src2_bwaddr47        ),       
                                   .bwdata00_o           (src2_bwdata32        ),      
                                   .bwdata01_o           (src2_bwdata33        ),      
                                   .bwdata02_o           (src2_bwdata34        ),      
                                   .bwdata03_o           (src2_bwdata35        ),      
                                   .bwdata04_o           (src2_bwdata36        ),      
                                   .bwdata05_o           (src2_bwdata37        ),      
                                   .bwdata06_o           (src2_bwdata38        ),      
                                   .bwdata07_o           (src2_bwdata39        ),      
                                   .bwdata08_o           (src2_bwdata40        ),      
                                   .bwdata09_o           (src2_bwdata41        ),      
                                   .bwdata10_o           (src2_bwdata42        ),      
                                   .bwdata11_o           (src2_bwdata43        ),      
                                   .bwdata12_o           (src2_bwdata44        ),      
                                   .bwdata13_o           (src2_bwdata45        ),      
                                   .bwdata14_o           (src2_bwdata46        ),      
                                   .bwdata15_o           (src2_bwdata47        )
);

dma_in_16bank_src2_sparse u_src_dma_in_16bank_src2_sparse(
                                   .clk                  (clk                          ),
                                   .rst_n                (rst_n                        ),
    
                                   .start_i              (src2_sparse_start_i            ),     
                                   .pingpang_i           (src2_sparse_pingpang           ),     
                                   .dma_trans_valid_i    (src2_sparse_dma_trans_valid_i  ),      
                                   .data_i               (src2_sparse_data_i             ),      
                                   .array_i              (src2_sparse_array_i            ), 
                                   .mask_i               (mask_i                         ),

                                   .finish_o             (src2_sparse_finish_o           ),     
                                   .bwaddr               (sparse_bwaddr_o                ),   

                                   .bwmod00_o            (src2_sparse_bwmod32         ),      
                                   .bwmod01_o            (src2_sparse_bwmod33         ),      
                                   .bwmod02_o            (src2_sparse_bwmod34         ),      
                                   .bwmod03_o            (src2_sparse_bwmod35         ),      
                                   .bwmod04_o            (src2_sparse_bwmod36         ),      
                                   .bwmod05_o            (src2_sparse_bwmod37         ),      
                                   .bwmod06_o            (src2_sparse_bwmod38         ),      
                                   .bwmod07_o            (src2_sparse_bwmod39         ),
                                   .bwren00_o            (src2_sparse_bwren32         ),      
                                   .bwren01_o            (src2_sparse_bwren33         ),      
                                   .bwren02_o            (src2_sparse_bwren34         ),      
                                   .bwren03_o            (src2_sparse_bwren35         ),      
                                   .bwren04_o            (src2_sparse_bwren36         ),      
                                   .bwren05_o            (src2_sparse_bwren37         ),      
                                   .bwren06_o            (src2_sparse_bwren38         ),      
                                   .bwren07_o            (src2_sparse_bwren39         ),      
                                   .bwren08_o            (src2_sparse_bwren40         ),      
                                   .bwren09_o            (src2_sparse_bwren41         ),      
                                   .bwren10_o            (src2_sparse_bwren42         ),      
                                   .bwren11_o            (src2_sparse_bwren43         ),      
                                   .bwren12_o            (src2_sparse_bwren44         ),      
                                   .bwren13_o            (src2_sparse_bwren45         ),      
                                   .bwren14_o            (src2_sparse_bwren46         ),      
                                   .bwren15_o            (src2_sparse_bwren47         ),   
                                   .bwren16_o            (src2_sparse_bwren96         ),      
                                   .bwren17_o            (src2_sparse_bwren97         ),      
                                   .bwren18_o            (src2_sparse_bwren98         ),      
                                   .bwren19_o            (src2_sparse_bwren99         ),      
                                   .bwren20_o            (src2_sparse_bwren100        ),      
                                   .bwren21_o            (src2_sparse_bwren101        ),      
                                   .bwren22_o            (src2_sparse_bwren102        ),      
                                   .bwren23_o            (src2_sparse_bwren103        ),      
                                   .bwren24_o            (src2_sparse_bwren104        ),      
                                   .bwren25_o            (src2_sparse_bwren105        ),      
                                   .bwren26_o            (src2_sparse_bwren106        ),      
                                   .bwren27_o            (src2_sparse_bwren107        ),      
                                   .bwren28_o            (src2_sparse_bwren108        ),      
                                   .bwren29_o            (src2_sparse_bwren109        ),      
                                   .bwren30_o            (src2_sparse_bwren110        ),      
                                   .bwren31_o            (src2_sparse_bwren111        ),       
                                   .bce00_o              (src2_sparse_bce32           ),      
                                   .bce01_o              (src2_sparse_bce33           ),      
                                   .bce02_o              (src2_sparse_bce34           ),      
                                   .bce03_o              (src2_sparse_bce35           ),      
                                   .bce04_o              (src2_sparse_bce36           ),      
                                   .bce05_o              (src2_sparse_bce37           ),      
                                   .bce06_o              (src2_sparse_bce38           ),      
                                   .bce07_o              (src2_sparse_bce39           ),      
                                   .bce08_o              (src2_sparse_bce40           ),      
                                   .bce09_o              (src2_sparse_bce41           ),      
                                   .bce10_o              (src2_sparse_bce42           ),      
                                   .bce11_o              (src2_sparse_bce43           ),      
                                   .bce12_o              (src2_sparse_bce44           ),      
                                   .bce13_o              (src2_sparse_bce45           ),      
                                   .bce14_o              (src2_sparse_bce46           ),      
                                   .bce15_o              (src2_sparse_bce47           ),  
                                   .bce16_o              (src2_sparse_bce96           ),      
                                   .bce17_o              (src2_sparse_bce97           ),      
                                   .bce18_o              (src2_sparse_bce98           ),      
                                   .bce19_o              (src2_sparse_bce99           ),      
                                   .bce20_o              (src2_sparse_bce100          ),      
                                   .bce21_o              (src2_sparse_bce101          ),      
                                   .bce22_o              (src2_sparse_bce102          ),      
                                   .bce23_o              (src2_sparse_bce103          ),      
                                   .bce24_o              (src2_sparse_bce104          ),      
                                   .bce25_o              (src2_sparse_bce105          ),      
                                   .bce26_o              (src2_sparse_bce106          ),      
                                   .bce27_o              (src2_sparse_bce107          ),      
                                   .bce28_o              (src2_sparse_bce108          ),      
                                   .bce29_o              (src2_sparse_bce109          ),      
                                   .bce30_o              (src2_sparse_bce110          ),      
                                   .bce31_o              (src2_sparse_bce111          ),             
                                   .bwaddr00_o           (src2_sparse_bwaddr32        ),      
                                   .bwaddr01_o           (src2_sparse_bwaddr33        ),      
                                   .bwaddr02_o           (src2_sparse_bwaddr34        ),      
                                   .bwaddr03_o           (src2_sparse_bwaddr35        ),      
                                   .bwaddr04_o           (src2_sparse_bwaddr36        ),      
                                   .bwaddr05_o           (src2_sparse_bwaddr37        ),      
                                   .bwaddr06_o           (src2_sparse_bwaddr38        ),      
                                   .bwaddr07_o           (src2_sparse_bwaddr39        ),      
                                   .bwaddr08_o           (src2_sparse_bwaddr40        ),      
                                   .bwaddr09_o           (src2_sparse_bwaddr41        ),      
                                   .bwaddr10_o           (src2_sparse_bwaddr42        ),      
                                   .bwaddr11_o           (src2_sparse_bwaddr43        ),      
                                   .bwaddr12_o           (src2_sparse_bwaddr44        ),      
                                   .bwaddr13_o           (src2_sparse_bwaddr45        ),      
                                   .bwaddr14_o           (src2_sparse_bwaddr46        ),      
                                   .bwaddr15_o           (src2_sparse_bwaddr47        ),
                                   .bwaddr16_o           (src2_sparse_bwaddr96         ),      
                                   .bwaddr17_o           (src2_sparse_bwaddr97         ),      
                                   .bwaddr18_o           (src2_sparse_bwaddr98         ),      
                                   .bwaddr19_o           (src2_sparse_bwaddr99         ),      
                                   .bwaddr20_o           (src2_sparse_bwaddr100        ),      
                                   .bwaddr21_o           (src2_sparse_bwaddr101        ),      
                                   .bwaddr22_o           (src2_sparse_bwaddr102        ),      
                                   .bwaddr23_o           (src2_sparse_bwaddr103        ),      
                                   .bwaddr24_o           (src2_sparse_bwaddr104        ),      
                                   .bwaddr25_o           (src2_sparse_bwaddr105        ),      
                                   .bwaddr26_o           (src2_sparse_bwaddr106        ),      
                                   .bwaddr27_o           (src2_sparse_bwaddr107        ),      
                                   .bwaddr28_o           (src2_sparse_bwaddr108        ),      
                                   .bwaddr29_o           (src2_sparse_bwaddr109        ),      
                                   .bwaddr30_o           (src2_sparse_bwaddr110        ),      
                                   .bwaddr31_o           (src2_sparse_bwaddr111        ),           
                                   .bwdata00_o           (src2_sparse_bwdata32        ),      
                                   .bwdata01_o           (src2_sparse_bwdata33        ),      
                                   .bwdata02_o           (src2_sparse_bwdata34        ),      
                                   .bwdata03_o           (src2_sparse_bwdata35        ),      
                                   .bwdata04_o           (src2_sparse_bwdata36        ),      
                                   .bwdata05_o           (src2_sparse_bwdata37        ),      
                                   .bwdata06_o           (src2_sparse_bwdata38        ),      
                                   .bwdata07_o           (src2_sparse_bwdata39        ),      
                                   .bwdata08_o           (src2_sparse_bwdata40        ),      
                                   .bwdata09_o           (src2_sparse_bwdata41        ),      
                                   .bwdata10_o           (src2_sparse_bwdata42        ),      
                                   .bwdata11_o           (src2_sparse_bwdata43        ),      
                                   .bwdata12_o           (src2_sparse_bwdata44        ),      
                                   .bwdata13_o           (src2_sparse_bwdata45        ),      
                                   .bwdata14_o           (src2_sparse_bwdata46        ),      
                                   .bwdata15_o           (src2_sparse_bwdata47        ),
                                   .bwdata16_o           (src2_sparse_bwdata96        ),      
                                   .bwdata17_o           (src2_sparse_bwdata97        ),      
                                   .bwdata18_o           (src2_sparse_bwdata98        ),      
                                   .bwdata19_o           (src2_sparse_bwdata99        ),      
                                   .bwdata20_o           (src2_sparse_bwdata100       ),      
                                   .bwdata21_o           (src2_sparse_bwdata101       ),      
                                   .bwdata22_o           (src2_sparse_bwdata102       ),      
                                   .bwdata23_o           (src2_sparse_bwdata103       ),      
                                   .bwdata24_o           (src2_sparse_bwdata104       ),      
                                   .bwdata25_o           (src2_sparse_bwdata105       ),      
                                   .bwdata26_o           (src2_sparse_bwdata106       ),      
                                   .bwdata27_o           (src2_sparse_bwdata107       ),      
                                   .bwdata28_o           (src2_sparse_bwdata108       ),      
                                   .bwdata29_o           (src2_sparse_bwdata109       ),      
                                   .bwdata30_o           (src2_sparse_bwdata110       ),      
                                   .bwdata31_o           (src2_sparse_bwdata111       )
);

dma_in_16bank_src3 u_src_dma_in_16bank_src3(
                                   .clk                  (clk                          ),
                                   .rst_n                (rst_n                        ),

                                   //.en_i                 (src3_en_i                    ),     
                                   .start_i              (src3_start_i                 ),        
                                   .pingpang_i           (src3_pingpang                ),     
                                   .dma_trans_valid_i    (src3_dma_trans_valid_i          ),      
                                   .data_i               (src3_data_i                  ),      
                                   //.dma_sram_mask_w_i    (src3_dma_sram_mask_w_i       ), 
                                   .array_i              (src3_array_i                 ),
                                   .prec_i               (prec_i                       ), 
                                   .mix_i                (mix_i                        ),

                                   .finish_o             (src3_finish_o                ),        

                                   .bwren00_o            (src3_bwren48                 ),      
                                   .bwren01_o            (src3_bwren49                 ),      
                                   .bwren02_o            (src3_bwren50                 ),      
                                   .bwren03_o            (src3_bwren51                 ),      
                                   .bwren04_o            (src3_bwren52                 ),      
                                   .bwren05_o            (src3_bwren53                 ),      
                                   .bwren06_o            (src3_bwren54                 ),      
                                   .bwren07_o            (src3_bwren55                 ),      
                                   .bwren08_o            (src3_bwren56                 ),      
                                   .bwren09_o            (src3_bwren57                 ),      
                                   .bwren10_o            (src3_bwren58                 ),      
                                   .bwren11_o            (src3_bwren59                 ),      
                                   .bwren12_o            (src3_bwren60                 ),      
                                   .bwren13_o            (src3_bwren61                 ),      
                                   .bwren14_o            (src3_bwren62                 ),      
                                   .bwren15_o            (src3_bwren63                 ),       
                                   .bce00_o              (src3_bce48                   ),      
                                   .bce01_o              (src3_bce49                   ),      
                                   .bce02_o              (src3_bce50                   ),      
                                   .bce03_o              (src3_bce51                   ),      
                                   .bce04_o              (src3_bce52                   ),      
                                   .bce05_o              (src3_bce53                   ),      
                                   .bce06_o              (src3_bce54                   ),      
                                   .bce07_o              (src3_bce55                   ),      
                                   .bce08_o              (src3_bce56                   ),      
                                   .bce09_o              (src3_bce57                   ),      
                                   .bce10_o              (src3_bce58                   ),      
                                   .bce11_o              (src3_bce59                   ),      
                                   .bce12_o              (src3_bce60                   ),      
                                   .bce13_o              (src3_bce61                   ),      
                                   .bce14_o              (src3_bce62                   ),      
                                   .bce15_o              (src3_bce63                   ),           
                                   .bwaddr00_o           (src3_bwaddr48                ),      
                                   .bwaddr01_o           (src3_bwaddr49                ),      
                                   .bwaddr02_o           (src3_bwaddr50                ),      
                                   .bwaddr03_o           (src3_bwaddr51                ),      
                                   .bwaddr04_o           (src3_bwaddr52                ),      
                                   .bwaddr05_o           (src3_bwaddr53                ),      
                                   .bwaddr06_o           (src3_bwaddr54                ),      
                                   .bwaddr07_o           (src3_bwaddr55                ),      
                                   .bwaddr08_o           (src3_bwaddr56                ),      
                                   .bwaddr09_o           (src3_bwaddr57                ),      
                                   .bwaddr10_o           (src3_bwaddr58                ),      
                                   .bwaddr11_o           (src3_bwaddr59                ),      
                                   .bwaddr12_o           (src3_bwaddr60                ),      
                                   .bwaddr13_o           (src3_bwaddr61                ),      
                                   .bwaddr14_o           (src3_bwaddr62                ),      
                                   .bwaddr15_o           (src3_bwaddr63                ),       
                                   .bwdata00_o           (src3_bwdata48                ),      
                                   .bwdata01_o           (src3_bwdata49                ),      
                                   .bwdata02_o           (src3_bwdata50                ),      
                                   .bwdata03_o           (src3_bwdata51                ),      
                                   .bwdata04_o           (src3_bwdata52                ),      
                                   .bwdata05_o           (src3_bwdata53                ),      
                                   .bwdata06_o           (src3_bwdata54                ),      
                                   .bwdata07_o           (src3_bwdata55                ),      
                                   .bwdata08_o           (src3_bwdata56                ),      
                                   .bwdata09_o           (src3_bwdata57                ),      
                                   .bwdata10_o           (src3_bwdata58                ),      
                                   .bwdata11_o           (src3_bwdata59                ),      
                                   .bwdata12_o           (src3_bwdata60                ),      
                                   .bwdata13_o           (src3_bwdata61                ),      
                                   .bwdata14_o           (src3_bwdata62                ),      
                                   .bwdata15_o           (src3_bwdata63                )
);


dma_out_16bank u_dma_out_16bank(
                                   .clk                  (clk                          ),
                                   .rst_n                (rst_n                        ),

                                   .en_i                 (res_en                       ),
                                   .start_i              (res_start                    ),
                                   .pingpang_i           (res_pingpang                 ),
                                //    .dma_trans_valid_i    (res_dma_trans_valid_i        ), 
                                   .prec_i               (prec_i                       ),
                                   .array_i              (array_i                      ),
                                   .mix_i                (mix_i                        ),

                                   .finish_o             (res_finish                   ),
                                   .fifo_en_o            (fifo_wr_en                   ),
                                   .data_o               (res_data                     ),
                                   
                                   .brvalid00_i          (res_brvalid00                ),  
                                   .brvalid08_i          (res_brvalid08                ),    
                                   .brdata00_i           (res_brdata00                 ), 
                                   .brdata01_i           (res_brdata01                 ), 
                                   .brdata02_i           (res_brdata02                 ), 
                                   .brdata03_i           (res_brdata03                 ), 
                                   .brdata04_i           (res_brdata04                 ), 
                                   .brdata05_i           (res_brdata05                 ), 
                                   .brdata06_i           (res_brdata06                 ), 
                                   .brdata07_i           (res_brdata07                 ), 
                                   .brdata08_i           (res_brdata08                 ), 
                                   .brdata09_i           (res_brdata09                 ), 
                                   .brdata10_i           (res_brdata10                 ), 
                                   .brdata11_i           (res_brdata11                 ), 
                                   .brdata12_i           (res_brdata12                 ), 
                                   .brdata13_i           (res_brdata13                 ), 
                                   .brdata14_i           (res_brdata14                 ), 
                                   .brdata15_i           (res_brdata15                 ), 
                                   .bwren00_o            (res_bwren00                  ),
                                   .bwren01_o            (res_bwren01                  ),
                                   .bwren02_o            (res_bwren02                  ),
                                   .bwren03_o            (res_bwren03                  ),
                                   .bwren04_o            (res_bwren04                  ),
                                   .bwren05_o            (res_bwren05                  ),
                                   .bwren06_o            (res_bwren06                  ),
                                   .bwren07_o            (res_bwren07                  ),
                                   .bwren08_o            (res_bwren08                  ),
                                   .bwren09_o            (res_bwren09                  ),
                                   .bwren10_o            (res_bwren10                  ),
                                   .bwren11_o            (res_bwren11                  ),
                                   .bwren12_o            (res_bwren12                  ),
                                   .bwren13_o            (res_bwren13                  ),
                                   .bwren14_o            (res_bwren14                  ),
                                   .bwren15_o            (res_bwren15                  ), 
                                   .bce00_o              (res_bce00                    ),
                                   .bce01_o              (res_bce01                    ),
                                   .bce02_o              (res_bce02                    ),
                                   .bce03_o              (res_bce03                    ),
                                   .bce04_o              (res_bce04                    ),
                                   .bce05_o              (res_bce05                    ),
                                   .bce06_o              (res_bce06                    ),
                                   .bce07_o              (res_bce07                    ),
                                   .bce08_o              (res_bce08                    ),
                                   .bce09_o              (res_bce09                    ),
                                   .bce10_o              (res_bce10                    ),
                                   .bce11_o              (res_bce11                    ),
                                   .bce12_o              (res_bce12                    ),
                                   .bce13_o              (res_bce13                    ),
                                   .bce14_o              (res_bce14                    ),
                                   .bce15_o              (res_bce15                    ),   
                                   .braddr00_o           (res_braddr00                 ),
                                   .braddr01_o           (res_braddr01                 ),
                                   .braddr02_o           (res_braddr02                 ),
                                   .braddr03_o           (res_braddr03                 ),
                                   .braddr04_o           (res_braddr04                 ),
                                   .braddr05_o           (res_braddr05                 ),
                                   .braddr06_o           (res_braddr06                 ),
                                   .braddr07_o           (res_braddr07                 ),
                                   .braddr08_o           (res_braddr08                 ),
                                   .braddr09_o           (res_braddr09                 ),
                                   .braddr10_o           (res_braddr10                 ),
                                   .braddr11_o           (res_braddr11                 ),
                                   .braddr12_o           (res_braddr12                 ),
                                   .braddr13_o           (res_braddr13                 ),
                                   .braddr14_o           (res_braddr14                 ),
                                   .braddr15_o           (res_braddr15                 )
);


dma_out_32bank u_dma_out_32bank(
                                   .clk                  (clk                          ),
                                   .rst_n                (rst_n                        ),

                                   .en_i                 (res32_en                     ),
                                   .start_i              (res32_start                  ),
                                   .pingpang_i           (res32_pingpang                 ),
                                //    .dma_trans_valid_i    (res_dma_trans_valid_i        ), 
                                   .prec_i               (prec_i                       ),
                                   .array_i              (array_i                      ),
                                   .res_trans_cnt_i      (res_trans_cnt                ),

                                   .finish_o             (res32_finish                 ),
                                   .fifo_en_o            (fifo_wr_en_32                ),
                                   .data_o               (res32_data                   ),
                                   
                                   .brvalid00_i          (res32_brvalid00              ),  
                                   .brvalid08_i          (res32_brvalid08              ),    
                                   .brvalid16_i          (res32_brvalid16              ),  
                                   .brvalid24_i          (res32_brvalid24              ),    
                                   .brdata00_i           (res32_brdata00               ), 
                                   .brdata01_i           (res32_brdata01               ), 
                                   .brdata02_i           (res32_brdata02               ), 
                                   .brdata03_i           (res32_brdata03               ), 
                                   .brdata04_i           (res32_brdata04               ), 
                                   .brdata05_i           (res32_brdata05               ), 
                                   .brdata06_i           (res32_brdata06               ), 
                                   .brdata07_i           (res32_brdata07               ), 
                                   .brdata08_i           (res32_brdata08               ), 
                                   .brdata09_i           (res32_brdata09               ), 
                                   .brdata10_i           (res32_brdata10               ), 
                                   .brdata11_i           (res32_brdata11               ), 
                                   .brdata12_i           (res32_brdata12               ), 
                                   .brdata13_i           (res32_brdata13               ), 
                                   .brdata14_i           (res32_brdata14               ), 
                                   .brdata15_i           (res32_brdata15               ), 
                                   .brdata16_i           (res32_brdata16               ), 
                                   .brdata17_i           (res32_brdata17               ), 
                                   .brdata18_i           (res32_brdata18               ), 
                                   .brdata19_i           (res32_brdata19               ), 
                                   .brdata20_i           (res32_brdata20               ), 
                                   .brdata21_i           (res32_brdata21               ), 
                                   .brdata22_i           (res32_brdata22               ), 
                                   .brdata23_i           (res32_brdata23               ), 
                                   .brdata24_i           (res32_brdata24               ), 
                                   .brdata25_i           (res32_brdata25               ), 
                                   .brdata26_i           (res32_brdata26               ), 
                                   .brdata27_i           (res32_brdata27               ), 
                                   .brdata28_i           (res32_brdata28               ), 
                                   .brdata29_i           (res32_brdata29               ), 
                                   .brdata30_i           (res32_brdata30               ), 
                                   .brdata31_i           (res32_brdata31               ), 
                                   .bwren00_o            (res32_bwren00                ),
                                   .bwren01_o            (res32_bwren01                ),
                                   .bwren02_o            (res32_bwren02                ),
                                   .bwren03_o            (res32_bwren03                ),
                                   .bwren04_o            (res32_bwren04                ),
                                   .bwren05_o            (res32_bwren05                ),
                                   .bwren06_o            (res32_bwren06                ),
                                   .bwren07_o            (res32_bwren07                ),
                                   .bwren08_o            (res32_bwren08                ),
                                   .bwren09_o            (res32_bwren09                ),
                                   .bwren10_o            (res32_bwren10                ),
                                   .bwren11_o            (res32_bwren11                ),
                                   .bwren12_o            (res32_bwren12                ),
                                   .bwren13_o            (res32_bwren13                ),
                                   .bwren14_o            (res32_bwren14                ),
                                   .bwren15_o            (res32_bwren15                ), 
                                   .bwren16_o            (res32_bwren16                ),
                                   .bwren17_o            (res32_bwren17                ),
                                   .bwren18_o            (res32_bwren18                ),
                                   .bwren19_o            (res32_bwren19                ),
                                   .bwren20_o            (res32_bwren20                ),
                                   .bwren21_o            (res32_bwren21                ),
                                   .bwren22_o            (res32_bwren22                ),
                                   .bwren23_o            (res32_bwren23                ),
                                   .bwren24_o            (res32_bwren24                ),
                                   .bwren25_o            (res32_bwren25                ),
                                   .bwren26_o            (res32_bwren26                ),
                                   .bwren27_o            (res32_bwren27                ),
                                   .bwren28_o            (res32_bwren28                ),
                                   .bwren29_o            (res32_bwren29                ),
                                   .bwren30_o            (res32_bwren30                ),
                                   .bwren31_o            (res32_bwren31                ), 
                                   .bce00_o              (res32_bce00                  ),
                                   .bce01_o              (res32_bce01                  ),
                                   .bce02_o              (res32_bce02                  ),
                                   .bce03_o              (res32_bce03                  ),
                                   .bce04_o              (res32_bce04                  ),
                                   .bce05_o              (res32_bce05                  ),
                                   .bce06_o              (res32_bce06                  ),
                                   .bce07_o              (res32_bce07                  ),
                                   .bce08_o              (res32_bce08                  ),
                                   .bce09_o              (res32_bce09                  ),
                                   .bce10_o              (res32_bce10                  ),
                                   .bce11_o              (res32_bce11                  ),
                                   .bce12_o              (res32_bce12                  ),
                                   .bce13_o              (res32_bce13                  ),
                                   .bce14_o              (res32_bce14                  ),
                                   .bce15_o              (res32_bce15                  ),
                                   .bce16_o              (res32_bce16                  ),
                                   .bce17_o              (res32_bce17                  ),
                                   .bce18_o              (res32_bce18                  ),
                                   .bce19_o              (res32_bce19                  ),
                                   .bce20_o              (res32_bce20                  ),
                                   .bce21_o              (res32_bce21                  ),
                                   .bce22_o              (res32_bce22                  ),
                                   .bce23_o              (res32_bce23                  ),
                                   .bce24_o              (res32_bce24                  ),
                                   .bce25_o              (res32_bce25                  ),
                                   .bce26_o              (res32_bce26                  ),
                                   .bce27_o              (res32_bce27                  ),
                                   .bce28_o              (res32_bce28                  ),
                                   .bce29_o              (res32_bce29                  ),
                                   .bce30_o              (res32_bce30                  ),
                                   .bce31_o              (res32_bce31                  ), 
                                   .braddr00_o           (res32_braddr00               ),
                                   .braddr01_o           (res32_braddr01               ),
                                   .braddr02_o           (res32_braddr02               ),
                                   .braddr03_o           (res32_braddr03               ),
                                   .braddr04_o           (res32_braddr04               ),
                                   .braddr05_o           (res32_braddr05               ),
                                   .braddr06_o           (res32_braddr06               ),
                                   .braddr07_o           (res32_braddr07               ),
                                   .braddr08_o           (res32_braddr08               ),
                                   .braddr09_o           (res32_braddr09               ),
                                   .braddr10_o           (res32_braddr10               ),
                                   .braddr11_o           (res32_braddr11               ),
                                   .braddr12_o           (res32_braddr12               ),
                                   .braddr13_o           (res32_braddr13               ),
                                   .braddr14_o           (res32_braddr14               ),
                                   .braddr15_o           (res32_braddr15               ),
                                   .braddr16_o           (res32_braddr16               ),
                                   .braddr17_o           (res32_braddr17               ),
                                   .braddr18_o           (res32_braddr18               ),
                                   .braddr19_o           (res32_braddr19               ),
                                   .braddr20_o           (res32_braddr20               ),
                                   .braddr21_o           (res32_braddr21               ),
                                   .braddr22_o           (res32_braddr22               ),
                                   .braddr23_o           (res32_braddr23               ),
                                   .braddr24_o           (res32_braddr24               ),
                                   .braddr25_o           (res32_braddr25               ),
                                   .braddr26_o           (res32_braddr26               ),
                                   .braddr27_o           (res32_braddr27               ),
                                   .braddr28_o           (res32_braddr28               ),
                                   .braddr29_o           (res32_braddr29               ),
                                   .braddr30_o           (res32_braddr30               ),
                                   .braddr31_o           (res32_braddr31               )
);

endmodule
