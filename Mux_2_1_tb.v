module Mux_2_1_tb;
	reg a,b,s;
	wire y;
	
	 Mux_2_1 dut (.a(a), .b(b), .s(s), .y(y));


initial
	begin
	$dumpfile("MUX2x1.vcd");
	$dumpvars(0, Mux_2_1_tb);

    	$monitor("A=%b B=%b S=%b Y=%b", a, b, s, y);

   	 s=0; a=0; b=0; #10;
   	 s=0; a=0; b=1; #10;
   	 s=0; a=1; b=0; #10;
    	 s=0; a=1; b=1; #10;

   	 s=1; a=0; b=0; #10;
    	 s=1; a=0; b=1; #10;
    	 s=1; a=1; b=0; #10;
    	 s=1; a=1; b=1; #10;

    	$finish;
	end

endmodule
