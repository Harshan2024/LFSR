`timescale 1ns/1ps

module NEWYEAR_FIREWORKS_tb;

reg clk;
reg rst_n;

wire [7:0] LED;

NEWYEAR_FIREWORKS DUT (.clk(clk), .rst_n(rst_n), .LED(LED));


always #5 clk = ~clk;


initial
	begin

    	clk = 0;
    	rst_n = 0;

    	$dumpfile("NEWYEAR_FIREWORKS.vcd");
    	$dumpvars(0, NEWYEAR_FIREWORKS_tb);

    	$monitor("Time=%0t | Reset=%b | LED=%b", $time, rst_n, LED);
    	#12;
    	rst_n = 1;

    	#160;

    	$finish;

	end

endmodule

