# fpga/program.tcl : program the connected Boolean Board with a built bitstream (Sahej Goel, 2025112004)
#   cd fpga
#   vivado -mode batch -source program.tcl -tclargs top_cla4      (or top_simd8)
# Uses fpga/out/<top>/<top>.bit from build.tcl. The board must be connected by USB and powered
# (the Boolean Board's programming circuit appears as a Digilent/FTDI JTAG cable).

if {[llength $argv] < 1} { puts "usage: vivado -mode batch -source program.tcl -tclargs top_cla4|top_simd8"; exit 1 }
set top  [lindex $argv 0]
set here [file dirname [file normalize [info script]]]
set bit  [file join $here out $top $top.bit]
if {![file exists $bit]} { puts "ERROR: $bit not found; run build.tcl first"; exit 1 }

if {[catch {open_hw_manager}]} { open_hw }      ;# open_hw_manager since Vivado 2020.1, open_hw before
connect_hw_server
if {[llength [get_hw_targets]] == 0} { puts "ERROR: no JTAG target found (board connected and on?)"; exit 1 }
open_hw_target
set dev [lindex [get_hw_devices xc7s50*] 0]
if {$dev eq ""} { puts "ERROR: no xc7s50 on the JTAG chain; found: [get_hw_devices]"; exit 1 }
current_hw_device $dev
set_property PROGRAM.FILE $bit $dev
program_hw_devices $dev
refresh_hw_device $dev
puts "programmed $dev with $bit"
close_hw_target
disconnect_hw_server
exit 0
