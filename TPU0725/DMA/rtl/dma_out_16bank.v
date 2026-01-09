`timescale 1ns / 1ps


module dma_out_16bank(
    clk,
    rst_n,
    //INPUT
    en_i,
    start_i,
    // dma_busy_i,
    pingpang_i,
    // dma_trans_valid_i, 
    mix_i,
    prec_i,
    array_i,
    
    brvalid00_i,  
    brvalid08_i,  
        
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
    braddr15_o
    );

//DEFINE PARAMETER

//DEFINE INPUT    
input wire         clk; //clock signal
input wire         rst_n; //reset, active low
//from
input wire         en_i; //global enable signal
input wire         start_i; //start signal
//input wire         dma_busy_i; //dma busy signal
input wire [1:0]   pingpang_i; //pingpang signal
//input wire         dma_trans_valid_i;  //transfer valid signal
input wire [1:0]   prec_i; //precision signal
input wire [1:0]   array_i; //array signal
input wire         mix_i; //mix signal

//from sram
input wire [31:0]  brdata00_i; //read data
input wire [31:0]  brdata01_i; 
input wire [31:0]  brdata02_i; 
input wire [31:0]  brdata03_i; 
input wire [31:0]  brdata04_i; 
input wire [31:0]  brdata05_i; 
input wire [31:0]  brdata06_i; 
input wire [31:0]  brdata07_i; 
input wire [31:0]  brdata08_i; 
input wire [31:0]  brdata09_i; 
input wire [31:0]  brdata10_i; 
input wire [31:0]  brdata11_i; 
input wire [31:0]  brdata12_i; 
input wire [31:0]  brdata13_i; 
input wire [31:0]  brdata14_i; 
input wire [31:0]  brdata15_i; 

input wire         brvalid00_i; 
input wire         brvalid08_i; 

//DEFINE OUTPUT
//to dma
//output reg           port_ready_o; //port is ready
output reg           finish_o; //transfer finished
output reg           fifo_en_o;
//output wire          ack_rd_o;  //acknowledge of data_o
output reg   [255:0] data_o; //result data
//to sram
output wire          bwren00_o; //read enable signal
output wire          bwren01_o;
output wire          bwren02_o;
output wire          bwren03_o;
output wire          bwren04_o;
output wire          bwren05_o;
output wire          bwren06_o;
output wire          bwren07_o;
output wire          bwren08_o;
output wire          bwren09_o;
output wire          bwren10_o;
output wire          bwren11_o;
output wire          bwren12_o;
output wire          bwren13_o;
output wire          bwren14_o;
output wire          bwren15_o;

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

//REG
reg        start_r; //delay of start_i
reg        en_r1;
reg        en_r2;
reg        en_r3;
reg [2:0]  braddr; //read address
reg [2:0]  braddr_r; //delay of braddr
reg [2:0]  braddr_r2;
reg [2:0]  braddr_r3;
reg [2:0]  end_addr;
reg        bce_rd;

//WIRES
wire brvalid_en; //enable signal of transfering brdata arrived at the current cycle from sram to dma 

//MAIN CODE //
// **************************************************************  

//*********************************** COMBINATORIAL LOGIC    BEGIN **************************************************//
always @(*) begin
    if(!rst_n) begin
        end_addr = 3'd0;
    end else begin
        if((prec_i == 2'b01) && (array_i == 2'd2) && !mix_i) begin
            end_addr = 3'd3;
        end else begin
            end_addr = 3'd7;
        end
    end
end


assign brvalid_en = (brvalid00_i | brvalid08_i); //related to the latency of sram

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

assign bce00_o = (pingpang_i == 2'b01)? en_i && bce_rd : 1'b0;
assign bce01_o = (pingpang_i == 2'b01)? en_i && bce_rd : 1'b0;
assign bce02_o = (pingpang_i == 2'b01)? en_i && bce_rd : 1'b0;
assign bce03_o = (pingpang_i == 2'b01)? en_i && bce_rd : 1'b0;
assign bce04_o = (pingpang_i == 2'b01)? en_i && bce_rd : 1'b0;
assign bce05_o = (pingpang_i == 2'b01)? en_i && bce_rd : 1'b0;
assign bce06_o = (pingpang_i == 2'b01)? en_i && bce_rd : 1'b0;
assign bce07_o = (pingpang_i == 2'b01)? en_i && bce_rd : 1'b0;

assign bce08_o = (pingpang_i == 2'b10)? en_i && bce_rd : 1'b0;
assign bce09_o = (pingpang_i == 2'b10)? en_i && bce_rd : 1'b0;
assign bce10_o = (pingpang_i == 2'b10)? en_i && bce_rd : 1'b0;
assign bce11_o = (pingpang_i == 2'b10)? en_i && bce_rd : 1'b0;
assign bce12_o = (pingpang_i == 2'b10)? en_i && bce_rd : 1'b0;
assign bce13_o = (pingpang_i == 2'b10)? en_i && bce_rd : 1'b0;
assign bce14_o = (pingpang_i == 2'b10)? en_i && bce_rd : 1'b0;
assign bce15_o = (pingpang_i == 2'b10)? en_i && bce_rd : 1'b0;

assign braddr00_o =(pingpang_i == 2'b01)? {1'b0, braddr} : 4'b0;  
assign braddr01_o =(pingpang_i == 2'b01)? {1'b0, braddr} : 4'b0;  
assign braddr02_o =(pingpang_i == 2'b01)? {1'b0, braddr} : 4'b0;  
assign braddr03_o =(pingpang_i == 2'b01)? {1'b0, braddr} : 4'b0;  
assign braddr04_o =(pingpang_i == 2'b01)? {1'b0, braddr} : 4'b0;  
assign braddr05_o =(pingpang_i == 2'b01)? {1'b0, braddr} : 4'b0;  
assign braddr06_o =(pingpang_i == 2'b01)? {1'b0, braddr} : 4'b0;  
assign braddr07_o =(pingpang_i == 2'b01)? {1'b0, braddr} : 4'b0; 

assign braddr08_o =(pingpang_i == 2'b10)? {1'b0, braddr} : 4'b0;  
assign braddr09_o =(pingpang_i == 2'b10)? {1'b0, braddr} : 4'b0;  
assign braddr10_o =(pingpang_i == 2'b10)? {1'b0, braddr} : 4'b0;  
assign braddr11_o =(pingpang_i == 2'b10)? {1'b0, braddr} : 4'b0;  
assign braddr12_o =(pingpang_i == 2'b10)? {1'b0, braddr} : 4'b0;  
assign braddr13_o =(pingpang_i == 2'b10)? {1'b0, braddr} : 4'b0;  
assign braddr14_o =(pingpang_i == 2'b10)? {1'b0, braddr} : 4'b0;  
assign braddr15_o =(pingpang_i == 2'b10)? {1'b0, braddr} : 4'b0;    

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
        braddr <= 3'h0;
    end 
    else if((braddr == end_addr) && en_i) begin
	    braddr <= 3'h0;
    end
    else if(start_i) begin
        braddr <= 3'h0;
    end
    else if(start_r && en_i) begin
        braddr <= braddr + 3'h1;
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
    end
    else if((pingpang_i == 2'b01) && brvalid_en) begin
        data_o <= {brdata07_i, brdata06_i, brdata05_i, brdata04_i, brdata03_i, brdata02_i, brdata01_i, brdata00_i};
    end
    else if((pingpang_i == 2'b10) && brvalid_en) begin
        data_o <= {brdata15_i, brdata14_i, brdata13_i, brdata12_i, brdata11_i, brdata10_i, brdata09_i, brdata08_i};
    end
end

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        fifo_en_o <= 1'b0;
    end else begin
        fifo_en_o <= brvalid_en;
    end
end

//***********************************  SEQUENTIAL LOGIC    END **************************************************//

// ************************************************************** //

endmodule
