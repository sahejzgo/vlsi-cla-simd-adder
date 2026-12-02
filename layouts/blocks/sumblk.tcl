tech load "../../models/SCN6M_DEEP.09.tech27"
addpath ../cells
load sumblk
proc p {l x1 y1 x2 y2} { box $x1 $y1 $x2 $y2; paint $l }
box 0 0 0 0
getcell L_xor2 child 0 0 parent 0 0
identify X0
getcell L_xor2 child 0 0 parent 124 0
identify X1
getcell L_xor2 child 0 0 parent 248 0
identify X2
getcell L_xor2 child 0 0 parent 372 0
identify X3
p metal2 2 57 7 62
box 2 57 7 62; label p0 c metal2; port make 1
p metal2 126 57 131 62
box 126 57 131 62; label p1 c metal2; port make 2
p metal2 250 57 255 62
box 250 57 255 62; label p2 c metal2; port make 3
p metal2 374 57 379 62
box 374 57 379 62; label p3 c metal2; port make 4
p metal2 2 48 7 53
box 2 48 7 53; label c0 c metal2; port make 5
p metal2 126 48 131 53
box 126 48 131 53; label c1 c metal2; port make 6
p metal2 250 48 255 53
box 250 48 255 53; label c2 c metal2; port make 7
p metal2 374 48 379 53
box 374 48 379 53; label c3 c metal2; port make 8
p metal2 2 84 7 89
box 2 84 7 89; label s0 c metal2; port make 9
p metal2 126 84 131 89
box 126 84 131 89; label s1 c metal2; port make 10
p metal2 250 84 255 89
box 250 84 255 89; label s2 c metal2; port make 11
p metal2 374 84 379 89
box 374 84 379 89; label s3 c metal2; port make 12
p metal1 0 152 496 158
box 0 152 496 158; label vdd c metal1; port make 13
p metal1 0 0 496 6
box 0 0 496 6; label gnd c metal1; port make 14
select top cell
drc catchup
puts "DRCRESULT [drc listall count total]"
puts "DRCWHY [drc listall why]"
save sumblk
extract all
ext2spice format ngspice
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice scale off
ext2spice subcircuit top on
ext2spice
quit -noprompt
