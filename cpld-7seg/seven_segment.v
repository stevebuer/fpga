// 7 Segment Driver
// Steve Buer
// Olympic College

module seven_segment(
	input [3:0]data,
	output [7:0]seg_cat
);

always @(data)
begin
	case 4'd0: seg_cat <= 8'b00011000;
	default: seg_cat <= 8'b11111111; // display E code
end

endmodule
	