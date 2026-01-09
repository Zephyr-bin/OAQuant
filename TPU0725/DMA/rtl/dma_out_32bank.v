`timescale 1ns / 1ps


module dma_out_32bank(
    clk,
    rst_n,
    //INPUT
    en_i,
    start_i,
    // dma_busy_i,
    pingpang_i,
    prec_i,
    array_i,
    res_trans_cnt_i,
    // dma_trans_valid_i, 
    
    brvalid00_i,  
    brvalid08_i,
    brvalid16_i,  
    brvalid24_i,
        
    brdata00_i, 
    brdata01_i, 
    brdata02_i, 
    brdata03_i, 
    brdata04_i, 
    brdata05_i, 
    brdata06_i, 
    brdata07_i, 
    brdata08_i, 
    brdata09_i, 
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
    
    //OUTPUT
    // port_ready_o,
    fifo_en_o,
    finish_o,
    // ack_rd_o,
    data_o,
    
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
    
    braddr00_o,
    braddr01_o,
    braddr02_o,
    braddr03_o,
    braddr04_o,
    braddr05_o,
    braddr06_o,
    braddr07_o,
    braddr08_o,
    braddr09_o,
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
    braddr31_o
);

//DEFINE PARAMETER

//DEFINE INPUT    
input wire         clk; //clock signal
input wire         rst_n; //reset, active low
//from
input wire         en_i; //global enable signal
input wire         start_i; //start signal
// input wire         dma_busy_i; //dma busy signal
input wire [1:0]   pingpang_i; //pingpang signal
input wire [1:0]   prec_i; //prec signal
input wire [1:0]   array_i; //array signal
input wire [2:0]   res_trans_cnt_i; 
// input wire         dma_trans_valid_i;  //transfer valid signal

//from sram
input wire         brvalid00_i; //read data valid signal
input wire         brvalid08_i; 
input wire         brvalid16_i; 
input wire         brvalid24_i; 
    
input wire [31:0] brdata00_i; //read data
input wire [31:0] brdata01_i; 
input wire [31:0] brdata02_i; 
input wire [31:0] brdata03_i; 
input wire [31:0] brdata04_i; 
input wire [31:0] brdata05_i; 
input wire [31:0] brdata06_i; 
input wire [31:0] brdata07_i; 
input wire [31:0] brdata08_i; 
input wire [31:0] brdata09_i; 
input wire [31:0] brdata10_i; 
input wire [31:0] brdata11_i; 
input wire [31:0] brdata12_i; 
input wire [31:0] brdata13_i; 
input wire [31:0] brdata14_i; 
input wire [31:0] brdata15_i; 
input wire [31:0] brdata16_i; 
input wire [31:0] brdata17_i; 
input wire [31:0] brdata18_i; 
input wire [31:0] brdata19_i; 
input wire [31:0] brdata20_i; 
input wire [31:0] brdata21_i; 
input wire [31:0] brdata22_i; 
input wire [31:0] brdata23_i; 
input wire [31:0] brdata24_i; 
input wire [31:0] brdata25_i; 
input wire [31:0] brdata26_i; 
input wire [31:0] brdata27_i; 
input wire [31:0] brdata28_i; 
input wire [31:0] brdata29_i; 
input wire [31:0] brdata30_i; 
input wire [31:0] brdata31_i; 

//DEFINE OUTPUT
//to dma
// output reg           port_ready_o; //port is ready
output reg           finish_o; //transfer finished
output reg           fifo_en_o;
// output wire          ack_rd_o;  //acknowledge of data_o
output reg   [255:0] data_o; //result data
//to sram
output wire bwren00_o; //read enable signal
output wire bwren01_o;
output wire bwren02_o;
output wire bwren03_o;
output wire bwren04_o;
output wire bwren05_o;
output wire bwren06_o;
output wire bwren07_o;
output wire bwren08_o;
output wire bwren09_o;
output wire bwren10_o;
output wire bwren11_o;
output wire bwren12_o;
output wire bwren13_o;
output wire bwren14_o;
output wire bwren15_o;
output wire bwren16_o;
output wire bwren17_o;
output wire bwren18_o;
output wire bwren19_o;
output wire bwren20_o;
output wire bwren21_o;
output wire bwren22_o;
output wire bwren23_o;
output wire bwren24_o;
output wire bwren25_o;
output wire bwren26_o;
output wire bwren27_o;
output wire bwren28_o;
output wire bwren29_o;
output wire bwren30_o;
output wire bwren31_o;

output wire          bce00_o; //bank enable signal
output wire          bce01_o;
output wire          bce02_o;
output wire          bce03_o;
output wire          bce04_o;
output wire          bce05_o;
output wire          bce06_o;
output wire          bce07_o;
output wire          bce08_o;
output wire          bce09_o;
output wire          bce10_o;
output wire          bce11_o;
output wire          bce12_o;
output wire          bce13_o;
output wire          bce14_o;
output wire          bce15_o;
output wire          bce16_o;
output wire          bce17_o;
output wire          bce18_o;
output wire          bce19_o;
output wire          bce20_o;
output wire          bce21_o;
output wire          bce22_o;
output wire          bce23_o;
output wire          bce24_o;
output wire          bce25_o;
output wire          bce26_o;
output wire          bce27_o;
output wire          bce28_o;
output wire          bce29_o;
output wire          bce30_o;
output wire          bce31_o;

output wire  [3:0]  braddr00_o; //read address
output wire  [3:0]  braddr01_o;
output wire  [3:0]  braddr02_o;
output wire  [3:0]  braddr03_o;
output wire  [3:0]  braddr04_o;
output wire  [3:0]  braddr05_o;
output wire  [3:0]  braddr06_o;
output wire  [3:0]  braddr07_o;
output wire  [3:0]  braddr08_o;
output wire  [3:0]  braddr09_o;
output wire  [3:0]  braddr10_o;
output wire  [3:0]  braddr11_o;
output wire  [3:0]  braddr12_o;
output wire  [3:0]  braddr13_o;
output wire  [3:0]  braddr14_o;
output wire  [3:0]  braddr15_o;
output wire  [3:0]  braddr16_o;
output wire  [3:0]  braddr17_o;
output wire  [3:0]  braddr18_o;
output wire  [3:0]  braddr19_o;
output wire  [3:0]  braddr20_o;
output wire  [3:0]  braddr21_o;
output wire  [3:0]  braddr22_o;
output wire  [3:0]  braddr23_o;
output wire  [3:0]  braddr24_o;
output wire  [3:0]  braddr25_o;
output wire  [3:0]  braddr26_o;
output wire  [3:0]  braddr27_o;
output wire  [3:0]  braddr28_o;
output wire  [3:0]  braddr29_o;
output wire  [3:0]  braddr30_o;
output wire  [3:0]  braddr31_o;

//REG
reg        start_r; //delay of start_i
reg        en_r1; //delay of en_read
reg        en_r2;
reg        en_r3;
reg [4:0]  braddr; //read address
reg [4:0]  braddr_r; //delay of braddr
reg [4:0]  braddr_r2;
reg [4:0]  braddr_r3;
reg        bce_rd; //bce write to sram
reg [4:0]  end_addr; //end address of sram
reg        bce_ff1;
reg        bce_ff2; //bce_ff1 delay 1 cycle
reg        bce_ff3; //bce_ff2 delay 1 cycle

//WIRES
wire brvalid_en; //enable signal of transfering brdata arrived at the current cycle from sram to dma 

//MAIN CODE //
// **************************************************************  

//*********************************** COMBINATORIAL LOGIC    BEGIN **************************************************//
always @(*) begin
    if(!rst_n) begin
        end_addr = 5'd0;
    end else begin
        if((prec_i == 2'b01) && ((array_i == 2'd0) || (array_i == 2'd1))) begin
            end_addr = 5'd15;
        end else if((prec_i == 2'd0) || ((prec_i == 2'd1) && (array_i == 2'd2))) begin
            end_addr = 5'd7;
        end else begin
            end_addr = 5'd31;
        end
    end
end

assign brvalid_en = (brvalid00_i | brvalid08_i | brvalid16_i | brvalid24_i); //related to the latency of sram

assign bwren00_o = 1'b0;
assign bwren01_o = 1'b0;
assign bwren02_o = 1'b0;
assign bwren03_o = 1'b0;
assign bwren04_o = 1'b0;
assign bwren05_o = 1'b0;
assign bwren06_o = 1'b0;
assign bwren07_o = 1'b0;
assign bwren08_o = 1'b0; 
assign bwren09_o = 1'b0; 
assign bwren10_o = 1'b0; 
assign bwren11_o = 1'b0; 
assign bwren12_o = 1'b0; 
assign bwren13_o = 1'b0; 
assign bwren14_o = 1'b0; 
assign bwren15_o = 1'b0; 
assign bwren16_o = 1'b0;
assign bwren17_o = 1'b0;
assign bwren18_o = 1'b0;
assign bwren19_o = 1'b0;
assign bwren20_o = 1'b0;
assign bwren21_o = 1'b0;
assign bwren22_o = 1'b0;
assign bwren23_o = 1'b0;
assign bwren24_o = 1'b0; 
assign bwren25_o = 1'b0; 
assign bwren26_o = 1'b0; 
assign bwren27_o = 1'b0; 
assign bwren28_o = 1'b0; 
assign bwren29_o = 1'b0; 
assign bwren30_o = 1'b0; 
assign bwren31_o = 1'b0;

assign bce00_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd1) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 1'b0 : en_i && bce_rd) : ((braddr[4] ? 1'b0 : (braddr[0] ? 1'b0 : en_i && bce_rd))))) : 1'b0;
assign bce01_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd1) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 1'b0 : en_i && bce_rd) : ((braddr[4] ? 1'b0 : (braddr[0] ? 1'b0 : en_i && bce_rd))))) : 1'b0;
assign bce02_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd1) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 1'b0 : en_i && bce_rd) : ((braddr[4] ? 1'b0 : (braddr[0] ? 1'b0 : en_i && bce_rd))))) : 1'b0;
assign bce03_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd1) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 1'b0 : en_i && bce_rd) : ((braddr[4] ? 1'b0 : (braddr[0] ? 1'b0 : en_i && bce_rd))))) : 1'b0;
assign bce04_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd1) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 1'b0 : en_i && bce_rd) : ((braddr[4] ? 1'b0 : (braddr[0] ? 1'b0 : en_i && bce_rd))))) : 1'b0;
assign bce05_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd1) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 1'b0 : en_i && bce_rd) : ((braddr[4] ? 1'b0 : (braddr[0] ? 1'b0 : en_i && bce_rd))))) : 1'b0;
assign bce06_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd1) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 1'b0 : en_i && bce_rd) : ((braddr[4] ? 1'b0 : (braddr[0] ? 1'b0 : en_i && bce_rd))))) : 1'b0;
assign bce07_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd1) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 1'b0 : en_i && bce_rd) : ((braddr[4] ? 1'b0 : (braddr[0] ? 1'b0 : en_i && bce_rd))))) : 1'b0;

assign bce08_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd2) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 1'b0 : en_i && bce_rd) : ((braddr[4] ? (braddr[0] ? 1'b0 : en_i && bce_rd) : 1'b0)))) : 1'b0;
assign bce09_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd2) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 1'b0 : en_i && bce_rd) : ((braddr[4] ? (braddr[0] ? 1'b0 : en_i && bce_rd) : 1'b0)))) : 1'b0;
assign bce10_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd2) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 1'b0 : en_i && bce_rd) : ((braddr[4] ? (braddr[0] ? 1'b0 : en_i && bce_rd) : 1'b0)))) : 1'b0;
assign bce11_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd2) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 1'b0 : en_i && bce_rd) : ((braddr[4] ? (braddr[0] ? 1'b0 : en_i && bce_rd) : 1'b0)))) : 1'b0;
assign bce12_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd2) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 1'b0 : en_i && bce_rd) : ((braddr[4] ? (braddr[0] ? 1'b0 : en_i && bce_rd) : 1'b0)))) : 1'b0;
assign bce13_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd2) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 1'b0 : en_i && bce_rd) : ((braddr[4] ? (braddr[0] ? 1'b0 : en_i && bce_rd) : 1'b0)))) : 1'b0;
assign bce14_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd2) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 1'b0 : en_i && bce_rd) : ((braddr[4] ? (braddr[0] ? 1'b0 : en_i && bce_rd) : 1'b0)))) : 1'b0;
assign bce15_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd2) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 1'b0 : en_i && bce_rd) : ((braddr[4] ? (braddr[0] ? 1'b0 : en_i && bce_rd) : 1'b0)))) : 1'b0;

assign bce16_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd3) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? en_i && bce_rd : 1'b0) : ((braddr[4] ? 1'b0 : (braddr[0] ? en_i && bce_rd : 1'b0))))) : 1'b0;
assign bce17_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd3) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? en_i && bce_rd : 1'b0) : ((braddr[4] ? 1'b0 : (braddr[0] ? en_i && bce_rd : 1'b0))))) : 1'b0;
assign bce18_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd3) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? en_i && bce_rd : 1'b0) : ((braddr[4] ? 1'b0 : (braddr[0] ? en_i && bce_rd : 1'b0))))) : 1'b0;
assign bce19_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd3) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? en_i && bce_rd : 1'b0) : ((braddr[4] ? 1'b0 : (braddr[0] ? en_i && bce_rd : 1'b0))))) : 1'b0;
assign bce20_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd3) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? en_i && bce_rd : 1'b0) : ((braddr[4] ? 1'b0 : (braddr[0] ? en_i && bce_rd : 1'b0))))) : 1'b0;
assign bce21_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd3) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? en_i && bce_rd : 1'b0) : ((braddr[4] ? 1'b0 : (braddr[0] ? en_i && bce_rd : 1'b0))))) : 1'b0;
assign bce22_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd3) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? en_i && bce_rd : 1'b0) : ((braddr[4] ? 1'b0 : (braddr[0] ? en_i && bce_rd : 1'b0))))) : 1'b0;
assign bce23_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd3) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? en_i && bce_rd : 1'b0) : ((braddr[4] ? 1'b0 : (braddr[0] ? en_i && bce_rd : 1'b0))))) : 1'b0;

assign bce24_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd4) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? en_i && bce_rd : 1'b0) : ((braddr[4] ? (braddr[0] ? en_i && bce_rd : 1'b0) : 1'b0)))) : 1'b0;
assign bce25_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd4) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? en_i && bce_rd : 1'b0) : ((braddr[4] ? (braddr[0] ? en_i && bce_rd : 1'b0) : 1'b0)))) : 1'b0;
assign bce26_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd4) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? en_i && bce_rd : 1'b0) : ((braddr[4] ? (braddr[0] ? en_i && bce_rd : 1'b0) : 1'b0)))) : 1'b0;
assign bce27_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd4) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? en_i && bce_rd : 1'b0) : ((braddr[4] ? (braddr[0] ? en_i && bce_rd : 1'b0) : 1'b0)))) : 1'b0;
assign bce28_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd4) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? en_i && bce_rd : 1'b0) : ((braddr[4] ? (braddr[0] ? en_i && bce_rd : 1'b0) : 1'b0)))) : 1'b0;
assign bce29_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd4) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? en_i && bce_rd : 1'b0) : ((braddr[4] ? (braddr[0] ? en_i && bce_rd : 1'b0) : 1'b0)))) : 1'b0;
assign bce30_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd4) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? en_i && bce_rd : 1'b0) : ((braddr[4] ? (braddr[0] ? en_i && bce_rd : 1'b0) : 1'b0)))) : 1'b0;
assign bce31_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd4) ? en_i && bce_rd : 1'b0) : ((prec_i == 2'd1) ? (braddr[0] ? en_i && bce_rd : 1'b0) : ((braddr[4] ? (braddr[0] ? en_i && bce_rd : 1'b0) : 1'b0)))) : 1'b0;

assign braddr00_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd1) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : ((braddr[4] ? 4'b0 : (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}))))) : 4'b0;  
assign braddr01_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd1) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : ((braddr[4] ? 4'b0 : (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}))))) : 4'b0;  
assign braddr02_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd1) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : ((braddr[4] ? 4'b0 : (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}))))) : 4'b0;  
assign braddr03_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd1) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : ((braddr[4] ? 4'b0 : (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}))))) : 4'b0;  
assign braddr04_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd1) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : ((braddr[4] ? 4'b0 : (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}))))) : 4'b0;  
assign braddr05_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd1) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : ((braddr[4] ? 4'b0 : (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}))))) : 4'b0;  
assign braddr06_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd1) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : ((braddr[4] ? 4'b0 : (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}))))) : 4'b0;  
assign braddr07_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd1) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : ((braddr[4] ? 4'b0 : (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}))))) : 4'b0;

assign braddr08_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd2) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : ((braddr[4] ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : 4'b0)))) : 4'b0;  
assign braddr09_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd2) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : ((braddr[4] ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : 4'b0)))) : 4'b0;  
assign braddr10_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd2) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : ((braddr[4] ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : 4'b0)))) : 4'b0;  
assign braddr11_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd2) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : ((braddr[4] ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : 4'b0)))) : 4'b0;  
assign braddr12_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd2) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : ((braddr[4] ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : 4'b0)))) : 4'b0;  
assign braddr13_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd2) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : ((braddr[4] ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : 4'b0)))) : 4'b0;  
assign braddr14_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd2) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : ((braddr[4] ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : 4'b0)))) : 4'b0;  
assign braddr15_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd2) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : ((braddr[4] ? (braddr[0] ? 4'b0 : {1'b0, braddr[3:1]}) : 4'b0)))) : 4'b0;  

assign braddr16_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd3) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : ((braddr[4] ? 4'b0 : (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0))))) : 4'b0;  
assign braddr17_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd3) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : ((braddr[4] ? 4'b0 : (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0))))) : 4'b0;  
assign braddr18_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd3) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : ((braddr[4] ? 4'b0 : (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0))))) : 4'b0;  
assign braddr19_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd3) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : ((braddr[4] ? 4'b0 : (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0))))) : 4'b0;  
assign braddr20_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd3) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : ((braddr[4] ? 4'b0 : (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0))))) : 4'b0;  
assign braddr21_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd3) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : ((braddr[4] ? 4'b0 : (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0))))) : 4'b0;  
assign braddr22_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd3) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : ((braddr[4] ? 4'b0 : (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0))))) : 4'b0;  
assign braddr23_o = pingpang_i[0] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd3) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : ((braddr[4] ? 4'b0 : (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0))))) : 4'b0;

assign braddr24_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd4) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : ((braddr[4] ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : 4'b0)))) : 4'b0;  
assign braddr25_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd4) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : ((braddr[4] ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : 4'b0)))) : 4'b0;  
assign braddr26_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd4) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : ((braddr[4] ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : 4'b0)))) : 4'b0;  
assign braddr27_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd4) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : ((braddr[4] ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : 4'b0)))) : 4'b0;  
assign braddr28_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd4) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : ((braddr[4] ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : 4'b0)))) : 4'b0;  
assign braddr29_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd4) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : ((braddr[4] ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : 4'b0)))) : 4'b0;  
assign braddr30_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd4) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : ((braddr[4] ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : 4'b0)))) : 4'b0;  
assign braddr31_o = pingpang_i[1] ? ((prec_i == 2'd0) ? ((res_trans_cnt_i == 3'd4) ? {1'b0, braddr[2:0]} : 4'b0) : ((prec_i == 2'd1) ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : ((braddr[4] ? (braddr[0] ? {1'b0, braddr[3:1]} : 4'b0) : 4'b0)))) : 4'b0;    

//*********************************** COMBINATORIAL LOGIC    END **************************************************//

//***********************************  SEQUENTIAL LOGIC    BEGIN **************************************************//

//******************** delay signal ********************// 
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        start_r <= 1'b0;
    end
    else if((braddr == end_addr) && en_i) begin
        start_r <= 1'b0;
    end
    else if(start_i) begin
        start_r <= 1'b1;
    end
end

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        en_r1  <= 1'b0;
        en_r2  <= 1'b0;
        en_r3  <= 1'b0;
    end 
    else begin
        en_r1  <= en_i;
        en_r2  <= en_r1;
        en_r3  <= en_r2;
    end
end



always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        braddr_r  <= 3'h0;
        braddr_r2 <= 3'h0;
        braddr_r3 <= 3'h0;
    end 
    else if(finish_o) begin
        braddr_r  <= 3'h0;
        braddr_r2 <= 3'h0;
        braddr_r3 <= 3'h0;
    end 
    else begin
        braddr_r  <= braddr;
        braddr_r2 <= braddr_r;
        braddr_r3 <= braddr_r2;
    end
end

//******************** read operation related signal ********************//


//bce write to sram
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        braddr <= 5'h0;
    end 
    else if((braddr == end_addr) && en_i) begin
	    braddr <= 5'h0;
    end
    else if(start_i) begin
        braddr <= 5'h0;
    end
    else if(start_r && en_i) begin
        braddr <= braddr + 5'h1;
    end 
end


//******************** output signal to dma ********************//

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        bce_rd <= 1'b0;
    end 
    else if((braddr == end_addr) && en_i) begin
	    bce_rd <= 1'b0;
    end
    else if(start_i) begin
        bce_rd <= 1'b1;
    end
end

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        bce_ff1 <= 1'b0;
        bce_ff2 <= 1'b0;
        bce_ff3 <= 1'b0;
    end else begin
        bce_ff1 <= bce00_o || bce08_o || bce16_o || bce24_o;
        bce_ff2 <= bce_ff1;
        bce_ff3 <= bce_ff2;
    end
end

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        finish_o <= 1'b0;
    end 
    else if(start_i) begin
        finish_o <= 1'b0;
    end
    else if(finish_o) begin
        finish_o <= 1'b0;
    end
    else if((braddr_r3 == end_addr) && en_r3) begin
        finish_o <= 1'b1;
    end 
end

always@(posedge clk or negedge rst_n)
begin
    if(~rst_n) begin
        data_o <= 256'b0;
    end
    else if(start_i | finish_o) begin
        data_o <= 256'b0;
    end else if((prec_i == 2'b01) || (prec_i == 2'd0)) begin
        if(pingpang_i[0] && ((!braddr_r3[0] && (prec_i == 2'd1)) || ((prec_i == 2'd0) && (res_trans_cnt_i == 3'd1))) && brvalid_en && bce_ff3) begin
            data_o <= {brdata07_i, brdata06_i, brdata05_i, brdata04_i, brdata03_i, brdata02_i, brdata01_i, brdata00_i};
        end
        else if(pingpang_i[1] && ((!braddr_r3[0] && (prec_i == 2'd1)) || ((prec_i == 2'd0) && (res_trans_cnt_i == 3'd2))) && brvalid_en && bce_ff3) begin
            data_o <= {brdata15_i, brdata14_i, brdata13_i, brdata12_i, brdata11_i, brdata10_i, brdata09_i, brdata08_i};
        end
        else if(pingpang_i[0] && ((braddr_r3[0] && (prec_i == 2'd1)) || ((prec_i == 2'd0) && (res_trans_cnt_i == 3'd3))) && brvalid_en && bce_ff3) begin
            data_o <= {brdata23_i, brdata22_i, brdata21_i, brdata20_i, brdata19_i, brdata18_i, brdata17_i, brdata16_i};
        end
        else if(pingpang_i[1] && ((braddr_r3[0] && (prec_i == 2'd1)) || ((prec_i == 2'd0) && (res_trans_cnt_i == 3'd4))) && brvalid_en && bce_ff3) begin
            data_o <= {brdata31_i, brdata30_i, brdata29_i, brdata28_i, brdata27_i, brdata26_i, brdata25_i, brdata24_i};
        end
    end else if(!braddr_r3[4] && !braddr_r3[0] && brvalid_en) begin
        data_o <= {brdata07_i, brdata06_i, brdata05_i, brdata04_i, brdata03_i, brdata02_i, brdata01_i, brdata00_i};
    end
    else if(braddr_r3[4] && !braddr_r3[0] && brvalid_en) begin
        data_o <= {brdata15_i, brdata14_i, brdata13_i, brdata12_i, brdata11_i, brdata10_i, brdata09_i, brdata08_i};
    end
    else if(!braddr_r3[4] && braddr_r3[0] && brvalid_en) begin
        data_o <= {brdata23_i, brdata22_i, brdata21_i, brdata20_i, brdata19_i, brdata18_i, brdata17_i, brdata16_i};
    end
    else if(braddr_r3[4] && braddr_r3[0] && brvalid_en) begin
        data_o <= {brdata31_i, brdata30_i, brdata29_i, brdata28_i, brdata27_i, brdata26_i, brdata25_i, brdata24_i};
    end
end

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        fifo_en_o <= 1'b0;
    end else begin
        fifo_en_o <= brvalid_en && bce_ff3;
    end
end

//***********************************  SEQUENTIAL LOGIC    END **************************************************//

// ************************************************************** //

endmodule
