// Cyclone II Button & LED Blink Example
// Steve Buer
// Olympic College

module top(
	input clk, 
	input btn, 
	output led1, // D6 on board
	output led2, // D4 on board
	output led3  // D2 on board
);

reg [23:0]cnt;

always @(posedge(clk)) cnt <= cnt + 1'b1;

/* blink */
assign led1 = cnt[23];

/* off */
assign led2 = 1'b1;

/* button controlled */
assign led3 = btn;

endmodule