tech load "../../models/SCN6M_DEEP.09.tech27"
load L_inv
proc p {l x1 y1 x2 y2} { box $x1 $y1 $x2 $y2; paint $l }
p nwell -3 50 31 161
p metal1 0 0 28 6
p metal1 0 152 28 158
p psubstratepcontact 6 1 10 5
p nsubstratencontact 6 153 10 157
p ndiffusion 4 9 24 19
p pdiffusion 4 128 24 148
p ndcontact 4 9 8 19
p metal1 4 6 8 9
p pdcontact 4 128 8 148
p metal1 4 148 8 152
p poly 13 6 15 151
p polycontact 12 42 16 46
p ndcontact 20 9 24 19
p pdcontact 20 128 24 148
p metal1 12 46 16 53
p m2contact 12 48 17 53
p metal2 2 48 26 53
p metal1 20 19 24 98
p m2contact 20 93 25 98
p metal1 20 93 24 128
p m2contact 20 93 25 98
p metal2 2 93 26 98
box 2 48 26 53; label a c metal2; port make 1
box 2 93 26 98; label y c metal2; port make 2
box 0 152 28 158; label vdd c metal1; port make 3
box 0 0 28 6; label gnd c metal1; port make 4
select top cell
drc catchup
puts "DRCRESULT [drc listall count]"
puts "DRCWHY [drc listall why]"
save L_inv
extract all
ext2spice format ngspice
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice scale off
ext2spice subcircuit top on
ext2spice
quit -noprompt
