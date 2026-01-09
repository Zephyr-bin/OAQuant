`timescale 1ns/1ps
module compressor42 #(parameter DATA_WIDTH = 25)
(
  input  [DATA_WIDTH - 1 : 0]  a,
  input  [DATA_WIDTH - 1 : 0]  b,
  input  [DATA_WIDTH - 1 : 0]  c,
  input  [DATA_WIDTH - 1 : 0]  d,
  input                        cin,
  output [DATA_WIDTH - 1 : 0]  sum,
  output [DATA_WIDTH - 1 : 0]  carry,
  output                       cout
  );
  

  wire [DATA_WIDTH - 1 : 0] s_temp, cin_arry, cout_arry;
  
  assign s_temp    = a ^ b ^ c;
  assign cout_arry = (a ^ b) & c | a & b;
  assign cin_arry  = {cout_arry[DATA_WIDTH - 2 : 0], cin};
  
  assign sum   = s_temp ^ d ^ cin_arry;
  assign carry = (s_temp ^ d) & cin_arry | s_temp & d;
  assign cout  = cout_arry[DATA_WIDTH - 1];  
 
endmodule
