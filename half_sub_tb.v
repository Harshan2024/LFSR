`timescale 1ns/1ps

module HALF_SUBTRACTOR_tb;

reg A, B;
wire Difference, Borrow;

HALF_SUBTRACTOR DUT (.A(A), .B(B), .Difference(Difference), .Borrow(Borrow));

initial
	begin

    	$dumpfile("HALF_SUBTRACTOR.vcd");
    	$dumpvars(0, HALF_SUBTRACTOR_tb);

    	$monitor("A=%b B=%b Difference=%b Borrow=%b", A, B, Difference, Borrow);

    	A=0; B=0; #10;
    	A=0; B=1; #10;
    	A=1; B=0; #10;
    	A=1; B=1; #10;

    	$finish;

	end

endmodule

