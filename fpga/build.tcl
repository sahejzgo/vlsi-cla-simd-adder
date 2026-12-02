# fpga/build.tcl : batch build for the Real Digital Boolean Board (xc7s50csga324-1) (Sahej Goel, 2025112004)
#
#   cd fpga
#   vivado -mode batch -source build.tcl -tclargs top_cla4      (or top_simd8)
#
# Creates the project in fpga/out/<top>/proj, runs synthesis, implementation and bitstream generation,
# and saves to fpga/out/<top>/:
#   <top>.bit, utilization.txt, util_hier.txt (per instance), timing_summary.txt, power.txt, drc.txt,
#   and schematic.pdf (see below).
# Schematic: write_schematic exports an open schematic window, which needs the Vivado GUI. In batch mode
# this script tries it and, if it fails, writes schematic_NOTE.txt; then run
#   vivado -mode gui -source schematic.tcl -tclargs <top>
# (opens the built project, writes out/<top>/schematic.pdf, exits).

if {[llength $argv] < 1} { puts "usage: vivado -mode batch -source build.tcl -tclargs top_cla4|top_simd8"; exit 1 }
set top  [lindex $argv 0]
if {$top ne "top_cla4" && $top ne "top_simd8"} { puts "ERROR: top must be top_cla4 or top_simd8"; exit 1 }
set here [file dirname [file normalize [info script]]]
set out  [file join $here out $top]
set part xc7s50csga324-1
file mkdir $out

# top_cla4: 3 sources. top_simd8: 4 sources.
if {$top eq "top_cla4"} {
  set srcs [list \
    [file join $here .. verilog cla4.v] \
    [file join $here common.v] \
    [file join $here top_cla4.v]]
} else {
  set srcs [list \
    [file join $here .. verilog cla4.v] \
    [file join $here .. verilog simd8.v] \
    [file join $here common.v] \
    [file join $here top_simd8.v]]
}
set xdc [file join $here [expr {$top eq "top_cla4" ? "boolean_cla4.xdc" : "boolean_simd8.xdc"}]]

create_project -force proj_$top [file join $out proj] -part $part
add_files -norecurse $srcs
add_files -fileset constrs_1 -norecurse [list $xdc]   ;# [list]: keeps a path with spaces as ONE file
set_property top $top [current_fileset]
update_compile_order -fileset sources_1

# ---- synthesis
launch_runs synth_1 -jobs 4
wait_on_run synth_1
if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} { puts "ERROR: synthesis failed"; exit 1 }

# ---- implementation + bitstream
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} { puts "ERROR: implementation failed"; exit 1 }

# ---- reports on the routed design
open_run impl_1
report_utilization    -file [file join $out utilization.txt]
report_utilization -hierarchical -file [file join $out util_hier.txt]   ;# per instance: adder, debouncers, synchroniser, display
report_timing_summary -max_paths 10 -file [file join $out timing_summary.txt]
report_power          -file [file join $out power.txt]
report_drc            -file [file join $out drc.txt]
set wns [get_property SLACK [get_timing_paths -max_paths 1 -nworst 1 -setup]]
set whs [get_property SLACK [get_timing_paths -max_paths 1 -nworst 1 -hold]]

# ---- bitstream
set bit [file join [get_property DIRECTORY [get_runs impl_1]] $top.bit]
file copy -force $bit [file join $out $top.bit]

# ---- schematic PDF (elaborated RTL view); needs a schematic window, see header
if {[catch {
      synth_design -rtl -name rtl_1 -top $top -part $part
      show_schematic [get_cells]
      write_schematic -force -format pdf -orientation landscape [file join $out schematic.pdf]
    } err]} {
  set f [open [file join $out schematic_NOTE.txt] w]
  puts $f "write_schematic failed in batch mode: $err"
  puts $f "Run:  vivado -mode gui -source schematic.tcl -tclargs $top"
  close $f
  puts "NOTE: schematic not written in batch mode; see [file join $out schematic_NOTE.txt]"
}

# ---- short summary on the console (slack read from the routed design above)
puts "=================================================================="
puts "$top done: bitstream [file join $out $top.bit]"
puts "WNS (setup) = $wns ns, WHS (hold) = $whs ns at 100 MHz"
puts "reports: $out"
puts "=================================================================="
exit 0
