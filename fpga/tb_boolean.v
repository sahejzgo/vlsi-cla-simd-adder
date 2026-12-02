// fpga/tb_boolean.v: self-checking testbench of top_cla4 and top_simd8 (LEDs, 7-segment, servo test
// points, SW13 scope mode); debounce/display constants shortened with defparam. Sahej Goel, 2025112004
`timescale 1ns/1ps

module tb_boolean;
  reg clk = 0;
  always #5 clk = ~clk;

  reg  [15:0] sw4 = 0, sw8 = 0;
  reg  [3:0]  bt4 = 0, bt8 = 0;
  wire [15:0] led4, led8;
  wire [3:0]  a0_4, a1_4, a0_8, a1_8;
  wire [7:0]  s0_4, s1_4, s0_8, s1_8;
  wire [3:0]  sv4, sv8;
  top_cla4  u4 (clk, sw4, bt4, led4, a0_4, s0_4, a1_4, s1_4, sv4);
  defparam u4.db_rst.N = 4;  defparam u4.db_step.N = 4;  defparam u4.disp.RB = 4;
  top_simd8 u8 (clk, sw8, bt8, led8, a0_8, s0_8, a1_8, s1_8, sv8);
  defparam u8.db_rst.N = 4;  defparam u8.db_step.N = 4;  defparam u8.db_lda.N = 4;  defparam u8.db_ldb.N = 4;
  defparam u8.disp.RB = 4;

  integer p4 = 0, f4 = 0, p8 = 0, f8 = 0;
  integer i, m, t;
  reg [4:0] e4;
  reg [7:0] A, B; reg cin, md;
  reg [3:0] lo, hi; reg clo, chi;
  reg [7:0] es; reg eco0, eco1;

  function [4:0] dec(input [7:0] seg);
    reg [6:0] g;
    begin
      g = ~seg[6:0];
      case (g)
        7'b0111111: dec = 0;  7'b0000110: dec = 1;  7'b1011011: dec = 2;  7'b1001111: dec = 3;
        7'b1100110: dec = 4;  7'b1101101: dec = 5;  7'b1111101: dec = 6;  7'b0000111: dec = 7;
        7'b1111111: dec = 8;  7'b1101111: dec = 9;  7'b1110111: dec = 10; 7'b1111100: dec = 11;
        7'b0111001: dec = 12; 7'b1011110: dec = 13; 7'b1111001: dec = 14; 7'b1110001: dec = 15;
        7'b0000000: dec = 16; 7'b1110011: dec = 17; 7'b0111000: dec = 22; 7'b1000000: dec = 23;
        default: dec = 31;
      endcase
      if (seg[7] !== 1'b1) dec = 31;
    end
  endfunction
  task read_disp(input sel, output [39:0] d);
    integer c, k;
    reg [3:0] an1, an0; reg [7:0] sg1, sg0;
    begin
      d = {8{5'd31}};
      for (c = 0; c < 24; c = c + 1) begin
        @(posedge clk); #1;
        an1 = sel ? a1_8 : a1_4; an0 = sel ? a0_8 : a0_4; sg1 = sel ? s1_8 : s1_4; sg0 = sel ? s0_8 : s0_4;
        for (k = 0; k < 4; k = k + 1) begin
          if (an1 == ~(4'b0001 << k)) d[20 + 5*k +: 5] = dec(sg1);
          if (an0 == ~(4'b0001 << k)) d[5*k +: 5] = dec(sg0);
        end
      end
    end
  endtask
  reg [39:0] disp, edisp;

  task press4(input integer b); begin bt4[b] = 1; repeat (12) @(posedge clk); bt4[b] = 0; repeat (12) @(posedge clk); end endtask
  task press8(input integer b); begin bt8[b] = 1; repeat (12) @(posedge clk); bt8[b] = 0; repeat (12) @(posedge clk); end endtask

  task exp8;
    begin
      {clo, lo} = A[3:0] + B[3:0] + cin;
      {chi, hi} = A[7:4] + B[7:4] + (md ? 1'b0 : clo);
      es = {hi, lo}; eco0 = clo; eco1 = chi;
    end
  endtask

  task check4(input [8:0] v, input [8*24-1:0] what);
    begin
      e4 = v[3:0] + v[7:4] + v[8];
      read_disp(0, disp);
      edisp = {1'b0, v[3:0], 1'b0, v[7:4], 5'd16, 4'b0, v[8], 5'd16, 5'd16, 4'b0, e4[4], 1'b0, e4[3:0]};
      if (led4[4:0] === e4 && disp === edisp && sv4 === {sw4[8], e4[3], e4[4], v[8]}) p4 = p4 + 1;
      else begin f4 = f4 + 1; $display("FAIL cla4 %0s: a=%h b=%h c0=%b -> led %b disp %h servo %b, exp %b %h servo %b", what, v[3:0], v[7:4], v[8], led4[4:0], disp, sv4, e4, edisp, {sw4[8], e4[3], e4[4], v[8]}); end
    end
  endtask

  task check8(input [8*24-1:0] what);
    begin
      exp8;
      read_disp(1, disp);
      edisp = {1'b0, A[7:4], 1'b0, A[3:0], 1'b0, B[7:4], 1'b0, B[3:0], 5'd16, 4'b0, eco1, 1'b0, es[7:4], 1'b0, es[3:0]};
      if (led8[7:0] === es && led8[8] === eco1 && led8[9] === eco0 && led8[15] === md && disp === edisp && sv8 === {es[7], eco0, eco1, cin}) p8 = p8 + 1;
      else begin f8 = f8 + 1; $display("FAIL simd8 %0s mode %b: %h + %h + %b -> led %b, disp %h; exp s %h co1 %b co0 %b disp %h",
                                         what, md, A, B, cin, led8[9:0], disp, es, eco1, eco0, edisp);
                                $display("     servo %b, exp %b", sv8, {es[7], eco0, eco1, cin}); end
    end
  endtask

  task run8(input [7:0] a_, input [7:0] b_, input c_, input m_, input [8*24-1:0] what);
    begin
      A = a_; B = b_; cin = c_; md = m_;
      sw8[7:0] = A; repeat (4) @(posedge clk); press8(2);
      sw8[7:0] = B; repeat (4) @(posedge clk); press8(3);
      sw8[8] = cin; sw8[15] = md; repeat (4) @(posedge clk);
      press8(0); press8(0);
      check8(what);
    end
  endtask

  reg [3:0] sv_prev; reg sv_ok; integer k;
  realtime t_in, t_launch, t_capture, t_in_prev, half_period, d_launch, d_capture;
  // SW13 scope mode: J4-J7 relations checked at every clock
  task scope4(input integer n);
    begin
      @(posedge clk); #1; sv_prev = sv4; t_in = 0; t_in_prev = 0; half_period = 0; d_launch = -1; d_capture = -1;
      for (k = 0; k < n; k = k + 1) begin
        @(posedge clk); #1;
        sv_ok = (sv4[0] === sv_prev[3]) && (sv4[1] === sv_prev[0]) && (sv4[2] === ~sv4[1])
                && (led4[4:0] === (sv4[1] ? 5'b10000 : 5'b01111));
        if (sv_ok) p4 = p4 + 1;
        else begin f4 = f4 + 1; $display("FAIL cla4 scope @%0t: servo %b prev %b led %b", $time, sv4, sv_prev, led4[4:0]); end
        if (sv4[3] !== sv_prev[3]) begin t_in_prev = t_in; t_in = $realtime; if (t_in_prev > 0) half_period = t_in - t_in_prev; end
        if (sv4[0] === 1 && sv_prev[0] === 0) begin t_launch = $realtime; d_launch = t_launch - t_in; end
        if (sv4[1] === 1 && sv_prev[1] === 0) begin t_capture = $realtime; d_capture = t_capture - t_launch; end
        sv_prev = sv4;
      end
      if (half_period == 500 && d_launch == 10 && d_capture == 10) p4 = p4 + 1;
      else begin f4 = f4 + 1; $display("FAIL cla4 scope timing: half period %0t, J7->J4 %0t, J4->J5 %0t", half_period, d_launch, d_capture); end
      $display("top_cla4 scope mode: J7 half period %0.0f ns (1 MHz), J7 -> J4 %0.0f ns, J4 -> J5 (launch -> capture) %0.0f ns",
               half_period, d_launch, d_capture);
    end
  endtask
  task scope8(input integer n, input mode);
    begin
      @(posedge clk); #1; sv_prev = sv8; t_launch = 0; d_capture = -1; d_launch = -1;
      for (k = 0; k < n; k = k + 1) begin
        @(posedge clk); #1;
        sv_ok = (sv8[2] === sv_prev[0]) && (sv8[1] === (mode ? 1'b0 : sv_prev[0]))
                && (sv8[3] === (mode ? 1'b1 : ~sv_prev[0])) && (led8[15] === mode);
        if (sv_ok) p8 = p8 + 1;
        else begin f8 = f8 + 1; $display("FAIL simd8 scope mode %b @%0t: servo %b prev %b", mode, $time, sv8, sv_prev); end
        if (sv8[0] === 1 && sv_prev[0] === 0) t_launch = $realtime;
        if (sv8[2] === 1 && sv_prev[2] === 0) d_launch = $realtime - t_launch;
        if (sv8[1] === 1 && sv_prev[1] === 0) d_capture = $realtime - t_launch;
        sv_prev = sv8;
      end
      if (d_launch == 10 && (mode ? d_capture == -1 : d_capture == 10)) p8 = p8 + 1;
      else begin f8 = f8 + 1; $display("FAIL simd8 scope timing mode %b: J4->J6 %0t J4->J5 %0t", mode, d_launch, d_capture); end
      if (mode) $display("top_simd8 scope mode 1: J4 -> J6 (cout0) %0.0f ns; J5 (cout1) never rises (flat)", d_launch);
      else      $display("top_simd8 scope mode 0: J4 -> J6 (cout0) %0.0f ns, J4 -> J5 (cout1) %0.0f ns", d_launch, d_capture);
    end
  endtask

  initial begin
    $dumpfile("tb_boolean.vcd");
    $dumpvars(1, tb_boolean);
    $dumpvars(1, u4); $dumpvars(1, u8);
    repeat (10) @(posedge clk);
    press4(1); repeat (4) @(posedge clk);
    if (led4[4:0] === 5'd0) p4 = p4 + 1; else begin f4 = f4 + 1; $display("FAIL cla4 initial reset: %b", led4[4:0]); end

    // top_cla4: the 9 run-sheet rows
    for (i = 0; i < 9; i = i + 1) begin
      case (i)
        0: sw4[8:0] = {1'b0, 4'b0000, 4'b0000};
        1: sw4[8:0] = {1'b0, 4'b0000, 4'b1111};
        2: sw4[8:0] = {1'b1, 4'b0000, 4'b1111};
        3: sw4[8:0] = {1'b0, 4'b0001, 4'b0111};
        4: sw4[8:0] = {1'b0, 4'b0001, 4'b0110};
        5: sw4[8:0] = {1'b1, 4'b1111, 4'b1111};
        6: sw4[8:0] = {1'b0, 4'b0110, 4'b1011};
        7: sw4[8:0] = {1'b1, 4'b1010, 4'b0101};
        8: sw4[8:0] = {1'b1, 4'b0011, 4'b1001};
      endcase
      repeat (4) @(posedge clk); press4(0); press4(0);
      check4(sw4[8:0], "table");
    end
    $display("top_cla4 9-row table: %0d PASS, %0d FAIL so far", p4, f4);
    sw4[8:0] = {1'b0, 4'b0000, 4'b1111}; repeat (4) @(posedge clk); press4(0); press4(0);
    sw4[8] = 1'b1; repeat (4) @(posedge clk); press4(0);
    if (sv4[0] === 1'b1 && sv4[1] === 1'b0 && sv4[3] === 1'b1) p4 = p4 + 1; else begin f4 = f4 + 1; $display("FAIL servo launch: %b", sv4); end
    press4(0);
    if (sv4[1] === 1'b1 && sv4[2] === 1'b0) p4 = p4 + 1; else begin f4 = f4 + 1; $display("FAIL servo capture: %b", sv4); end
    $display("top_cla4 servo launch/capture check: %0d PASS, %0d FAIL so far", p4, f4);

    for (i = 0; i < 512; i = i + 1) begin
      sw4[8:0] = i[8:0]; repeat (4) @(posedge clk);
      press4(0); press4(0);
      check4(i[8:0], "step");
    end
    $display("worst-case sequence from %0t ps", $time);
    // worst case A 0111 -> 0110 with the one-clock latency
    sw4[8:0] = {1'b0, 4'b0001, 4'b0111}; repeat (4) @(posedge clk); press4(0); press4(0);
    if (led4[4:0] === 5'd8) p4 = p4 + 1; else begin f4 = f4 + 1; $display("FAIL cla4 worst: before %b", led4[4:0]); end
    sw4[3:0] = 4'b0110; repeat (4) @(posedge clk); press4(0);
    if (led4[4:0] === 5'd8) p4 = p4 + 1; else begin f4 = f4 + 1; $display("FAIL cla4 worst latency: %b", led4[4:0]); end
    press4(0);
    if (led4[4:0] === 5'd7) p4 = p4 + 1; else begin f4 = f4 + 1; $display("FAIL cla4 worst after: %b", led4[4:0]); end
    press4(1); repeat (4) @(posedge clk);
    if (led4[4:0] === 5'd0) p4 = p4 + 1; else begin f4 = f4 + 1; $display("FAIL cla4 reset: %b", led4[4:0]); end
    sw4[14] = 1; repeat (4) @(posedge clk);
    if (led4[14] === 1'b1) p4 = p4 + 1; else begin f4 = f4 + 1; $display("FAIL cla4 LED14"); end
    for (i = 0; i < 512; i = i + 1) begin
      sw4[8:0] = i[8:0]; repeat (6) @(posedge clk); #1;
      e4 = i[3:0] + i[7:4] + i[8];
      if (led4[4:0] === e4 && sv4 === {i[8], e4[3], e4[4], i[8]}) p4 = p4 + 1;
      else begin f4 = f4 + 1; $display("FAIL cla4 run %0d: led %b servo %b, exp %b servo %b", i, led4[4:0], sv4, e4, {i[8], e4[3], e4[4], i[8]}); end
    end
    sw4[14] = 0;
    sw4[8:0] = {1'b0, 4'b0000, 4'b1111}; sw4[13] = 1; repeat (4) @(posedge clk);
    scope4(300);
    sw4[13] = 0; sw4[8] = 1; repeat (4) @(posedge clk); press4(0); press4(0);
    check4(sw4[8:0], "after scope");
    $display("top_cla4 : %0d PASS, %0d FAIL (initial reset, 9 table rows, 512 single-step incl. display, worst case + latency, reset, 512 free-running, 300 scope-mode clocks + timing)", p4, f4);

    // top_simd8: table rows in both modes, corners, random, free-run, scope mode
    press8(1); repeat (4) @(posedge clk);
    if (led8[9:0] === 10'd0 && led8[15] === 1'b0) p8 = p8 + 1; else begin f8 = f8 + 1; $display("FAIL simd8 initial reset: %b", led8); end
    for (m = 0; m < 2; m = m + 1) begin
      run8(8'h0F, 8'h01, 0, m[0], "table1");
      run8(8'hFF, 8'h00, 1, m[0], "table2");
      run8(8'hFF, 8'hFF, 1, m[0], "table3");
      run8(8'h88, 8'h88, 0, m[0], "table4");
      run8(8'h55, 8'hAA, 1, m[0], "table5");
      run8(8'h7F, 8'h01, 0, m[0], "table6");
      run8(8'h00, 8'h00, 0, m[0], "corner");
      run8(8'hF0, 8'h10, 0, m[0], "corner");
      run8(8'h0F, 8'hF1, 0, m[0], "corner");
      for (t = 0; t < 60; t = t + 1) run8($random, $random, $random, m[0], "random");
    end
    sw8[14] = 1;
    A = 8'h0F; B = 8'hF1;
    sw8[7:0] = A; repeat (4) @(posedge clk); press8(2);
    sw8[7:0] = B; repeat (4) @(posedge clk); press8(3);
    for (m = 0; m < 2; m = m + 1) begin
      sw8[15] = m[0]; sw8[8] = 1; repeat (6) @(posedge clk); #1;
      cin = 1; md = m[0];
      check8("free-run");
    end
    sw8[14] = 0;
    A = 8'hFF; B = 8'h00;
    sw8[7:0] = A; repeat (4) @(posedge clk); press8(2);
    sw8[7:0] = B; repeat (4) @(posedge clk); press8(3);
    sw8[8] = 0; sw8[13] = 1;
    for (m = 0; m < 2; m = m + 1) begin
      sw8[15] = m[0]; repeat (6) @(posedge clk);
      scope8(300, m[0]);
    end
    sw8[13] = 0;
    run8(8'hFF, 8'h00, 1, 0, "after scope");
    $display("top_simd8: %0d PASS, %0d FAIL (initial reset; 2 modes x (6 table rows + 3 corners + 60 random) via BTN2/BTN3/BTN0 incl. display; 2 free-running; 2 x 300 scope-mode clocks + timing)", p8, f8);

    $display("RESULT %s", (f4 == 0 && f8 == 0) ? "ALL PASS" : "FAILURES");
    $finish;
  end
endmodule
