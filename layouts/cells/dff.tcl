tech load "../../models/SCN6M_DEEP.09.tech27"
load L_dff
proc p {l x1 y1 x2 y2} { box $x1 $y1 $x2 $y2; paint $l }
p nwell -3 50 191 161
p metal1 0 0 188 6
p metal1 0 152 188 158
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
p ndiffusion 4 9 24 19
p ndiffusion 52 9 120 29
p ndiffusion 132 9 184 29
p pdiffusion 4 108 40 148
p pdiffusion 68 128 88 148
p pdiffusion 132 108 152 148
p pdiffusion 164 108 184 148
p ndcontact 4 9 8 19
p metal1 4 6 8 9
p pdcontact 4 108 8 148
p metal1 4 148 8 152
p poly 13 6 15 151
p polycontact 12 42 16 46
p ndcontact 20 9 24 19
p poly 29 101 31 151
p polycontact 28 101 32 105
p pdcontact 36 108 40 148
p ndcontact 52 9 56 29
p poly 61 6 63 46
p polycontact 60 42 64 46
p pdcontact 68 128 72 148
p metal1 68 148 72 152
p poly 77 6 79 151
p polycontact 76 42 80 46
p ndcontact 84 9 88 29
p metal1 84 6 88 9
p pdcontact 84 128 88 148
p poly 93 6 95 46
p polycontact 92 42 96 46
p poly 109 6 111 46
p polycontact 108 42 112 46
p ndcontact 116 9 120 29
p ndcontact 132 9 136 29
p pdcontact 132 108 136 148
p poly 141 6 143 151
p polycontact 140 42 144 46
p pdcontact 148 108 152 148
p metal1 148 148 152 152
p poly 157 6 159 46
p polycontact 156 42 160 46
p ndcontact 164 9 168 29
p metal1 164 6 168 9
p pdcontact 164 108 168 148
p metal1 164 148 168 152
p poly 173 6 175 151
p polycontact 172 42 176 46
p ndcontact 180 9 184 29
p pdcontact 180 108 184 148
p metal1 12 46 16 89
p m2contact 12 84 17 89
p metal2 2 84 186 89
p metal1 20 19 24 53
p m2contact 20 48 25 53
p metal1 36 48 40 108
p m2contact 36 48 41 53
p metal1 60 46 64 53
p m2contact 60 48 65 53
p metal1 108 46 112 53
p m2contact 108 48 113 53
p metal2 20 48 113 53
p metal1 28 66 32 101
p m2contact 28 66 33 71
p metal1 76 46 80 71
p m2contact 76 66 81 71
p metal1 92 46 96 71
p m2contact 92 66 97 71
p metal1 156 46 160 71
p m2contact 156 66 161 71
p metal2 2 66 186 71
p metal1 52 29 56 62
p m2contact 52 57 57 62
p metal1 84 57 88 128
p m2contact 84 57 89 62
p metal1 116 29 120 62
p m2contact 116 57 121 62
p metal1 140 46 144 62
p m2contact 140 57 145 62
p metal2 52 57 145 62
p metal1 132 29 136 80
p m2contact 132 75 137 80
p metal1 132 75 136 108
p m2contact 132 75 137 80
p metal1 172 46 176 80
p m2contact 172 75 177 80
p metal2 2 75 186 80
p metal1 180 29 184 98
p m2contact 180 93 185 98
p metal1 180 93 184 108
p m2contact 180 93 185 98
p metal2 2 93 186 98
box 2 84 186 89; label d c metal2; port make 1
box 2 66 186 71; label clk c metal2; port make 2
box 2 93 186 98; label q c metal2; port make 3
box 2 75 186 80; label qb c metal2; port make 4
box 0 152 188 158; label vdd c metal1; port make 5
box 0 0 188 6; label gnd c metal1; port make 6
select top cell
drc catchup
puts "DRCRESULT [drc listall count]"
puts "DRCWHY [drc listall why]"
save L_dff
extract all
ext2spice format ngspice
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice scale off
ext2spice subcircuit top on
ext2spice
quit -noprompt
