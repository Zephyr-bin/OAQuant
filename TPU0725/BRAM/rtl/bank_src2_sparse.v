module bank_src2_sparse (
    clk,
    rst_n,
    bce,
    mod,
    bwren,
    addr,
    bwdata,
    brdata,
    brvalid
);

input clk;
input rst_n;
input bce;
input [1:0] mod; // 0: 16bits, 1: 32bits  2: 64bits  3: 128bits
input bwren; // 0: read, 1: write
input [3:0] addr;
input [63:0] bwdata;
output brvalid;
output reg[31:0] brdata;

reg [7:0] wea;
reg [2:0] addra;
reg [63:0] dina;
wire [63:0] douta;
reg [0:0]mod_32bit_addr_r1;
reg [0:0]mod_32bit_addr;
reg [1:0] mod_r1;
reg [1:0] mod_r2;
always @(posedge clk or negedge rst_n)
begin
    if(~rst_n)
    begin
        mod_32bit_addr_r1 <= 'b0;
        mod_32bit_addr    <= 'b0;
        mod_r1            <= 2'b0;
        mod_r2            <= 2'b0;
    end
    else 
    begin
        mod_32bit_addr_r1 <= addr[0:0];
        mod_32bit_addr    <= mod_32bit_addr_r1;
        mod_r1            <= mod;
        mod_r2            <= mod_r1;
    end
end
always @(*)
begin
  dina = 0;
  wea = 0;
  addra = 0;
  case (mod)
    2'b00,2'b11: begin
      dina = 'b0;
      wea = 'b0;
      addra = 'b0;
    end
    2'b01: begin
      dina = {2{bwdata[31:0]}};
      wea = 8'h0f << ({2'b0,addr[0:0]}<<2);
      addra = addr[3:1];
    end
    2'b10: begin
      dina = bwdata;
      wea = 8'hff;
      addra = addr[2:0];
    end
  endcase
end
always @(*)
begin
  brdata = 0;
  case (mod_r2)
    2'b00,2'b11,2'b10: begin
      brdata = 'd0;
    end
    2'b01: begin
      brdata = mod_32bit_addr ? douta[63:32] : douta[31:0];
    end
  endcase
end


reg brvalid_r1;
reg brvalid_r2;
wire brvalid_t;
assign brvalid_t = bce & (~bwren);
always @(posedge clk or negedge rst_n)
begin
  if (~rst_n)
  begin
    brvalid_r1 <= 0;
    brvalid_r2 <= 0;
  end
  else
  begin
    brvalid_r1 <= brvalid_t;
    brvalid_r2 <= brvalid_r1;
  end
end
assign brvalid = brvalid_r2;

bram_64_8 u_bram_64_8 (
  .clka(clk),
  .ena(1'b1),
  .wea(wea & {8{bwren & bce}}),
  .addra(addra),
  .dina(dina),
  .rsta(~rst_n),
  .rsta_busy(),
  .douta(douta)
);
endmodule
