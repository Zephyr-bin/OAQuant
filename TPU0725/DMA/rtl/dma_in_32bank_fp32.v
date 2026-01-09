`timescale 1ns / 1ps


module dma_in_32bank_fp32(
    clk,
    rst_n,
    //INPUT
    start_i,
    pingpang_i,
    dma_trans_valid_i,
    data_i,
    //dma_sram_mask_w_i,
    
    //OUTPUT
    finish_o,
    
    //brwen
    bwren00_o,
    bwren01_o,
    bwren02_o,
    bwren03_o,
    bwren04_o,
    bwren05_o,
    bwren06_o,
    bwren07_o,
    bwren08_o,
    bwren09_o,
    bwren10_o,
    bwren11_o,
    bwren12_o,
    bwren13_o,
    bwren14_o,
    bwren15_o,
    bwren16_o,
    bwren17_o,
    bwren18_o,
    bwren19_o,
    bwren20_o,
    bwren21_o,
    bwren22_o,
    bwren23_o,
    bwren24_o,
    bwren25_o,
    bwren26_o,
    bwren27_o,
    bwren28_o,
    bwren29_o,
    bwren30_o,
    bwren31_o,
    
    //bwmod
    bwmod00_o,
    bwmod01_o,
    bwmod02_o,
    bwmod03_o,
    bwmod04_o,
    bwmod05_o,
    bwmod06_o,
    bwmod07_o,
    bwmod08_o,
    bwmod09_o,
    bwmod10_o,
    bwmod11_o,
    bwmod12_o,
    bwmod13_o,
    bwmod14_o,
    bwmod15_o,
    bwmod16_o,
    bwmod17_o,
    bwmod18_o,
    bwmod19_o,
    bwmod20_o,
    bwmod21_o,
    bwmod22_o,
    bwmod23_o,
    bwmod24_o,
    bwmod25_o,
    bwmod26_o,
    bwmod27_o,
    bwmod28_o,
    bwmod29_o,
    bwmod30_o,
    bwmod31_o,
    
    //bce
    bce00_o,
    bce01_o,
    bce02_o,
    bce03_o,
    bce04_o,
    bce05_o,
    bce06_o,
    bce07_o,
    bce08_o,
    bce09_o,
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
    
    //bwaddr
    bwaddr00_o,
    bwaddr01_o,
    bwaddr02_o,
    bwaddr03_o,
    bwaddr04_o,
    bwaddr05_o,
    bwaddr06_o,
    bwaddr07_o,
    bwaddr08_o,
    bwaddr09_o,
    bwaddr10_o,
    bwaddr11_o,
    bwaddr12_o,
    bwaddr13_o,
    bwaddr14_o,
    bwaddr15_o,
    bwaddr16_o,
    bwaddr17_o,
    bwaddr18_o,
    bwaddr19_o,
    bwaddr20_o,
    bwaddr21_o,
    bwaddr22_o,
    bwaddr23_o,
    bwaddr24_o,
    bwaddr25_o,
    bwaddr26_o,
    bwaddr27_o,
    bwaddr28_o,
    bwaddr29_o,
    bwaddr30_o,
    bwaddr31_o,

    //bwdata
    bwdata00_o,
    bwdata01_o,
    bwdata02_o,
    bwdata03_o,
    bwdata04_o,
    bwdata05_o,
    bwdata06_o,
    bwdata07_o,
    bwdata08_o,
    bwdata09_o,
    bwdata10_o,
    bwdata11_o,
    bwdata12_o,
    bwdata13_o,
    bwdata14_o,
    bwdata15_o,
    bwdata16_o,
    bwdata17_o,
    bwdata18_o,
    bwdata19_o,
    bwdata20_o,
    bwdata21_o,
    bwdata22_o,
    bwdata23_o,
    bwdata24_o,
    bwdata25_o,
    bwdata26_o,
    bwdata27_o,
    bwdata28_o,
    bwdata29_o,
    bwdata30_o,
    bwdata31_o
    );

//DEFINIE PARAMETER
parameter BANK_GROUP1 = 1'b0; //ping: bank0-7;  pang: bank16-23; 
parameter BANK_GROUP2 = 1'b1; //ping: bank8-15; pang: bank24-31; 
parameter END_ADDR = 4'hf; //end address of a transfer in ping/pang area

//DEFINE INPUT
input wire         clk; //clock signal
input wire         rst_n; //reset, active low
//from dma
input wire         start_i; //start signal
input wire [1:0]   pingpang_i; //pingpang signal
input wire         dma_trans_valid_i; //transfer valid signal
input wire [255:0] data_i; //source data
//input wire [31:0]  dma_sram_mask_w_i; //data mask

//DEFINIE OUTPUT
//to dma
output wire         finish_o; //transfer finished

//to sram
//bwren
output wire         bwren00_o; //write enable signal
output wire         bwren01_o;
output wire         bwren02_o;
output wire         bwren03_o;
output wire         bwren04_o;
output wire         bwren05_o;
output wire         bwren06_o;
output wire         bwren07_o;
output wire         bwren08_o;
output wire         bwren09_o;
output wire         bwren10_o;
output wire         bwren11_o;
output wire         bwren12_o;
output wire         bwren13_o;
output wire         bwren14_o;
output wire         bwren15_o;
output wire         bwren16_o;
output wire         bwren17_o;
output wire         bwren18_o;
output wire         bwren19_o;
output wire         bwren20_o;
output wire         bwren21_o;
output wire         bwren22_o;
output wire         bwren23_o;
output wire         bwren24_o;
output wire         bwren25_o;
output wire         bwren26_o;
output wire         bwren27_o;
output wire         bwren28_o;
output wire         bwren29_o;
output wire         bwren30_o;
output wire         bwren31_o;

//bwmod
output wire [1:0]   bwmod00_o; //write mode
output wire [1:0]   bwmod01_o;
output wire [1:0]   bwmod02_o;
output wire [1:0]   bwmod03_o;
output wire [1:0]   bwmod04_o;
output wire [1:0]   bwmod05_o;
output wire [1:0]   bwmod06_o;
output wire [1:0]   bwmod07_o;
output wire [1:0]   bwmod08_o;
output wire [1:0]   bwmod09_o;
output wire [1:0]   bwmod10_o;
output wire [1:0]   bwmod11_o;
output wire [1:0]   bwmod12_o;
output wire [1:0]   bwmod13_o;
output wire [1:0]   bwmod14_o;
output wire [1:0]   bwmod15_o;
output wire [1:0]   bwmod16_o;
output wire [1:0]   bwmod17_o;
output wire [1:0]   bwmod18_o;
output wire [1:0]   bwmod19_o;
output wire [1:0]   bwmod20_o;
output wire [1:0]   bwmod21_o;
output wire [1:0]   bwmod22_o;
output wire [1:0]   bwmod23_o;
output wire [1:0]   bwmod24_o;
output wire [1:0]   bwmod25_o;
output wire [1:0]   bwmod26_o;
output wire [1:0]   bwmod27_o;
output wire [1:0]   bwmod28_o;
output wire [1:0]   bwmod29_o;
output wire [1:0]   bwmod30_o;
output wire [1:0]   bwmod31_o;

//bce
output wire         bce00_o; //bank enable signal
output wire         bce01_o;
output wire         bce02_o;
output wire         bce03_o;
output wire         bce04_o;
output wire         bce05_o;
output wire         bce06_o;
output wire         bce07_o;
output wire         bce08_o;
output wire         bce09_o;
output wire         bce10_o;
output wire         bce11_o;
output wire         bce12_o;
output wire         bce13_o;
output wire         bce14_o;
output wire         bce15_o;
output wire         bce16_o;
output wire         bce17_o;
output wire         bce18_o;
output wire         bce19_o;
output wire         bce20_o;
output wire         bce21_o;
output wire         bce22_o;
output wire         bce23_o;
output wire         bce24_o;
output wire         bce25_o;
output wire         bce26_o;
output wire         bce27_o;
output wire         bce28_o;
output wire         bce29_o;
output wire         bce30_o;
output wire         bce31_o;

//bwaddr
output wire [3:0]  bwaddr00_o; //write address
output wire [3:0]  bwaddr01_o;
output wire [3:0]  bwaddr02_o;
output wire [3:0]  bwaddr03_o;
output wire [3:0]  bwaddr04_o;
output wire [3:0]  bwaddr05_o;
output wire [3:0]  bwaddr06_o;
output wire [3:0]  bwaddr07_o;
output wire [3:0]  bwaddr08_o;
output wire [3:0]  bwaddr09_o;
output wire [3:0]  bwaddr10_o;
output wire [3:0]  bwaddr11_o;
output wire [3:0]  bwaddr12_o;
output wire [3:0]  bwaddr13_o;
output wire [3:0]  bwaddr14_o;
output wire [3:0]  bwaddr15_o;
output wire [3:0]  bwaddr16_o;
output wire [3:0]  bwaddr17_o;
output wire [3:0]  bwaddr18_o;
output wire [3:0]  bwaddr19_o;
output wire [3:0]  bwaddr20_o;
output wire [3:0]  bwaddr21_o;
output wire [3:0]  bwaddr22_o;
output wire [3:0]  bwaddr23_o;
output wire [3:0]  bwaddr24_o;
output wire [3:0]  bwaddr25_o;
output wire [3:0]  bwaddr26_o;
output wire [3:0]  bwaddr27_o;
output wire [3:0]  bwaddr28_o;
output wire [3:0]  bwaddr29_o;
output wire [3:0]  bwaddr30_o;
output wire [3:0]  bwaddr31_o;

//bwdata
output wire [31:0] bwdata00_o; //write data
output wire [31:0] bwdata01_o;
output wire [31:0] bwdata02_o;
output wire [31:0] bwdata03_o;
output wire [31:0] bwdata04_o;
output wire [31:0] bwdata05_o;
output wire [31:0] bwdata06_o;
output wire [31:0] bwdata07_o;
output wire [31:0] bwdata08_o;
output wire [31:0] bwdata09_o;
output wire [31:0] bwdata10_o;
output wire [31:0] bwdata11_o;
output wire [31:0] bwdata12_o;
output wire [31:0] bwdata13_o;
output wire [31:0] bwdata14_o;
output wire [31:0] bwdata15_o;
output wire [31:0] bwdata16_o;
output wire [31:0] bwdata17_o;
output wire [31:0] bwdata18_o;
output wire [31:0] bwdata19_o;
output wire [31:0] bwdata20_o;
output wire [31:0] bwdata21_o;
output wire [31:0] bwdata22_o;
output wire [31:0] bwdata23_o;
output wire [31:0] bwdata24_o;
output wire [31:0] bwdata25_o;
output wire [31:0] bwdata26_o;
output wire [31:0] bwdata27_o;
output wire [31:0] bwdata28_o;
output wire [31:0] bwdata29_o;
output wire [31:0] bwdata30_o;
output wire [31:0] bwdata31_o;


//REG
//reg        start_r; //delay of start_i
reg [3:0]  bwaddr; //bwaddr write to sram
//reg [3:0]  bwaddr_r; //delay of bwaddr
//reg        bce_wr;//bce write to sram
//reg        bce_wr_r; //delay of bce_wr
//reg        dma_trans_valid_r; //delay of dma_trans_valid_i 
reg        cnt_input; //select bank to receive the source data

//WIRES
//true mask
/*
wire [31:0] dma_mask0; //instruction for [31:0]
wire [31:0] dma_mask1; // [63:32]
wire [31:0] dma_mask2; // [95:64]
wire [31:0] dma_mask3; // [127:96]
wire [31:0] dma_mask4; // [159:128]
wire [31:0] dma_mask5; // [191:160]
wire [31:0] dma_mask6; // [223:192]
wire [31:0] dma_mask7; // [255:224]
*/

//MAIN CODE //
// **************************************************************

//*********************************** COMBINATORIAL LOGIC    BEGIN **************************************************//

assign finish_o = (bwaddr == END_ADDR) && dma_trans_valid_i;

//choose the working group of bank
always @(*) begin
    case(bwaddr[0])
        1'd0:cnt_input = BANK_GROUP1;  //ping: bank0-7      pang:bank16-23     
        1'd1:cnt_input = BANK_GROUP2;  //ping: bank8-15     pang:bank24-31  
    endcase
end

//sram configue
assign bwren00_o = (pingpang_i == 2'b01) ? dma_trans_valid_i : 1'b0;
assign bwren01_o = (pingpang_i == 2'b01) ? dma_trans_valid_i : 1'b0;
assign bwren02_o = (pingpang_i == 2'b01) ? dma_trans_valid_i : 1'b0;
assign bwren03_o = (pingpang_i == 2'b01) ? dma_trans_valid_i : 1'b0;
assign bwren04_o = (pingpang_i == 2'b01) ? dma_trans_valid_i : 1'b0;
assign bwren05_o = (pingpang_i == 2'b01) ? dma_trans_valid_i : 1'b0;
assign bwren06_o = (pingpang_i == 2'b01) ? dma_trans_valid_i : 1'b0;
assign bwren07_o = (pingpang_i == 2'b01) ? dma_trans_valid_i : 1'b0;
assign bwren08_o = (pingpang_i == 2'b01) ? dma_trans_valid_i : 1'b0;
assign bwren09_o = (pingpang_i == 2'b01) ? dma_trans_valid_i : 1'b0;
assign bwren10_o = (pingpang_i == 2'b01) ? dma_trans_valid_i : 1'b0;
assign bwren11_o = (pingpang_i == 2'b01) ? dma_trans_valid_i : 1'b0;
assign bwren12_o = (pingpang_i == 2'b01) ? dma_trans_valid_i : 1'b0;
assign bwren13_o = (pingpang_i == 2'b01) ? dma_trans_valid_i : 1'b0;
assign bwren14_o = (pingpang_i == 2'b01) ? dma_trans_valid_i : 1'b0;
assign bwren15_o = (pingpang_i == 2'b01) ? dma_trans_valid_i : 1'b0;
assign bwren16_o = (pingpang_i == 2'b10) ? dma_trans_valid_i : 1'b0;
assign bwren17_o = (pingpang_i == 2'b10) ? dma_trans_valid_i : 1'b0;
assign bwren18_o = (pingpang_i == 2'b10) ? dma_trans_valid_i : 1'b0;
assign bwren19_o = (pingpang_i == 2'b10) ? dma_trans_valid_i : 1'b0;
assign bwren20_o = (pingpang_i == 2'b10) ? dma_trans_valid_i : 1'b0;
assign bwren21_o = (pingpang_i == 2'b10) ? dma_trans_valid_i : 1'b0;
assign bwren22_o = (pingpang_i == 2'b10) ? dma_trans_valid_i : 1'b0;
assign bwren23_o = (pingpang_i == 2'b10) ? dma_trans_valid_i : 1'b0;
assign bwren24_o = (pingpang_i == 2'b10) ? dma_trans_valid_i : 1'b0;
assign bwren25_o = (pingpang_i == 2'b10) ? dma_trans_valid_i : 1'b0;
assign bwren26_o = (pingpang_i == 2'b10) ? dma_trans_valid_i : 1'b0;
assign bwren27_o = (pingpang_i == 2'b10) ? dma_trans_valid_i : 1'b0;
assign bwren28_o = (pingpang_i == 2'b10) ? dma_trans_valid_i : 1'b0;
assign bwren29_o = (pingpang_i == 2'b10) ? dma_trans_valid_i : 1'b0;
assign bwren30_o = (pingpang_i == 2'b10) ? dma_trans_valid_i : 1'b0;
assign bwren31_o = (pingpang_i == 2'b10) ? dma_trans_valid_i : 1'b0;


assign bwmod00_o = (pingpang_i == 2'b01) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod01_o = (pingpang_i == 2'b01) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod02_o = (pingpang_i == 2'b01) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod03_o = (pingpang_i == 2'b01) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod04_o = (pingpang_i == 2'b01) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod05_o = (pingpang_i == 2'b01) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod06_o = (pingpang_i == 2'b01) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod07_o = (pingpang_i == 2'b01) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod08_o = (pingpang_i == 2'b01) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod09_o = (pingpang_i == 2'b01) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod10_o = (pingpang_i == 2'b01) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod11_o = (pingpang_i == 2'b01) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod12_o = (pingpang_i == 2'b01) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod13_o = (pingpang_i == 2'b01) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod14_o = (pingpang_i == 2'b01) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod15_o = (pingpang_i == 2'b01) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod16_o = (pingpang_i == 2'b10) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod17_o = (pingpang_i == 2'b10) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod18_o = (pingpang_i == 2'b10) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod19_o = (pingpang_i == 2'b10) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod20_o = (pingpang_i == 2'b10) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod21_o = (pingpang_i == 2'b10) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod22_o = (pingpang_i == 2'b10) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod23_o = (pingpang_i == 2'b10) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod24_o = (pingpang_i == 2'b10) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod25_o = (pingpang_i == 2'b10) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod26_o = (pingpang_i == 2'b10) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod27_o = (pingpang_i == 2'b10) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod28_o = (pingpang_i == 2'b10) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod29_o = (pingpang_i == 2'b10) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod30_o = (pingpang_i == 2'b10) ? {1'b0, dma_trans_valid_i} : 2'b0;
assign bwmod31_o = (pingpang_i == 2'b10) ? {1'b0, dma_trans_valid_i} : 2'b0;


assign bce00_o = (pingpang_i == 2'b01)? (cnt_input == 0) & dma_trans_valid_i : 1'b0;
assign bce01_o = (pingpang_i == 2'b01)? (cnt_input == 0) & dma_trans_valid_i : 1'b0;
assign bce02_o = (pingpang_i == 2'b01)? (cnt_input == 0) & dma_trans_valid_i : 1'b0;
assign bce03_o = (pingpang_i == 2'b01)? (cnt_input == 0) & dma_trans_valid_i : 1'b0;
assign bce04_o = (pingpang_i == 2'b01)? (cnt_input == 0) & dma_trans_valid_i : 1'b0;
assign bce05_o = (pingpang_i == 2'b01)? (cnt_input == 0) & dma_trans_valid_i : 1'b0;
assign bce06_o = (pingpang_i == 2'b01)? (cnt_input == 0) & dma_trans_valid_i : 1'b0;
assign bce07_o = (pingpang_i == 2'b01)? (cnt_input == 0) & dma_trans_valid_i : 1'b0;
assign bce08_o = (pingpang_i == 2'b01)? (cnt_input == 1) & dma_trans_valid_i : 1'b0;
assign bce09_o = (pingpang_i == 2'b01)? (cnt_input == 1) & dma_trans_valid_i : 1'b0;
assign bce10_o = (pingpang_i == 2'b01)? (cnt_input == 1) & dma_trans_valid_i : 1'b0;
assign bce11_o = (pingpang_i == 2'b01)? (cnt_input == 1) & dma_trans_valid_i : 1'b0;
assign bce12_o = (pingpang_i == 2'b01)? (cnt_input == 1) & dma_trans_valid_i : 1'b0;
assign bce13_o = (pingpang_i == 2'b01)? (cnt_input == 1) & dma_trans_valid_i : 1'b0;
assign bce14_o = (pingpang_i == 2'b01)? (cnt_input == 1) & dma_trans_valid_i : 1'b0;
assign bce15_o = (pingpang_i == 2'b01)? (cnt_input == 1) & dma_trans_valid_i : 1'b0;
assign bce16_o = (pingpang_i == 2'b10)? (cnt_input == 0) & dma_trans_valid_i : 1'b0;
assign bce17_o = (pingpang_i == 2'b10)? (cnt_input == 0) & dma_trans_valid_i : 1'b0;
assign bce18_o = (pingpang_i == 2'b10)? (cnt_input == 0) & dma_trans_valid_i : 1'b0;
assign bce19_o = (pingpang_i == 2'b10)? (cnt_input == 0) & dma_trans_valid_i : 1'b0;
assign bce20_o = (pingpang_i == 2'b10)? (cnt_input == 0) & dma_trans_valid_i : 1'b0;
assign bce21_o = (pingpang_i == 2'b10)? (cnt_input == 0) & dma_trans_valid_i : 1'b0;
assign bce22_o = (pingpang_i == 2'b10)? (cnt_input == 0) & dma_trans_valid_i : 1'b0;
assign bce23_o = (pingpang_i == 2'b10)? (cnt_input == 0) & dma_trans_valid_i : 1'b0;
assign bce24_o = (pingpang_i == 2'b10)? (cnt_input == 1) & dma_trans_valid_i : 1'b0;
assign bce25_o = (pingpang_i == 2'b10)? (cnt_input == 1) & dma_trans_valid_i : 1'b0;
assign bce26_o = (pingpang_i == 2'b10)? (cnt_input == 1) & dma_trans_valid_i : 1'b0;
assign bce27_o = (pingpang_i == 2'b10)? (cnt_input == 1) & dma_trans_valid_i : 1'b0;
assign bce28_o = (pingpang_i == 2'b10)? (cnt_input == 1) & dma_trans_valid_i : 1'b0;
assign bce29_o = (pingpang_i == 2'b10)? (cnt_input == 1) & dma_trans_valid_i : 1'b0;
assign bce30_o = (pingpang_i == 2'b10)? (cnt_input == 1) & dma_trans_valid_i : 1'b0;
assign bce31_o = (pingpang_i == 2'b10)? (cnt_input == 1) & dma_trans_valid_i : 1'b0;

assign bwaddr00_o = (pingpang_i == 2'b01)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr01_o = (pingpang_i == 2'b01)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr02_o = (pingpang_i == 2'b01)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr03_o = (pingpang_i == 2'b01)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr04_o = (pingpang_i == 2'b01)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr05_o = (pingpang_i == 2'b01)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr06_o = (pingpang_i == 2'b01)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr07_o = (pingpang_i == 2'b01)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr08_o = (pingpang_i == 2'b01)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr09_o = (pingpang_i == 2'b01)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr10_o = (pingpang_i == 2'b01)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr11_o = (pingpang_i == 2'b01)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr12_o = (pingpang_i == 2'b01)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr13_o = (pingpang_i == 2'b01)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr14_o = (pingpang_i == 2'b01)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr15_o = (pingpang_i == 2'b01)? {1'b0, bwaddr[3:1]} : 4'b0;

assign bwaddr16_o = (pingpang_i == 2'b10)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr17_o = (pingpang_i == 2'b10)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr18_o = (pingpang_i == 2'b10)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr19_o = (pingpang_i == 2'b10)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr20_o = (pingpang_i == 2'b10)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr21_o = (pingpang_i == 2'b10)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr22_o = (pingpang_i == 2'b10)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr23_o = (pingpang_i == 2'b10)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr24_o = (pingpang_i == 2'b10)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr25_o = (pingpang_i == 2'b10)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr26_o = (pingpang_i == 2'b10)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr27_o = (pingpang_i == 2'b10)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr28_o = (pingpang_i == 2'b10)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr29_o = (pingpang_i == 2'b10)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr30_o = (pingpang_i == 2'b10)? {1'b0, bwaddr[3:1]} : 4'b0;
assign bwaddr31_o = (pingpang_i == 2'b10)? {1'b0, bwaddr[3:1]} : 4'b0;

/*
assign dma_mask0 = (dma_sram_mask_w_i[3:0]   == 4'hf)? 32'hffffffff : 32'h00000000;
assign dma_mask1 = (dma_sram_mask_w_i[7:4]   == 4'hf)? 32'hffffffff : 32'h00000000;
assign dma_mask2 = (dma_sram_mask_w_i[11:8]  == 4'hf)? 32'hffffffff : 32'h00000000;
assign dma_mask3 = (dma_sram_mask_w_i[15:12] == 4'hf)? 32'hffffffff : 32'h00000000;
assign dma_mask4 = (dma_sram_mask_w_i[19:16] == 4'hf)? 32'hffffffff : 32'h00000000;
assign dma_mask5 = (dma_sram_mask_w_i[23:20] == 4'hf)? 32'hffffffff : 32'h00000000;
assign dma_mask6 = (dma_sram_mask_w_i[27:24] == 4'hf)? 32'hffffffff : 32'h00000000;
assign dma_mask7 = (dma_sram_mask_w_i[31:28] == 4'hf)? 32'hffffffff : 32'h00000000;
*/

assign bwdata00_o = (pingpang_i == 2'b01)? data_i[31:0]    : 32'b0;
assign bwdata01_o = (pingpang_i == 2'b01)? data_i[63:32]   : 32'b0;  
assign bwdata02_o = (pingpang_i == 2'b01)? data_i[95:64]   : 32'b0;
assign bwdata03_o = (pingpang_i == 2'b01)? data_i[127:96]  : 32'b0;
assign bwdata04_o = (pingpang_i == 2'b01)? data_i[159:128] : 32'b0; 
assign bwdata05_o = (pingpang_i == 2'b01)? data_i[191:160] : 32'b0;
assign bwdata06_o = (pingpang_i == 2'b01)? data_i[223:192] : 32'b0;
assign bwdata07_o = (pingpang_i == 2'b01)? data_i[255:224] : 32'b0;

assign bwdata08_o = (pingpang_i == 2'b01)? data_i[31:0]    : 32'b0;
assign bwdata09_o = (pingpang_i == 2'b01)? data_i[63:32]   : 32'b0;  
assign bwdata10_o = (pingpang_i == 2'b01)? data_i[95:64]   : 32'b0;
assign bwdata11_o = (pingpang_i == 2'b01)? data_i[127:96]  : 32'b0;
assign bwdata12_o = (pingpang_i == 2'b01)? data_i[159:128] : 32'b0; 
assign bwdata13_o = (pingpang_i == 2'b01)? data_i[191:160] : 32'b0;
assign bwdata14_o = (pingpang_i == 2'b01)? data_i[223:192] : 32'b0;
assign bwdata15_o = (pingpang_i == 2'b01)? data_i[255:224] : 32'b0;

assign bwdata16_o = (pingpang_i == 2'b10)? data_i[31:0]    : 32'b0;
assign bwdata17_o = (pingpang_i == 2'b10)? data_i[63:32]   : 32'b0;  
assign bwdata18_o = (pingpang_i == 2'b10)? data_i[95:64]   : 32'b0;
assign bwdata19_o = (pingpang_i == 2'b10)? data_i[127:96]  : 32'b0;
assign bwdata20_o = (pingpang_i == 2'b10)? data_i[159:128] : 32'b0; 
assign bwdata21_o = (pingpang_i == 2'b10)? data_i[191:160] : 32'b0;
assign bwdata22_o = (pingpang_i == 2'b10)? data_i[223:192] : 32'b0;
assign bwdata23_o = (pingpang_i == 2'b10)? data_i[255:224] : 32'b0;

assign bwdata24_o = (pingpang_i == 2'b10)? data_i[31:0]    : 32'b0;
assign bwdata25_o = (pingpang_i == 2'b10)? data_i[63:32]   : 32'b0;  
assign bwdata26_o = (pingpang_i == 2'b10)? data_i[95:64]   : 32'b0;
assign bwdata27_o = (pingpang_i == 2'b10)? data_i[127:96]  : 32'b0;
assign bwdata28_o = (pingpang_i == 2'b10)? data_i[159:128] : 32'b0; 
assign bwdata29_o = (pingpang_i == 2'b10)? data_i[191:160] : 32'b0;
assign bwdata30_o = (pingpang_i == 2'b10)? data_i[223:192] : 32'b0;
assign bwdata31_o = (pingpang_i == 2'b10)? data_i[255:224] : 32'b0;

//*********************************** COMBINATORIAL LOGIC    END **************************************************//

//***********************************  SEQUENTIAL LOGIC    BEGIN **************************************************//

//******************** delay signal ********************//

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        bwaddr <= 4'h0;
    end 
    else if(start_i | finish_o) begin
        bwaddr <= 4'h0;
    end
    else if(dma_trans_valid_i) begin
        bwaddr <= bwaddr + 4'h1;
    end 
end

/*
always @(posedge clk or negedge rst_n) begin
    if(~rst_n) begin
        finish_o <= 1'b0;
    end 
    else if((bwaddr == END_ADDR) && dma_trans_valid_i) begin
        finish_o <= 1'b1;
    end 
    else if(start_i) begin
        finish_o <= 1'b0;
    end 
    else if(finish_o) begin
        finish_o <= 1'b0;
    end
end
*/

//***********************************  SEQUENTIAL LOGIC    END **************************************************//

// ************************************************************** //

endmodule
