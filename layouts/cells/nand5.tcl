tech load "../../models/SCN6M_DEEP.09.tech27"
load L_nand5
proc p {l x1 y1 x2 y2} { box $x1 $y1 $x2 $y2; paint $l }
p nwell -3 50 175 161
p metal1 0 0 172 6
p metal1 0 152 172 158
p psubstratepcontact 6 1 10 5
p nsubstratencontact 6 153 10 157
p psubstratepcontact 36 1 40 5
p nsubstratencontact 36 153 40 157
p psubstratepcontact 66 1 70 5
p nsubstratencontact 66 153 70 157
p psubstratepcontact 96 1 100 5
p nsubstratencontact 96 153 100 157
p psubstratepcontact 126 1 130 5
p nsubstratencontact 126 153 130 157
p psubstratepcontact 156 1 160 5
p nsubstratencontact 156 153 160 157
p ndiffusion 4 9 168 34
p pdiffusion 4 138 168 148
p ndcontact 4 9 8 34
p pdcontact 4 138 8 148
p poly 13 6 15 151
p polycontact 12 42 16 46
p pdcontact 20 138 24 148
p metal1 20 148 24 152
p poly 29 6 31 151
p polycontact 28 42 32 46
p pdcontact 36 138 40 148
p poly 45 6 47 151
p polycontact 44 42 48 46
p pdcontact 52 138 56 148
p metal1 52 148 56 152
p poly 61 6 63 151
p polycontact 60 42 64 46
p pdcontact 68 138 72 148
p poly 77 6 79 151
p polycontact 76 42 80 46
p ndcontact 84 9 88 34
p metal1 84 6 88 9
p pdcontact 84 138 88 148
p metal1 84 148 88 152
p poly 93 6 95 151
p polycontact 92 42 96 46
p pdcontact 100 138 104 148
p poly 109 6 111 151
p polycontact 108 42 112 46
p pdcontact 116 138 120 148
p metal1 116 148 120 152
p poly 125 6 127 151
p polycontact 124 42 128 46
p pdcontact 132 138 136 148
p poly 141 6 143 151
p polycontact 140 42 144 46
p pdcontact 148 138 152 148
p metal1 148 148 152 152
p poly 157 6 159 151
p polycontact 156 42 160 46
p ndcontact 164 9 168 34
p pdcontact 164 138 168 148
p metal1 4 34 8 98
p m2contact 4 93 9 98
p metal1 4 93 8 138
p m2contact 4 93 9 98
p metal1 36 93 40 138
p m2contact 36 93 41 98
p metal1 68 93 72 138
p m2contact 68 93 73 98
p metal1 100 93 104 138
p m2contact 100 93 105 98
p metal1 132 93 136 138
p m2contact 132 93 137 98
p metal1 164 34 168 98
p m2contact 164 93 169 98
p metal1 164 93 168 138
p m2contact 164 93 169 98
p metal2 2 93 170 98
p metal1 12 46 16 53
p m2contact 12 48 17 53
p metal1 156 46 160 53
p m2contact 156 48 161 53
p metal2 2 48 170 53
p metal1 28 46 32 62
p m2contact 28 57 33 62
p metal1 140 46 144 62
p m2contact 140 57 145 62
p metal2 2 57 170 62
p metal1 44 46 48 71
p m2contact 44 66 49 71
p metal1 124 46 128 71
p m2contact 124 66 129 71
p metal2 2 66 170 71
p metal1 60 46 64 80
p m2contact 60 75 65 80
p metal1 108 46 112 80
p m2contact 108 75 113 80
p metal2 2 75 170 80
p metal1 76 46 80 89
p m2contact 76 84 81 89
p metal1 92 46 96 89
p m2contact 92 84 97 89
p metal2 2 84 170 89
box 2 48 170 53; label a c metal2; port make 1
box 2 57 170 62; label b c metal2; port make 2
box 2 66 170 71; label c c metal2; port make 3
box 2 75 170 80; label d c metal2; port make 4
box 2 84 170 89; label e c metal2; port make 5
box 2 93 170 98; label y c metal2; port make 6
box 0 152 172 158; label vdd c metal1; port make 7
box 0 0 172 6; label gnd c metal1; port make 8
select top cell
drc catchup
puts "DRCRESULT [drc listall count]"
puts "DRCWHY [drc listall why]"
save L_nand5
extract all
ext2spice format ngspice
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice scale off
ext2spice subcircuit top on
ext2spice
quit -noprompt
