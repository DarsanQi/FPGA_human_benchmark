module zUltimateTopLevel(
	input CLOCK_50,
	input [3:0] KEY,
	// Bidirectionals
	inout PS2_CLK,
	inout PS2_DAT,
	inout PS2_CLK2,
	inout PS2_DAT2,
	output one_pressed,
	output two_pressed,
	output space_pressed,
	output leftClick_pressed,
	output [8:0] x_position,
	output [7:0] y_position
);

wire enter_pressed;

zTopLevelKeyboard keyboard(CLOCK_50, KEY, PS2_CLK2, PS2_DAT2, space_pressed, enter_pressed, one_pressed, two_pressed);
zTopLevelMouse mouse(CLOCK_50, KEY, PS2_CLK, PS2_DAT, x_position, y_position, leftClick_pressed);

endmodule