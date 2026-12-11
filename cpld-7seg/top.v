// MAX II CPLD 7-Segment Driver
// Steve Buer
// Olympic College

module top(
	input clk,
	output led
);

/* Test Data */
wire [3:0]d = 4'h7;
wire [7:0]seg_cat;

/* Blink LED */
reg [26:0]cnt;

always @(posedge(clk)) cnt <= cnt + 1'b1;

assign led = cnt[26];

/* 7 Segment Driver */

seven_segment SEG7(
	.data(d),
	.seg_cat(seg_cat)
);

endmodule