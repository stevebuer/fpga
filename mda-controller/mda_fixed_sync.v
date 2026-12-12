// MDA Controller Sync Module
// Steve Buer
// Olympic College

module mda_fixed_sync (
    input  wire       clk_pix,     // 16.250 MHz from ALTPLL c0
    input  wire       rst_n,       // Tie to pll_locked (or button & pll_locked)
    output reg        hsync,       // MDA H-Sync: active high
    output reg        vsync,       // MDA V-Sync: active low
    output reg        video_out,   // Monochrome video bit
    output reg        intensity_out
);

// Horizontal timing (882 pixels/line)
localparam integer H_TOTAL      = 882;
localparam integer H_ACTIVE     = 720;
localparam integer H_SYNC_START = 738;
localparam integer H_SYNC_END   = 846;

// Vertical timing (370 lines/frame)
localparam integer V_TOTAL      = 370;
localparam integer V_ACTIVE     = 350;
localparam integer V_SYNC_START = 356;
localparam integer V_SYNC_END   = 360;

reg [9:0] h_cnt;
reg [8:0] v_cnt;

wire in_active = (h_cnt < H_ACTIVE) && (v_cnt < V_ACTIVE);

always @(posedge clk_pix or negedge rst_n) 
begin
	   /* in reset state */
		if (!rst_n) 
		begin
            h_cnt         <= 10'd0;
            v_cnt         <= 9'd0;
            hsync         <= 1'b0;
            vsync         <= 1'b1;
            video_out     <= 1'b0;
            intensity_out <= 1'b0;
		 end else 
		 /* not in reset state */
		 begin
            /* Horizontal & vertical free-running counters */
            
				/* end of scan line? */
				if (h_cnt == H_TOTAL - 1) 
				begin
                h_cnt <= 10'd0;
					 /* bottom of screen? */
                if (v_cnt == V_TOTAL - 1)
                    v_cnt <= 9'd0;
                else
						  /* next scan line */
                    v_cnt <= v_cnt + 9'd1;
            end else	
				begin
				    /* not end of scan line */
                h_cnt <= h_cnt + 10'd1;
            end

       /* sync output signals */
       hsync <= (h_cnt >= H_SYNC_START) && (h_cnt < H_SYNC_END);
       vsync <= ~((v_cnt >= V_SYNC_START) && (v_cnt < V_SYNC_END));

       /* Simple fixed test pattern: 1-pixel border + vertical intensity/grid bars */
       if (!in_active) 
		 begin
			   /* output off if not in active area */
            video_out     <= 1'b0;
            intensity_out <= 1'b0;
       end else if (h_cnt == 0 || h_cnt == H_ACTIVE - 1 || v_cnt == 0 || v_cnt == V_ACTIVE - 1 ||
                   (h_cnt[5:0] == 6'd0)) 
		 begin
				 /* draw a border and 2^6 wide green bars */
             video_out     <= 1'b1;
             intensity_out <= (h_cnt >= 10'd360); // Brighter on right half
       end else 
		 begin
				 /* black bars elsewhere */
             video_out     <= 1'b0;
             intensity_out <= 1'b0;
       end
    end
end

endmodule