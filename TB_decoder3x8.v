`timescale 1ns/1ps

module DECODER3x8_tb;

reg E, A, B, C;

wire Y0, Y1, Y2, Y3;
wire Y4, Y5, Y6, Y7;

DECODER3x8 DUT (.E(E), .A(A), .B(B), .C(C), .Y0(Y0), .Y1(Y1), .Y2(Y2), .Y3(Y3), .Y4(Y4), .Y5(Y5), .Y6(Y6), .Y7(Y7));

initial
	begin

    	$dumpfile("DECODER3x8.vcd");
    	$dumpvars(0, DECODER3x8_tb);

    	$monitor("E=%b A=%b B=%b C=%b Y0=%b Y1=%b Y2=%b Y3=%b Y4=%b Y5=%b Y6=%b Y7=%b", E, A, B, C, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

   
    	E=0; A=0; B=0; C=0; #10;
    	E=0; A=0; B=0; C=1; #10;
   	E=0; A=0; B=1; C=0; #10;
   	E=0; A=0; B=1; C=1; #10;
    	E=0; A=1; B=0; C=0; #10;
   	E=0; A=1; B=0; C=1; #10;
   	E=0; A=1; B=1; C=0; #10;
   	E=0; A=1; B=1; C=1; #10;

    
    	E=1; A=0; B=0; C=0; #10;
    	E=1; A=0; B=0; C=1; #10;
    	E=1; A=0; B=1; C=0; #10;
    	E=1; A=0; B=1; C=1; #10;
    	E=1; A=1; B=0; C=0; #10;
    	E=1; A=1; B=0; C=1; #10;
    	E=1; A=1; B=1; C=0; #10;
    	E=1; A=1; B=1; C=1; #10;

    	$finish;

	end

endmodule

