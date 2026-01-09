`timescale 1ns / 1ps


module dma_in_32bank_int4(
    clk,
    rst_n,
    //INPUT
    // en_i,
    start_i,
    // dma_busy_i,
    // pingpang_i,
    dma_trans_valid_i,
    data_i,
    // dma_sram_mask_w_i,
    array_i,
    
    //OUTPUT
    finish_o,
    // port_ready_o,
    // ack_wr_o,
    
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
// input wire [1:0]   pingpang_i; //pingpang signal
input wire         dma_trans_valid_i; //transfer valid signal
input wire [255:0] data_i; //source data
// input wire [31:0]  dma_sram_mask_w_i; //data mask
input wire [1:0]   array_i; //array type(00:8*16*32 01:16*16*16 10:32*16*8)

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
output wire [15:0] bwdata00_o; //write data
output wire [15:0] bwdata01_o;
output wire [15:0] bwdata02_o;
output wire [15:0] bwdata03_o;
output wire [15:0] bwdata04_o;
output wire [15:0] bwdata05_o;
output wire [15:0] bwdata06_o;
output wire [15:0] bwdata07_o;
output wire [15:0] bwdata08_o;
output wire [15:0] bwdata09_o;
output wire [15:0] bwdata10_o;
output wire [15:0] bwdata11_o;
output wire [15:0] bwdata12_o;
output wire [15:0] bwdata13_o;
output wire [15:0] bwdata14_o;
output wire [15:0] bwdata15_o;


//REG
// reg        start_r; //delay of start_i
// reg        dma_busy_r; //delay of dma_busy_i
reg [2:0] bwaddr; //bwaddr write to sram
// reg [2:0] bwaddr_r; //delay of bwaddr
// reg        bce_wr;//bce write to sram
// reg        bce_wr_r; //delay of bce_wr
// reg        dma_trans_valid_r; //delay of dma_trans_valid_i 

//WIRES
wire [2:0] end_addr;
//true mask
// wire [3:0] dma_mask0;  // [7:0]
// wire [3:0] dma_mask1;  // [15:8]
// wire [3:0] dma_mask2;  // [23:16]
// wire [3:0] dma_mask3;  // [31:24]
// wire [3:0] dma_mask4;  // [39:32]
// wire [3:0] dma_mask5;  // [47:40]
// wire [3:0] dma_mask6;  // [55:48]
// wire [3:0] dma_mask7;  // [63:56]
// wire [3:0] dma_mask8;  // [71:64]
// wire [3:0] dma_mask9;  // [79:72]
// wire [3:0] dma_mask10; // [87:80]
// wire [3:0] dma_mask11; // [95:88]
// wire [3:0] dma_mask12; // [103:96]
// wire [3:0] dma_mask13; // [111:104]
// wire [3:0] dma_mask14; // [119:112]
// wire [3:0] dma_mask15; // [127:120]
// wire [3:0] dma_mask16; // [135:128]
// wire [3:0] dma_mask17; // [143:136]
// wire [3:0] dma_mask18; // [151:144]
// wire [3:0] dma_mask19; // [159:152]
// wire [3:0] dma_mask20; // [167:160]
// wire [3:0] dma_mask21; // [175:168]
// wire [3:0] dma_mask22; // [183:176]
// wire [3:0] dma_mask23; // [191:184]
// wire [3:0] dma_mask24; // [199:192]
// wire [3:0] dma_mask25; // [207:200]
// wire [3:0] dma_mask26; // [215:208]
// wire [3:0] dma_mask27; // [223:216]
// wire [3:0] dma_mask28; // [231:224]
// wire [3:0] dma_mask29; // [239:232]
// wire [3:0] dma_mask30; // [247:240]
// wire [3:0] dma_mask31; // [255:248]

//MAIN CODE //
// **************************************************************

//*********************************** COMBINATORIAL LOGIC    BEGIN **************************************************//


assign finish_o = (bwaddr == end_addr) && dma_trans_valid_i;
assign end_addr = (array_i == 2'h0) ? 3'h1 : ((array_i == 2'h1) ? 3'h3 : 3'h7);
//sram configue
assign bwren00_o = dma_trans_valid_i;
assign bwren01_o = dma_trans_valid_i;
assign bwren02_o = dma_trans_valid_i;
assign bwren03_o = dma_trans_valid_i;
assign bwren04_o = dma_trans_valid_i;
assign bwren05_o = dma_trans_valid_i;
assign bwren06_o = dma_trans_valid_i;
assign bwren07_o = dma_trans_valid_i;
assign bwren08_o = dma_trans_valid_i;
assign bwren09_o = dma_trans_valid_i;
assign bwren10_o = dma_trans_valid_i;
assign bwren11_o = dma_trans_valid_i;
assign bwren12_o = dma_trans_valid_i;
assign bwren13_o = dma_trans_valid_i;
assign bwren14_o = dma_trans_valid_i;
assign bwren15_o = dma_trans_valid_i;

assign bwmod00_o = 2'b00;
assign bwmod01_o = 2'b00;
assign bwmod02_o = 2'b00;
assign bwmod03_o = 2'b00;
assign bwmod04_o = 2'b00;
assign bwmod05_o = 2'b00;
assign bwmod06_o = 2'b00;
assign bwmod07_o = 2'b00;
assign bwmod08_o = 2'b00;
assign bwmod09_o = 2'b00;
assign bwmod10_o = 2'b00;
assign bwmod11_o = 2'b00;
assign bwmod12_o = 2'b00;
assign bwmod13_o = 2'b00;
assign bwmod14_o = 2'b00;
assign bwmod15_o = 2'b00;


assign bce00_o = dma_trans_valid_i;
assign bce01_o = dma_trans_valid_i;
assign bce02_o = dma_trans_valid_i;
assign bce03_o = dma_trans_valid_i;
assign bce04_o = dma_trans_valid_i;
assign bce05_o = dma_trans_valid_i;
assign bce06_o = dma_trans_valid_i;
assign bce07_o = dma_trans_valid_i;
assign bce08_o = dma_trans_valid_i;
assign bce09_o = dma_trans_valid_i;
assign bce10_o = dma_trans_valid_i;
assign bce11_o = dma_trans_valid_i;
assign bce12_o = dma_trans_valid_i;
assign bce13_o = dma_trans_valid_i;
assign bce14_o = dma_trans_valid_i;
assign bce15_o = dma_trans_valid_i;

assign bwaddr00_o = (array_i == 2'b0)? {3'b0, bwaddr[0]} : ((array_i == 2'b01)? {2'b0, bwaddr[1:0]} : {1'b0, bwaddr});
assign bwaddr01_o = (array_i == 2'b0)? {3'b0, bwaddr[0]} : ((array_i == 2'b01)? {2'b0, bwaddr[1:0]} : {1'b0, bwaddr});
assign bwaddr02_o = (array_i == 2'b0)? {3'b0, bwaddr[0]} : ((array_i == 2'b01)? {2'b0, bwaddr[1:0]} : {1'b0, bwaddr});
assign bwaddr03_o = (array_i == 2'b0)? {3'b0, bwaddr[0]} : ((array_i == 2'b01)? {2'b0, bwaddr[1:0]} : {1'b0, bwaddr});
assign bwaddr04_o = (array_i == 2'b0)? {3'b0, bwaddr[0]} : ((array_i == 2'b01)? {2'b0, bwaddr[1:0]} : {1'b0, bwaddr});
assign bwaddr05_o = (array_i == 2'b0)? {3'b0, bwaddr[0]} : ((array_i == 2'b01)? {2'b0, bwaddr[1:0]} : {1'b0, bwaddr});
assign bwaddr06_o = (array_i == 2'b0)? {3'b0, bwaddr[0]} : ((array_i == 2'b01)? {2'b0, bwaddr[1:0]} : {1'b0, bwaddr});
assign bwaddr07_o = (array_i == 2'b0)? {3'b0, bwaddr[0]} : ((array_i == 2'b01)? {2'b0, bwaddr[1:0]} : {1'b0, bwaddr});
assign bwaddr08_o = (array_i == 2'b0)? {3'b0, bwaddr[0]} : ((array_i == 2'b01)? {2'b0, bwaddr[1:0]} : {1'b0, bwaddr});
assign bwaddr09_o = (array_i == 2'b0)? {3'b0, bwaddr[0]} : ((array_i == 2'b01)? {2'b0, bwaddr[1:0]} : {1'b0, bwaddr});
assign bwaddr10_o = (array_i == 2'b0)? {3'b0, bwaddr[0]} : ((array_i == 2'b01)? {2'b0, bwaddr[1:0]} : {1'b0, bwaddr});
assign bwaddr11_o = (array_i == 2'b0)? {3'b0, bwaddr[0]} : ((array_i == 2'b01)? {2'b0, bwaddr[1:0]} : {1'b0, bwaddr});
assign bwaddr12_o = (array_i == 2'b0)? {3'b0, bwaddr[0]} : ((array_i == 2'b01)? {2'b0, bwaddr[1:0]} : {1'b0, bwaddr});
assign bwaddr13_o = (array_i == 2'b0)? {3'b0, bwaddr[0]} : ((array_i == 2'b01)? {2'b0, bwaddr[1:0]} : {1'b0, bwaddr});
assign bwaddr14_o = (array_i == 2'b0)? {3'b0, bwaddr[0]} : ((array_i == 2'b01)? {2'b0, bwaddr[1:0]} : {1'b0, bwaddr});
assign bwaddr15_o = (array_i == 2'b0)? {3'b0, bwaddr[0]} : ((array_i == 2'b01)? {2'b0, bwaddr[1:0]} : {1'b0, bwaddr});

assign bwdata00_o = {data_i[195:192], data_i[131:128], data_i[67:64]   , data_i[3:0]  };
assign bwdata01_o = {data_i[199:196], data_i[135:132], data_i[71:68]   , data_i[7:4]  };  
assign bwdata02_o = {data_i[203:200], data_i[139:136], data_i[75:72]   , data_i[11:8] };
assign bwdata03_o = {data_i[207:204], data_i[143:140], data_i[79:76]   , data_i[15:12]};
assign bwdata04_o = {data_i[211:208], data_i[147:144], data_i[83:80]   , data_i[19:16]}; 
assign bwdata05_o = {data_i[215:212], data_i[151:148], data_i[87:84]   , data_i[23:20]};
assign bwdata06_o = {data_i[219:216], data_i[155:152], data_i[91:88]   , data_i[27:24]};
assign bwdata07_o = {data_i[223:220], data_i[159:156], data_i[95:92]   , data_i[31:28]};
assign bwdata08_o = {data_i[227:224], data_i[163:160], data_i[99:96]   , data_i[35:32]};
assign bwdata09_o = {data_i[231:228], data_i[167:164], data_i[103:100] , data_i[39:36]};  
assign bwdata10_o = {data_i[235:232], data_i[171:168], data_i[107:104] , data_i[43:40]};
assign bwdata11_o = {data_i[239:236], data_i[175:172], data_i[111:108] , data_i[47:44]};
assign bwdata12_o = {data_i[243:240], data_i[179:176], data_i[115:112] , data_i[51:48]}; 
assign bwdata13_o = {data_i[247:244], data_i[183:180], data_i[119:116] , data_i[55:52]};
assign bwdata14_o = {data_i[251:248], data_i[187:184], data_i[123:120] , data_i[59:56]};
assign bwdata15_o = {data_i[255:252], data_i[191:188], data_i[127:124] , data_i[63:60]};
//*********************************** COMBINATORIAL LOGIC    END **************************************************//

//***********************************  SEQUENTIAL LOGIC    BEGIN **************************************************//

//******************** delay signal ********************//
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        bwaddr <= 3'h0;
    end 
    else if(start_i | finish_o) begin
        bwaddr <= 3'h0;
    end
    else if(dma_trans_valid_i) begin
        bwaddr <= bwaddr + 3'h1;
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
