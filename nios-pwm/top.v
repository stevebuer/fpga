// NIOS 2 PWM and LED Control
// Steve Buer
// Olympic College

module top (
    input  wire       clk,  // PIN_17 (50 MHz)
    input  wire       btn,  // PIN_144 (Active-low button)
    output wire [2:0] led   // PIN_3, PIN_7, PIN_9 (Active-low LEDs)
);

    // 1. Hardware status at ~0.75 Hz
    reg [25:0] hw_counter;

    always @(posedge clk) begin
        hw_counter <= hw_counter + 1'b1;
    end

    assign led[0] = hw_counter[25];

    // 2. Nios II SoC Instance
    // Controls led[2:1] (PIN_9, PIN_7) and reads btn (PIN_144) via memory-mapped PIO
    nios2_sys u0 (
        .clk_clk       (clk),
        .reset_reset_n (1'b1),      // Tie active-low system reset high so CPU runs continuously
        .led_export    (led[2:1]),  // 2-bit output from led_pio
        .btn_export    (btn)        // 1-bit input to btn_pio
    );

endmodule
