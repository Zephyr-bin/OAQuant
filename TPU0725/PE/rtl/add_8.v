// **************************************************************
//Company      : 
//
// File name   : add_8.v
// Module name : add_8
//
// Author      : Wang xinyu
// Email       : nwangxy@qq.com
// Data        : 2024/1/4
// Version     : 1.0
//
// Abstract    : 8bit carry ahead adder
// Called by   : 
//
// Modification history
// ------------------------------------------------------------------------------------------------------
//
`timescale 1ns/1ps

module add_8(
    ADD8_A, 
    ADD8_B, 
    ADD8_CIN, 
    ADD_OUT, 
    ADD_G, 
    ADD_P
);
	 
    input [7:0] ADD8_A, ADD8_B;
    input [0:0] ADD8_CIN;
    output [7:0] ADD_OUT;
    output [0:0] ADD_G, ADD_P;
	 
    wire [0:0] c_inter;
	 //output [2:0] c_inter;
    wire [1:0] g,p; 
	 //output[3:0] g,p; 
	 
	add_4 ADD4_unit_1 (
		 .x(ADD8_A[3:0]), 
		 .y(ADD8_B[3:0]), 
		 .c0(ADD8_CIN), 
		 .f(ADD_OUT[3:0]), 
		 .g4(g[0]), 
		 .p4(p[0])
		 );
	 
	add_4 ADD4_unit_2 (
		 .x(ADD8_A[7:4]), 
		 .y(ADD8_B[7:4]), 
		 .c0(c_inter[0]), 
		 .f(ADD_OUT[7:4]), 
		 .g4(g[1]), 
		 .p4(p[1])
		 );	

    assign c_inter[0] = g[0] | (p[0] & ADD8_CIN);
	 
    assign ADD_G = g[1] | (p[1] & g[0]);
    assign ADD_P = p[1] & p[0];
			 
endmodule
