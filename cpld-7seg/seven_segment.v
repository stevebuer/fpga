// 7 Segment Driver
// Steve Buer
// Olympic College

module seven_segment(
	input [3:0]data,
	output [7:0]seg_cat
);

reg [7:0]tmp;

always @(data)
begin
	case (data)
		4'd0: tmp <= 8'b00011000;
		default: tmp <= 8'b11111111; // display E code
	endcase
end

assign seg_cat = tmp;

endmodule
	