module DEMUX1x4_tb;

reg D;
reg S1, S0;

wire Y0, Y1, Y2, Y3;

DEMUX1x4 DUT (.D(D), .S1(S1), .S0(S0), .Y0(Y0), .Y1(Y1), .Y2(Y2), .Y3(Y3));

initial
	begin

    	$dumpfile("DEMUX1x4.vcd");
    	$dumpvars(0, DEMUX1x4_tb);

    	$monitor("S1=%b S0=%b D=%b Y0=%b Y1=%b Y2=%b Y3=%b", S1, S0, D, Y0, Y1, Y2, Y3);

    	S1=0; S0=0; D=0; #10;
    	S1=0; S0=0; D=1; #10;

    	S1=0; S0=1; D=0; #10;
   	S1=0; S0=1; D=1; #10;

  	S1=1; S0=0; D=0; #10;
   	S1=1; S0=0; D=1; #10;

    	S1=1; S0=1; D=0; #10;
    	S1=1; S0=1; D=1; #10;

    	$finish;

end

endmodule

