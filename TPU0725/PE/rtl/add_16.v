// **************************************************************
//Company      :
//
// File name   : add_16.v
// Module name : add_16
//
// Author      : Wang xinyu
// Email       : nwangxy@qq.com
// Data        : 2024/1/4
// Version     : 1.0
//
// Abstract    : 16bit carry ahead adder
// Called by   : 
//
// Modification history
// ------------------------------------------------------------------------------------------------------
//
`timescale 1ns/1ps

module add_16(
    ADD16_A, 
    ADD16_B, 
    ADD16_CIN,
    ADD_OUT,
    ADD_G, 
    ADD_P  
);
	 
    input [15:0] ADD16_A, ADD16_B;
    input [0:0] ADD16_CIN;

    output [15:0] ADD_OUT;
    output [0:0] ADD_G, ADD_P;
	 
    wire [0:0] c_inter;
	 //output [0:0] c_inter;
    wire [1:0] g,p; 
	 //output[1:0] g,p; 
	 
    add_8 ADD8_unit_1 (                 
         .ADD8_A(ADD16_A[7:0]), 
         .ADD8_B(ADD16_B[7:0]), 
         .ADD8_CIN(ADD16_CIN), 
         .ADD_OUT(ADD_OUT[7:0]), 
         .ADD_G(g[0]), 
         .ADD_P(p[0])
        );
        	 
    add_8 ADD8_unit_2 (                 
       .ADD8_A(ADD16_A[15:8]), 
       .ADD8_B(ADD16_B[15:8]), 
       .ADD8_CIN(c_inter[0]), 
       .ADD_OUT(ADD_OUT[15:8]), 
       .ADD_G(g[1]), 
       .ADD_P(p[1])
       );	

    assign c_inter[0] = g[0] | (p[0] & ADD16_CIN);
	 
    assign ADD_G = g[1] | (p[1] & g[0]);
    assign ADD_P = p[1] & p[0];
	
	 
			 
endmodule
