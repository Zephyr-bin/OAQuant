// **************************************************************
//Company      : 
//
// File name   : add_1.v
// Module name : add_1
//
// Author      : Wang xinyu
// Email       : nwangxy@qq.com
// Data        : 2024/1/4
// Version     : 1.0
//
// Abstract    : half adder
// Called by   : 
//
// Modification history
// ------------------------------------------------------------------------------------------------------
//
`timescale 1ns/1ps

module add_1(
    x, 
    y, 
    ci, 
    f
);
	 input x, y, ci;

	 output f;
	 
	 assign f = x ^ y ^ ci;

endmodule
