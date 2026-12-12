// MDA Controller Top Level
// Steve Buer
// Olympic College

module top(
	input clk,
	output hsync,
	output vsync,
	output video_out,
	output intensity_out
);

wire sys_rst_n;
wire clk_pix;
wire pll_locked;         

localparam KEY0 = 1; // fixme -- put button on interface board!

assign sys_rst_n = KEY0 & pll_locked;

mda_pll pll_inst (
    .areset (~KEY0),      /* ALTPLL areset is active-high */
    .inclk0 (clk),        /* Input clock from board pin */
    .c0     (clk_pix),    /* 16.250 MHz pixel clock output */
    .locked (pll_locked)  /* Active-high lock indicator */
);

mda_fixed_sync MDA_SYNC(
    .clk_pix(c0),
    .rst_n(sys_rst_n),
    .hsync(hsync),
    .vsync(vsync),
    .video_out(video_out),
    .intensity_out(intensity_out)
);

endmodule