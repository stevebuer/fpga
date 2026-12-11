# Build script for the Nios II PWM project
# Run with: quartus_sh -t build.tcl

# Regenerate Qsys HDL if the synthesis folder does not exist yet
if {![file exists "nios2_sys/synthesis/nios2_sys.qip"]} {
    puts "Generating Qsys system from nios2_sys.qsys..."
    exec qsys-generate nios2_sys.qsys --synthesis=VERILOG
}

# Load Quartus II Tcl flow package and compile the project
load_package flow
project_open nios2_gpio
execute_flow -compile
project_close
