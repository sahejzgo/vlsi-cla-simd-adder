tech load "../../models/SCN6M_DEEP.09.tech27"
addpath ../cells
load top4
proc p {l x1 y1 x2 y2} { box $x1 $y1 $x2 $y2; paint $l }
box 0 0 0 0
getcell L_dff child 0 0 parent 0 0
identify XIa0
getcell L_dff child 0 0 parent 188 0
identify XIb0
getcell L_nand2 child 0 0 parent 376 0
identify Xgb0
getcell L_inv child 0 0 parent 420 0
identify Xg0
getcell L_nor2 child 0 0 parent 448 0
identify Xnr0
getcell L_tinv child 0 0 parent 492 0
identify Xt0
getcell L_xor2 child 0 0 parent 536 0
identify Xp0
getcell L_dff child 0 0 parent 660 0
identify XIa1
getcell L_dff child 0 0 parent 848 0
identify XIb1
getcell L_nand2 child 0 0 parent 1036 0
identify Xgb1
getcell L_inv child 0 0 parent 1080 0
identify Xg1
getcell L_nor2 child 0 0 parent 1108 0
identify Xnr1
getcell L_tinv child 0 0 parent 1152 0
identify Xt1
getcell L_xor2 child 0 0 parent 1196 0
identify Xp1
getcell L_dff child 0 0 parent 1320 0
identify XIa2
getcell L_dff child 0 0 parent 1508 0
identify XIb2
getcell L_nand2 child 0 0 parent 1696 0
identify Xgb2
getcell L_inv child 0 0 parent 1740 0
identify Xg2
getcell L_nor2 child 0 0 parent 1768 0
identify Xnr2
getcell L_tinv child 0 0 parent 1812 0
identify Xt2
getcell L_xor2 child 0 0 parent 1856 0
identify Xp2
getcell L_dff child 0 0 parent 1980 0
identify XIa3
getcell L_dff child 0 0 parent 2168 0
identify XIb3
getcell L_nand2 child 0 0 parent 2356 0
identify Xgb3
getcell L_inv child 0 0 parent 2400 0
identify Xg3
getcell L_nor2 child 0 0 parent 2428 0
identify Xnr3
getcell L_tinv child 0 0 parent 2472 0
identify Xt3
getcell L_xor2 child 0 0 parent 2516 0
identify Xp3
getcell L_dff child 0 0 parent 2640 0
identify XIc
getcell L_xor2 child 0 0 parent 2828 0
identify Xs0
getcell L_dff child 0 0 parent 2952 0
identify XO0
getcell L_inv child 0 0 parent 3140 0
identify XL0
getcell L_nand2 child 0 0 parent 3168 0
identify X1a
getcell L_nand2 child 0 0 parent 3212 0
identify X1o
getcell L_xor2 child 0 0 parent 3256 0
identify Xs1
getcell L_dff child 0 0 parent 3380 0
identify XO1
getcell L_inv child 0 0 parent 3568 0
identify XL1
getcell L_nand3 child 0 0 parent 3596 0
identify X2a
getcell L_nand2 child 0 0 parent 3656 0
identify X2b
getcell L_nand3 child 0 0 parent 3700 0
identify X2o
getcell L_xor2 child 0 0 parent 3760 0
identify Xs2
getcell L_dff child 0 0 parent 3884 0
identify XO2
getcell L_inv child 0 0 parent 4072 0
identify XL2
getcell L_nand4 child 0 0 parent 4100 0
identify X3a
getcell L_nand3 child 0 0 parent 4240 0
identify X3b
getcell L_nand2 child 0 0 parent 4300 0
identify X3c
getcell L_nand4 child 0 0 parent 4344 0
identify X3o
getcell L_xor2 child 0 0 parent 4484 0
identify Xs3
getcell L_dff child 0 0 parent 4608 0
identify XO3
getcell L_inv child 0 0 parent 4796 0
identify XL3
getcell L_nand5 child 0 0 parent 4824 0
identify X4a
getcell L_nand4 child 0 0 parent 4996 0
identify X4b
getcell L_nand3 child 0 0 parent 5136 0
identify X4c
getcell L_nand2 child 0 0 parent 5196 0
identify X4d
getcell L_nand5 child 0 0 parent 5240 0
identify X4o
getcell L_dff child 0 0 parent 5412 0
identify XOc4
getcell L_inv child 0 0 parent 5600 0
identify XLc4
p metal4 2 4 5428 9
p m3contact 2 66 7 71
p metal3 2 4 7 71
p m4contact 2 4 7 9
p m3contact 190 66 195 71
p metal3 190 4 195 71
p m4contact 190 4 195 9
p m3contact 662 66 667 71
p metal3 662 4 667 71
p m4contact 662 4 667 9
p m3contact 850 66 855 71
p metal3 850 4 855 71
p m4contact 850 4 855 9
p m3contact 1322 66 1327 71
p metal3 1322 4 1327 71
p m4contact 1322 4 1327 9
p m3contact 1510 66 1515 71
p metal3 1510 4 1515 71
p m4contact 1510 4 1515 9
p m3contact 1982 66 1987 71
p metal3 1982 4 1987 71
p m4contact 1982 4 1987 9
p m3contact 2170 66 2175 71
p metal3 2170 4 2175 71
p m4contact 2170 4 2175 9
p m3contact 2642 66 2647 71
p metal3 2642 4 2647 71
p m4contact 2642 4 2647 9
p m3contact 2963 66 2968 71
p metal3 2963 4 2968 71
p m4contact 2963 4 2968 9
p m3contact 3391 66 3396 71
p metal3 3391 4 3396 71
p m4contact 3391 4 3396 9
p m3contact 3895 66 3900 71
p metal3 3895 4 3900 71
p m4contact 3895 4 3900 9
p m3contact 4619 66 4624 71
p metal3 4619 4 4624 71
p m4contact 4619 4 4624 9
p m3contact 5423 66 5428 71
p metal3 5423 4 5428 71
p m4contact 5423 4 5428 9
p metal4 11 13 543 18
p m3contact 11 93 16 98
p metal3 11 13 16 98
p m4contact 11 13 16 18
p m3contact 378 48 383 53
p metal3 378 13 383 53
p m4contact 378 13 383 18
p m3contact 450 48 455 53
p metal3 450 13 455 53
p m4contact 450 13 455 18
p m3contact 538 48 543 53
p metal3 538 13 543 53
p m4contact 538 13 543 18
p metal4 199 22 552 27
p m3contact 199 93 204 98
p metal3 199 22 204 98
p m4contact 199 22 204 27
p m3contact 387 57 392 62
p metal3 387 22 392 62
p m4contact 387 22 392 27
p m3contact 459 57 464 62
p metal3 459 22 464 62
p m4contact 459 22 464 27
p m3contact 547 57 552 62
p metal3 547 22 552 62
p m4contact 547 22 552 27
p metal4 396 31 3228 36
p m3contact 396 93 401 98
p metal3 396 31 401 98
p m4contact 396 31 401 36
p m3contact 422 48 427 53
p metal3 422 31 427 53
p m4contact 422 31 427 36
p m3contact 3223 57 3228 62
p metal3 3223 31 3228 62
p m4contact 3223 31 3228 36
p metal4 431 40 5030 45
p m3contact 431 93 436 98
p metal3 431 40 436 98
p m4contact 431 40 436 45
p m3contact 3667 57 3672 62
p metal3 3667 40 3672 62
p m4contact 3667 40 3672 45
p m3contact 4260 66 4265 71
p metal3 4260 40 4265 71
p m4contact 4260 40 4265 45
p m3contact 5025 75 5030 80
p metal3 5025 40 5030 80
p m4contact 5025 40 5030 45
p metal4 474 58 499 63
p m3contact 474 75 479 80
p metal3 474 58 479 80
p m4contact 474 58 479 63
p m3contact 494 48 499 53
p metal3 494 48 499 63
p m4contact 494 58 499 63
p metal4 503 58 4831 63
p m3contact 503 93 508 98
p metal3 503 58 508 98
p m4contact 503 58 508 63
p m3contact 3170 48 3175 53
p metal3 3170 48 3175 63
p m4contact 3170 58 3175 63
p m3contact 3598 48 3603 53
p metal3 3598 48 3603 63
p m4contact 3598 58 3603 63
p m3contact 4102 48 4107 53
p metal3 4102 48 4107 63
p m4contact 4102 58 4107 63
p m3contact 4826 48 4831 53
p metal3 4826 48 4831 63
p m4contact 4826 58 4831 63
p metal4 556 13 2844 18
p m3contact 556 84 561 89
p metal3 556 13 561 89
p m4contact 556 13 561 18
p m3contact 2839 57 2844 62
p metal3 2839 13 2844 62
p m4contact 2839 13 2844 18
p metal4 671 22 1203 27
p m3contact 671 93 676 98
p metal3 671 22 676 98
p m4contact 671 22 676 27
p m3contact 1038 48 1043 53
p metal3 1038 22 1043 53
p m4contact 1038 22 1043 27
p m3contact 1110 48 1115 53
p metal3 1110 22 1115 53
p m4contact 1110 22 1115 27
p m3contact 1198 48 1203 53
p metal3 1198 22 1203 53
p m4contact 1198 22 1203 27
p metal4 859 67 1212 72
p m3contact 859 93 864 98
p metal3 859 67 864 98
p m4contact 859 67 864 72
p m3contact 1047 57 1052 62
p metal3 1047 57 1052 72
p m4contact 1047 67 1052 72
p m3contact 1119 57 1124 62
p metal3 1119 57 1124 72
p m4contact 1119 67 1124 72
p m3contact 1207 57 1212 62
p metal3 1207 57 1212 72
p m4contact 1207 67 1212 72
p metal4 1056 76 3725 81
p m3contact 1056 93 1061 98
p metal3 1056 76 1061 98
p m4contact 1056 76 1061 81
p m3contact 1082 48 1087 53
p metal3 1082 48 1087 81
p m4contact 1082 76 1087 81
p m3contact 3720 66 3725 71
p metal3 3720 66 3725 81
p m4contact 3720 76 3725 81
p metal4 1091 103 5161 108
p m3contact 1091 93 1096 98
p metal3 1091 93 1096 108
p m4contact 1091 103 1096 108
p m3contact 4311 57 4316 62
p metal3 4311 57 4316 108
p m4contact 4311 103 4316 108
p m3contact 5156 66 5161 71
p metal3 5156 66 5161 108
p m4contact 5156 103 5161 108
p metal4 1134 85 1159 90
p m3contact 1134 75 1139 80
p metal3 1134 75 1139 90
p m4contact 1134 85 1139 90
p m3contact 1154 48 1159 53
p metal3 1154 48 1159 90
p m4contact 1154 85 1159 90
p metal4 1163 112 5021 117
p m3contact 1163 93 1168 98
p metal3 1163 93 1168 117
p m4contact 1163 112 1168 117
p m3contact 3607 57 3612 62
p metal3 3607 57 3612 117
p m4contact 3607 112 3612 117
p m3contact 3658 48 3663 53
p metal3 3658 48 3663 117
p m4contact 3658 112 3663 117
p m3contact 4111 57 4116 62
p metal3 4111 57 4116 117
p m4contact 4111 112 4116 117
p m3contact 4251 57 4256 62
p metal3 4251 57 4256 117
p m4contact 4251 112 4256 117
p m3contact 4835 57 4840 62
p metal3 4835 57 4840 117
p m4contact 4835 112 4840 117
p m3contact 5016 66 5021 71
p metal3 5016 66 5021 117
p m4contact 5016 112 5021 117
p metal4 1216 22 3272 27
p m3contact 1216 84 1221 89
p metal3 1216 22 1221 89
p m4contact 1216 22 1221 27
p m3contact 3267 57 3272 62
p metal3 3267 22 3272 62
p m4contact 3267 22 3272 27
p metal4 1331 67 1863 72
p m3contact 1331 93 1336 98
p metal3 1331 67 1336 98
p m4contact 1331 67 1336 72
p m3contact 1698 48 1703 53
p metal3 1698 48 1703 72
p m4contact 1698 67 1703 72
p m3contact 1770 48 1775 53
p metal3 1770 48 1775 72
p m4contact 1770 67 1775 72
p m3contact 1858 48 1863 53
p metal3 1858 48 1863 72
p m4contact 1858 67 1863 72
p metal4 1519 121 1872 126
p m3contact 1519 93 1524 98
p metal3 1519 93 1524 126
p m4contact 1519 121 1524 126
p m3contact 1707 57 1712 62
p metal3 1707 57 1712 126
p m4contact 1707 121 1712 126
p m3contact 1779 57 1784 62
p metal3 1779 57 1784 126
p m4contact 1779 121 1784 126
p m3contact 1867 57 1872 62
p metal3 1867 57 1872 126
p m4contact 1867 121 1872 126
p metal4 1716 130 4378 135
p m3contact 1716 93 1721 98
p metal3 1716 93 1721 135
p m4contact 1716 130 1721 135
p m3contact 1742 48 1747 53
p metal3 1742 48 1747 135
p m4contact 1742 130 1747 135
p m3contact 4373 75 4378 80
p metal3 4373 75 4378 135
p m4contact 4373 130 4378 135
p metal4 1751 139 5212 144
p m3contact 1751 93 1756 98
p metal3 1751 93 1756 144
p m4contact 1751 139 1756 144
p m3contact 5207 57 5212 62
p metal3 5207 57 5212 144
p m4contact 5207 139 5212 144
p metal4 1794 85 1819 90
p m3contact 1794 75 1799 80
p metal3 1794 75 1799 90
p m4contact 1794 85 1799 90
p m3contact 1814 48 1819 53
p metal3 1814 48 1819 90
p m4contact 1814 85 1819 90
p metal4 1823 148 5152 153
p m3contact 1823 93 1828 98
p metal3 1823 93 1828 153
p m4contact 1823 148 1828 153
p m3contact 4120 66 4125 71
p metal3 4120 66 4125 153
p m4contact 4120 148 4125 153
p m3contact 4242 48 4247 53
p metal3 4242 48 4247 153
p m4contact 4242 148 4247 153
p m3contact 4302 48 4307 53
p metal3 4302 48 4307 153
p m4contact 4302 148 4307 153
p m3contact 4844 66 4849 71
p metal3 4844 66 4849 153
p m4contact 4844 148 4849 153
p m3contact 5007 57 5012 62
p metal3 5007 57 5012 153
p m4contact 5007 148 5012 153
p m3contact 5147 57 5152 62
p metal3 5147 57 5152 153
p m4contact 5147 148 5152 153
p metal4 1876 67 3776 72
p m3contact 1876 84 1881 89
p metal3 1876 67 1881 89
p m4contact 1876 67 1881 72
p m3contact 3771 57 3776 62
p metal3 3771 57 3776 72
p m4contact 3771 67 3776 72
p metal4 1991 121 2523 126
p m3contact 1991 93 1996 98
p metal3 1991 93 1996 126
p m4contact 1991 121 1996 126
p m3contact 2358 48 2363 53
p metal3 2358 48 2363 126
p m4contact 2358 121 2363 126
p m3contact 2430 48 2435 53
p metal3 2430 48 2435 126
p m4contact 2430 121 2435 126
p m3contact 2518 48 2523 53
p metal3 2518 48 2523 126
p m4contact 2518 121 2523 126
p metal2 2179 7 2532 12
p m3contact 2179 93 2184 98
p metal3 2179 7 2184 98
p m3contact 2179 7 2184 12
p m3contact 2367 57 2372 62
p metal3 2367 7 2372 62
p m3contact 2367 7 2372 12
p m3contact 2439 57 2444 62
p metal3 2439 7 2444 62
p m3contact 2439 7 2444 12
p m3contact 2527 57 2532 62
p metal3 2527 7 2532 62
p m3contact 2527 7 2532 12
p metal2 2376 16 5283 21
p m3contact 2376 93 2381 98
p metal3 2376 16 2381 98
p m3contact 2376 16 2381 21
p m3contact 2402 48 2407 53
p metal3 2402 16 2407 53
p m3contact 2402 16 2407 21
p m3contact 5278 84 5283 89
p metal3 5278 16 5283 89
p m3contact 5278 16 5283 21
p metal4 2454 85 2479 90
p m3contact 2454 75 2459 80
p metal3 2454 75 2459 90
p m4contact 2454 85 2459 90
p m3contact 2474 48 2479 53
p metal3 2474 48 2479 90
p m4contact 2474 85 2479 90
p metal2 2483 25 5203 30
p m3contact 2483 93 2488 98
p metal3 2483 25 2488 98
p m3contact 2483 25 2488 30
p m3contact 4853 75 4858 80
p metal3 4853 25 4858 80
p m3contact 4853 25 4858 30
p m3contact 4998 48 5003 53
p metal3 4998 25 5003 53
p m3contact 4998 25 5003 30
p m3contact 5138 48 5143 53
p metal3 5138 25 5143 53
p m3contact 5138 25 5143 30
p m3contact 5198 48 5203 53
p metal3 5198 25 5203 53
p m3contact 5198 25 5203 30
p metal4 2536 94 4500 99
p m3contact 2536 84 2541 89
p metal3 2536 84 2541 99
p m4contact 2536 94 2541 99
p m3contact 4495 57 4500 62
p metal3 4495 57 4500 99
p m4contact 4495 94 4500 99
p metal4 2651 121 4867 126
p m3contact 2651 93 2656 98
p metal3 2651 93 2656 126
p m4contact 2651 121 2656 126
p m3contact 2830 48 2835 53
p metal3 2830 48 2835 126
p m4contact 2830 121 2835 126
p m3contact 3179 57 3184 62
p metal3 3179 57 3184 126
p m4contact 3179 121 3184 126
p m3contact 3616 66 3621 71
p metal3 3616 66 3621 126
p m4contact 3616 121 3621 126
p m3contact 4129 75 4134 80
p metal3 4129 75 4134 126
p m4contact 4129 121 4134 126
p m3contact 4862 84 4867 89
p metal3 4862 84 4867 126
p m4contact 4862 121 4867 126
p metal4 2848 13 2959 18
p m3contact 2848 84 2853 89
p metal3 2848 13 2853 89
p m4contact 2848 13 2853 18
p m3contact 2954 84 2959 89
p metal3 2954 13 2959 89
p m4contact 2954 13 2959 18
p metal4 2972 13 3147 18
p m3contact 2972 93 2977 98
p metal3 2972 13 2977 98
p m4contact 2972 13 2977 18
p m3contact 3142 48 3147 53
p metal3 3142 13 3147 53
p m4contact 3142 13 3147 18
p metal4 3188 13 3219 18
p m3contact 3188 93 3193 98
p metal3 3188 13 3193 98
p m4contact 3188 13 3193 18
p m3contact 3214 48 3219 53
p metal3 3214 13 3219 53
p m4contact 3214 13 3219 18
p metal4 3232 13 3263 18
p m3contact 3232 93 3237 98
p metal3 3232 13 3237 98
p m4contact 3232 13 3237 18
p m3contact 3258 48 3263 53
p metal3 3258 13 3263 53
p m4contact 3258 13 3263 18
p metal4 3276 13 3387 18
p m3contact 3276 84 3281 89
p metal3 3276 13 3281 89
p m4contact 3276 13 3281 18
p m3contact 3382 84 3387 89
p metal3 3382 13 3387 89
p m4contact 3382 13 3387 18
p metal4 3400 13 3575 18
p m3contact 3400 93 3405 98
p metal3 3400 13 3405 98
p m4contact 3400 13 3405 18
p m3contact 3570 48 3575 53
p metal3 3570 13 3575 53
p m4contact 3570 13 3575 18
p metal4 3625 13 3707 18
p m3contact 3625 93 3630 98
p metal3 3625 13 3630 98
p m4contact 3625 13 3630 18
p m3contact 3702 48 3707 53
p metal3 3702 13 3707 53
p m4contact 3702 13 3707 18
p metal4 3676 22 3716 27
p m3contact 3676 93 3681 98
p metal3 3676 22 3681 98
p m4contact 3676 22 3681 27
p m3contact 3711 57 3716 62
p metal3 3711 22 3716 62
p m4contact 3711 22 3716 27
p metal4 3729 13 3767 18
p m3contact 3729 93 3734 98
p metal3 3729 13 3734 98
p m4contact 3729 13 3734 18
p m3contact 3762 48 3767 53
p metal3 3762 13 3767 53
p m4contact 3762 13 3767 18
p metal4 3780 13 3891 18
p m3contact 3780 84 3785 89
p metal3 3780 13 3785 89
p m4contact 3780 13 3785 18
p m3contact 3886 84 3891 89
p metal3 3886 13 3891 89
p m4contact 3886 13 3891 18
p metal4 3904 13 4079 18
p m3contact 3904 93 3909 98
p metal3 3904 13 3909 98
p m4contact 3904 13 3909 18
p m3contact 4074 48 4079 53
p metal3 4074 13 4079 53
p m4contact 4074 13 4079 18
p metal4 4142 13 4351 18
p m3contact 4142 93 4147 98
p metal3 4142 13 4147 98
p m4contact 4142 13 4147 18
p m3contact 4346 48 4351 53
p metal3 4346 13 4351 53
p m4contact 4346 13 4351 18
p metal4 4269 22 4360 27
p m3contact 4269 93 4274 98
p metal3 4269 22 4274 98
p m4contact 4269 22 4274 27
p m3contact 4355 57 4360 62
p metal3 4355 22 4360 62
p m4contact 4355 22 4360 27
p metal4 4320 31 4369 36
p m3contact 4320 93 4325 98
p metal3 4320 31 4325 98
p m4contact 4320 31 4325 36
p m3contact 4364 66 4369 71
p metal3 4364 31 4369 71
p m4contact 4364 31 4369 36
p metal4 4386 13 4491 18
p m3contact 4386 93 4391 98
p metal3 4386 13 4391 98
p m4contact 4386 13 4391 18
p m3contact 4486 48 4491 53
p metal3 4486 13 4491 53
p m4contact 4486 13 4491 18
p metal4 4504 13 4615 18
p m3contact 4504 84 4509 89
p metal3 4504 13 4509 89
p m4contact 4504 13 4509 18
p m3contact 4610 84 4615 89
p metal3 4610 13 4615 89
p m4contact 4610 13 4615 18
p metal4 4628 13 4803 18
p m3contact 4628 93 4633 98
p metal3 4628 13 4633 98
p m4contact 4628 13 4633 18
p m3contact 4798 48 4803 53
p metal3 4798 13 4803 53
p m4contact 4798 13 4803 18
p metal4 4871 13 5247 18
p m3contact 4871 93 4876 98
p metal3 4871 13 4876 98
p m4contact 4871 13 4876 18
p m3contact 5242 48 5247 53
p metal3 5242 13 5247 53
p m4contact 5242 13 5247 18
p metal4 5038 22 5256 27
p m3contact 5038 93 5043 98
p metal3 5038 22 5043 98
p m4contact 5038 22 5043 27
p m3contact 5251 57 5256 62
p metal3 5251 22 5256 62
p m4contact 5251 22 5256 27
p metal4 5165 31 5265 36
p m3contact 5165 93 5170 98
p metal3 5165 31 5170 98
p m4contact 5165 31 5170 36
p m3contact 5260 66 5265 71
p metal3 5260 31 5265 71
p m4contact 5260 31 5265 36
p metal4 5216 40 5274 45
p m3contact 5216 93 5221 98
p metal3 5216 40 5221 98
p m4contact 5216 40 5221 45
p m3contact 5269 75 5274 80
p metal3 5269 40 5274 80
p m4contact 5269 40 5274 45
p metal4 5287 13 5419 18
p m3contact 5287 93 5292 98
p metal3 5287 13 5292 98
p m4contact 5287 13 5292 18
p m3contact 5414 84 5419 89
p metal3 5414 13 5419 89
p m4contact 5414 13 5419 18
p metal4 5432 4 5607 9
p m3contact 5432 93 5437 98
p metal3 5432 4 5437 98
p m4contact 5432 4 5437 9
p m3contact 5602 48 5607 53
p metal3 5602 4 5607 53
p m4contact 5602 4 5607 9
box 11 13 16 18; label ia0 c metal4
box 199 22 204 27; label ib0 c metal4
box 396 31 401 36; label gb0 c metal4
box 431 40 436 45; label g0 c metal4
box 474 58 479 63; label tb0 c metal4
box 503 58 508 63; label t0 c metal4
box 556 13 561 18; label p0 c metal4
box 671 22 676 27; label ia1 c metal4
box 859 67 864 72; label ib1 c metal4
box 1056 76 1061 81; label gb1 c metal4
box 1091 103 1096 108; label g1 c metal4
box 1134 85 1139 90; label tb1 c metal4
box 1163 112 1168 117; label t1 c metal4
box 1216 22 1221 27; label p1 c metal4
box 1331 67 1336 72; label ia2 c metal4
box 1519 121 1524 126; label ib2 c metal4
box 1716 130 1721 135; label gb2 c metal4
box 1751 139 1756 144; label g2 c metal4
box 1794 85 1799 90; label tb2 c metal4
box 1823 148 1828 153; label t2 c metal4
box 1876 67 1881 72; label p2 c metal4
box 1991 121 1996 126; label ia3 c metal4
box 2179 7 2184 12; label ib3 c metal2
box 2376 16 2381 21; label gb3 c metal2
box 2454 85 2459 90; label tb3 c metal4
box 2483 25 2488 30; label t3 c metal2
box 2536 94 2541 99; label p3 c metal4
box 2651 121 2656 126; label ic0 c metal4
box 2848 13 2853 18; label ss0 c metal4
box 3188 13 3193 18; label n1a c metal4
box 3232 13 3237 18; label c1 c metal4
box 3276 13 3281 18; label ss1 c metal4
box 3625 13 3630 18; label n2a c metal4
box 3676 22 3681 27; label n2b c metal4
box 3729 13 3734 18; label c2 c metal4
box 3780 13 3785 18; label ss2 c metal4
box 4142 13 4147 18; label n3a c metal4
box 4269 22 4274 27; label n3b c metal4
box 4320 31 4325 36; label n3c c metal4
box 4386 13 4391 18; label c3 c metal4
box 4504 13 4509 18; label ss3 c metal4
box 4871 13 4876 18; label n4a c metal4
box 5038 22 5043 27; label n4b c metal4
box 5165 31 5170 36; label n4c c metal4
box 5216 40 5221 45; label n4d c metal4
box 5287 13 5292 18; label sc4 c metal4
p metal2 2 84 7 89
box 2 84 7 89; label a0 c metal2; port make 1
p metal2 662 84 667 89
box 662 84 667 89; label a1 c metal2; port make 2
p metal2 1322 84 1327 89
box 1322 84 1327 89; label a2 c metal2; port make 3
p metal2 1982 84 1987 89
box 1982 84 1987 89; label a3 c metal2; port make 4
p metal2 190 84 195 89
box 190 84 195 89; label b0 c metal2; port make 5
p metal2 850 84 855 89
box 850 84 855 89; label b1 c metal2; port make 6
p metal2 1510 84 1515 89
box 1510 84 1515 89; label b2 c metal2; port make 7
p metal2 2170 84 2175 89
box 2170 84 2175 89; label b3 c metal2; port make 8
p metal2 2642 84 2647 89
box 2642 84 2647 89; label c0 c metal2; port make 9
box 2 4 5428 9; label clk c metal4; port make 10
box 2972 13 3147 18; label s0 c metal4; port make 11
box 3400 13 3575 18; label s1 c metal4; port make 12
box 3904 13 4079 18; label s2 c metal4; port make 13
box 4628 13 4803 18; label s3 c metal4; port make 14
box 5432 4 5607 9; label c4 c metal4; port make 15
p metal1 0 152 5628 158
box 0 152 5628 158; label vdd c metal1; port make 16
p metal1 0 0 5628 6
box 0 0 5628 6; label gnd c metal1; port make 17
select top cell
drc catchup
puts "DRCRESULT [drc listall count total]"
puts "DRCWHY [drc listall why]"
save top4
extract all
ext2spice format ngspice
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice scale off
ext2spice subcircuit top on
ext2spice
quit -noprompt
