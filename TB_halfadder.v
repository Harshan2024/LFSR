`timescale 1ns/1ps

module HALF_ADDER_tb;

reg A, B;
wire Sum, Carry;

HALF_ADDER DUT (.A(A), .B(B), .Sum(Sum), .Carry(Carry));

initial
	begin

	$dumpfile("HALF_ADDER.vcd");
    	$dumpvars(0, HALF_ADDER_tb);

	$monitor("A=%b B=%b Sum=%b Carry=%b", A, B, Sum, Carry);

	A=0; B=0; #10;
   	A=0; B=1; #10;
    	A=1; B=0; #10;
    	A=1; B=1; #10;

    	$finish;

	end

endmodule
