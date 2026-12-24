module MUX4x1_tb;

reg A, B, C, D;
reg S1, S0;

wire Y;

MUX4x1 DUT (.A(A), .B(B), .C(C), .D(D), .S1(S1), .S0(S0), .Y(Y));

initial
	begin

	 $dumpfile("MUX4x1.vcd");
	 $dumpvars(0, MUX4x1_tb);

    	 $monitor("S1=%b S0=%b A=%b B=%b C=%b D=%b Y=%b", S1, S0, A, B, C, D, Y);

	    S1=0; S0=0; A=0; B=1; C=1; D=1; #10;
   	    S1=0; S0=0; A=1; B=0; C=0; D=0; #10;
 
    	    S1=0; S0=1; A=1; B=0; C=1; D=1; #10;
            S1=0; S0=1; A=0; B=1; C=0; D=0; #10;

            S1=1; S0=0; A=1; B=1; C=0; D=1; #10;
            S1=1; S0=0; A=0; B=0; C=1; D=0; #10;

            S1=1; S0=1; A=1; B=1; C=1; D=0; #10;
            S1=1; S0=1; A=0; B=0; C=0; D=1; #10;

    	$finish;

end

endmodule

