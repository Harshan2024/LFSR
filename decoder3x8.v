module DECODER3x8 (
    input E,
    input A,
    input B,
    input C,
    output Y0,
    output Y1,
    output Y2,
    output Y3,
    output Y4,
    output Y5,
    output Y6,
    output Y7
);

	assign Y0 = E & ~A & ~B & ~C;
	assign Y1 = E & ~A & ~B &  C;
	assign Y2 = E & ~A &  B & ~C;
	assign Y3 = E & ~A &  B &  C;
	assign Y4 = E &  A & ~B & ~C;
	assign Y5 = E &  A & ~B &  C;
	assign Y6 = E &  A &  B & ~C;
	assign Y7 = E &  A &  B &  C;

endmodule
