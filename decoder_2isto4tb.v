module DECODER2x4_tb;

reg E, A, B;
wire Y0, Y1, Y2, Y3;

DECODER2x4 DUT (.E(E), .A(A), .B(B), .Y0(Y0), .Y1(Y1), .Y2(Y2), .Y3(Y3));

initial
	begin

    	$dumpfile("DECODER2x4.vcd");
    	$dumpvars(0, DECODER2x4_tb);

    	$monitor("E=%b A=%b B=%b Y0=%b Y1=%b Y2=%b Y3=%b",E, A, B, Y0, Y1, Y2, Y3);

    	E=0; A=0; B=0; #10;
    	E=0; A=0; B=1; #10;
    	E=0; A=1; B=0; #10;
    	E=0; A=1; B=1; #10;

    	E=1; A=0; B=0; #10;
    	E=1; A=0; B=1; #10;
    	E=1; A=1; B=0; #10;
    	E=1; A=1; B=1; #10;

    	$finish;

	end

endmodule

