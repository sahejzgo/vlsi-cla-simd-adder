// verilog/cla4.v: 4-bit CLA, structural (same gates and pin order as circuits/*.sp), registered and
// behavioural models. Sahej Goel, 2025112004
`timescale 1ns/1ps

module pg_slice (input a, input b, output p, output t, output g, output gbar);
  wire tb;
  nand u_gb (gbar, a, b);
  not  u_g  (g, gbar);
  nor  u_nr (tb, a, b);
  not  u_t  (t, tb);                        // t = a + b (OR-propagate), used by the carries
  xor  u_p  (p, a, b);
endmodule

// carry block: two-level NAND-NAND; first input of each NAND = NMOS nearest the output
module carry_block (input [3:0] t, input [2:0] g, input [3:0] gbar, input c0,
                    output c1, output c2, output c3, output c4);
  wire n1a, n2a, n2b, n3a, n3b, n3c, n4a, n4b, n4c, n4d;
  // c1 = NAND2(NAND2(t0,c0), gbar0)
  nand u1a (n1a, t[0], c0);
  nand u1o (c1, n1a, gbar[0]);
  // c2 = NAND3(NAND3(t0,t1,c0), NAND2(t1,g0), gbar1)
  nand u2a (n2a, t[0], t[1], c0);
  nand u2b (n2b, t[1], g[0]);
  nand u2o (c2, n2a, n2b, gbar[1]);
  // c3 = NAND4(NAND4(t0,t1,t2,c0), NAND3(t2,t1,g0), NAND2(t2,g1), gbar2)
  nand u3a (n3a, t[0], t[1], t[2], c0);
  nand u3b (n3b, t[2], t[1], g[0]);
  nand u3c (n3c, t[2], g[1]);
  nand u3o (c3, n3a, n3b, n3c, gbar[2]);
  // c4 = NAND5(NAND5(t0..t3,c0), NAND4(t3,t2,t1,g0), NAND3(t3,t2,g1), NAND2(t3,g2), gbar3)
  nand u4a (n4a, t[0], t[1], t[2], t[3], c0);
  nand u4b (n4b, t[3], t[2], t[1], g[0]);
  nand u4c (n4c, t[3], t[2], g[1]);
  nand u4d (n4d, t[3], g[2]);
  nand u4o (c4, n4a, n4b, n4c, n4d, gbar[3]);
endmodule

module sum_block (input [3:0] p, input [3:0] c, output [3:0] s);
  xor u0 (s[0], c[0], p[0]);                // carry on the fast (first) input
  xor u1 (s[1], c[1], p[1]);
  xor u2 (s[2], c[2], p[2]);
  xor u3 (s[3], c[3], p[3]);
endmodule

module cla4 (input [3:0] a, input [3:0] b, input c0, output [3:0] s, output c4);
  wire [3:0] p, t, g, gbar;
  wire c1, c2, c3;
  pg_slice ps0 (a[0], b[0], p[0], t[0], g[0], gbar[0]);
  pg_slice ps1 (a[1], b[1], p[1], t[1], g[1], gbar[1]);
  pg_slice ps2 (a[2], b[2], p[2], t[2], g[2], gbar[2]);
  pg_slice ps3 (a[3], b[3], p[3], t[3], g[3], gbar[3]);  // g3 unused, as in the circuit
  carry_block cb (t, g[2:0], gbar, c0, c1, c2, c3, c4);
  sum_block   sb (p, {c3, c2, c1, c0}, s);
endmodule

// behavioural stand-in for the TSPC DFF; cla4_reg = Fig. 1(i): result one clock after capture
module dff (input clk, input d, output reg q);
  always @(posedge clk) q <= d;
endmodule

module cla4_reg (input clk, input [3:0] a, input [3:0] b, input c0,
                 output [3:0] s, output c4);
  wire [3:0] ia, ib, ss;
  wire ic0, sc4;
  genvar i;
  generate for (i = 0; i < 4; i = i + 1) begin : in_regs
    dff ra (clk, a[i], ia[i]);
    dff rb (clk, b[i], ib[i]);
    dff rs (clk, ss[i], s[i]);
  end endgenerate
  dff rc0 (clk, c0, ic0);
  dff rc4 (clk, sc4, c4);
  cla4 add (ia, ib, ic0, ss, sc4);
endmodule

// behavioural model, checked against cla4 in tb_cla4.v
module cla4_beh (input [3:0] a, input [3:0] b, input c0, output [3:0] s, output c4);
  assign {c4, s} = a + b + c0;
endmodule
