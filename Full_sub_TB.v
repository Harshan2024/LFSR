`timescale 1ns/1ps

module FULL_SUBTRACTOR_tb;

reg A, B, Bin;
wire Difference, Bout;

FULL_SUBTRACTOR DUT (.A(A), .B(B), .Bin(Bin), .Difference(Difference), .out(out));

initial
	begin

    	$dumpfile("FULL_SUBTRACTOR.vcd");
    	$dumpvars(0, FULL_SUBTRACTOR_tb);

    	$monitor("A=%b B=%b Bin=%b Difference=%b Bout=%b", A, B, Bin, Difference, out);

    	A=0; B=0; Bin=0; #10;
    	A=0; B=0; Bin=1; #10;
    	A=0; B=1; Bin=0; #10;
    	A=0; B=1; Bin=1; #10;
    	A=1; B=0; Bin=0; #10;
    	A=1; B=0; Bin=1; #10;
    	A=1; B=1; Bin=0; #10;
    	A=1; B=1; Bin=1; #10;

    	$finish;

	end

endmodule

