`timescale 1ns/1ps
module compressor32 #(parameter DATA_WIDTH = 8) 
(
    in1,in2,in3,sum,cout 
);
    input   [DATA_WIDTH-1 : 0]  in1,in2,in3;
    output  [DATA_WIDTH-1 : 0]  sum,cout;

assign sum = in1^in2^in3;//sum
assign cout = ((in1&in2)|((in1^in2)&in3));//cout

endmodule  