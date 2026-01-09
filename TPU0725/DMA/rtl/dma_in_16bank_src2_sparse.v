`timescale 1ns / 1ps

module dma_in_16bank_src2_sparse(
    clk,
    rst_n,
    //INPUT
    // en_i,
    start_i,
    // dma_busy_i,
    pingpang_i,
    dma_trans_valid_i,
    data_i,
    //dma_sram_mask_w_i,
    array_i,
    mask_i,
    
    //OUTPUT
    finish_o,
    bwaddr,
    // port_ready_o,
    // ack_wr_o,

    //bwmod
    bwmod00_o,
    bwmod01_o,
    bwmod02_o,
    bwmod03_o,
    bwmod04_o,
    bwmod05_o,
    bwmod06_o,
    bwmod07_o,

    //bwren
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



//DEFINE INPUT
input wire         clk; //clock signal
input wire         rst_n; //reset, active low
//from dma
// input wire         en_i; //global enable signal
input wire         start_i; //start signal
// input wire         dma_busy_i; //dma busy signal
input wire [1:0]   pingpang_i; //pingpang signal
input wire         dma_trans_valid_i; //transfer valid signal
input wire [255:0] data_i; //source data
//input wire [31:0]  dma_sram_mask_w_i; //data mask_i
input wire [1:0]   array_i;
input wire [15:0]  mask_i;

//DEFINIE OUTPUT
//to dma
output wire         finish_o; //transfer finished
// output reg          port_ready_o; //port is ready
// output reg          ack_wr_o; //acknowledge of data_i

//to sram
//bwmod
output wire [1:0]  bwmod00_o; //sram configure signal
output wire [1:0]  bwmod01_o;
output wire [1:0]  bwmod02_o;
output wire [1:0]  bwmod03_o;
output wire [1:0]  bwmod04_o;
output wire [1:0]  bwmod05_o;
output wire [1:0]  bwmod06_o;
output wire [1:0]  bwmod07_o;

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
output wire [63:0] bwdata00_o; //write data
output wire [63:0] bwdata01_o;
output wire [63:0] bwdata02_o;
output wire [63:0] bwdata03_o;
output wire [63:0] bwdata04_o;
output wire [63:0] bwdata05_o;
output wire [63:0] bwdata06_o;
output wire [63:0] bwdata07_o;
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
//reg        dma_busy_r; //delay of dma_busy_i
output reg [3:0]  bwaddr; //bwaddr write to sram
//reg [3:0]  bwaddr_r; //delay of bwaddr
//reg        dma_trans_valid_r; //delay of dma_trans_valid_i 

//WIRES
reg [3:0]  end_addr;

reg [2:0]  addr00; //write address
reg [2:0]  addr01;
reg [2:0]  addr02;
reg [2:0]  addr03;
reg [2:0]  addr04;
reg [2:0]  addr05;
reg [2:0]  addr06;
reg [2:0]  addr07;
reg [2:0]  addr08;
reg [2:0]  addr09;
reg [2:0]  addr10;
reg [2:0]  addr11;
reg [2:0]  addr12;
reg [2:0]  addr13;
reg [2:0]  addr14;
reg [2:0]  addr15;

//true mask_i
/*
wire [31:0] dma_mask0; // [31:0]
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

assign finish_o = (bwaddr == end_addr) && dma_trans_valid_i;

always @(*) begin
    if(array_i == 2'b10) begin
        end_addr = 4'h7;
    end else begin
        end_addr = 4'hf;
    end
end
//sram configue
assign bwmod00_o = (array_i == 2'b10) ? ((mask_i[0] & mask_i[8] ) ? {dma_trans_valid_i, 1'b0} : {1'b0, dma_trans_valid_i}) : {1'b0, dma_trans_valid_i};
assign bwmod01_o = (array_i == 2'b10) ? ((mask_i[1] & mask_i[9] ) ? {dma_trans_valid_i, 1'b0} : {1'b0, dma_trans_valid_i}) : {1'b0, dma_trans_valid_i};
assign bwmod02_o = (array_i == 2'b10) ? ((mask_i[2] & mask_i[10]) ? {dma_trans_valid_i, 1'b0} : {1'b0, dma_trans_valid_i}) : {1'b0, dma_trans_valid_i};
assign bwmod03_o = (array_i == 2'b10) ? ((mask_i[3] & mask_i[11]) ? {dma_trans_valid_i, 1'b0} : {1'b0, dma_trans_valid_i}) : {1'b0, dma_trans_valid_i};
assign bwmod04_o = (array_i == 2'b10) ? ((mask_i[4] & mask_i[12]) ? {dma_trans_valid_i, 1'b0} : {1'b0, dma_trans_valid_i}) : {1'b0, dma_trans_valid_i};
assign bwmod05_o = (array_i == 2'b10) ? ((mask_i[5] & mask_i[13]) ? {dma_trans_valid_i, 1'b0} : {1'b0, dma_trans_valid_i}) : {1'b0, dma_trans_valid_i};
assign bwmod06_o = (array_i == 2'b10) ? ((mask_i[6] & mask_i[14]) ? {dma_trans_valid_i, 1'b0} : {1'b0, dma_trans_valid_i}) : {1'b0, dma_trans_valid_i};
assign bwmod07_o = (array_i == 2'b10) ? ((mask_i[7] & mask_i[15]) ? {dma_trans_valid_i, 1'b0} : {1'b0, dma_trans_valid_i}) : {1'b0, dma_trans_valid_i};

assign bwren00_o = (pingpang_i == 2'b01)? (mask_i[0] ? dma_trans_valid_i : ((array_i == 2'b10) ? (mask_i[8]  ? dma_trans_valid_i : 1'b0) : 1'b0)) : 1'b0;
assign bwren01_o = (pingpang_i == 2'b01)? (mask_i[1] ? dma_trans_valid_i : ((array_i == 2'b10) ? (mask_i[9]  ? dma_trans_valid_i : 1'b0) : 1'b0)) : 1'b0;
assign bwren02_o = (pingpang_i == 2'b01)? (mask_i[2] ? dma_trans_valid_i : ((array_i == 2'b10) ? (mask_i[10] ? dma_trans_valid_i : 1'b0) : 1'b0)) : 1'b0;
assign bwren03_o = (pingpang_i == 2'b01)? (mask_i[3] ? dma_trans_valid_i : ((array_i == 2'b10) ? (mask_i[11] ? dma_trans_valid_i : 1'b0) : 1'b0)) : 1'b0;
assign bwren04_o = (pingpang_i == 2'b01)? (mask_i[4] ? dma_trans_valid_i : ((array_i == 2'b10) ? (mask_i[12] ? dma_trans_valid_i : 1'b0) : 1'b0)) : 1'b0;
assign bwren05_o = (pingpang_i == 2'b01)? (mask_i[5] ? dma_trans_valid_i : ((array_i == 2'b10) ? (mask_i[13] ? dma_trans_valid_i : 1'b0) : 1'b0)) : 1'b0;
assign bwren06_o = (pingpang_i == 2'b01)? (mask_i[6] ? dma_trans_valid_i : ((array_i == 2'b10) ? (mask_i[14] ? dma_trans_valid_i : 1'b0) : 1'b0)) : 1'b0;
assign bwren07_o = (pingpang_i == 2'b01)? (mask_i[7] ? dma_trans_valid_i : ((array_i == 2'b10) ? (mask_i[15] ? dma_trans_valid_i : 1'b0) : 1'b0)) : 1'b0;
assign bwren08_o = (pingpang_i == 2'b01)? ((array_i == 2'b10) ? 1'b0 : (mask_i[8]  ? dma_trans_valid_i : 1'b0)) : 1'b0;
assign bwren09_o = (pingpang_i == 2'b01)? ((array_i == 2'b10) ? 1'b0 : (mask_i[9]  ? dma_trans_valid_i : 1'b0)) : 1'b0;
assign bwren10_o = (pingpang_i == 2'b01)? ((array_i == 2'b10) ? 1'b0 : (mask_i[10] ? dma_trans_valid_i : 1'b0)) : 1'b0;
assign bwren11_o = (pingpang_i == 2'b01)? ((array_i == 2'b10) ? 1'b0 : (mask_i[11] ? dma_trans_valid_i : 1'b0)) : 1'b0;
assign bwren12_o = (pingpang_i == 2'b01)? ((array_i == 2'b10) ? 1'b0 : (mask_i[12] ? dma_trans_valid_i : 1'b0)) : 1'b0;
assign bwren13_o = (pingpang_i == 2'b01)? ((array_i == 2'b10) ? 1'b0 : (mask_i[13] ? dma_trans_valid_i : 1'b0)) : 1'b0;
assign bwren14_o = (pingpang_i == 2'b01)? ((array_i == 2'b10) ? 1'b0 : (mask_i[14] ? dma_trans_valid_i : 1'b0)) : 1'b0;
assign bwren15_o = (pingpang_i == 2'b01)? ((array_i == 2'b10) ? 1'b0 : (mask_i[15] ? dma_trans_valid_i : 1'b0)) : 1'b0;

assign bwren16_o = (pingpang_i == 2'b10)? (mask_i[0]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bwren17_o = (pingpang_i == 2'b10)? (mask_i[1]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bwren18_o = (pingpang_i == 2'b10)? (mask_i[2]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bwren19_o = (pingpang_i == 2'b10)? (mask_i[3]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bwren20_o = (pingpang_i == 2'b10)? (mask_i[4]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bwren21_o = (pingpang_i == 2'b10)? (mask_i[5]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bwren22_o = (pingpang_i == 2'b10)? (mask_i[6]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bwren23_o = (pingpang_i == 2'b10)? (mask_i[7]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bwren24_o = (pingpang_i == 2'b10)? (mask_i[8]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bwren25_o = (pingpang_i == 2'b10)? (mask_i[9]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bwren26_o = (pingpang_i == 2'b10)? (mask_i[10] ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bwren27_o = (pingpang_i == 2'b10)? (mask_i[11] ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bwren28_o = (pingpang_i == 2'b10)? (mask_i[12] ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bwren29_o = (pingpang_i == 2'b10)? (mask_i[13] ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bwren30_o = (pingpang_i == 2'b10)? (mask_i[14] ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bwren31_o = (pingpang_i == 2'b10)? (mask_i[15] ? dma_trans_valid_i : 1'b0) : 1'b0;



assign bce00_o = (pingpang_i == 2'b01)? (mask_i[0] ? dma_trans_valid_i : ((array_i == 2'b10) ? (mask_i[8]  ? dma_trans_valid_i : 1'b0) : 1'b0)) : 1'b0;
assign bce01_o = (pingpang_i == 2'b01)? (mask_i[1] ? dma_trans_valid_i : ((array_i == 2'b10) ? (mask_i[9]  ? dma_trans_valid_i : 1'b0) : 1'b0)) : 1'b0;
assign bce02_o = (pingpang_i == 2'b01)? (mask_i[2] ? dma_trans_valid_i : ((array_i == 2'b10) ? (mask_i[10] ? dma_trans_valid_i : 1'b0) : 1'b0)) : 1'b0;
assign bce03_o = (pingpang_i == 2'b01)? (mask_i[3] ? dma_trans_valid_i : ((array_i == 2'b10) ? (mask_i[11] ? dma_trans_valid_i : 1'b0) : 1'b0)) : 1'b0;
assign bce04_o = (pingpang_i == 2'b01)? (mask_i[4] ? dma_trans_valid_i : ((array_i == 2'b10) ? (mask_i[12] ? dma_trans_valid_i : 1'b0) : 1'b0)) : 1'b0;
assign bce05_o = (pingpang_i == 2'b01)? (mask_i[5] ? dma_trans_valid_i : ((array_i == 2'b10) ? (mask_i[13] ? dma_trans_valid_i : 1'b0) : 1'b0)) : 1'b0;
assign bce06_o = (pingpang_i == 2'b01)? (mask_i[6] ? dma_trans_valid_i : ((array_i == 2'b10) ? (mask_i[14] ? dma_trans_valid_i : 1'b0) : 1'b0)) : 1'b0;
assign bce07_o = (pingpang_i == 2'b01)? (mask_i[7] ? dma_trans_valid_i : ((array_i == 2'b10) ? (mask_i[15] ? dma_trans_valid_i : 1'b0) : 1'b0)) : 1'b0;
assign bce08_o = (pingpang_i == 2'b01)? ((array_i == 2'b10) ? 1'b0 : (mask_i[8]  ? dma_trans_valid_i : 1'b0)) : 1'b0;
assign bce09_o = (pingpang_i == 2'b01)? ((array_i == 2'b10) ? 1'b0 : (mask_i[9]  ? dma_trans_valid_i : 1'b0)) : 1'b0;
assign bce10_o = (pingpang_i == 2'b01)? ((array_i == 2'b10) ? 1'b0 : (mask_i[10] ? dma_trans_valid_i : 1'b0)) : 1'b0;
assign bce11_o = (pingpang_i == 2'b01)? ((array_i == 2'b10) ? 1'b0 : (mask_i[11] ? dma_trans_valid_i : 1'b0)) : 1'b0;
assign bce12_o = (pingpang_i == 2'b01)? ((array_i == 2'b10) ? 1'b0 : (mask_i[12] ? dma_trans_valid_i : 1'b0)) : 1'b0;
assign bce13_o = (pingpang_i == 2'b01)? ((array_i == 2'b10) ? 1'b0 : (mask_i[13] ? dma_trans_valid_i : 1'b0)) : 1'b0;
assign bce14_o = (pingpang_i == 2'b01)? ((array_i == 2'b10) ? 1'b0 : (mask_i[14] ? dma_trans_valid_i : 1'b0)) : 1'b0;
assign bce15_o = (pingpang_i == 2'b01)? ((array_i == 2'b10) ? 1'b0 : (mask_i[15] ? dma_trans_valid_i : 1'b0)) : 1'b0;

assign bce16_o = (pingpang_i == 2'b10)? (mask_i[0]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bce17_o = (pingpang_i == 2'b10)? (mask_i[1]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bce18_o = (pingpang_i == 2'b10)? (mask_i[2]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bce19_o = (pingpang_i == 2'b10)? (mask_i[3]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bce20_o = (pingpang_i == 2'b10)? (mask_i[4]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bce21_o = (pingpang_i == 2'b10)? (mask_i[5]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bce22_o = (pingpang_i == 2'b10)? (mask_i[6]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bce23_o = (pingpang_i == 2'b10)? (mask_i[7]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bce24_o = (pingpang_i == 2'b10)? (mask_i[8]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bce25_o = (pingpang_i == 2'b10)? (mask_i[9]  ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bce26_o = (pingpang_i == 2'b10)? (mask_i[10] ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bce27_o = (pingpang_i == 2'b10)? (mask_i[11] ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bce28_o = (pingpang_i == 2'b10)? (mask_i[12] ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bce29_o = (pingpang_i == 2'b10)? (mask_i[13] ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bce30_o = (pingpang_i == 2'b10)? (mask_i[14] ? dma_trans_valid_i : 1'b0) : 1'b0;
assign bce31_o = (pingpang_i == 2'b10)? (mask_i[15] ? dma_trans_valid_i : 1'b0) : 1'b0;

assign bwaddr00_o = (pingpang_i == 2'b01)? ((array_i == 2'd2) &&  mask_i[0] && mask_i[8] ) ? {2'b0, addr00[2:1]} : {1'b0, addr00} : 4'b0;
assign bwaddr01_o = (pingpang_i == 2'b01)? ((array_i == 2'd2) &&  mask_i[1] && mask_i[9] ) ? {2'b0, addr01[2:1]} : {1'b0, addr01} : 4'b0;
assign bwaddr02_o = (pingpang_i == 2'b01)? ((array_i == 2'd2) &&  mask_i[2] && mask_i[10]) ? {2'b0, addr02[2:1]} : {1'b0, addr02} : 4'b0;
assign bwaddr03_o = (pingpang_i == 2'b01)? ((array_i == 2'd2) &&  mask_i[3] && mask_i[11]) ? {2'b0, addr03[2:1]} : {1'b0, addr03} : 4'b0;
assign bwaddr04_o = (pingpang_i == 2'b01)? ((array_i == 2'd2) &&  mask_i[4] && mask_i[12]) ? {2'b0, addr04[2:1]} : {1'b0, addr04} : 4'b0;
assign bwaddr05_o = (pingpang_i == 2'b01)? ((array_i == 2'd2) &&  mask_i[5] && mask_i[13]) ? {2'b0, addr05[2:1]} : {1'b0, addr05} : 4'b0;
assign bwaddr06_o = (pingpang_i == 2'b01)? ((array_i == 2'd2) &&  mask_i[6] && mask_i[14]) ? {2'b0, addr06[2:1]} : {1'b0, addr06} : 4'b0;
assign bwaddr07_o = (pingpang_i == 2'b01)? ((array_i == 2'd2) &&  mask_i[7] && mask_i[15]) ? {2'b0, addr07[2:1]} : {1'b0, addr07} : 4'b0;
assign bwaddr08_o = (pingpang_i == 2'b01)? {1'b0, addr08} : 4'b0;
assign bwaddr09_o = (pingpang_i == 2'b01)? {1'b0, addr09} : 4'b0;
assign bwaddr10_o = (pingpang_i == 2'b01)? {1'b0, addr10} : 4'b0;
assign bwaddr11_o = (pingpang_i == 2'b01)? {1'b0, addr11} : 4'b0;
assign bwaddr12_o = (pingpang_i == 2'b01)? {1'b0, addr12} : 4'b0;
assign bwaddr13_o = (pingpang_i == 2'b01)? {1'b0, addr13} : 4'b0;
assign bwaddr14_o = (pingpang_i == 2'b01)? {1'b0, addr14} : 4'b0;
assign bwaddr15_o = (pingpang_i == 2'b01)? {1'b0, addr15} : 4'b0;

assign bwaddr16_o = (pingpang_i == 2'b10)? {1'b0, addr00} : 4'b0;
assign bwaddr17_o = (pingpang_i == 2'b10)? {1'b0, addr01} : 4'b0;
assign bwaddr18_o = (pingpang_i == 2'b10)? {1'b0, addr02} : 4'b0;
assign bwaddr19_o = (pingpang_i == 2'b10)? {1'b0, addr03} : 4'b0;
assign bwaddr20_o = (pingpang_i == 2'b10)? {1'b0, addr04} : 4'b0;
assign bwaddr21_o = (pingpang_i == 2'b10)? {1'b0, addr05} : 4'b0;
assign bwaddr22_o = (pingpang_i == 2'b10)? {1'b0, addr06} : 4'b0;
assign bwaddr23_o = (pingpang_i == 2'b10)? {1'b0, addr07} : 4'b0;
assign bwaddr24_o = (pingpang_i == 2'b10)? {1'b0, addr08} : 4'b0;
assign bwaddr25_o = (pingpang_i == 2'b10)? {1'b0, addr09} : 4'b0;
assign bwaddr26_o = (pingpang_i == 2'b10)? {1'b0, addr10} : 4'b0;
assign bwaddr27_o = (pingpang_i == 2'b10)? {1'b0, addr11} : 4'b0;
assign bwaddr28_o = (pingpang_i == 2'b10)? {1'b0, addr12} : 4'b0;
assign bwaddr29_o = (pingpang_i == 2'b10)? {1'b0, addr13} : 4'b0;
assign bwaddr30_o = (pingpang_i == 2'b10)? {1'b0, addr14} : 4'b0;
assign bwaddr31_o = (pingpang_i == 2'b10)? {1'b0, addr15} : 4'b0;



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

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        addr00 <= 3'b0;
        addr01 <= 3'b0;
        addr02 <= 3'b0;
        addr03 <= 3'b0;
        addr04 <= 3'b0;
        addr05 <= 3'b0;
        addr06 <= 3'b0;
        addr07 <= 3'b0;
        addr08 <= 3'b0;
        addr09 <= 3'b0;
        addr10 <= 3'b0;
        addr11 <= 3'b0;
        addr12 <= 3'b0;
        addr13 <= 3'b0;
        addr14 <= 3'b0;
        addr15 <= 3'b0;
    end 
    else if(start_i | finish_o) begin
        addr00 <= 3'b0;
        addr01 <= 3'b0;
        addr02 <= 3'b0;
        addr03 <= 3'b0;
        addr04 <= 3'b0;
        addr05 <= 3'b0;
        addr06 <= 3'b0;
        addr07 <= 3'b0;
        addr08 <= 3'b0;
        addr09 <= 3'b0;
        addr10 <= 3'b0;
        addr11 <= 3'b0;
        addr12 <= 3'b0;
        addr13 <= 3'b0;
        addr14 <= 3'b0;
        addr15 <= 3'b0;
    end
    else if(dma_trans_valid_i) begin
        if(array_i == 2'b10) begin
            addr00 <= mask_i[0]  ? (mask_i[8]  ? (addr00 + 3'd2) : (addr00 + 3'd1)) : (mask_i[8]  ? (addr00 + 3'd1) : addr00);
            addr01 <= mask_i[1]  ? (mask_i[9]  ? (addr01 + 3'd2) : (addr01 + 3'd1)) : (mask_i[9]  ? (addr01 + 3'd1) : addr01);
            addr02 <= mask_i[2]  ? (mask_i[10] ? (addr02 + 3'd2) : (addr02 + 3'd1)) : (mask_i[10] ? (addr02 + 3'd1) : addr02);
            addr03 <= mask_i[3]  ? (mask_i[11] ? (addr03 + 3'd2) : (addr03 + 3'd1)) : (mask_i[11] ? (addr03 + 3'd1) : addr03);
            addr04 <= mask_i[4]  ? (mask_i[12] ? (addr04 + 3'd2) : (addr04 + 3'd1)) : (mask_i[12] ? (addr04 + 3'd1) : addr04);
            addr05 <= mask_i[5]  ? (mask_i[13] ? (addr05 + 3'd2) : (addr05 + 3'd1)) : (mask_i[13] ? (addr05 + 3'd1) : addr05);
            addr06 <= mask_i[6]  ? (mask_i[14] ? (addr06 + 3'd2) : (addr06 + 3'd1)) : (mask_i[14] ? (addr06 + 3'd1) : addr06);
            addr07 <= mask_i[7]  ? (mask_i[15] ? (addr07 + 3'd2) : (addr07 + 3'd1)) : (mask_i[15] ? (addr07 + 3'd1) : addr07);
        end else begin
            addr00 <= mask_i[0]  ? (addr00 + 3'd1) : addr00;
            addr01 <= mask_i[1]  ? (addr01 + 3'd1) : addr01;
            addr02 <= mask_i[2]  ? (addr02 + 3'd1) : addr02;
            addr03 <= mask_i[3]  ? (addr03 + 3'd1) : addr03;
            addr04 <= mask_i[4]  ? (addr04 + 3'd1) : addr04;
            addr05 <= mask_i[5]  ? (addr05 + 3'd1) : addr05;
            addr06 <= mask_i[6]  ? (addr06 + 3'd1) : addr06;
            addr07 <= mask_i[7]  ? (addr07 + 3'd1) : addr07;
            addr08 <= mask_i[8]  ? (addr08 + 3'd1) : addr08;
            addr09 <= mask_i[9]  ? (addr09 + 3'd1) : addr09;
            addr10 <= mask_i[10] ? (addr10 + 3'd1) : addr10;
            addr11 <= mask_i[11] ? (addr11 + 3'd1) : addr11;
            addr12 <= mask_i[12] ? (addr12 + 3'd1) : addr12;
            addr13 <= mask_i[13] ? (addr13 + 3'd1) : addr13;
            addr14 <= mask_i[14] ? (addr14 + 3'd1) : addr14;
            addr15 <= mask_i[15] ? (addr15 + 3'd1) : addr15;
        end
    end 
end

bwdata_comb u_bwdata_comb (
    .clk              (clk),
    .rst_n            (rst_n),
    .dma_trans_valid_i(dma_trans_valid_i),
    .pingpang_i       (pingpang_i),
    .array_i          (array_i),
    .data_i           (data_i),
    .mask_i           (mask_i),

    .bwdata00_o       (bwdata00_o),
    .bwdata01_o       (bwdata01_o),
    .bwdata02_o       (bwdata02_o),
    .bwdata03_o       (bwdata03_o),
    .bwdata04_o       (bwdata04_o),
    .bwdata05_o       (bwdata05_o),
    .bwdata06_o       (bwdata06_o),
    .bwdata07_o       (bwdata07_o),
    .bwdata08_o       (bwdata08_o),
    .bwdata09_o       (bwdata09_o),
    .bwdata10_o       (bwdata10_o),
    .bwdata11_o       (bwdata11_o),
    .bwdata12_o       (bwdata12_o),
    .bwdata13_o       (bwdata13_o),
    .bwdata14_o       (bwdata14_o),
    .bwdata15_o       (bwdata15_o),
    .bwdata16_o       (bwdata16_o),
    .bwdata17_o       (bwdata17_o),
    .bwdata18_o       (bwdata18_o),
    .bwdata19_o       (bwdata19_o),
    .bwdata20_o       (bwdata20_o),
    .bwdata21_o       (bwdata21_o),
    .bwdata22_o       (bwdata22_o),
    .bwdata23_o       (bwdata23_o),
    .bwdata24_o       (bwdata24_o),
    .bwdata25_o       (bwdata25_o),
    .bwdata26_o       (bwdata26_o),
    .bwdata27_o       (bwdata27_o),
    .bwdata28_o       (bwdata28_o),
    .bwdata29_o       (bwdata29_o),
    .bwdata30_o       (bwdata30_o),
    .bwdata31_o       (bwdata31_o)
);

/*
always @(posedge clk or negedge rst_n) begin
    if(~rst_n) begin
        finish_o <= 1'b0;
    end 
    else if((bwaddr == end_addr) && dma_trans_valid_i) begin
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
