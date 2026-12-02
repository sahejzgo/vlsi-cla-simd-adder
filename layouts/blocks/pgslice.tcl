tech load "../../models/SCN6M_DEEP.09.tech27"
addpath ../cells
load pgslice
proc p {l x1 y1 x2 y2} { box $x1 $y1 $x2 $y2; paint $l }
box 0 0 0 0
getcell L_nand2 child 0 0 parent 0 0
identify Xgb
getcell L_inv child 0 0 parent 44 0
identify Xg
getcell L_nor2 child 0 0 parent 72 0
identify Xnr
getcell L_tinv child 0 0 parent 116 0
identify Xt
getcell L_xor2 child 0 0 parent 160 0
identify Xp
p metal4 2 4 167 9
p m3contact 2 48 7 53
p metal3 2 4 7 53
p m4contact 2 4 7 9
p m3contact 74 48 79 53
p metal3 74 4 79 53
p m4contact 74 4 79 9
p m3contact 162 48 167 53
p metal3 162 4 167 53
p m4contact 162 4 167 9
p metal4 11 13 176 18
p m3contact 11 57 16 62
p metal3 11 13 16 62
p m4contact 11 13 16 18
p m3contact 83 57 88 62
p metal3 83 13 88 62
p m4contact 83 13 88 18
p m3contact 171 57 176 62
p metal3 171 13 176 62
p m4contact 171 13 176 18
p metal4 20 22 51 27
p m3contact 20 93 25 98
p metal3 20 22 25 98
p m4contact 20 22 25 27
p m3contact 46 48 51 53
p metal3 46 22 51 53
p m4contact 46 22 51 27
p metal4 98 22 123 27
p m3contact 98 75 103 80
p metal3 98 22 103 80
p m4contact 98 22 103 27
p m3contact 118 48 123 53
p metal3 118 22 123 53
p m4contact 118 22 123 27
box 98 22 103 27; label tb c metal4
box 2 4 167 9; label a c metal4; port make 1
box 11 13 176 18; label b c metal4; port make 2
p metal2 162 84 167 89
box 162 84 167 89; label p c metal2; port make 3
p metal2 118 93 123 98
box 118 93 123 98; label t c metal2; port make 4
p metal2 46 93 51 98
box 46 93 51 98; label g c metal2; port make 5
box 20 22 51 27; label gbar c metal4; port make 6
p metal1 0 152 284 158
box 0 152 284 158; label vdd c metal1; port make 7
p metal1 0 0 284 6
box 0 0 284 6; label gnd c metal1; port make 8
select top cell
drc catchup
puts "DRCRESULT [drc listall count total]"
puts "DRCWHY [drc listall why]"
save pgslice
extract all
ext2spice format ngspice
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice scale off
ext2spice subcircuit top on
ext2spice
quit -noprompt
