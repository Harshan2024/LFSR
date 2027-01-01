module NEWYEAR_FIREWORKS (
    input clk,
    input rst_n,
    output reg [7:0] LED
);

reg [3:0] pattern_count;

always @(posedge clk or negedge rst_n)
begin
    if (!rst_n)
   	 begin
      	    pattern_count <= 4'd0;
       	    LED <= 8'b00000000;
   	 end

    else
    	begin
        case (pattern_count)

            4'd0:  LED <= 8'b00000001;
            4'd1:  LED <= 8'b00000010;
            4'd2:  LED <= 8'b00000100;
            4'd3:  LED <= 8'b00001000;
            4'd4:  LED <= 8'b00010000;
            4'd5:  LED <= 8'b00100000;
            4'd6:  LED <= 8'b01000000;
            4'd7:  LED <= 8'b10000000;

            
            4'd8:  LED <= 8'b01000000;
            4'd9:  LED <= 8'b00100000;
            4'd10: LED <= 8'b00010000;
            4'd11: LED <= 8'b00001000;
            4'd12: LED <= 8'b00000100;
            4'd13: LED <= 8'b00000010;

            
            4'd14: LED <= 8'b11111111;

            
            4'd15: LED <= 8'b00000000;

            default: LED <= 8'b00000000;

        endcase

        
        if (pattern_count == 4'd15)
            pattern_count <= 4'd0;
        else
            pattern_count <= pattern_count + 4'd1;

    end
end

endmodule

