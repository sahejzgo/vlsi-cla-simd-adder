// fpga/top_simd8.v: SIMD 8-bit adder on the Boolean Board. Sahej Goel, 2025112004
// SW7-0 = value (BTN2 loads A, BTN3 loads B), SW8 = cin, SW15 = SIMD_MODE; BTN0 = step, BTN1 = reset;
// SW14 = run at 100 MHz; SW13 = scope mode. LED7-0 = sum, LED8 = cout1, LED9 = cout0, LED15 = mode
`timescale 1ns/1ps

module top_simd8 (
    input clk,
    input [15:0] sw,
    input [3:0] btn,
    output [15:0] led,
    output [3:0] D0_AN, output [7:0] D0_SEG,
    output [3:0] D1_AN, output [7:0] D1_SEG,
    output [3:0] servo
);
    wire rst, step, load_a, load_b;
    wire [15:0] sw_s;

    debounce db_rst  (clk, btn[1], rst, );
    debounce db_step (clk, btn[0], , step);
    debounce db_lda  (clk, btn[2], , load_a);
    debounce db_ldb  (clk, btn[3], , load_b);
    sync #(16) sync_sw (clk, sw, sw_s);

    // scope mode: cin toggles every 50 clocks (1 MHz)
    reg [5:0] tcnt = 0;
    reg cin_auto = 0;
    always @(posedge clk) begin
        if (tcnt == 6'd49) begin tcnt <= 0; cin_auto <= ~cin_auto; end
        else tcnt <= tcnt + 1;
    end
    wire cin_in = sw_s[13] ? cin_auto : sw_s[8];

    wire en = sw_s[14] | sw_s[13] | step;

    reg [7:0] a_in, b_in;
    always @(posedge clk) begin
        if (rst) begin a_in <= 0; b_in <= 0; end
        else begin
            if (load_a) a_in <= sw_s[7:0];
            if (load_b) b_in <= sw_s[7:0];
        end
    end

    reg [7:0] a_reg, b_reg, s_reg;
    reg cin_reg, mode_reg, co0_reg, co1_reg;
    wire [7:0] s;
    wire co0, co1;

    simd8 adder (a_reg, b_reg, cin_reg, mode_reg, s, co0, co1);

    always @(posedge clk) begin
        if (rst) begin
            a_reg <= 0; b_reg <= 0; cin_reg <= 0; mode_reg <= 0;
            s_reg <= 0; co0_reg <= 0; co1_reg <= 0;
        end else if (en) begin
            a_reg <= a_in;  b_reg <= b_in;
            cin_reg <= cin_in;  mode_reg <= sw_s[15];
            s_reg <= s;  co0_reg <= co0;  co1_reg <= co1;
        end
    end

    assign led = {mode_reg, sw_s[14], 4'b0, co0_reg, co1_reg, s_reg};

    sevenseg disp (clk,
        {1'b0, a_in[7:4], 1'b0, a_in[3:0], 1'b0, b_in[7:4], 1'b0, b_in[3:0]},
        {5'd16, 4'b0, co1_reg, 1'b0, s_reg[7:4], 1'b0, s_reg[3:0]},
        D1_AN, D1_SEG, D0_AN, D0_SEG);

    // scope test points on the servo headers J4-J7
    assign servo[0] = cin_reg;
    assign servo[1] = co1_reg;
    assign servo[2] = co0_reg;
    assign servo[3] = s_reg[7];
endmodule
