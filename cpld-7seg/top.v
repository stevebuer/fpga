// MAX II CPLD 7-Segment Driver
// Steve Buer
// Olympic College

module top(
	input clk,
	output led
);

reg [26:0]cnt;

always @(posedge(clk)) cnt <= cnt + 1'b1;

/* blink */

assign led = cnt[26];

endmodule