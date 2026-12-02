tech load "../../models/SCN6M_DEEP.09.tech27"
addpath ../cells
load carry
proc p {l x1 y1 x2 y2} { box $x1 $y1 $x2 $y2; paint $l }
box 0 0 0 0
getcell L_nand2 child 0 0 parent 0 0
identify X1a
getcell L_nand2 child 0 0 parent 44 0
identify X1o
getcell L_nand3 child 0 0 parent 88 0
identify X2a
getcell L_nand2 child 0 0 parent 148 0
identify X2b
getcell L_nand3 child 0 0 parent 192 0
identify X2o
getcell L_nand4 child 0 0 parent 252 0
identify X3a
getcell L_nand3 child 0 0 parent 392 0
identify X3b
getcell L_nand2 child 0 0 parent 452 0
identify X3c
getcell L_nand4 child 0 0 parent 496 0
identify X3o
getcell L_nand5 child 0 0 parent 636 0
identify X4a
getcell L_nand4 child 0 0 parent 808 0
identify X4b
getcell L_nand3 child 0 0 parent 948 0
identify X4c
getcell L_nand2 child 0 0 parent 1008 0
identify X4d
getcell L_nand5 child 0 0 parent 1052 0
identify X4o
p metal4 2 4 643 9
p m3contact 2 48 7 53
p metal3 2 4 7 53
p m4contact 2 4 7 9
p m3contact 90 48 95 53
p metal3 90 4 95 53
p m4contact 90 4 95 9
p m3contact 254 48 259 53
p metal3 254 4 259 53
p m4contact 254 4 259 9
p m3contact 638 48 643 53
p metal3 638 4 643 53
p m4contact 638 4 643 9
p metal4 11 13 679 18
p m3contact 11 57 16 62
p metal3 11 13 16 62
p m4contact 11 13 16 18
p m3contact 108 66 113 71
p metal3 108 13 113 71
p m4contact 108 13 113 18
p m3contact 281 75 286 80
p metal3 281 13 286 80
p m4contact 281 13 286 18
p m3contact 674 84 679 89
p metal3 674 13 679 89
p m4contact 674 13 679 18
p metal4 20 22 51 27
p m3contact 20 93 25 98
p metal3 20 22 25 98
p m4contact 20 22 25 27
p m3contact 46 48 51 53
p metal3 46 22 51 53
p m4contact 46 22 51 27
p metal4 99 22 833 27
p m3contact 99 57 104 62
p metal3 99 22 104 62
p m4contact 99 22 104 27
p m3contact 150 48 155 53
p metal3 150 22 155 53
p m4contact 150 22 155 27
p m3contact 263 57 268 62
p metal3 263 22 268 62
p m4contact 263 22 268 27
p m3contact 403 57 408 62
p metal3 403 22 408 62
p m4contact 403 22 408 27
p m3contact 647 57 652 62
p metal3 647 22 652 62
p m4contact 647 22 652 27
p m3contact 828 66 833 71
p metal3 828 22 833 71
p m4contact 828 22 833 27
p metal4 117 31 199 36
p m3contact 117 93 122 98
p metal3 117 31 122 98
p m4contact 117 31 122 36
p m3contact 194 48 199 53
p metal3 194 31 199 53
p m4contact 194 31 199 36
p metal4 159 40 842 45
p m3contact 159 57 164 62
p metal3 159 40 164 62
p m4contact 159 40 164 45
p m3contact 412 66 417 71
p metal3 412 40 417 71
p m4contact 412 40 417 45
p m3contact 837 75 842 80
p metal3 837 40 842 80
p m4contact 837 40 842 45
p metal4 168 67 208 72
p m3contact 168 93 173 98
p metal3 168 67 173 98
p m4contact 168 67 173 72
p m3contact 203 57 208 62
p metal3 203 57 208 72
p m4contact 203 67 208 72
p metal4 272 31 964 36
p m3contact 272 66 277 71
p metal3 272 31 277 71
p m4contact 272 31 277 36
p m3contact 394 48 399 53
p metal3 394 31 399 53
p m4contact 394 31 399 36
p m3contact 454 48 459 53
p metal3 454 31 459 53
p m4contact 454 31 459 36
p m3contact 656 66 661 71
p metal3 656 31 661 71
p m4contact 656 31 661 36
p m3contact 819 57 824 62
p metal3 819 31 824 62
p m4contact 819 31 824 36
p m3contact 959 57 964 62
p metal3 959 31 964 62
p m4contact 959 31 964 36
p metal4 294 58 503 63
p m3contact 294 93 299 98
p metal3 294 58 299 98
p m4contact 294 58 299 63
p m3contact 498 48 503 53
p metal3 498 48 503 63
p m4contact 498 58 503 63
p metal4 421 67 512 72
p m3contact 421 93 426 98
p metal3 421 67 426 98
p m4contact 421 67 426 72
p m3contact 507 57 512 62
p metal3 507 57 512 72
p m4contact 507 67 512 72
p metal4 463 76 973 81
p m3contact 463 57 468 62
p metal3 463 57 468 81
p m4contact 463 76 468 81
p m3contact 968 66 973 71
p metal3 968 66 973 81
p m4contact 968 76 973 81
p metal4 472 49 521 54
p m3contact 472 93 477 98
p metal3 472 49 477 98
p m4contact 472 49 477 54
p m3contact 516 66 521 71
p metal3 516 49 521 71
p m4contact 516 49 521 54
p metal4 665 4 1015 9
p m3contact 665 75 670 80
p metal3 665 4 670 80
p m4contact 665 4 670 9
p m3contact 810 48 815 53
p metal3 810 4 815 53
p m4contact 810 4 815 9
p m3contact 950 48 955 53
p metal3 950 4 955 53
p m4contact 950 4 955 9
p m3contact 1010 48 1015 53
p metal3 1010 4 1015 53
p m4contact 1010 4 1015 9
p metal4 683 13 1059 18
p m3contact 683 93 688 98
p metal3 683 13 688 98
p m4contact 683 13 688 18
p m3contact 1054 48 1059 53
p metal3 1054 13 1059 53
p m4contact 1054 13 1059 18
p metal4 850 22 1068 27
p m3contact 850 93 855 98
p metal3 850 22 855 98
p m4contact 850 22 855 27
p m3contact 1063 57 1068 62
p metal3 1063 22 1068 62
p m4contact 1063 22 1068 27
p metal4 977 31 1077 36
p m3contact 977 93 982 98
p metal3 977 31 982 98
p m4contact 977 31 982 36
p m3contact 1072 66 1077 71
p metal3 1072 31 1077 71
p m4contact 1072 31 1077 36
p metal4 1019 4 1086 9
p m3contact 1019 93 1024 98
p metal3 1019 4 1024 98
p m4contact 1019 4 1024 9
p m3contact 1081 75 1086 80
p metal3 1081 4 1086 80
p m4contact 1081 4 1086 9
box 20 22 25 27; label n1a c metal4
box 117 31 122 36; label n2a c metal4
box 168 67 173 72; label n2b c metal4
box 294 58 299 63; label n3a c metal4
box 421 67 426 72; label n3b c metal4
box 472 49 477 54; label n3c c metal4
box 683 13 688 18; label n4a c metal4
box 850 22 855 27; label n4b c metal4
box 977 31 982 36; label n4c c metal4
box 1019 4 1024 9; label n4d c metal4
box 2 4 643 9; label t0 c metal4; port make 1
box 99 22 833 27; label t1 c metal4; port make 2
box 272 31 964 36; label t2 c metal4; port make 3
box 665 4 1015 9; label t3 c metal4; port make 4
box 159 40 842 45; label g0 c metal4; port make 5
box 463 76 973 81; label g1 c metal4; port make 6
p metal2 1010 57 1015 62
box 1010 57 1015 62; label g2 c metal2; port make 7
p metal2 46 57 51 62
box 46 57 51 62; label gbar0 c metal2; port make 8
p metal2 194 66 199 71
box 194 66 199 71; label gbar1 c metal2; port make 9
p metal2 498 75 503 80
box 498 75 503 80; label gbar2 c metal2; port make 10
p metal2 1054 84 1059 89
box 1054 84 1059 89; label gbar3 c metal2; port make 11
box 11 13 679 18; label c0 c metal4; port make 12
p metal2 46 93 51 98
box 46 93 51 98; label c1 c metal2; port make 13
p metal2 194 93 199 98
box 194 93 199 98; label c2 c metal2; port make 14
p metal2 498 93 503 98
box 498 93 503 98; label c3 c metal2; port make 15
p metal2 1054 93 1059 98
box 1054 93 1059 98; label c4 c metal2; port make 16
p metal1 0 152 1224 158
box 0 152 1224 158; label vdd c metal1; port make 17
p metal1 0 0 1224 6
box 0 0 1224 6; label gnd c metal1; port make 18
select top cell
drc catchup
puts "DRCRESULT [drc listall count total]"
puts "DRCWHY [drc listall why]"
save carry
extract all
ext2spice format ngspice
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice scale off
ext2spice subcircuit top on
ext2spice
quit -noprompt
