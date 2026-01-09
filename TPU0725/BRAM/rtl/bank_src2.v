module bank_src2 (
    clk,
    rst_n,
    bce,
    bwren,
    addr,
    bwdata,
    brdata,
    brvalid
);

input clk;
input rst_n;
input bce;
input bwren; // 0: read, 1: write
input [3:0] addr;
input [31:0] bwdata;
output brvalid;
output [31:0] brdata;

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

bram_32_16 u_bram_32_16 (
  .clka(clk),
  .ena(1'b1),
  .wea(bwren & bce),
  .addra(addr),
  .dina(bwdata),
  .rsta(~rst_n),
  .rsta_busy(),
  .douta(brdata)
);
endmodule
