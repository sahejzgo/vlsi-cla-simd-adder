tech load "../../models/SCN6M_DEEP.09.tech27"
load L_tinv
proc p {l x1 y1 x2 y2} { box $x1 $y1 $x2 $y2; paint $l }
p nwell -3 50 47 161
p metal1 0 0 44 6
p metal1 0 152 44 158
p psubstratepcontact 6 1 10 5
p nsubstratencontact 6 153 10 157
p ndiffusion 4 9 40 24
p pdiffusion 4 118 40 148
p ndcontact 4 9 8 24
p metal1 4 6 8 9
p pdcontact 4 118 8 148
p metal1 4 148 8 152
p poly 13 6 15 151
p polycontact 12 42 16 46
p ndcontact 20 9 24 24
p pdcontact 20 118 24 148
p poly 29 6 31 151
p polycontact 28 42 32 46
p ndcontact 36 9 40 24
p metal1 36 6 40 9
p pdcontact 36 118 40 148
p metal1 36 148 40 152
p metal1 12 46 16 53
p m2contact 12 48 17 53
p metal1 28 46 32 53
p m2contact 28 48 33 53
p metal2 2 48 42 53
p metal1 20 24 24 98
p m2contact 20 93 25 98
p metal1 20 93 24 118
p m2contact 20 93 25 98
p metal2 2 93 42 98
box 2 48 42 53; label a c metal2; port make 1
box 2 93 42 98; label y c metal2; port make 2
box 0 152 44 158; label vdd c metal1; port make 3
box 0 0 44 6; label gnd c metal1; port make 4
select top cell
drc catchup
puts "DRCRESULT [drc listall count]"
puts "DRCWHY [drc listall why]"
save L_tinv
extract all
ext2spice format ngspice
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice scale off
ext2spice subcircuit top on
ext2spice
quit -noprompt
