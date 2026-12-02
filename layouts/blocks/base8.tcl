tech load "../../models/SCN6M_DEEP.09.tech27"
addpath ../cells
load base8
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
getcell L_nand2 child 0 0 parent 2856 0
identify XgbH0
getcell L_inv child 0 0 parent 2900 0
identify XgH0
getcell L_nor2 child 0 0 parent 2928 0
identify XnrH0
getcell L_tinv child 0 0 parent 2972 0
identify XtH0
getcell L_xor2 child 0 0 parent 3016 0
identify XpH0
getcell L_nand2 child 0 0 parent 3140 0
identify XgbH1
getcell L_inv child 0 0 parent 3184 0
identify XgH1
getcell L_nor2 child 0 0 parent 3212 0
identify XnrH1
getcell L_tinv child 0 0 parent 3256 0
identify XtH1
getcell L_xor2 child 0 0 parent 3300 0
identify XpH1
getcell L_nand2 child 0 0 parent 3424 0
identify XgbH2
getcell L_inv child 0 0 parent 3468 0
identify XgH2
getcell L_nor2 child 0 0 parent 3496 0
identify XnrH2
getcell L_tinv child 0 0 parent 3540 0
identify XtH2
getcell L_xor2 child 0 0 parent 3584 0
identify XpH2
getcell L_nand2 child 0 0 parent 3708 0
identify XgbH3
getcell L_inv child 0 0 parent 3752 0
identify XgH3
getcell L_nor2 child 0 0 parent 3780 0
identify XnrH3
getcell L_tinv child 0 0 parent 3824 0
identify XtH3
getcell L_xor2 child 0 0 parent 3868 0
identify XpH3
getcell L_xor2 child 0 0 parent 3992 0
identify XsH0
getcell L_nand2 child 0 0 parent 4116 0
identify X1aH
getcell L_nand2 child 0 0 parent 4160 0
identify X1oH
getcell L_xor2 child 0 0 parent 4204 0
identify XsH1
getcell L_nand3 child 0 0 parent 4328 0
identify X2aH
getcell L_nand2 child 0 0 parent 4388 0
identify X2bH
getcell L_nand3 child 0 0 parent 4432 0
identify X2oH
getcell L_xor2 child 0 0 parent 4492 0
identify XsH2
getcell L_nand4 child 0 0 parent 4616 0
identify X3aH
getcell L_nand3 child 0 0 parent 4756 0
identify X3bH
getcell L_nand2 child 0 0 parent 4816 0
identify X3cH
getcell L_nand4 child 0 0 parent 4860 0
identify X3oH
getcell L_xor2 child 0 0 parent 5000 0
identify XsH3
getcell L_nand5 child 0 0 parent 5124 0
identify X4aH
getcell L_nand4 child 0 0 parent 5296 0
identify X4bH
getcell L_nand3 child 0 0 parent 5436 0
identify X4cH
getcell L_nand2 child 0 0 parent 5496 0
identify X4dH
getcell L_nand5 child 0 0 parent 5540 0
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
p metal4 2731 4 5167 9
p m3contact 2731 93 2736 98
p metal3 2731 4 2736 98
p m4contact 2731 4 2736 9
p m3contact 3994 48 3999 53
p metal3 3994 4 3999 53
p m4contact 3994 4 3999 9
p m3contact 4127 57 4132 62
p metal3 4127 4 4132 62
p m4contact 4127 4 4132 9
p m3contact 4348 66 4353 71
p metal3 4348 4 4353 71
p m4contact 4348 4 4353 9
p m3contact 4645 75 4650 80
p metal3 4645 4 4650 80
p m4contact 4645 4 4650 9
p m3contact 5162 84 5167 89
p metal3 5162 4 5167 89
p m4contact 5162 4 5167 9
p metal4 2858 13 3023 18
p m3contact 2858 48 2863 53
p metal3 2858 13 2863 53
p m4contact 2858 13 2863 18
p m3contact 2930 48 2935 53
p metal3 2930 13 2935 53
p m4contact 2930 13 2935 18
p m3contact 3018 48 3023 53
p metal3 3018 13 3023 53
p m4contact 3018 13 3023 18
p metal4 2867 22 3032 27
p m3contact 2867 57 2872 62
p metal3 2867 22 2872 62
p m4contact 2867 22 2872 27
p m3contact 2939 57 2944 62
p metal3 2939 22 2944 62
p m4contact 2939 22 2944 27
p m3contact 3027 57 3032 62
p metal3 3027 22 3032 62
p m4contact 3027 22 3032 27
p metal4 2876 31 4176 36
p m3contact 2876 93 2881 98
p metal3 2876 31 2881 98
p m4contact 2876 31 2881 36
p m3contact 2902 48 2907 53
p metal3 2902 31 2907 53
p m4contact 2902 31 2907 36
p m3contact 4171 57 4176 62
p metal3 4171 31 4176 62
p m4contact 4171 31 4176 36
p metal4 2911 40 5330 45
p m3contact 2911 93 2916 98
p metal3 2911 40 2916 98
p m4contact 2911 40 2916 45
p m3contact 4399 57 4404 62
p metal3 4399 40 4404 62
p m4contact 4399 40 4404 45
p m3contact 4776 66 4781 71
p metal3 4776 40 4781 71
p m4contact 4776 40 4781 45
p m3contact 5325 75 5330 80
p metal3 5325 40 5330 80
p m4contact 5325 40 5330 45
p metal4 2954 58 2979 63
p m3contact 2954 75 2959 80
p metal3 2954 58 2959 80
p m4contact 2954 58 2959 63
p m3contact 2974 48 2979 53
p metal3 2974 48 2979 63
p m4contact 2974 58 2979 63
p metal4 2983 58 5131 63
p m3contact 2983 93 2988 98
p metal3 2983 58 2988 98
p m4contact 2983 58 2988 63
p m3contact 4118 48 4123 53
p metal3 4118 48 4123 63
p m4contact 4118 58 4123 63
p m3contact 4330 48 4335 53
p metal3 4330 48 4335 63
p m4contact 4330 58 4335 63
p m3contact 4618 48 4623 53
p metal3 4618 48 4623 63
p m4contact 4618 58 4623 63
p m3contact 5126 48 5131 53
p metal3 5126 48 5131 63
p m4contact 5126 58 5131 63
p metal4 3036 13 4008 18
p m3contact 3036 84 3041 89
p metal3 3036 13 3041 89
p m4contact 3036 13 3041 18
p m3contact 4003 57 4008 62
p metal3 4003 13 4008 62
p m4contact 4003 13 4008 18
p metal4 3142 22 3307 27
p m3contact 3142 48 3147 53
p metal3 3142 22 3147 53
p m4contact 3142 22 3147 27
p m3contact 3214 48 3219 53
p metal3 3214 22 3219 53
p m4contact 3214 22 3219 27
p m3contact 3302 48 3307 53
p metal3 3302 22 3307 53
p m4contact 3302 22 3307 27
p metal4 3151 67 3316 72
p m3contact 3151 57 3156 62
p metal3 3151 57 3156 72
p m4contact 3151 67 3156 72
p m3contact 3223 57 3228 62
p metal3 3223 57 3228 72
p m4contact 3223 67 3228 72
p m3contact 3311 57 3316 62
p metal3 3311 57 3316 72
p m4contact 3311 67 3316 72
p metal4 3160 76 4457 81
p m3contact 3160 93 3165 98
p metal3 3160 76 3165 98
p m4contact 3160 76 3165 81
p m3contact 3186 48 3191 53
p metal3 3186 48 3191 81
p m4contact 3186 76 3191 81
p m3contact 4452 66 4457 71
p metal3 4452 66 4457 81
p m4contact 4452 76 4457 81
p metal4 3195 103 5461 108
p m3contact 3195 93 3200 98
p metal3 3195 93 3200 108
p m4contact 3195 103 3200 108
p m3contact 4827 57 4832 62
p metal3 4827 57 4832 108
p m4contact 4827 103 4832 108
p m3contact 5456 66 5461 71
p metal3 5456 66 5461 108
p m4contact 5456 103 5461 108
p metal4 3238 85 3263 90
p m3contact 3238 75 3243 80
p metal3 3238 75 3243 90
p m4contact 3238 85 3243 90
p m3contact 3258 48 3263 53
p metal3 3258 48 3263 90
p m4contact 3258 85 3263 90
p metal4 3267 112 5321 117
p m3contact 3267 93 3272 98
p metal3 3267 93 3272 117
p m4contact 3267 112 3272 117
p m3contact 4339 57 4344 62
p metal3 4339 57 4344 117
p m4contact 4339 112 4344 117
p m3contact 4390 48 4395 53
p metal3 4390 48 4395 117
p m4contact 4390 112 4395 117
p m3contact 4627 57 4632 62
p metal3 4627 57 4632 117
p m4contact 4627 112 4632 117
p m3contact 4767 57 4772 62
p metal3 4767 57 4772 117
p m4contact 4767 112 4772 117
p m3contact 5135 57 5140 62
p metal3 5135 57 5140 117
p m4contact 5135 112 5140 117
p m3contact 5316 66 5321 71
p metal3 5316 66 5321 117
p m4contact 5316 112 5321 117
p metal4 3320 22 4220 27
p m3contact 3320 84 3325 89
p metal3 3320 22 3325 89
p m4contact 3320 22 3325 27
p m3contact 4215 57 4220 62
p metal3 4215 22 4220 62
p m4contact 4215 22 4220 27
p metal4 3426 67 3591 72
p m3contact 3426 48 3431 53
p metal3 3426 48 3431 72
p m4contact 3426 67 3431 72
p m3contact 3498 48 3503 53
p metal3 3498 48 3503 72
p m4contact 3498 67 3503 72
p m3contact 3586 48 3591 53
p metal3 3586 48 3591 72
p m4contact 3586 67 3591 72
p metal4 3435 85 3600 90
p m3contact 3435 57 3440 62
p metal3 3435 57 3440 90
p m4contact 3435 85 3440 90
p m3contact 3507 57 3512 62
p metal3 3507 57 3512 90
p m4contact 3507 85 3512 90
p m3contact 3595 57 3600 62
p metal3 3595 57 3600 90
p m4contact 3595 85 3600 90
p metal4 3444 121 4894 126
p m3contact 3444 93 3449 98
p metal3 3444 93 3449 126
p m4contact 3444 121 3449 126
p m3contact 3470 48 3475 53
p metal3 3470 48 3475 126
p m4contact 3470 121 3475 126
p m3contact 4889 75 4894 80
p metal3 4889 75 4894 126
p m4contact 4889 121 4894 126
p metal4 3479 130 5512 135
p m3contact 3479 93 3484 98
p metal3 3479 93 3484 135
p m4contact 3479 130 3484 135
p m3contact 5507 57 5512 62
p metal3 5507 57 5512 135
p m4contact 5507 130 5512 135
p metal4 3522 94 3547 99
p m3contact 3522 75 3527 80
p metal3 3522 75 3527 99
p m4contact 3522 94 3527 99
p m3contact 3542 48 3547 53
p metal3 3542 48 3547 99
p m4contact 3542 94 3547 99
p metal4 3551 139 5452 144
p m3contact 3551 93 3556 98
p metal3 3551 93 3556 144
p m4contact 3551 139 3556 144
p m3contact 4636 66 4641 71
p metal3 4636 66 4641 144
p m4contact 4636 139 4641 144
p m3contact 4758 48 4763 53
p metal3 4758 48 4763 144
p m4contact 4758 139 4763 144
p m3contact 4818 48 4823 53
p metal3 4818 48 4823 144
p m4contact 4818 139 4823 144
p m3contact 5144 66 5149 71
p metal3 5144 66 5149 144
p m4contact 5144 139 5149 144
p m3contact 5307 57 5312 62
p metal3 5307 57 5312 144
p m4contact 5307 139 5312 144
p m3contact 5447 57 5452 62
p metal3 5447 57 5452 144
p m4contact 5447 139 5452 144
p metal4 3604 67 4508 72
p m3contact 3604 84 3609 89
p metal3 3604 67 3609 89
p m4contact 3604 67 3609 72
p m3contact 4503 57 4508 62
p metal3 4503 57 4508 72
p m4contact 4503 67 4508 72
p metal4 3710 85 3875 90
p m3contact 3710 48 3715 53
p metal3 3710 48 3715 90
p m4contact 3710 85 3715 90
p m3contact 3782 48 3787 53
p metal3 3782 48 3787 90
p m4contact 3782 85 3787 90
p m3contact 3870 48 3875 53
p metal3 3870 48 3875 90
p m4contact 3870 85 3875 90
p metal4 3719 94 3884 99
p m3contact 3719 57 3724 62
p metal3 3719 57 3724 99
p m4contact 3719 94 3724 99
p m3contact 3791 57 3796 62
p metal3 3791 57 3796 99
p m4contact 3791 94 3796 99
p m3contact 3879 57 3884 62
p metal3 3879 57 3884 99
p m4contact 3879 94 3884 99
p metal4 3728 148 5583 153
p m3contact 3728 93 3733 98
p metal3 3728 93 3733 153
p m4contact 3728 148 3733 153
p m3contact 3754 48 3759 53
p metal3 3754 48 3759 153
p m4contact 3754 148 3759 153
p m3contact 5578 84 5583 89
p metal3 5578 84 5583 153
p m4contact 5578 148 5583 153
p metal2 3806 7 3831 12
p m3contact 3806 75 3811 80
p metal3 3806 7 3811 80
p m3contact 3806 7 3811 12
p m3contact 3826 48 3831 53
p metal3 3826 7 3831 53
p m3contact 3826 7 3831 12
p metal2 3835 7 5503 12
p m3contact 3835 93 3840 98
p metal3 3835 7 3840 98
p m3contact 3835 7 3840 12
p m3contact 5153 75 5158 80
p metal3 5153 7 5158 80
p m3contact 5153 7 5158 12
p m3contact 5298 48 5303 53
p metal3 5298 7 5303 53
p m3contact 5298 7 5303 12
p m3contact 5438 48 5443 53
p metal3 5438 7 5443 53
p m3contact 5438 7 5443 12
p m3contact 5498 48 5503 53
p metal3 5498 7 5503 53
p m3contact 5498 7 5503 12
p metal4 3888 94 5016 99
p m3contact 3888 84 3893 89
p metal3 3888 84 3893 99
p m4contact 3888 94 3893 99
p m3contact 5011 57 5016 62
p metal3 5011 57 5016 99
p m4contact 5011 94 5016 99
p metal4 4136 13 4167 18
p m3contact 4136 93 4141 98
p metal3 4136 13 4141 98
p m4contact 4136 13 4141 18
p m3contact 4162 48 4167 53
p metal3 4162 13 4167 53
p m4contact 4162 13 4167 18
p metal4 4180 13 4211 18
p m3contact 4180 93 4185 98
p metal3 4180 13 4185 98
p m4contact 4180 13 4185 18
p m3contact 4206 48 4211 53
p metal3 4206 13 4211 53
p m4contact 4206 13 4211 18
p metal4 4357 13 4439 18
p m3contact 4357 93 4362 98
p metal3 4357 13 4362 98
p m4contact 4357 13 4362 18
p m3contact 4434 48 4439 53
p metal3 4434 13 4439 53
p m4contact 4434 13 4439 18
p metal4 4408 22 4448 27
p m3contact 4408 93 4413 98
p metal3 4408 22 4413 98
p m4contact 4408 22 4413 27
p m3contact 4443 57 4448 62
p metal3 4443 22 4448 62
p m4contact 4443 22 4448 27
p metal4 4461 13 4499 18
p m3contact 4461 93 4466 98
p metal3 4461 13 4466 98
p m4contact 4461 13 4466 18
p m3contact 4494 48 4499 53
p metal3 4494 13 4499 53
p m4contact 4494 13 4499 18
p metal4 4658 13 4867 18
p m3contact 4658 93 4663 98
p metal3 4658 13 4663 98
p m4contact 4658 13 4663 18
p m3contact 4862 48 4867 53
p metal3 4862 13 4867 53
p m4contact 4862 13 4867 18
p metal4 4785 22 4876 27
p m3contact 4785 93 4790 98
p metal3 4785 22 4790 98
p m4contact 4785 22 4790 27
p m3contact 4871 57 4876 62
p metal3 4871 22 4876 62
p m4contact 4871 22 4876 27
p metal4 4836 31 4885 36
p m3contact 4836 93 4841 98
p metal3 4836 31 4841 98
p m4contact 4836 31 4841 36
p m3contact 4880 66 4885 71
p metal3 4880 31 4885 71
p m4contact 4880 31 4885 36
p metal4 4902 13 5007 18
p m3contact 4902 93 4907 98
p metal3 4902 13 4907 98
p m4contact 4902 13 4907 18
p m3contact 5002 48 5007 53
p metal3 5002 13 5007 53
p m4contact 5002 13 5007 18
p metal4 5171 4 5547 9
p m3contact 5171 93 5176 98
p metal3 5171 4 5176 98
p m4contact 5171 4 5176 9
p m3contact 5542 48 5547 53
p metal3 5542 4 5547 53
p m4contact 5542 4 5547 9
p metal4 5338 13 5556 18
p m3contact 5338 93 5343 98
p metal3 5338 13 5343 98
p m4contact 5338 13 5343 18
p m3contact 5551 57 5556 62
p metal3 5551 13 5556 62
p m4contact 5551 13 5556 18
p metal4 5465 22 5565 27
p m3contact 5465 93 5470 98
p metal3 5465 22 5470 98
p m4contact 5465 22 5470 27
p m3contact 5560 66 5565 71
p metal3 5560 22 5565 71
p m4contact 5560 22 5565 27
p metal4 5516 31 5574 36
p m3contact 5516 93 5521 98
p metal3 5516 31 5521 98
p m4contact 5516 31 5521 36
p m3contact 5569 75 5574 80
p metal3 5569 31 5574 80
p m4contact 5569 31 5574 36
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
box 2876 31 2881 36; label gbH0 c metal4
box 2911 40 2916 45; label gH0 c metal4
box 2954 58 2959 63; label tbH0 c metal4
box 2983 58 2988 63; label tH0 c metal4
box 3036 13 3041 18; label pH0 c metal4
box 3160 76 3165 81; label gbH1 c metal4
box 3195 103 3200 108; label gH1 c metal4
box 3238 85 3243 90; label tbH1 c metal4
box 3267 112 3272 117; label tH1 c metal4
box 3320 22 3325 27; label pH1 c metal4
box 3444 121 3449 126; label gbH2 c metal4
box 3479 130 3484 135; label gH2 c metal4
box 3522 94 3527 99; label tbH2 c metal4
box 3551 139 3556 144; label tH2 c metal4
box 3604 67 3609 72; label pH2 c metal4
box 3728 148 3733 153; label gbH3 c metal4
box 3806 7 3811 12; label tbH3 c metal2
box 3835 7 3840 12; label tH3 c metal2
box 3888 94 3893 99; label pH3 c metal4
box 4136 13 4141 18; label nH1a c metal4
box 4180 13 4185 18; label cH1 c metal4
box 4357 13 4362 18; label nH2a c metal4
box 4408 22 4413 27; label nH2b c metal4
box 4461 13 4466 18; label cH2 c metal4
box 4658 13 4663 18; label nH3a c metal4
box 4785 22 4790 27; label nH3b c metal4
box 4836 31 4841 36; label nH3c c metal4
box 4902 13 4907 18; label cH3 c metal4
box 5171 4 5176 9; label nH4a c metal4
box 5338 13 5343 18; label nH4b c metal4
box 5465 22 5470 27; label nH4c c metal4
box 5516 31 5521 36; label nH4d c metal4
box 2 4 167 9; label a0 c metal4; port make 1
box 286 13 451 18; label a1 c metal4; port make 2
box 570 67 735 72; label a2 c metal4; port make 3
box 854 67 1019 72; label a3 c metal4; port make 4
box 2858 13 3023 18; label a4 c metal4; port make 5
box 3142 22 3307 27; label a5 c metal4; port make 6
box 3426 67 3591 72; label a6 c metal4; port make 7
box 3710 85 3875 90; label a7 c metal4; port make 8
box 11 13 176 18; label b0 c metal4; port make 9
box 295 40 460 45; label b1 c metal4; port make 10
box 579 40 744 45; label b2 c metal4; port make 11
box 863 85 1028 90; label b3 c metal4; port make 12
box 2867 22 3032 27; label b4 c metal4; port make 13
box 3151 67 3316 72; label b5 c metal4; port make 14
box 3435 85 3600 90; label b6 c metal4; port make 15
box 3719 94 3884 99; label b7 c metal4; port make 16
box 1138 94 2311 99; label cin0 c metal4; port make 17
p metal2 1138 84 1143 89
box 1138 84 1143 89; label s0 c metal2; port make 18
p metal2 1350 84 1355 89
box 1350 84 1355 89; label s1 c metal2; port make 19
p metal2 1638 84 1643 89
box 1638 84 1643 89; label s2 c metal2; port make 20
p metal2 2146 84 2151 89
box 2146 84 2151 89; label s3 c metal2; port make 21
p metal2 3994 84 3999 89
box 3994 84 3999 89; label s4 c metal2; port make 22
p metal2 4206 84 4211 89
box 4206 84 4211 89; label s5 c metal2; port make 23
p metal2 4494 84 4499 89
box 4494 84 4499 89; label s6 c metal2; port make 24
p metal2 5002 84 5007 89
box 5002 84 5007 89; label s7 c metal2; port make 25
box 2731 4 5167 9; label cout0 c metal4; port make 26
p metal2 5542 93 5547 98
box 5542 93 5547 98; label cout1 c metal2; port make 27
p metal1 0 152 5712 158
box 0 152 5712 158; label vdd c metal1; port make 28
p metal1 0 0 5712 6
box 0 0 5712 6; label gnd c metal1; port make 29
select top cell
drc catchup
puts "DRCRESULT [drc listall count total]"
puts "DRCWHY [drc listall why]"
save base8
extract all
ext2spice format ngspice
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice scale off
ext2spice subcircuit top on
ext2spice
quit -noprompt
