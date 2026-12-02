// verilog/simd8.v: SIMD 8-bit adder (CLA0 + gating cell + CLA1), baseline and behavioural model.
// Sahej Goel, 2025112004
`timescale 1ns/1ps

// gating cell: cin1 = cout0 AND NOT(simd_mode); mode 0 = one 8-bit adder, mode 1 = two 4-bit adders
module simd_gate (input cout0, input simd_mode, output cin1);
  wire modeb, nb;
  not  u_m (modeb, simd_mode);
  nand u_n (nb, cout0, modeb);              // cout0 on the fast pin
  not  u_o (cin1, nb);
endmodule

module simd8 (input [7:0] a, input [7:0] b, input cin0, input simd_mode,
              output [7:0] s, output cout0, output cout1);
  wire cin1;
  cla4      cla0 (a[3:0], b[3:0], cin0, s[3:0], cout0);
  simd_gate gate (cout0, simd_mode, cin1);
  cla4      cla1 (a[7:4], b[7:4], cin1, s[7:4], cout1);
endmodule

module base8 (input [7:0] a, input [7:0] b, input cin0,
              output [7:0] s, output cout0, output cout1);
  cla4 cla0 (a[3:0], b[3:0], cin0, s[3:0], cout0);
  cla4 cla1 (a[7:4], b[7:4], cout0, s[7:4], cout1);  // baseline: cout0 wired straight to CLA1
endmodule

// behavioural model, checked against simd8 in tb_simd8.v
module simd8_beh (input [7:0] a, input [7:0] b, input cin0, input simd_mode,
                  output [7:0] s, output cout0, output cout1);
  wire cin1 = cout0 & ~simd_mode;
  assign {cout0, s[3:0]} = a[3:0] + b[3:0] + cin0;
  assign {cout1, s[7:4]} = a[7:4] + b[7:4] + cin1;
endmodule
