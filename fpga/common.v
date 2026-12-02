// fpga/common.v: helper modules for the board tops. Sahej Goel, 2025112004
`timescale 1ns/1ps

// clock-enable generator (no derived clocks)
module clkgen (input clk, input rst, input [31:0] half,
               output reg sq, output rise, output fall);
  reg [31:0] cnt;
  initial begin cnt = 0; sq = 0; end
  wire wrap = (cnt >= half - 1);
  always @(posedge clk)
    if (rst) begin cnt <= 0; sq <= 0; end
    else if (wrap) begin cnt <= 0; sq <= ~sq; end
    else cnt <= cnt + 1;
  assign rise = !rst && wrap && !sq;
  assign fall = !rst && wrap &&  sq;
endmodule

// button debouncer: 2-flop synchroniser + N-cycle filter; pulse = one clock per press
module debounce #(parameter N = 1_000_000) (input clk, input btn, output reg level, output pulse);
  reg s0, s1, level_d;
  reg [31:0] cnt;
  initial begin s0 = 0; s1 = 0; level = 0; level_d = 0; cnt = 0; end
  always @(posedge clk) begin
    s0 <= btn; s1 <= s0;
    if (s1 == level) cnt <= 0;
    else if (cnt == N - 1) begin level <= s1; cnt <= 0; end
    else cnt <= cnt + 1;
    level_d <= level;
  end
  assign pulse = level & ~level_d;
endmodule

// 2-flop synchroniser for the switches
module sync #(parameter W = 1) (input clk, input [W-1:0] d, output reg [W-1:0] q);
  reg [W-1:0] m;
  initial begin m = 0; q = 0; end
  always @(posedge clk) begin m <= d; q <= m; end
endmodule

// toggles on each pulse
module toggle (input clk, input rst, input pulse, output reg state);
  initial state = 0;
  always @(posedge clk) if (rst) state <= 0; else if (pulse) state <= ~state;
endmodule

// 7-segment driver: active-low anodes and segments, AN[3] = leftmost digit; codes 0-15 hex, 16 blank
module sevenseg #(parameter RB = 18)
  (input clk, input [19:0] d1, input [19:0] d0,
   output reg [3:0] D1_AN, output reg [7:0] D1_SEG, output reg [3:0] D0_AN, output reg [7:0] D0_SEG);
  reg [RB-1:0] cnt;
  initial begin cnt = 0; D1_AN = 4'hF; D0_AN = 4'hF; D1_SEG = 8'hFF; D0_SEG = 8'hFF; end
  always @(posedge clk) cnt <= cnt + 1;
  wire [1:0] k = cnt[RB-1:RB-2];
  function [6:0] enc;
    input [4:0] c;
    case (c)
      5'd0:  enc = 7'b0111111;  5'd1:  enc = 7'b0000110;  5'd2:  enc = 7'b1011011;  5'd3:  enc = 7'b1001111;
      5'd4:  enc = 7'b1100110;  5'd5:  enc = 7'b1101101;  5'd6:  enc = 7'b1111101;  5'd7:  enc = 7'b0000111;
      5'd8:  enc = 7'b1111111;  5'd9:  enc = 7'b1101111;  5'd10: enc = 7'b1110111;  5'd11: enc = 7'b1111100;
      5'd12: enc = 7'b0111001;  5'd13: enc = 7'b1011110;  5'd14: enc = 7'b1111001;  5'd15: enc = 7'b1110001;
      5'd17: enc = 7'b1110011;  5'd18: enc = 7'b1110111;  5'd19: enc = 7'b1101101;  5'd20: enc = 7'b1110001;
      5'd21: enc = 7'b0000110;  5'd22: enc = 7'b0111000;  5'd23: enc = 7'b1000000;
      default: enc = 7'b0000000;
    endcase
  endfunction
  wire [4:0] c1 = d1 >> (5 * k);
  wire [4:0] c0 = d0 >> (5 * k);
  always @(posedge clk) begin
    D1_AN <= ~(4'b0001 << k);  D1_SEG <= {1'b1, ~enc(c1)};
    D0_AN <= ~(4'b0001 << k);  D0_SEG <= {1'b1, ~enc(c0)};
  end
endmodule
