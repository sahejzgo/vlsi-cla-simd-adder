tech load "../../models/SCN6M_DEEP.09.tech27"
addpath ../cells
load cla4
proc p {l x1 y1 x2 y2} { box $x1 $y1 $x2 $y2; paint $l }
box 0 0 0 0
getcell L_nand2 child 0 0 parent 0 0
identify Xgb0
getcell L_inv child 0 0 parent 44 0
identify Xg0
getcell L_nor2 child 0 0 parent 72 0
identify Xnr0
getcell L_tinv child 0 0 parent 116 0
identify Xt0
getcell L_xor2 child 0 0 parent 160 0
identify Xp0
getcell L_nand2 child 0 0 parent 284 0
identify Xgb1
getcell L_inv child 0 0 parent 328 0
identify Xg1
getcell L_nor2 child 0 0 parent 356 0
identify Xnr1
getcell L_tinv child 0 0 parent 400 0
identify Xt1
getcell L_xor2 child 0 0 parent 444 0
identify Xp1
getcell L_nand2 child 0 0 parent 568 0
identify Xgb2
getcell L_inv child 0 0 parent 612 0
identify Xg2
getcell L_nor2 child 0 0 parent 640 0
identify Xnr2
getcell L_tinv child 0 0 parent 684 0
identify Xt2
getcell L_xor2 child 0 0 parent 728 0
identify Xp2
getcell L_nand2 child 0 0 parent 852 0
identify Xgb3
getcell L_inv child 0 0 parent 896 0
identify Xg3
getcell L_nor2 child 0 0 parent 924 0
identify Xnr3
getcell L_tinv child 0 0 parent 968 0
identify Xt3
getcell L_xor2 child 0 0 parent 1012 0
identify Xp3
getcell L_xor2 child 0 0 parent 1136 0
identify Xs0
getcell L_nand2 child 0 0 parent 1260 0
identify X1a
getcell L_nand2 child 0 0 parent 1304 0
identify X1o
getcell L_xor2 child 0 0 parent 1348 0
identify Xs1
getcell L_nand3 child 0 0 parent 1472 0
identify X2a
getcell L_nand2 child 0 0 parent 1532 0
identify X2b
getcell L_nand3 child 0 0 parent 1576 0
identify X2o
getcell L_xor2 child 0 0 parent 1636 0
identify Xs2
getcell L_nand4 child 0 0 parent 1760 0
identify X3a
getcell L_nand3 child 0 0 parent 1900 0
identify X3b
getcell L_nand2 child 0 0 parent 1960 0
identify X3c
getcell L_nand4 child 0 0 parent 2004 0
identify X3o
getcell L_xor2 child 0 0 parent 2144 0
identify Xs3
getcell L_nand5 child 0 0 parent 2268 0
identify X4a
getcell L_nand4 child 0 0 parent 2440 0
identify X4b
getcell L_nand3 child 0 0 parent 2580 0
identify X4c
getcell L_nand2 child 0 0 parent 2640 0
identify X4d
getcell L_nand5 child 0 0 parent 2684 0
identify X4o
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
p metal4 20 22 1320 27
p m3contact 20 93 25 98
p metal3 20 22 25 98
p m4contact 20 22 25 27
p m3contact 46 48 51 53
p metal3 46 22 51 53
p m4contact 46 22 51 27
p m3contact 1315 57 1320 62
p metal3 1315 22 1320 62
p m4contact 1315 22 1320 27
p metal4 55 31 2474 36
p m3contact 55 93 60 98
p metal3 55 31 60 98
p m4contact 55 31 60 36
p m3contact 1543 57 1548 62
p metal3 1543 31 1548 62
p m4contact 1543 31 1548 36
p m3contact 1920 66 1925 71
p metal3 1920 31 1925 71
p m4contact 1920 31 1925 36
p m3contact 2469 75 2474 80
p metal3 2469 31 2474 80
p m4contact 2469 31 2474 36
p metal4 98 58 123 63
p m3contact 98 75 103 80
p metal3 98 58 103 80
p m4contact 98 58 103 63
p m3contact 118 48 123 53
p metal3 118 48 123 63
p m4contact 118 58 123 63
p metal4 127 58 2275 63
p m3contact 127 93 132 98
p metal3 127 58 132 98
p m4contact 127 58 132 63
p m3contact 1262 48 1267 53
p metal3 1262 48 1267 63
p m4contact 1262 58 1267 63
p m3contact 1474 48 1479 53
p metal3 1474 48 1479 63
p m4contact 1474 58 1479 63
p m3contact 1762 48 1767 53
p metal3 1762 48 1767 63
p m4contact 1762 58 1767 63
p m3contact 2270 48 2275 53
p metal3 2270 48 2275 63
p m4contact 2270 58 2275 63
p metal4 180 4 1152 9
p m3contact 180 84 185 89
p metal3 180 4 185 89
p m4contact 180 4 185 9
p m3contact 1147 57 1152 62
p metal3 1147 4 1152 62
p m4contact 1147 4 1152 9
p metal4 286 13 451 18
p m3contact 286 48 291 53
p metal3 286 13 291 53
p m4contact 286 13 291 18
p m3contact 358 48 363 53
p metal3 358 13 363 53
p m4contact 358 13 363 18
p m3contact 446 48 451 53
p metal3 446 13 451 53
p m4contact 446 13 451 18
p metal4 295 40 460 45
p m3contact 295 57 300 62
p metal3 295 40 300 62
p m4contact 295 40 300 45
p m3contact 367 57 372 62
p metal3 367 40 372 62
p m4contact 367 40 372 45
p m3contact 455 57 460 62
p metal3 455 40 460 62
p m4contact 455 40 460 45
p metal4 304 76 1601 81
p m3contact 304 93 309 98
p metal3 304 76 309 98
p m4contact 304 76 309 81
p m3contact 330 48 335 53
p metal3 330 48 335 81
p m4contact 330 76 335 81
p m3contact 1596 66 1601 71
p metal3 1596 66 1601 81
p m4contact 1596 76 1601 81
p metal4 339 103 2605 108
p m3contact 339 93 344 98
p metal3 339 93 344 108
p m4contact 339 103 344 108
p m3contact 1971 57 1976 62
p metal3 1971 57 1976 108
p m4contact 1971 103 1976 108
p m3contact 2600 66 2605 71
p metal3 2600 66 2605 108
p m4contact 2600 103 2605 108
p metal4 382 85 407 90
p m3contact 382 75 387 80
p metal3 382 75 387 90
p m4contact 382 85 387 90
p m3contact 402 48 407 53
p metal3 402 48 407 90
p m4contact 402 85 407 90
p metal4 411 112 2465 117
p m3contact 411 93 416 98
p metal3 411 93 416 117
p m4contact 411 112 416 117
p m3contact 1483 57 1488 62
p metal3 1483 57 1488 117
p m4contact 1483 112 1488 117
p m3contact 1534 48 1539 53
p metal3 1534 48 1539 117
p m4contact 1534 112 1539 117
p m3contact 1771 57 1776 62
p metal3 1771 57 1776 117
p m4contact 1771 112 1776 117
p m3contact 1911 57 1916 62
p metal3 1911 57 1916 117
p m4contact 1911 112 1916 117
p m3contact 2279 57 2284 62
p metal3 2279 57 2284 117
p m4contact 2279 112 2284 117
p m3contact 2460 66 2465 71
p metal3 2460 66 2465 117
p m4contact 2460 112 2465 117
p metal4 464 13 1364 18
p m3contact 464 84 469 89
p metal3 464 13 469 89
p m4contact 464 13 469 18
p m3contact 1359 57 1364 62
p metal3 1359 13 1364 62
p m4contact 1359 13 1364 18
p metal4 570 67 735 72
p m3contact 570 48 575 53
p metal3 570 48 575 72
p m4contact 570 67 575 72
p m3contact 642 48 647 53
p metal3 642 48 647 72
p m4contact 642 67 647 72
p m3contact 730 48 735 53
p metal3 730 48 735 72
p m4contact 730 67 735 72
p metal4 579 40 744 45
p m3contact 579 57 584 62
p metal3 579 40 584 62
p m4contact 579 40 584 45
p m3contact 651 57 656 62
p metal3 651 40 656 62
p m4contact 651 40 656 45
p m3contact 739 57 744 62
p metal3 739 40 744 62
p m4contact 739 40 744 45
p metal4 588 121 2038 126
p m3contact 588 93 593 98
p metal3 588 93 593 126
p m4contact 588 121 593 126
p m3contact 614 48 619 53
p metal3 614 48 619 126
p m4contact 614 121 619 126
p m3contact 2033 75 2038 80
p metal3 2033 75 2038 126
p m4contact 2033 121 2038 126
p metal4 623 130 2656 135
p m3contact 623 93 628 98
p metal3 623 93 628 135
p m4contact 623 130 628 135
p m3contact 2651 57 2656 62
p metal3 2651 57 2656 135
p m4contact 2651 130 2656 135
p metal4 666 85 691 90
p m3contact 666 75 671 80
p metal3 666 75 671 90
p m4contact 666 85 671 90
p m3contact 686 48 691 53
p metal3 686 48 691 90
p m4contact 686 85 691 90
p metal4 695 139 2596 144
p m3contact 695 93 700 98
p metal3 695 93 700 144
p m4contact 695 139 700 144
p m3contact 1780 66 1785 71
p metal3 1780 66 1785 144
p m4contact 1780 139 1785 144
p m3contact 1902 48 1907 53
p metal3 1902 48 1907 144
p m4contact 1902 139 1907 144
p m3contact 1962 48 1967 53
p metal3 1962 48 1967 144
p m4contact 1962 139 1967 144
p m3contact 2288 66 2293 71
p metal3 2288 66 2293 144
p m4contact 2288 139 2293 144
p m3contact 2451 57 2456 62
p metal3 2451 57 2456 144
p m4contact 2451 139 2456 144
p m3contact 2591 57 2596 62
p metal3 2591 57 2596 144
p m4contact 2591 139 2596 144
p metal4 748 40 1652 45
p m3contact 748 84 753 89
p metal3 748 40 753 89
p m4contact 748 40 753 45
p m3contact 1647 57 1652 62
p metal3 1647 40 1652 62
p m4contact 1647 40 1652 45
p metal4 854 67 1019 72
p m3contact 854 48 859 53
p metal3 854 48 859 72
p m4contact 854 67 859 72
p m3contact 926 48 931 53
p metal3 926 48 931 72
p m4contact 926 67 931 72
p m3contact 1014 48 1019 53
p metal3 1014 48 1019 72
p m4contact 1014 67 1019 72
p metal4 863 85 1028 90
p m3contact 863 57 868 62
p metal3 863 57 868 90
p m4contact 863 85 868 90
p m3contact 935 57 940 62
p metal3 935 57 940 90
p m4contact 935 85 940 90
p m3contact 1023 57 1028 62
p metal3 1023 57 1028 90
p m4contact 1023 85 1028 90
p metal4 872 148 2727 153
p m3contact 872 93 877 98
p metal3 872 93 877 153
p m4contact 872 148 877 153
p m3contact 898 48 903 53
p metal3 898 48 903 153
p m4contact 898 148 903 153
p m3contact 2722 84 2727 89
p metal3 2722 84 2727 153
p m4contact 2722 148 2727 153
p metal4 950 94 975 99
p m3contact 950 75 955 80
p metal3 950 75 955 99
p m4contact 950 94 955 99
p m3contact 970 48 975 53
p metal3 970 48 975 99
p m4contact 970 94 975 99
p metal2 979 7 2647 12
p m3contact 979 93 984 98
p metal3 979 7 984 98
p m3contact 979 7 984 12
p m3contact 2297 75 2302 80
p metal3 2297 7 2302 80
p m3contact 2297 7 2302 12
p m3contact 2442 48 2447 53
p metal3 2442 7 2447 53
p m3contact 2442 7 2447 12
p m3contact 2582 48 2587 53
p metal3 2582 7 2587 53
p m3contact 2582 7 2587 12
p m3contact 2642 48 2647 53
p metal3 2642 7 2647 53
p m3contact 2642 7 2647 12
p metal4 1032 67 2160 72
p m3contact 1032 84 1037 89
p metal3 1032 67 1037 89
p m4contact 1032 67 1037 72
p m3contact 2155 57 2160 62
p metal3 2155 57 2160 72
p m4contact 2155 67 2160 72
p metal4 1138 94 2311 99
p m3contact 1138 48 1143 53
p metal3 1138 48 1143 99
p m4contact 1138 94 1143 99
p m3contact 1271 57 1276 62
p metal3 1271 57 1276 99
p m4contact 1271 94 1276 99
p m3contact 1492 66 1497 71
p metal3 1492 66 1497 99
p m4contact 1492 94 1497 99
p m3contact 1789 75 1794 80
p metal3 1789 75 1794 99
p m4contact 1789 94 1794 99
p m3contact 2306 84 2311 89
p metal3 2306 84 2311 99
p m4contact 2306 94 2311 99
p metal4 1280 4 1311 9
p m3contact 1280 93 1285 98
p metal3 1280 4 1285 98
p m4contact 1280 4 1285 9
p m3contact 1306 48 1311 53
p metal3 1306 4 1311 53
p m4contact 1306 4 1311 9
p metal4 1324 4 1355 9
p m3contact 1324 93 1329 98
p metal3 1324 4 1329 98
p m4contact 1324 4 1329 9
p m3contact 1350 48 1355 53
p metal3 1350 4 1355 53
p m4contact 1350 4 1355 9
p metal4 1501 4 1583 9
p m3contact 1501 93 1506 98
p metal3 1501 4 1506 98
p m4contact 1501 4 1506 9
p m3contact 1578 48 1583 53
p metal3 1578 4 1583 53
p m4contact 1578 4 1583 9
p metal4 1552 13 1592 18
p m3contact 1552 93 1557 98
p metal3 1552 13 1557 98
p m4contact 1552 13 1557 18
p m3contact 1587 57 1592 62
p metal3 1587 13 1592 62
p m4contact 1587 13 1592 18
p metal4 1605 4 1643 9
p m3contact 1605 93 1610 98
p metal3 1605 4 1610 98
p m4contact 1605 4 1610 9
p m3contact 1638 48 1643 53
p metal3 1638 4 1643 53
p m4contact 1638 4 1643 9
p metal4 1802 4 2011 9
p m3contact 1802 93 1807 98
p metal3 1802 4 1807 98
p m4contact 1802 4 1807 9
p m3contact 2006 48 2011 53
p metal3 2006 4 2011 53
p m4contact 2006 4 2011 9
p metal4 1929 13 2020 18
p m3contact 1929 93 1934 98
p metal3 1929 13 1934 98
p m4contact 1929 13 1934 18
p m3contact 2015 57 2020 62
p metal3 2015 13 2020 62
p m4contact 2015 13 2020 18
p metal4 1980 22 2029 27
p m3contact 1980 93 1985 98
p metal3 1980 22 1985 98
p m4contact 1980 22 1985 27
p m3contact 2024 66 2029 71
p metal3 2024 22 2029 71
p m4contact 2024 22 2029 27
p metal4 2046 4 2151 9
p m3contact 2046 93 2051 98
p metal3 2046 4 2051 98
p m4contact 2046 4 2051 9
p m3contact 2146 48 2151 53
p metal3 2146 4 2151 53
p m4contact 2146 4 2151 9
p metal4 2315 4 2691 9
p m3contact 2315 93 2320 98
p metal3 2315 4 2320 98
p m4contact 2315 4 2320 9
p m3contact 2686 48 2691 53
p metal3 2686 4 2691 53
p m4contact 2686 4 2691 9
p metal4 2482 13 2700 18
p m3contact 2482 93 2487 98
p metal3 2482 13 2487 98
p m4contact 2482 13 2487 18
p m3contact 2695 57 2700 62
p metal3 2695 13 2700 62
p m4contact 2695 13 2700 18
p metal4 2609 22 2709 27
p m3contact 2609 93 2614 98
p metal3 2609 22 2614 98
p m4contact 2609 22 2614 27
p m3contact 2704 66 2709 71
p metal3 2704 22 2709 71
p m4contact 2704 22 2709 27
p metal4 2660 31 2718 36
p m3contact 2660 93 2665 98
p metal3 2660 31 2665 98
p m4contact 2660 31 2665 36
p m3contact 2713 75 2718 80
p metal3 2713 31 2718 80
p m4contact 2713 31 2718 36
box 20 22 25 27; label gb0 c metal4
box 55 31 60 36; label g0 c metal4
box 98 58 103 63; label tb0 c metal4
box 127 58 132 63; label t0 c metal4
box 180 4 185 9; label p0 c metal4
box 304 76 309 81; label gb1 c metal4
box 339 103 344 108; label g1 c metal4
box 382 85 387 90; label tb1 c metal4
box 411 112 416 117; label t1 c metal4
box 464 13 469 18; label p1 c metal4
box 588 121 593 126; label gb2 c metal4
box 623 130 628 135; label g2 c metal4
box 666 85 671 90; label tb2 c metal4
box 695 139 700 144; label t2 c metal4
box 748 40 753 45; label p2 c metal4
box 872 148 877 153; label gb3 c metal4
box 950 94 955 99; label tb3 c metal4
box 979 7 984 12; label t3 c metal2
box 1032 67 1037 72; label p3 c metal4
box 1280 4 1285 9; label n1a c metal4
box 1324 4 1329 9; label c1 c metal4
box 1501 4 1506 9; label n2a c metal4
box 1552 13 1557 18; label n2b c metal4
box 1605 4 1610 9; label c2 c metal4
box 1802 4 1807 9; label n3a c metal4
box 1929 13 1934 18; label n3b c metal4
box 1980 22 1985 27; label n3c c metal4
box 2046 4 2051 9; label c3 c metal4
box 2315 4 2320 9; label n4a c metal4
box 2482 13 2487 18; label n4b c metal4
box 2609 22 2614 27; label n4c c metal4
box 2660 31 2665 36; label n4d c metal4
box 2 4 167 9; label a0 c metal4; port make 1
box 286 13 451 18; label a1 c metal4; port make 2
box 570 67 735 72; label a2 c metal4; port make 3
box 854 67 1019 72; label a3 c metal4; port make 4
box 11 13 176 18; label b0 c metal4; port make 5
box 295 40 460 45; label b1 c metal4; port make 6
box 579 40 744 45; label b2 c metal4; port make 7
box 863 85 1028 90; label b3 c metal4; port make 8
box 1138 94 2311 99; label c0 c metal4; port make 9
p metal2 1138 84 1143 89
box 1138 84 1143 89; label s0 c metal2; port make 10
p metal2 1350 84 1355 89
box 1350 84 1355 89; label s1 c metal2; port make 11
p metal2 1638 84 1643 89
box 1638 84 1643 89; label s2 c metal2; port make 12
p metal2 2146 84 2151 89
box 2146 84 2151 89; label s3 c metal2; port make 13
p metal2 2686 93 2691 98
box 2686 93 2691 98; label c4 c metal2; port make 14
p metal1 0 152 2856 158
box 0 152 2856 158; label vdd c metal1; port make 15
p metal1 0 0 2856 6
box 0 0 2856 6; label gnd c metal1; port make 16
select top cell
drc catchup
puts "DRCRESULT [drc listall count total]"
puts "DRCWHY [drc listall why]"
save cla4
extract all
ext2spice format ngspice
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice scale off
ext2spice subcircuit top on
ext2spice
quit -noprompt
