// verilog/tb_simd8.v: self-checking test of simd8 (both modes), simd8_beh and base8:
// 10 corner + 1000 random vectors. Sahej Goel, 2025112004
`timescale 1ns/1ps

module tb_simd8;
  reg  [7:0] a, b;
  reg        cin0, mode;
  wire [7:0] s, sb;
  wire       co0, co1, bco0, bco1;
  simd8 dut  (a, b, cin0, mode, s, co0, co1);
  base8 base (a, b, cin0, sb, bco0, bco1);
  wire [7:0] sh;
  wire       hco0, hco1;
  simd8_beh beh (a, b, cin0, mode, sh, hco0, hco1);

  integer k, n, pass0, fail0, pass1, fail1, passb, failb, seed, hp0, hf0, hp1, hf1, xm, xx;
  reg [8:0] e8;
  reg [4:0] elo, ehi;

  task check;
    begin
      mode = 0; #2;
      e8  = a + b + cin0;
      elo = a[3:0] + b[3:0] + cin0;
      if ({co1, s} === e8 && co0 === elo[4]) pass0 = pass0 + 1;
      else begin fail0 = fail0 + 1; $display("FAIL mode0 a=%h b=%h cin=%b -> %b%h exp %h", a, b, cin0, co1, s, e8); end
      if ({hco1, sh} === e8 && hco0 === elo[4]) hp0 = hp0 + 1;
      else begin hf0 = hf0 + 1; $display("FAIL beh mode0 a=%h b=%h cin=%b", a, b, cin0); end
      if ({hco1, hco0, sh} === {co1, co0, s}) xm = xm + 1;
      else begin xx = xx + 1; $display("MISMATCH beh vs struct mode0 a=%h b=%h cin=%b", a, b, cin0); end
      if ({bco1, sb} === e8 && bco0 === elo[4]) passb = passb + 1;
      else begin failb = failb + 1; $display("FAIL base a=%h b=%h cin=%b -> %b%h exp %h", a, b, cin0, bco1, sb, e8); end
      mode = 1; #2;
      ehi = a[7:4] + b[7:4];
      if ({co0, s[3:0]} === elo && {co1, s[7:4]} === ehi) pass1 = pass1 + 1;
      else begin fail1 = fail1 + 1; $display("FAIL mode1 a=%h b=%h cin=%b -> %b %h, exp lo %h hi %h", a, b, cin0, co1, s, elo, ehi); end
      if ({hco0, sh[3:0]} === elo && {hco1, sh[7:4]} === ehi) hp1 = hp1 + 1;
      else begin hf1 = hf1 + 1; $display("FAIL beh mode1 a=%h b=%h cin=%b", a, b, cin0); end
      if ({hco1, hco0, sh} === {co1, co0, s}) xm = xm + 1;
      else begin xx = xx + 1; $display("MISMATCH beh vs struct mode1 a=%h b=%h cin=%b", a, b, cin0); end
    end
  endtask

  initial begin
    $dumpfile("tb_simd8.vcd");
    $dumpvars(0, tb_simd8);
    pass0 = 0; fail0 = 0; pass1 = 0; fail1 = 0; passb = 0; failb = 0; n = 0;
    hp0 = 0; hf0 = 0; hp1 = 0; hf1 = 0; xm = 0; xx = 0;
    a = 8'hFF; b = 8'h00; cin0 = 0; check; n = n + 1;
    a = 8'hFF; b = 8'h00; cin0 = 1; check; n = n + 1;  // Part II spec vector
    a = 8'h0F; b = 8'h01; cin0 = 0; check; n = n + 1;  // mode 1: low nibble wraps, high nibble unaffected
    a = 8'hFF; b = 8'hFF; cin0 = 1; check; n = n + 1;
    a = 8'h00; b = 8'h00; cin0 = 0; check; n = n + 1;
    a = 8'h7F; b = 8'h01; cin0 = 0; check; n = n + 1;
    a = 8'h88; b = 8'h88; cin0 = 1; check; n = n + 1;
    a = 8'h55; b = 8'hAA; cin0 = 1; check; n = n + 1;
    a = 8'hF0; b = 8'h10; cin0 = 0; check; n = n + 1;
    a = 8'h0F; b = 8'hF1; cin0 = 0; check; n = n + 1;
    seed = 2025112004;
    for (k = 0; k < 1000; k = k + 1) begin
      a = $random(seed); b = $random(seed); cin0 = $random(seed);
      check; n = n + 1;
    end
    $display("SIMD mode 0 : %0d PASS, %0d FAIL (of %0d)", pass0, fail0, n);
    $display("SIMD mode 1 : %0d PASS, %0d FAIL (of %0d)", pass1, fail1, n);
    $display("BASELINE    : %0d PASS, %0d FAIL (of %0d)", passb, failb, n);
    $display("BEH mode 0  : %0d PASS, %0d FAIL (of %0d)", hp0, hf0, n);
    $display("BEH mode 1  : %0d PASS, %0d FAIL (of %0d)", hp1, hf1, n);
    $display("simd8_beh == simd8 (structural), both modes: %0d MATCH, %0d MISMATCH (of %0d)", xm, xx, 2 * n);
    $display("RESULT %s", (fail0 == 0 && fail1 == 0 && failb == 0 && hf0 == 0 && hf1 == 0 && xx == 0) ? "ALL PASS" : "FAILURES");
    $finish;
  end
endmodule
