`timescale 1ns/1ps

module FULL_ADDER_tb;

reg A, B, Cin;
wire Sum, Cout;

FULL_ADDER DUT (.A(A), .B(B), .Cin(Cin), .Sum(Sum), .Cout(Cout));

initial
	begin

    	$dumpfile("FULL_ADDER.vcd");
    	$dumpvars(0, FULL_ADDER_tb);

    	$monitor("A=%b B=%b Cin=%b Sum=%b Cout=%b", A, B, Cin, Sum, Cout);

    	A=0; B=0; Cin=0; #10;
    	A=0; B=0; Cin=1; #10;
    	A=0; B=1; Cin=0; #10;
    	A=0; B=1; Cin=1; #10;
    	A=1; B=0; Cin=0; #10;
    	A=1; B=0; Cin=1; #10;
    	A=1; B=1; Cin=0; #10;
    	A=1; B=1; Cin=1; #10;

    	$finish;

	end

endmodule

