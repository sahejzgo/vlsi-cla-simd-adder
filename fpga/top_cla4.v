// fpga/top_cla4.v: registered 4-bit CLA on the Boolean Board. Sahej Goel, 2025112004
// SW3-0 = A, SW7-4 = B, SW8 = cin; BTN0 = step, BTN1 = reset; SW14 = run at 100 MHz; SW13 = scope mode
// LED3-0 = sum, LED4 = cout; display 1 = A, B, cin; display 0 = cout, sum
`timescale 1ns/1ps

module top_cla4 (
    input clk,
    input [15:0] sw,
    input [3:0] btn,
    output [15:0] led,
    output [3:0] D0_AN, output [7:0] D0_SEG,
    output [3:0] D1_AN, output [7:0] D1_SEG,
    output [3:0] servo
);
    wire rst, step;
    wire [15:0] sw_s;

    debounce db_rst  (clk, btn[1], rst, );
    debounce db_step (clk, btn[0], , step);
    sync #(16) sync_sw (clk, sw, sw_s);

    // scope mode: cin toggles every 50 clocks (1 MHz)
    reg [5:0] tcnt = 0;
    reg c0_auto = 0;
    always @(posedge clk) begin
        if (tcnt == 6'd49) begin tcnt <= 0; c0_auto <= ~c0_auto; end
        else tcnt <= tcnt + 1;
    end
    wire c0_in = sw_s[13] ? c0_auto : sw_s[8];

    wire en = sw_s[14] | sw_s[13] | step;

    reg [3:0] a_reg, b_reg, s_reg;
    reg c0_reg, c4_reg;
    wire [3:0] s;
    wire c4;

    cla4 adder (a_reg, b_reg, c0_reg, s, c4);

    always @(posedge clk) begin
        if (rst) begin
            a_reg <= 0; b_reg <= 0; c0_reg <= 0;
            s_reg <= 0; c4_reg <= 0;
        end else if (en) begin
            a_reg  <= sw_s[3:0];
            b_reg  <= sw_s[7:4];
            c0_reg <= c0_in;
            s_reg  <= s;
            c4_reg <= c4;
        end
    end

    assign led = {1'b0, sw_s[14], 9'b0, c4_reg, s_reg};

    sevenseg disp (clk,
        {1'b0, a_reg, 1'b0, b_reg, 5'd16, 4'b0, c0_reg},
        {5'd16, 5'd16, 4'b0, c4_reg, 1'b0, s_reg},
        D1_AN, D1_SEG, D0_AN, D0_SEG);

    // scope test points on the servo headers J4-J7
    assign servo[0] = c0_reg;
    assign servo[1] = c4_reg;
    assign servo[2] = s_reg[3];
    assign servo[3] = c0_in;
endmodule
