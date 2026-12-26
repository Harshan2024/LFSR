module DECODER2x4 (
    input E,
    input A,
    input B,
    output Y0,
    output Y1,
    output Y2,
    output Y3
);

	assign Y0 = E & ~A & ~B;
	assign Y1 = E & ~A &  B;
	assign Y2 = E &  A & ~B;
	assign Y3 = E &  A &  B;

endmodule

