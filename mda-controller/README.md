# FPGA IBM XT MDA Controller

IBM XT Monochrome Display Adapter

## Design

### Block Diagram

```mermaid
flowchart LR
    subgraph FPGA["Altera Cyclone II FPGA"]
        OSC["50 MHz Osc"] --> PLL["ALTPLL"]
        PLL -->|"16.257 MHz c0"| CRTC["CRTC / Sync Gen<br/>80x25 & 14-row cnt"]
        PLL -.->|"14.318 MHz c1<br/>(future EGA/CGA)"| CRTC

        SRC["Test Pattern /<br/>Soft-Core / ISA Bridge"] -->|"Port A Write"| VRAM["M4K Video RAM<br/>4 KB Dual-Port"]
        CRTC -->|"addr = row*80 + col"| VRAM

        VRAM -->|"ASCII byte"| FONT["M4K Font RAM<br/>8 KB .mif"]
        CRTC -->|"scanline row[3:0]"| FONT

        VRAM -->|"Attr byte"| ATTR["Attr & Blink Logic<br/>underline row 13, blink,<br/>reverse, blank"]
        CRTC -->|"row_line & blink phase"| ATTR

        FONT -->|"8-bit glyph row"| SR["9-Bit Shift Reg<br/>0xC0-0xDF 9th-dot dup"]
        CRTC -->|"dot_cnt / load"| SR

        SR -->|"pixel_bit"| ATTR
        ATTR -->|"palette index"| PAL["16x6 Palette Regs"]
        PAL -->|"RGBI 6-bit (3.3V)"| BUF["74HCT244 / 74AHCT244<br/>TTL Buffer (5V)"]
        CRTC -->|"HSYNC, VSYNC (3.3V)"| BUF
    end

    BUF -->|"DE-9 TTL"| MON["Magnavox Multisync<br/>Monitor"]
```

### Screen Dimensions

![IBM MDA screen dimensions](screen-dimensions.svg)

## References

* [Character ROMS](viler-int10h/vga-text-mode-fonts)
* [MDA Spec](todo.txt)
