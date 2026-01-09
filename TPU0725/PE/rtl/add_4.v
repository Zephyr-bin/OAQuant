// **************************************************************
//Company      : 
//
// File name   : add_4.v
// Module name : add_4
//
// Author      : Wang xinyu
// Email       : nwangxy@qq.com
// Data        : 2024/1/4
// Version     : 1.0
//
// Abstract    : 4-bit carry ahead adder
// Called by   : 
//
// Modification history
// ------------------------------------------------------------------------------------------------------
//
`timescale 1ns/1ps

module add_4(
	x, 
	y, 
	c0, 
	f, 
	g4, 
	p4
);
	 
	 input [3:0] x, y;
	 input [0:0] c0;
	 output [3:0] f;
	 output [0:0] g4, p4;
	 
	 wire [2:0] cout;
	 
	 add_1 add1 (
		 .x(x[0]), 
		 .y(y[0]), 
		 .ci(c0), 
		 .f(f[0])
		 );
	 	 
	 add_1 add2 (
		 .x(x[1]), 
		 .y(y[1]), 
		 .ci(cout[0]), 
		 .f(f[1])
		 );	
		 
	 add_1 add3 (
		 .x(x[2]), 
		 .y(y[2]), 
		 .ci(cout[1]), 
		 .f(f[2])
		 );
		 
	 add_1 add4 (
		 .x(x[3]), 
		 .y(y[3]), 
		 .ci(cout[2]), 
		 .f(f[3])
		 );
	 
	 CLA_4 CLA4 (
		 .c0(c0), 
		 .x(x), 
		 .y(y), 
		 .cout(cout),
		 .g4(g4),
		 .p4(p4)
		 );

endmodule
