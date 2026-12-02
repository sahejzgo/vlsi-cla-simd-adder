tech load "../../models/SCN6M_DEEP.09.tech27"
addpath ../cells
load simd8
proc p {l x1 y1 x2 y2} { box $x1 $y1 $x2 $y2; paint $l }
box 0 0 0 0
getcell L_nand2 child 0 0 parent 0 0
identify XgbL0
getcell L_inv child 0 0 parent 44 0
identify XgL0
getcell L_nor2 child 0 0 parent 72 0
identify XnrL0
getcell L_tinv child 0 0 parent 116 0
identify XtL0
getcell L_xor2 child 0 0 parent 160 0
identify XpL0
getcell L_nand2 child 0 0 parent 284 0
identify XgbL1
getcell L_inv child 0 0 parent 328 0
identify XgL1
getcell L_nor2 child 0 0 parent 356 0
identify XnrL1
getcell L_tinv child 0 0 parent 400 0
identify XtL1
getcell L_xor2 child 0 0 parent 444 0
identify XpL1
getcell L_nand2 child 0 0 parent 568 0
identify XgbL2
getcell L_inv child 0 0 parent 612 0
identify XgL2
getcell L_nor2 child 0 0 parent 640 0
identify XnrL2
getcell L_tinv child 0 0 parent 684 0
identify XtL2
getcell L_xor2 child 0 0 parent 728 0
identify XpL2
getcell L_nand2 child 0 0 parent 852 0
identify XgbL3
getcell L_inv child 0 0 parent 896 0
identify XgL3
getcell L_nor2 child 0 0 parent 924 0
identify XnrL3
getcell L_tinv child 0 0 parent 968 0
identify XtL3
getcell L_xor2 child 0 0 parent 1012 0
identify XpL3
getcell L_xor2 child 0 0 parent 1136 0
identify XsL0
getcell L_nand2 child 0 0 parent 1260 0
identify X1aL
getcell L_nand2 child 0 0 parent 1304 0
identify X1oL
getcell L_xor2 child 0 0 parent 1348 0
identify XsL1
getcell L_nand3 child 0 0 parent 1472 0
identify X2aL
getcell L_nand2 child 0 0 parent 1532 0
identify X2bL
getcell L_nand3 child 0 0 parent 1576 0
identify X2oL
getcell L_xor2 child 0 0 parent 1636 0
identify XsL2
getcell L_nand4 child 0 0 parent 1760 0
identify X3aL
getcell L_nand3 child 0 0 parent 1900 0
identify X3bL
getcell L_nand2 child 0 0 parent 1960 0
identify X3cL
getcell L_nand4 child 0 0 parent 2004 0
identify X3oL
getcell L_xor2 child 0 0 parent 2144 0
identify XsL3
getcell L_nand5 child 0 0 parent 2268 0
identify X4aL
getcell L_nand4 child 0 0 parent 2440 0
identify X4bL
getcell L_nand3 child 0 0 parent 2580 0
identify X4cL
getcell L_nand2 child 0 0 parent 2640 0
identify X4dL
getcell L_nand5 child 0 0 parent 2684 0
identify X4oL
getcell L_inv child 0 0 parent 2856 0
identify XGm
getcell L_nand2 child 0 0 parent 2884 0
identify XGn
getcell L_inv child 0 0 parent 2928 0
identify XGo
getcell L_nand2 child 0 0 parent 2956 0
identify XgbH0
getcell L_inv child 0 0 parent 3000 0
identify XgH0
getcell L_nor2 child 0 0 parent 3028 0
identify XnrH0
getcell L_tinv child 0 0 parent 3072 0
identify XtH0
getcell L_xor2 child 0 0 parent 3116 0
identify XpH0
getcell L_nand2 child 0 0 parent 3240 0
identify XgbH1
getcell L_inv child 0 0 parent 3284 0
identify XgH1
getcell L_nor2 child 0 0 parent 3312 0
identify XnrH1
getcell L_tinv child 0 0 parent 3356 0
identify XtH1
getcell L_xor2 child 0 0 parent 3400 0
identify XpH1
getcell L_nand2 child 0 0 parent 3524 0
identify XgbH2
getcell L_inv child 0 0 parent 3568 0
identify XgH2
getcell L_nor2 child 0 0 parent 3596 0
identify XnrH2
getcell L_tinv child 0 0 parent 3640 0
identify XtH2
getcell L_xor2 child 0 0 parent 3684 0
identify XpH2
getcell L_nand2 child 0 0 parent 3808 0
identify XgbH3
getcell L_inv child 0 0 parent 3852 0
identify XgH3
getcell L_nor2 child 0 0 parent 3880 0
identify XnrH3
getcell L_tinv child 0 0 parent 3924 0
identify XtH3
getcell L_xor2 child 0 0 parent 3968 0
identify XpH3
getcell L_xor2 child 0 0 parent 4092 0
identify XsH0
getcell L_nand2 child 0 0 parent 4216 0
identify X1aH
getcell L_nand2 child 0 0 parent 4260 0
identify X1oH
getcell L_xor2 child 0 0 parent 4304 0
identify XsH1
getcell L_nand3 child 0 0 parent 4428 0
identify X2aH
getcell L_nand2 child 0 0 parent 4488 0
identify X2bH
getcell L_nand3 child 0 0 parent 4532 0
identify X2oH
getcell L_xor2 child 0 0 parent 4592 0
identify XsH2
getcell L_nand4 child 0 0 parent 4716 0
identify X3aH
getcell L_nand3 child 0 0 parent 4856 0
identify X3bH
getcell L_nand2 child 0 0 parent 4916 0
identify X3cH
getcell L_nand4 child 0 0 parent 4960 0
identify X3oH
getcell L_xor2 child 0 0 parent 5100 0
identify XsH3
getcell L_nand5 child 0 0 parent 5224 0
identify X4aH
getcell L_nand4 child 0 0 parent 5396 0
identify X4bH
getcell L_nand3 child 0 0 parent 5536 0
identify X4cH
getcell L_nand2 child 0 0 parent 5596 0
identify X4dH
getcell L_nand5 child 0 0 parent 5640 0
identify X4oH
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
p metal4 2731 4 2891 9
p m3contact 2731 93 2736 98
p metal3 2731 4 2736 98
p m4contact 2731 4 2736 9
p m3contact 2886 48 2891 53
p metal3 2886 4 2891 53
p m4contact 2886 4 2891 9
p metal4 2858 13 2900 18
p m3contact 2858 93 2863 98
p metal3 2858 13 2863 98
p m4contact 2858 13 2863 18
p m3contact 2895 57 2900 62
p metal3 2895 13 2900 62
p m4contact 2895 13 2900 18
p metal4 2904 4 2935 9
p m3contact 2904 93 2909 98
p metal3 2904 4 2909 98
p m4contact 2904 4 2909 9
p m3contact 2930 48 2935 53
p metal3 2930 4 2935 53
p m4contact 2930 4 2935 9
p metal4 2939 4 5267 9
p m3contact 2939 93 2944 98
p metal3 2939 4 2944 98
p m4contact 2939 4 2944 9
p m3contact 4094 48 4099 53
p metal3 4094 4 4099 53
p m4contact 4094 4 4099 9
p m3contact 4227 57 4232 62
p metal3 4227 4 4232 62
p m4contact 4227 4 4232 9
p m3contact 4448 66 4453 71
p metal3 4448 4 4453 71
p m4contact 4448 4 4453 9
p m3contact 4745 75 4750 80
p metal3 4745 4 4750 80
p m4contact 4745 4 4750 9
p m3contact 5262 84 5267 89
p metal3 5262 4 5267 89
p m4contact 5262 4 5267 9
p metal4 2958 13 3123 18
p m3contact 2958 48 2963 53
p metal3 2958 13 2963 53
p m4contact 2958 13 2963 18
p m3contact 3030 48 3035 53
p metal3 3030 13 3035 53
p m4contact 3030 13 3035 18
p m3contact 3118 48 3123 53
p metal3 3118 13 3123 53
p m4contact 3118 13 3123 18
p metal4 2967 22 3132 27
p m3contact 2967 57 2972 62
p metal3 2967 22 2972 62
p m4contact 2967 22 2972 27
p m3contact 3039 57 3044 62
p metal3 3039 22 3044 62
p m4contact 3039 22 3044 27
p m3contact 3127 57 3132 62
p metal3 3127 22 3132 62
p m4contact 3127 22 3132 27
p metal4 2976 31 4276 36
p m3contact 2976 93 2981 98
p metal3 2976 31 2981 98
p m4contact 2976 31 2981 36
p m3contact 3002 48 3007 53
p metal3 3002 31 3007 53
p m4contact 3002 31 3007 36
p m3contact 4271 57 4276 62
p metal3 4271 31 4276 62
p m4contact 4271 31 4276 36
p metal4 3011 40 5430 45
p m3contact 3011 93 3016 98
p metal3 3011 40 3016 98
p m4contact 3011 40 3016 45
p m3contact 4499 57 4504 62
p metal3 4499 40 4504 62
p m4contact 4499 40 4504 45
p m3contact 4876 66 4881 71
p metal3 4876 40 4881 71
p m4contact 4876 40 4881 45
p m3contact 5425 75 5430 80
p metal3 5425 40 5430 80
p m4contact 5425 40 5430 45
p metal4 3054 58 3079 63
p m3contact 3054 75 3059 80
p metal3 3054 58 3059 80
p m4contact 3054 58 3059 63
p m3contact 3074 48 3079 53
p metal3 3074 48 3079 63
p m4contact 3074 58 3079 63
p metal4 3083 58 5231 63
p m3contact 3083 93 3088 98
p metal3 3083 58 3088 98
p m4contact 3083 58 3088 63
p m3contact 4218 48 4223 53
p metal3 4218 48 4223 63
p m4contact 4218 58 4223 63
p m3contact 4430 48 4435 53
p metal3 4430 48 4435 63
p m4contact 4430 58 4435 63
p m3contact 4718 48 4723 53
p metal3 4718 48 4723 63
p m4contact 4718 58 4723 63
p m3contact 5226 48 5231 53
p metal3 5226 48 5231 63
p m4contact 5226 58 5231 63
p metal4 3136 13 4108 18
p m3contact 3136 84 3141 89
p metal3 3136 13 3141 89
p m4contact 3136 13 3141 18
p m3contact 4103 57 4108 62
p metal3 4103 13 4108 62
p m4contact 4103 13 4108 18
p metal4 3242 22 3407 27
p m3contact 3242 48 3247 53
p metal3 3242 22 3247 53
p m4contact 3242 22 3247 27
p m3contact 3314 48 3319 53
p metal3 3314 22 3319 53
p m4contact 3314 22 3319 27
p m3contact 3402 48 3407 53
p metal3 3402 22 3407 53
p m4contact 3402 22 3407 27
p metal4 3251 67 3416 72
p m3contact 3251 57 3256 62
p metal3 3251 57 3256 72
p m4contact 3251 67 3256 72
p m3contact 3323 57 3328 62
p metal3 3323 57 3328 72
p m4contact 3323 67 3328 72
p m3contact 3411 57 3416 62
p metal3 3411 57 3416 72
p m4contact 3411 67 3416 72
p metal4 3260 76 4557 81
p m3contact 3260 93 3265 98
p metal3 3260 76 3265 98
p m4contact 3260 76 3265 81
p m3contact 3286 48 3291 53
p metal3 3286 48 3291 81
p m4contact 3286 76 3291 81
p m3contact 4552 66 4557 71
p metal3 4552 66 4557 81
p m4contact 4552 76 4557 81
p metal4 3295 103 5561 108
p m3contact 3295 93 3300 98
p metal3 3295 93 3300 108
p m4contact 3295 103 3300 108
p m3contact 4927 57 4932 62
p metal3 4927 57 4932 108
p m4contact 4927 103 4932 108
p m3contact 5556 66 5561 71
p metal3 5556 66 5561 108
p m4contact 5556 103 5561 108
p metal4 3338 85 3363 90
p m3contact 3338 75 3343 80
p metal3 3338 75 3343 90
p m4contact 3338 85 3343 90
p m3contact 3358 48 3363 53
p metal3 3358 48 3363 90
p m4contact 3358 85 3363 90
p metal4 3367 112 5421 117
p m3contact 3367 93 3372 98
p metal3 3367 93 3372 117
p m4contact 3367 112 3372 117
p m3contact 4439 57 4444 62
p metal3 4439 57 4444 117
p m4contact 4439 112 4444 117
p m3contact 4490 48 4495 53
p metal3 4490 48 4495 117
p m4contact 4490 112 4495 117
p m3contact 4727 57 4732 62
p metal3 4727 57 4732 117
p m4contact 4727 112 4732 117
p m3contact 4867 57 4872 62
p metal3 4867 57 4872 117
p m4contact 4867 112 4872 117
p m3contact 5235 57 5240 62
p metal3 5235 57 5240 117
p m4contact 5235 112 5240 117
p m3contact 5416 66 5421 71
p metal3 5416 66 5421 117
p m4contact 5416 112 5421 117
p metal4 3420 22 4320 27
p m3contact 3420 84 3425 89
p metal3 3420 22 3425 89
p m4contact 3420 22 3425 27
p m3contact 4315 57 4320 62
p metal3 4315 22 4320 62
p m4contact 4315 22 4320 27
p metal4 3526 67 3691 72
p m3contact 3526 48 3531 53
p metal3 3526 48 3531 72
p m4contact 3526 67 3531 72
p m3contact 3598 48 3603 53
p metal3 3598 48 3603 72
p m4contact 3598 67 3603 72
p m3contact 3686 48 3691 53
p metal3 3686 48 3691 72
p m4contact 3686 67 3691 72
p metal4 3535 85 3700 90
p m3contact 3535 57 3540 62
p metal3 3535 57 3540 90
p m4contact 3535 85 3540 90
p m3contact 3607 57 3612 62
p metal3 3607 57 3612 90
p m4contact 3607 85 3612 90
p m3contact 3695 57 3700 62
p metal3 3695 57 3700 90
p m4contact 3695 85 3700 90
p metal4 3544 121 4994 126
p m3contact 3544 93 3549 98
p metal3 3544 93 3549 126
p m4contact 3544 121 3549 126
p m3contact 3570 48 3575 53
p metal3 3570 48 3575 126
p m4contact 3570 121 3575 126
p m3contact 4989 75 4994 80
p metal3 4989 75 4994 126
p m4contact 4989 121 4994 126
p metal4 3579 130 5612 135
p m3contact 3579 93 3584 98
p metal3 3579 93 3584 135
p m4contact 3579 130 3584 135
p m3contact 5607 57 5612 62
p metal3 5607 57 5612 135
p m4contact 5607 130 5612 135
p metal4 3622 94 3647 99
p m3contact 3622 75 3627 80
p metal3 3622 75 3627 99
p m4contact 3622 94 3627 99
p m3contact 3642 48 3647 53
p metal3 3642 48 3647 99
p m4contact 3642 94 3647 99
p metal4 3651 139 5552 144
p m3contact 3651 93 3656 98
p metal3 3651 93 3656 144
p m4contact 3651 139 3656 144
p m3contact 4736 66 4741 71
p metal3 4736 66 4741 144
p m4contact 4736 139 4741 144
p m3contact 4858 48 4863 53
p metal3 4858 48 4863 144
p m4contact 4858 139 4863 144
p m3contact 4918 48 4923 53
p metal3 4918 48 4923 144
p m4contact 4918 139 4923 144
p m3contact 5244 66 5249 71
p metal3 5244 66 5249 144
p m4contact 5244 139 5249 144
p m3contact 5407 57 5412 62
p metal3 5407 57 5412 144
p m4contact 5407 139 5412 144
p m3contact 5547 57 5552 62
p metal3 5547 57 5552 144
p m4contact 5547 139 5552 144
p metal4 3704 67 4608 72
p m3contact 3704 84 3709 89
p metal3 3704 67 3709 89
p m4contact 3704 67 3709 72
p m3contact 4603 57 4608 62
p metal3 4603 57 4608 72
p m4contact 4603 67 4608 72
p metal4 3810 85 3975 90
p m3contact 3810 48 3815 53
p metal3 3810 48 3815 90
p m4contact 3810 85 3815 90
p m3contact 3882 48 3887 53
p metal3 3882 48 3887 90
p m4contact 3882 85 3887 90
p m3contact 3970 48 3975 53
p metal3 3970 48 3975 90
p m4contact 3970 85 3975 90
p metal4 3819 94 3984 99
p m3contact 3819 57 3824 62
p metal3 3819 57 3824 99
p m4contact 3819 94 3824 99
p m3contact 3891 57 3896 62
p metal3 3891 57 3896 99
p m4contact 3891 94 3896 99
p m3contact 3979 57 3984 62
p metal3 3979 57 3984 99
p m4contact 3979 94 3984 99
p metal4 3828 148 5683 153
p m3contact 3828 93 3833 98
p metal3 3828 93 3833 153
p m4contact 3828 148 3833 153
p m3contact 3854 48 3859 53
p metal3 3854 48 3859 153
p m4contact 3854 148 3859 153
p m3contact 5678 84 5683 89
p metal3 5678 84 5683 153
p m4contact 5678 148 5683 153
p metal2 3906 7 3931 12
p m3contact 3906 75 3911 80
p metal3 3906 7 3911 80
p m3contact 3906 7 3911 12
p m3contact 3926 48 3931 53
p metal3 3926 7 3931 53
p m3contact 3926 7 3931 12
p metal2 3935 7 5603 12
p m3contact 3935 93 3940 98
p metal3 3935 7 3940 98
p m3contact 3935 7 3940 12
p m3contact 5253 75 5258 80
p metal3 5253 7 5258 80
p m3contact 5253 7 5258 12
p m3contact 5398 48 5403 53
p metal3 5398 7 5403 53
p m3contact 5398 7 5403 12
p m3contact 5538 48 5543 53
p metal3 5538 7 5543 53
p m3contact 5538 7 5543 12
p m3contact 5598 48 5603 53
p metal3 5598 7 5603 53
p m3contact 5598 7 5603 12
p metal4 3988 94 5116 99
p m3contact 3988 84 3993 89
p metal3 3988 84 3993 99
p m4contact 3988 94 3993 99
p m3contact 5111 57 5116 62
p metal3 5111 57 5116 99
p m4contact 5111 94 5116 99
p metal4 4236 13 4267 18
p m3contact 4236 93 4241 98
p metal3 4236 13 4241 98
p m4contact 4236 13 4241 18
p m3contact 4262 48 4267 53
p metal3 4262 13 4267 53
p m4contact 4262 13 4267 18
p metal4 4280 13 4311 18
p m3contact 4280 93 4285 98
p metal3 4280 13 4285 98
p m4contact 4280 13 4285 18
p m3contact 4306 48 4311 53
p metal3 4306 13 4311 53
p m4contact 4306 13 4311 18
p metal4 4457 13 4539 18
p m3contact 4457 93 4462 98
p metal3 4457 13 4462 98
p m4contact 4457 13 4462 18
p m3contact 4534 48 4539 53
p metal3 4534 13 4539 53
p m4contact 4534 13 4539 18
p metal4 4508 22 4548 27
p m3contact 4508 93 4513 98
p metal3 4508 22 4513 98
p m4contact 4508 22 4513 27
p m3contact 4543 57 4548 62
p metal3 4543 22 4548 62
p m4contact 4543 22 4548 27
p metal4 4561 13 4599 18
p m3contact 4561 93 4566 98
p metal3 4561 13 4566 98
p m4contact 4561 13 4566 18
p m3contact 4594 48 4599 53
p metal3 4594 13 4599 53
p m4contact 4594 13 4599 18
p metal4 4758 13 4967 18
p m3contact 4758 93 4763 98
p metal3 4758 13 4763 98
p m4contact 4758 13 4763 18
p m3contact 4962 48 4967 53
p metal3 4962 13 4967 53
p m4contact 4962 13 4967 18
p metal4 4885 22 4976 27
p m3contact 4885 93 4890 98
p metal3 4885 22 4890 98
p m4contact 4885 22 4890 27
p m3contact 4971 57 4976 62
p metal3 4971 22 4976 62
p m4contact 4971 22 4976 27
p metal4 4936 31 4985 36
p m3contact 4936 93 4941 98
p metal3 4936 31 4941 98
p m4contact 4936 31 4941 36
p m3contact 4980 66 4985 71
p metal3 4980 31 4985 71
p m4contact 4980 31 4985 36
p metal4 5002 13 5107 18
p m3contact 5002 93 5007 98
p metal3 5002 13 5007 98
p m4contact 5002 13 5007 18
p m3contact 5102 48 5107 53
p metal3 5102 13 5107 53
p m4contact 5102 13 5107 18
p metal4 5271 4 5647 9
p m3contact 5271 93 5276 98
p metal3 5271 4 5276 98
p m4contact 5271 4 5276 9
p m3contact 5642 48 5647 53
p metal3 5642 4 5647 53
p m4contact 5642 4 5647 9
p metal4 5438 13 5656 18
p m3contact 5438 93 5443 98
p metal3 5438 13 5443 98
p m4contact 5438 13 5443 18
p m3contact 5651 57 5656 62
p metal3 5651 13 5656 62
p m4contact 5651 13 5656 18
p metal4 5565 22 5665 27
p m3contact 5565 93 5570 98
p metal3 5565 22 5570 98
p m4contact 5565 22 5570 27
p m3contact 5660 66 5665 71
p metal3 5660 22 5665 71
p m4contact 5660 22 5665 27
p metal4 5616 31 5674 36
p m3contact 5616 93 5621 98
p metal3 5616 31 5621 98
p m4contact 5616 31 5621 36
p m3contact 5669 75 5674 80
p metal3 5669 31 5674 80
p m4contact 5669 31 5674 36
box 20 22 25 27; label gbL0 c metal4
box 55 31 60 36; label gL0 c metal4
box 98 58 103 63; label tbL0 c metal4
box 127 58 132 63; label tL0 c metal4
box 180 4 185 9; label pL0 c metal4
box 304 76 309 81; label gbL1 c metal4
box 339 103 344 108; label gL1 c metal4
box 382 85 387 90; label tbL1 c metal4
box 411 112 416 117; label tL1 c metal4
box 464 13 469 18; label pL1 c metal4
box 588 121 593 126; label gbL2 c metal4
box 623 130 628 135; label gL2 c metal4
box 666 85 671 90; label tbL2 c metal4
box 695 139 700 144; label tL2 c metal4
box 748 40 753 45; label pL2 c metal4
box 872 148 877 153; label gbL3 c metal4
box 950 94 955 99; label tbL3 c metal4
box 979 7 984 12; label tL3 c metal2
box 1032 67 1037 72; label pL3 c metal4
box 1280 4 1285 9; label nL1a c metal4
box 1324 4 1329 9; label cL1 c metal4
box 1501 4 1506 9; label nL2a c metal4
box 1552 13 1557 18; label nL2b c metal4
box 1605 4 1610 9; label cL2 c metal4
box 1802 4 1807 9; label nL3a c metal4
box 1929 13 1934 18; label nL3b c metal4
box 1980 22 1985 27; label nL3c c metal4
box 2046 4 2051 9; label cL3 c metal4
box 2315 4 2320 9; label nL4a c metal4
box 2482 13 2487 18; label nL4b c metal4
box 2609 22 2614 27; label nL4c c metal4
box 2660 31 2665 36; label nL4d c metal4
box 2858 13 2863 18; label modeb c metal4
box 2904 4 2909 9; label gnb c metal4
box 2939 4 2944 9; label cin1 c metal4
box 2976 31 2981 36; label gbH0 c metal4
box 3011 40 3016 45; label gH0 c metal4
box 3054 58 3059 63; label tbH0 c metal4
box 3083 58 3088 63; label tH0 c metal4
box 3136 13 3141 18; label pH0 c metal4
box 3260 76 3265 81; label gbH1 c metal4
box 3295 103 3300 108; label gH1 c metal4
box 3338 85 3343 90; label tbH1 c metal4
box 3367 112 3372 117; label tH1 c metal4
box 3420 22 3425 27; label pH1 c metal4
box 3544 121 3549 126; label gbH2 c metal4
box 3579 130 3584 135; label gH2 c metal4
box 3622 94 3627 99; label tbH2 c metal4
box 3651 139 3656 144; label tH2 c metal4
box 3704 67 3709 72; label pH2 c metal4
box 3828 148 3833 153; label gbH3 c metal4
box 3906 7 3911 12; label tbH3 c metal2
box 3935 7 3940 12; label tH3 c metal2
box 3988 94 3993 99; label pH3 c metal4
box 4236 13 4241 18; label nH1a c metal4
box 4280 13 4285 18; label cH1 c metal4
box 4457 13 4462 18; label nH2a c metal4
box 4508 22 4513 27; label nH2b c metal4
box 4561 13 4566 18; label cH2 c metal4
box 4758 13 4763 18; label nH3a c metal4
box 4885 22 4890 27; label nH3b c metal4
box 4936 31 4941 36; label nH3c c metal4
box 5002 13 5007 18; label cH3 c metal4
box 5271 4 5276 9; label nH4a c metal4
box 5438 13 5443 18; label nH4b c metal4
box 5565 22 5570 27; label nH4c c metal4
box 5616 31 5621 36; label nH4d c metal4
box 2 4 167 9; label a0 c metal4; port make 1
box 286 13 451 18; label a1 c metal4; port make 2
box 570 67 735 72; label a2 c metal4; port make 3
box 854 67 1019 72; label a3 c metal4; port make 4
box 2958 13 3123 18; label a4 c metal4; port make 5
box 3242 22 3407 27; label a5 c metal4; port make 6
box 3526 67 3691 72; label a6 c metal4; port make 7
box 3810 85 3975 90; label a7 c metal4; port make 8
box 11 13 176 18; label b0 c metal4; port make 9
box 295 40 460 45; label b1 c metal4; port make 10
box 579 40 744 45; label b2 c metal4; port make 11
box 863 85 1028 90; label b3 c metal4; port make 12
box 2967 22 3132 27; label b4 c metal4; port make 13
box 3251 67 3416 72; label b5 c metal4; port make 14
box 3535 85 3700 90; label b6 c metal4; port make 15
box 3819 94 3984 99; label b7 c metal4; port make 16
box 1138 94 2311 99; label cin0 c metal4; port make 17
p metal2 2858 48 2863 53
box 2858 48 2863 53; label simd_mode c metal2; port make 18
p metal2 1138 84 1143 89
box 1138 84 1143 89; label s0 c metal2; port make 19
p metal2 1350 84 1355 89
box 1350 84 1355 89; label s1 c metal2; port make 20
p metal2 1638 84 1643 89
box 1638 84 1643 89; label s2 c metal2; port make 21
p metal2 2146 84 2151 89
box 2146 84 2151 89; label s3 c metal2; port make 22
p metal2 4094 84 4099 89
box 4094 84 4099 89; label s4 c metal2; port make 23
p metal2 4306 84 4311 89
box 4306 84 4311 89; label s5 c metal2; port make 24
p metal2 4594 84 4599 89
box 4594 84 4599 89; label s6 c metal2; port make 25
p metal2 5102 84 5107 89
box 5102 84 5107 89; label s7 c metal2; port make 26
box 2731 4 2891 9; label cout0 c metal4; port make 27
p metal2 5642 93 5647 98
box 5642 93 5647 98; label cout1 c metal2; port make 28
p metal1 0 152 5812 158
box 0 152 5812 158; label vdd c metal1; port make 29
p metal1 0 0 5812 6
box 0 0 5812 6; label gnd c metal1; port make 30
select top cell
drc catchup
puts "DRCRESULT [drc listall count total]"
puts "DRCWHY [drc listall why]"
save simd8
extract all
ext2spice format ngspice
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice scale off
ext2spice subcircuit top on
ext2spice
quit -noprompt
