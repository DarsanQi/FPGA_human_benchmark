`timescale 1ns/1ps

module score_display_tb;
    reg clk = 0;
    reg [1:0] mode = 0;
    reg [1:0] screen = 0;
    wire [6:0] hex0, hex1, hex2, hex3;

    // Active-low DE1-SoC segment patterns, ordered from HEX3 to HEX0.
    localparam [6:0] ZERO = 7'b1000000, ONE = 7'b1111001, TWO = 7'b0100100,
                     THREE = 7'b0110000, FOUR = 7'b0011001, SIX = 7'b0000010,
                     SEVEN = 7'b1111000, EIGHT = 7'b0000000, NINE = 7'b0010000;

    zTopLevelHex display(
        .CLOCK_50(clk), .mode(mode), .screen(screen),
        .reactCurrentScore(12'd1234), .reactHighScore(12'd987),
        .chimpLevel(5'd16), .currState(7'd0),
        .HEX0(hex0), .HEX1(hex1), .HEX2(hex2), .HEX3(hex3), .HEX4(), .HEX5()
    );

    task check_digits(input [27:0] expected);
        #5 clk = 1;
        #1;
        if ({hex3, hex2, hex1, hex0} !== expected)
            $fatal(1, "mode %d screen %d: expected %h, got %h",
                   mode, screen, expected, {hex3, hex2, hex1, hex0});
        #4 clk = 0;
    endtask

    initial begin
        check_digits({ZERO, ZERO, ZERO, ZERO});
        mode = 1;
        check_digits({ZERO, NINE, EIGHT, SEVEN});
        screen = 3;
        check_digits({ONE, TWO, THREE, FOUR});
        mode = 2;
        check_digits({ZERO, ZERO, ONE, SIX});
        $display("PASS: menu, high score, current score and memory level");
        $finish;
    end
endmodule
