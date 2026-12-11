# Load Quartus II Tcl flow package
load_package flow

# Open the project
project_open button-blink

# Run full compilation (Synthesis, Fitter, Assembler, TimeQuest)
execute_flow -compile

# Close project cleanly
project_close
