* testbenches/L_dffwrap.sp: "dff" = the extracted flip-flop layout (post-layout registered runs)

.include ../extracted_netlists/cells/L_dff.spice
.subckt dff d clk q qb vdd gnd
X0 d clk q qb vdd gnd L_dff
.ends dff
