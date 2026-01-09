module bank_src1 (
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
input [127:0] bwdata;
output brvalid;
output reg[127:0] brdata;

reg [15:0] wea;
reg [0:0] addra;
reg [127:0] dina;
wire [127:0] douta;
reg [8:0]mod_32bit_addr_r1;
reg [8:0]mod_64bit_addr_r1;
reg [8:0]mod_32bit_addr;
reg [8:0]mod_64bit_addr;
reg [1:0] mod_r1;
reg [1:0] mod_r2;
always @(posedge clk or negedge rst_n)
begin
    if(~rst_n)
    begin
	mod_32bit_addr_r1 <= 9'b0;
	mod_64bit_addr_r1 <= 9'b0;
	mod_32bit_addr    <= 9'b0;
	mod_64bit_addr    <= 9'b0;
	mod_r1            <= 2'b0;
	mod_r2            <= 2'b0;
    end
    else 
    begin
	mod_32bit_addr_r1 <= ({5'b0,addr[1:0]} << 5);
	mod_64bit_addr_r1 <= ({6'b0,addr[0]} << 6); 
	mod_32bit_addr    <= mod_32bit_addr_r1;
	mod_64bit_addr    <= mod_64bit_addr_r1; 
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
    2'b00: begin
      dina = {8{bwdata[15:0]}};
      wea = 16'b0000000000000011 << (addr << 1);
      addra = addr[3] & bce;
    end
    2'b01: begin
      dina = {4{bwdata[31:0]}};
      wea = 16'b0000000000001111 << (addr << 2);
      addra = addr[2] & bce;
    end
    2'b10: begin
      dina = 'd0;
      wea = 16'b0;
      addra = addr[1] & bce;
    end
    2'b11: begin
      dina = bwdata;
      wea = 16'hFFFF;
      addra = addr[0] & bce;
    end
  endcase
end
always @(*)
begin
  brdata = 0;
  case (mod_r2)
    2'b00: begin
      brdata = 'd0;
    end
    2'b01: begin
      brdata = (douta & (128'h0000_0000_0000_0000_0000_0000_ffff_ffff << mod_32bit_addr)) >>mod_32bit_addr;
    end
    2'b10: begin
      brdata = (douta & (128'h0000_0000_0000_0000_ffff_ffff_ffff_ffff << mod_64bit_addr)) >>mod_64bit_addr;
    end
    2'b11: begin
      brdata = douta[127:0];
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

bram_128_2 u_bram_128_2 (
  .clka(clk),
  .ena(1'b1),
  .wea(wea & {16{bwren & bce}}),
  .addra(addra),
  .dina(dina),
  .rsta(~rst_n),
  .rsta_busy(),
  .douta(douta)
);
endmodule
