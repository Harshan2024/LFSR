module FULL_SUBTRACTOR (
    input A,
    input B,
    input Bin,
    output Difference,
    output out
);

	assign Difference = A ^ B ^ Bin;

	assign out = (~A & B) |(~A & Bin) |(B & Bin);

endmodule

