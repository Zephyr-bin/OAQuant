// **************************************************************
//Company      :
//
// File name   : CLA_4.v
// Module name : CLA_4
//
// Author      : Wang xinyu
// Email       : nwangxy@qq.com
// Data        : 2024/1/4
// Version     : 1.0
//
// Abstract    : Carry of advanced carry adder4
// Called by   : 
//
// Modification history
// ------------------------------------------------------------------------------------------------------
//
`timescale 1ns/1ps

module CLA_4(
	c0, 
	x, 
	y, 
	cout, 
	g4, 
	p4
);
	 input [3:0] x,y;
	 input [0:0] c0;
     
	 output [2:0] cout;
	 output [0:0] g4,p4;

	 wire [3:0] g,p;
	 
	 //Generate propagation variables
	 assign g = x & y;
	 assign p = x | y;
	 
	 //Carry
	 assign cout[0] = g[0] | (p[0] & c0);
	 assign cout[1] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & c0);
	 assign cout[2] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & c0);
	 
	 //c[4]= g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0]) | (p[3] & p[2] & p[1] & p[0] & c0);
	 assign g4 = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0]);
	 assign p4 = p[3] & p[2] & p[1] & p[0];
			 
endmodule
