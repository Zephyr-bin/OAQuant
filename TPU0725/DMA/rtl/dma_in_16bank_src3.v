`timescale 1ns / 1ps


module dma_in_16bank_src3(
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
    prec_i,
    mix_i,
    
    //OUTPUT
    finish_o,
    // port_ready_o,
    // ack_wr_o,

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
    bwdata15_o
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
//input wire [31:0]  dma_sram_mask_w_i; //data mask
input wire [1:0]   array_i;
input wire [1:0]   prec_i;//000:32bit, 001:16bit, 010:8bit, 011:4bit
input wire         mix_i;

//DEFINIE OUTPUT
//to dma
output wire         finish_o; //transfer finished
// output reg          port_ready_o; //port is ready
// output reg          ack_wr_o; //acknowledge of data_i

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

//REG
reg [3:0]  bwaddr; //bwaddr write to sram
reg [3:0]  end_addr;
//reg        bce_wr;//bce write to sram
//reg        bce_wr_r; //delay of bce_wr
//reg        dma_trans_valid_r; //delay of dma_trans_valid_i 

//WIRES
wire        both_pingpang; //pingpang signal
//true mask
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

assign both_pingpang = (pingpang_i == 2'b11);
assign finish_o = (bwaddr == end_addr) && dma_trans_valid_i;

always @(*) begin
    case (prec_i)
        2'h0: end_addr = 4'h7;
        2'h1: begin
            if(mix_i) begin
                if(array_i == 2'b10) begin
                    end_addr = 4'h7;
                end else begin
                    end_addr = 4'hf;
                end
            end else begin
                if(array_i == 2'b10) begin
                    end_addr = 4'h3;
                end else begin
                    end_addr = 4'h7;
                end
            end
        end
        2'h2: end_addr = 4'h7;
        2'h3: end_addr = 4'h3;
        default: end_addr = 4'h0;
    endcase
end
//sram configue
assign bwren00_o = pingpang_i[0] ? dma_trans_valid_i : 1'b0;
assign bwren01_o = pingpang_i[0] ? dma_trans_valid_i : 1'b0;
assign bwren02_o = pingpang_i[0] ? dma_trans_valid_i : 1'b0;
assign bwren03_o = pingpang_i[0] ? dma_trans_valid_i : 1'b0;
assign bwren04_o = pingpang_i[0] ? dma_trans_valid_i : 1'b0;
assign bwren05_o = pingpang_i[0] ? dma_trans_valid_i : 1'b0;
assign bwren06_o = pingpang_i[0] ? dma_trans_valid_i : 1'b0;
assign bwren07_o = pingpang_i[0] ? dma_trans_valid_i : 1'b0;

assign bwren08_o = pingpang_i[1] ? dma_trans_valid_i : 1'b0;
assign bwren09_o = pingpang_i[1] ? dma_trans_valid_i : 1'b0;
assign bwren10_o = pingpang_i[1] ? dma_trans_valid_i : 1'b0;
assign bwren11_o = pingpang_i[1] ? dma_trans_valid_i : 1'b0;
assign bwren12_o = pingpang_i[1] ? dma_trans_valid_i : 1'b0;
assign bwren13_o = pingpang_i[1] ? dma_trans_valid_i : 1'b0;
assign bwren14_o = pingpang_i[1] ? dma_trans_valid_i : 1'b0;
assign bwren15_o = pingpang_i[1] ? dma_trans_valid_i : 1'b0;




assign bce00_o = pingpang_i[0] ? (both_pingpang ? (bwaddr[0] ? 1'b0 : dma_trans_valid_i) : dma_trans_valid_i) : 1'b0;
assign bce01_o = pingpang_i[0] ? (both_pingpang ? (bwaddr[0] ? 1'b0 : dma_trans_valid_i) : dma_trans_valid_i) : 1'b0;
assign bce02_o = pingpang_i[0] ? (both_pingpang ? (bwaddr[0] ? 1'b0 : dma_trans_valid_i) : dma_trans_valid_i) : 1'b0;
assign bce03_o = pingpang_i[0] ? (both_pingpang ? (bwaddr[0] ? 1'b0 : dma_trans_valid_i) : dma_trans_valid_i) : 1'b0;
assign bce04_o = pingpang_i[0] ? (both_pingpang ? (bwaddr[0] ? 1'b0 : dma_trans_valid_i) : dma_trans_valid_i) : 1'b0;
assign bce05_o = pingpang_i[0] ? (both_pingpang ? (bwaddr[0] ? 1'b0 : dma_trans_valid_i) : dma_trans_valid_i) : 1'b0;
assign bce06_o = pingpang_i[0] ? (both_pingpang ? (bwaddr[0] ? 1'b0 : dma_trans_valid_i) : dma_trans_valid_i) : 1'b0;
assign bce07_o = pingpang_i[0] ? (both_pingpang ? (bwaddr[0] ? 1'b0 : dma_trans_valid_i) : dma_trans_valid_i) : 1'b0;

assign bce08_o = pingpang_i[1] ? (both_pingpang ? (bwaddr[0] ? dma_trans_valid_i : 1'b0) : dma_trans_valid_i) : 1'b0;
assign bce09_o = pingpang_i[1] ? (both_pingpang ? (bwaddr[0] ? dma_trans_valid_i : 1'b0) : dma_trans_valid_i) : 1'b0;
assign bce10_o = pingpang_i[1] ? (both_pingpang ? (bwaddr[0] ? dma_trans_valid_i : 1'b0) : dma_trans_valid_i) : 1'b0;
assign bce11_o = pingpang_i[1] ? (both_pingpang ? (bwaddr[0] ? dma_trans_valid_i : 1'b0) : dma_trans_valid_i) : 1'b0;
assign bce12_o = pingpang_i[1] ? (both_pingpang ? (bwaddr[0] ? dma_trans_valid_i : 1'b0) : dma_trans_valid_i) : 1'b0;
assign bce13_o = pingpang_i[1] ? (both_pingpang ? (bwaddr[0] ? dma_trans_valid_i : 1'b0) : dma_trans_valid_i) : 1'b0;
assign bce14_o = pingpang_i[1] ? (both_pingpang ? (bwaddr[0] ? dma_trans_valid_i : 1'b0) : dma_trans_valid_i) : 1'b0;
assign bce15_o = pingpang_i[1] ? (both_pingpang ? (bwaddr[0] ? dma_trans_valid_i : 1'b0) : dma_trans_valid_i) : 1'b0;

assign bwaddr00_o = pingpang_i[0] ? (both_pingpang ? {1'b0, bwaddr[3:1]} : (((end_addr == 4'h7) ? {1'b0, bwaddr[2:0]} : ((end_addr == 4'h3) ? {2'b0, bwaddr[1:0]} : {3'b0, bwaddr[0]})))) : 4'b0;
assign bwaddr01_o = pingpang_i[0] ? (both_pingpang ? {1'b0, bwaddr[3:1]} : (((end_addr == 4'h7) ? {1'b0, bwaddr[2:0]} : ((end_addr == 4'h3) ? {2'b0, bwaddr[1:0]} : {3'b0, bwaddr[0]})))) : 4'b0;
assign bwaddr02_o = pingpang_i[0] ? (both_pingpang ? {1'b0, bwaddr[3:1]} : (((end_addr == 4'h7) ? {1'b0, bwaddr[2:0]} : ((end_addr == 4'h3) ? {2'b0, bwaddr[1:0]} : {3'b0, bwaddr[0]})))) : 4'b0;
assign bwaddr03_o = pingpang_i[0] ? (both_pingpang ? {1'b0, bwaddr[3:1]} : (((end_addr == 4'h7) ? {1'b0, bwaddr[2:0]} : ((end_addr == 4'h3) ? {2'b0, bwaddr[1:0]} : {3'b0, bwaddr[0]})))) : 4'b0;
assign bwaddr04_o = pingpang_i[0] ? (both_pingpang ? {1'b0, bwaddr[3:1]} : (((end_addr == 4'h7) ? {1'b0, bwaddr[2:0]} : ((end_addr == 4'h3) ? {2'b0, bwaddr[1:0]} : {3'b0, bwaddr[0]})))) : 4'b0;
assign bwaddr05_o = pingpang_i[0] ? (both_pingpang ? {1'b0, bwaddr[3:1]} : (((end_addr == 4'h7) ? {1'b0, bwaddr[2:0]} : ((end_addr == 4'h3) ? {2'b0, bwaddr[1:0]} : {3'b0, bwaddr[0]})))) : 4'b0;
assign bwaddr06_o = pingpang_i[0] ? (both_pingpang ? {1'b0, bwaddr[3:1]} : (((end_addr == 4'h7) ? {1'b0, bwaddr[2:0]} : ((end_addr == 4'h3) ? {2'b0, bwaddr[1:0]} : {3'b0, bwaddr[0]})))) : 4'b0;
assign bwaddr07_o = pingpang_i[0] ? (both_pingpang ? {1'b0, bwaddr[3:1]} : (((end_addr == 4'h7) ? {1'b0, bwaddr[2:0]} : ((end_addr == 4'h3) ? {2'b0, bwaddr[1:0]} : {3'b0, bwaddr[0]})))) : 4'b0;

assign bwaddr08_o = pingpang_i[1] ? (both_pingpang ? {1'b0, bwaddr[3:1]} : (((end_addr == 4'h7) ? {1'b0, bwaddr[2:0]} : ((end_addr == 4'h3) ? {2'b0, bwaddr[1:0]} : {3'b0, bwaddr[0]})))) : 4'b0;
assign bwaddr09_o = pingpang_i[1] ? (both_pingpang ? {1'b0, bwaddr[3:1]} : (((end_addr == 4'h7) ? {1'b0, bwaddr[2:0]} : ((end_addr == 4'h3) ? {2'b0, bwaddr[1:0]} : {3'b0, bwaddr[0]})))) : 4'b0;
assign bwaddr10_o = pingpang_i[1] ? (both_pingpang ? {1'b0, bwaddr[3:1]} : (((end_addr == 4'h7) ? {1'b0, bwaddr[2:0]} : ((end_addr == 4'h3) ? {2'b0, bwaddr[1:0]} : {3'b0, bwaddr[0]})))) : 4'b0;
assign bwaddr11_o = pingpang_i[1] ? (both_pingpang ? {1'b0, bwaddr[3:1]} : (((end_addr == 4'h7) ? {1'b0, bwaddr[2:0]} : ((end_addr == 4'h3) ? {2'b0, bwaddr[1:0]} : {3'b0, bwaddr[0]})))) : 4'b0;
assign bwaddr12_o = pingpang_i[1] ? (both_pingpang ? {1'b0, bwaddr[3:1]} : (((end_addr == 4'h7) ? {1'b0, bwaddr[2:0]} : ((end_addr == 4'h3) ? {2'b0, bwaddr[1:0]} : {3'b0, bwaddr[0]})))) : 4'b0;
assign bwaddr13_o = pingpang_i[1] ? (both_pingpang ? {1'b0, bwaddr[3:1]} : (((end_addr == 4'h7) ? {1'b0, bwaddr[2:0]} : ((end_addr == 4'h3) ? {2'b0, bwaddr[1:0]} : {3'b0, bwaddr[0]})))) : 4'b0;
assign bwaddr14_o = pingpang_i[1] ? (both_pingpang ? {1'b0, bwaddr[3:1]} : (((end_addr == 4'h7) ? {1'b0, bwaddr[2:0]} : ((end_addr == 4'h3) ? {2'b0, bwaddr[1:0]} : {3'b0, bwaddr[0]})))) : 4'b0;
assign bwaddr15_o = pingpang_i[1] ? (both_pingpang ? {1'b0, bwaddr[3:1]} : (((end_addr == 4'h7) ? {1'b0, bwaddr[2:0]} : ((end_addr == 4'h3) ? {2'b0, bwaddr[1:0]} : {3'b0, bwaddr[0]})))) : 4'b0;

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

assign bwdata00_o = pingpang_i[0] ? (both_pingpang ? (bwaddr[0] ? 32'b0 : data_i[31:0]   ) : data_i[31:0]   ) : 32'b0;
assign bwdata01_o = pingpang_i[0] ? (both_pingpang ? (bwaddr[0] ? 32'b0 : data_i[63:32]  ) : data_i[63:32]  ) : 32'b0;
assign bwdata02_o = pingpang_i[0] ? (both_pingpang ? (bwaddr[0] ? 32'b0 : data_i[95:64]  ) : data_i[95:64]  ) : 32'b0;
assign bwdata03_o = pingpang_i[0] ? (both_pingpang ? (bwaddr[0] ? 32'b0 : data_i[127:96] ) : data_i[127:96] ) : 32'b0;
assign bwdata04_o = pingpang_i[0] ? (both_pingpang ? (bwaddr[0] ? 32'b0 : data_i[159:128]) : data_i[159:128]) : 32'b0;
assign bwdata05_o = pingpang_i[0] ? (both_pingpang ? (bwaddr[0] ? 32'b0 : data_i[191:160]) : data_i[191:160]) : 32'b0;
assign bwdata06_o = pingpang_i[0] ? (both_pingpang ? (bwaddr[0] ? 32'b0 : data_i[223:192]) : data_i[223:192]) : 32'b0;
assign bwdata07_o = pingpang_i[0] ? (both_pingpang ? (bwaddr[0] ? 32'b0 : data_i[255:224]) : data_i[255:224]) : 32'b0;

assign bwdata08_o = pingpang_i[1] ? (both_pingpang ? (bwaddr[0] ? data_i[31:0]    : 32'b0) : data_i[31:0]   ) : 32'b0;
assign bwdata09_o = pingpang_i[1] ? (both_pingpang ? (bwaddr[0] ? data_i[63:32]   : 32'b0) : data_i[63:32]  ) : 32'b0;
assign bwdata10_o = pingpang_i[1] ? (both_pingpang ? (bwaddr[0] ? data_i[95:64]   : 32'b0) : data_i[95:64]  ) : 32'b0;
assign bwdata11_o = pingpang_i[1] ? (both_pingpang ? (bwaddr[0] ? data_i[127:96]  : 32'b0) : data_i[127:96] ) : 32'b0;
assign bwdata12_o = pingpang_i[1] ? (both_pingpang ? (bwaddr[0] ? data_i[159:128] : 32'b0) : data_i[159:128]) : 32'b0;
assign bwdata13_o = pingpang_i[1] ? (both_pingpang ? (bwaddr[0] ? data_i[191:160] : 32'b0) : data_i[191:160]) : 32'b0;
assign bwdata14_o = pingpang_i[1] ? (both_pingpang ? (bwaddr[0] ? data_i[223:192] : 32'b0) : data_i[223:192]) : 32'b0;
assign bwdata15_o = pingpang_i[1] ? (both_pingpang ? (bwaddr[0] ? data_i[255:224] : 32'b0) : data_i[255:224]) : 32'b0;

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
