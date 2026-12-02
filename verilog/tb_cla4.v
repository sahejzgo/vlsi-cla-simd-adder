// verilog/tb_cla4.v: exhaustive self-checking test (all 512 vectors) of cla4, cla4_beh and cla4_reg.
// Sahej Goel, 2025112004
`timescale 1ns/1ps

module tb_cla4;
  reg  [3:0] a, b;
  reg        c0;
  wire [3:0] s;
  wire       c4;
  cla4 dut (a, b, c0, s, c4);
  wire [3:0] sbeh;
  wire       c4beh;
  cla4_beh bdut (a, b, c0, sbeh, c4beh);

  reg        clk = 0;
  reg  [3:0] ra, rb;
  reg        rc0;
  wire [3:0] rs;
  wire       rc4;
  cla4_reg rdut (clk, ra, rb, rc0, rs, rc4);
  always #5 clk = ~clk;

  integer i, j, pass, fail, rpass, rfail, bpass, bfail, xpass, xfail;
  reg [8:0] vec [0:511];
  reg [4:0] exp_r;

  initial begin
    $dumpfile("tb_cla4.vcd");
    $dumpvars(0, tb_cla4);
    pass = 0; fail = 0; bpass = 0; bfail = 0; xpass = 0; xfail = 0;
    for (i = 0; i < 512; i = i + 1) begin
      {c0, b, a} = i[8:0];
      #2;
      if ({c4, s} === a + b + c0) pass = pass + 1;
      else begin
        fail = fail + 1;
        $display("FAIL comb: a=%b b=%b c0=%b -> c4 s = %b %b, expected %0d", a, b, c0, c4, s, a + b + c0);
      end
      if ({c4beh, sbeh} === a + b + c0) bpass = bpass + 1;
      else begin bfail = bfail + 1; $display("FAIL beh: a=%b b=%b c0=%b", a, b, c0); end
      if ({c4beh, sbeh} === {c4, s}) xpass = xpass + 1;
      else begin xfail = xfail + 1; $display("MISMATCH beh vs struct: a=%b b=%b c0=%b", a, b, c0); end
    end
    $display("COMBINATIONAL cla4: %0d PASS, %0d FAIL (of 512)", pass, fail);
    $display("BEHAVIOURAL cla4_beh: %0d PASS, %0d FAIL (of 512)", bpass, bfail);
    $display("cla4_beh == cla4 (structural): %0d MATCH, %0d MISMATCH (of 512)", xpass, xfail);
  end

  initial begin
    rpass = 0; rfail = 0;
    ra = 0; rb = 0; rc0 = 0;
    @(negedge clk);
    for (j = 0; j < 512 + 1; j = j + 1) begin
      if (j < 512) {rc0, rb, ra} = j[8:0];  // registered: result must appear one clock after capture
      vec[j % 512] = j[8:0];
      @(negedge clk);
      if (j >= 1) begin
        exp_r = vec[j - 1][3:0] + vec[j - 1][7:4] + vec[j - 1][8];
        if ({rc4, rs} === exp_r) rpass = rpass + 1;
        else begin
          rfail = rfail + 1;
          $display("FAIL reg: vector %0d -> c4 s = %b %b, expected %0d", j - 1, rc4, rs, exp_r);
        end
      end
    end
    $display("REGISTERED cla4_reg: %0d PASS, %0d FAIL (of 512)", rpass, rfail);
    $display("RESULT %s", (fail == 0 && rfail == 0 && bfail == 0 && xfail == 0 && pass == 512 && rpass == 512 && bpass == 512 && xpass == 512) ? "ALL PASS" : "FAILURES");
    $finish;
  end
endmodule
