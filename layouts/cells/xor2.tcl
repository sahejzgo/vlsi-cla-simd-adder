tech load "../../models/SCN6M_DEEP.09.tech27"
load L_xor2
proc p {l x1 y1 x2 y2} { box $x1 $y1 $x2 $y2; paint $l }
p nwell -3 50 127 161
p metal1 0 0 124 6
p metal1 0 152 124 158
p psubstratepcontact 6 1 10 5
p nsubstratencontact 6 153 10 157
p psubstratepcontact 36 1 40 5
p nsubstratencontact 36 153 40 157
p psubstratepcontact 66 1 70 5
p nsubstratencontact 66 153 70 157
p psubstratepcontact 96 1 100 5
p nsubstratencontact 96 153 100 157
p ndiffusion 4 9 40 19
p ndiffusion 52 9 120 29
p pdiffusion 4 128 40 148
p pdiffusion 52 108 120 148
p ndcontact 4 9 8 19
p pdcontact 4 128 8 148
p poly 13 6 15 151
p polycontact 12 42 16 46
p ndcontact 20 9 24 19
p metal1 20 6 24 9
p pdcontact 20 128 24 148
p metal1 20 148 24 152
p poly 29 6 31 151
p polycontact 28 42 32 46
p ndcontact 36 9 40 19
p pdcontact 36 128 40 148
p ndcontact 52 9 56 29
p pdcontact 52 108 56 148
p poly 61 6 63 151
p polycontact 60 42 64 46
p pdcontact 68 108 72 148
p poly 77 6 79 151
p polycontact 76 42 80 46
p ndcontact 84 9 88 29
p metal1 84 6 88 9
p pdcontact 84 108 88 148
p poly 93 6 95 151
p polycontact 92 42 96 46
p pdcontact 100 108 104 148
p metal1 100 148 104 152
p poly 109 6 111 151
p polycontact 108 42 112 46
p ndcontact 116 9 120 29
p pdcontact 116 108 120 148
p metal1 4 19 8 71
p m2contact 4 66 9 71
p metal1 4 66 8 128
p m2contact 4 66 9 71
p metal1 108 46 112 71
p m2contact 108 66 113 71
p metal2 4 66 113 71
p metal1 12 46 16 53
p m2contact 12 48 17 53
p metal1 60 46 64 53
p m2contact 60 48 65 53
p metal2 2 48 122 53
p metal1 28 46 32 62
p m2contact 28 57 33 62
p metal1 76 46 80 62
p m2contact 76 57 81 62
p metal2 2 57 122 62
p metal1 36 19 40 80
p m2contact 36 75 41 80
p metal1 36 75 40 128
p m2contact 36 75 41 80
p metal1 92 46 96 80
p m2contact 92 75 97 80
p metal2 36 75 97 80
p metal1 52 29 56 89
p m2contact 52 84 57 89
p metal1 68 84 72 108
p m2contact 68 84 73 89
p metal1 116 29 120 89
p m2contact 116 84 121 89
p metal2 2 84 122 89
p metal1 52 93 56 108
p m2contact 52 93 57 98
p metal1 84 93 88 108
p m2contact 84 93 89 98
p metal1 116 93 120 108
p m2contact 116 93 121 98
p metal2 52 93 121 98
box 2 48 122 53; label a c metal2; port make 1
box 2 57 122 62; label b c metal2; port make 2
box 2 84 122 89; label y c metal2; port make 3
box 0 152 124 158; label vdd c metal1; port make 4
box 0 0 124 6; label gnd c metal1; port make 5
select top cell
drc catchup
puts "DRCRESULT [drc listall count]"
puts "DRCWHY [drc listall why]"
save L_xor2
extract all
ext2spice format ngspice
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice scale off
ext2spice subcircuit top on
ext2spice
quit -noprompt
