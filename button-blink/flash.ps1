quartus_sh -t build.tcl
if ($LASTEXITCODE -eq 0) {
    quartus_pgm -c "USB-Blaster" -m jtag -o "p;output_files/button-blink.sof"
}
