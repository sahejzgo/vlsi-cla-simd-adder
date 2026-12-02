tech load "../../models/SCN6M_DEEP.09.tech27"
addpath ../cells
load gate
proc p {l x1 y1 x2 y2} { box $x1 $y1 $x2 $y2; paint $l }
box 0 0 0 0
getcell L_inv child 0 0 parent 0 0
identify Xm
getcell L_nand2 child 0 0 parent 28 0
identify Xn
getcell L_inv child 0 0 parent 72 0
identify Xo
p metal4 2 4 35 9
p m3contact 2 93 7 98
p metal3 2 4 7 98
p m4contact 2 4 7 9
p m3contact 30 57 35 62
p metal3 30 4 35 62
p m4contact 30 4 35 9
p metal4 39 4 79 9
p m3contact 39 93 44 98
p metal3 39 4 44 98
p m4contact 39 4 44 9
p m3contact 74 48 79 53
p metal3 74 4 79 53
p m4contact 74 4 79 9
box 2 4 7 9; label modeb c metal4
box 39 4 44 9; label nb c metal4
p metal2 30 48 35 53
box 30 48 35 53; label cout0 c metal2; port make 1
p metal2 2 48 7 53
box 2 48 7 53; label simd_mode c metal2; port make 2
p metal2 74 93 79 98
box 74 93 79 98; label cin1 c metal2; port make 3
p metal1 0 152 100 158
box 0 152 100 158; label vdd c metal1; port make 4
p metal1 0 0 100 6
box 0 0 100 6; label gnd c metal1; port make 5
select top cell
drc catchup
puts "DRCRESULT [drc listall count total]"
puts "DRCWHY [drc listall why]"
save gate
extract all
ext2spice format ngspice
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice scale off
ext2spice subcircuit top on
ext2spice
quit -noprompt
