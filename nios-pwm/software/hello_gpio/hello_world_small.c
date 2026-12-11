// NIOS 2 count on LEDs and read button
// Steve Buer, Olympic College

#include "sys/alt_stdio.h"
#include "system.h"
#include "altera_avalon_pio_regs.h"
#include "unistd.h"

int main() {
    alt_putstr("Nios II SoC booted on Cyclone II EP2C5!\n");

    alt_u8 counter = 0;

    while (1) {
        // Read active-low push button (0 = pressed, 1 = released)
        alt_u8 btn_state = IORD_ALTERA_AVALON_PIO_DATA(BTN_PIO_BASE);

        if ((btn_state & 0x01) == 0) {
            // Button pressed: turn BOTH software LEDs ON (active-low -> 0b00)
            IOWR_ALTERA_AVALON_PIO_DATA(LED_PIO_BASE, 0x0);
            alt_putstr("Button pressed!\n");
        } else {
            // Button released: count slowly in binary on led[2:1]
            IOWR_ALTERA_AVALON_PIO_DATA(LED_PIO_BASE, ~counter & 0x03);
            counter++;
        }

        usleep(250000); // 250 ms delay
    }

    return 0;
}
