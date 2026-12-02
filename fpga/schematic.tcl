# fpga/schematic.tcl : write the RTL schematic of a built top to PDF (needs the Vivado GUI)
# (Sahej Goel, 2025112004). Run after build.tcl:
#   cd fpga
#   vivado -mode gui -source schematic.tcl -tclargs top_cla4      (or top_simd8)
# Writes fpga/out/<top>/schematic.pdf (elaborated design: adder, registers, debouncers, display driver), then exits.

set top  [lindex $argv 0]
set here [file dirname [file normalize [info script]]]
set out  [file join $here out $top]
open_project [file join $out proj proj_$top.xpr]
synth_design -rtl -name rtl_1 -top $top -part xc7s50csga324-1
show_schematic [get_cells]
write_schematic -force -format pdf -orientation landscape [file join $out schematic.pdf]
puts "wrote [file join $out schematic.pdf]"
exit
