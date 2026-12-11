# FPGA Human Benchmark

I built two Human Benchmark games with Avinav Bhandari and Jonah Diamond for ECE241 at the University of Toronto. We used Verilog and SystemVerilog on a DE1-SoC board. In the reaction game you wait for the screen to turn green and click as fast as you can. In the memory game you get a numbered grid and try to click the squares in order after the numbers disappear.

My part was getting the PS/2 keyboard and mouse into the games and putting the scores on the board's seven-segment displays. The mouse sends a packet of three bytes. My input logic takes the button state and signed movement from that packet and updates the cursor coordinates. The display logic takes the reaction time or memory level and splits it into decimal digits for the board. You can see those changes in my [input integration commit](https://github.com/DarsanQi/FPGA_human_benchmark/commit/b99aa8a1df76c8554e41d6627866b60f95518fa9) and [display commit](https://github.com/DarsanQi/FPGA_human_benchmark/commit/0f7ab803ec8d1d74f535524788cbc48a2f6cd520).

## Where to start

- [Board wiring](src/vga/VGA.v) connects the menu, games, PS/2 inputs, VGA output and six seven-segment displays. The board module is called `VGA`.
- [Keyboard and mouse](src/MouseWithKeyboard) contains the packet decoders and PS/2 controllers. [Score display](src/hexDisplay/zTopLevelHex.v) shows how the same four digits get used in each game.
- [Reaction game](src/reaction) contains the state machine and timer. [Memory game](src/chimpTake2) contains the 8×8 grid, mouse hit detection and game states. [VGA notes](src/vga/README_VGA.md) explain how the grid reaches the display.
- [Archive](archive) has our first memory game, standalone keyboard and mouse experiments, and old waveform scripts. Some of those experiments use the same module names as the game.

## Run the score display test

From the root of the repo, with Icarus Verilog installed, run

```sh
iverilog -g2012 -s score_display_tb -o score_display.vvp \
  src/hexDisplay/DecimalHexDisplay.v src/hexDisplay/zTopLevelHex.v tests/score_display_tb.sv
vvp score_display.vvp
```

The test checks the four score digits in the menu, during a reaction game, on the results screen and in the memory game. The last case displays level 16 as `0016`. Look for `PASS: menu, high score, current score and memory level`.

The [waveform scripts](tests) are for ModelSim. Open ModelSim in the `tests` directory and enter `do mainMenu.do` to watch game selection. `do keyboardController.do` sends an Enter press and release to the keyboard decoder. The waveform shows a bug in this version. The break prefix clears the key, then the trailing scan code sets it again.

## Board build

This repo has the game RTL, VGA adapter and image data. A full board build still needs the original Quartus project and pin assignments, the remaining VGA ROM wrappers, and matching debug ports between the board wrapper and the memory game. The score display test runs on its own without the board.
