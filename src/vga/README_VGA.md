# VGA output

The [board module](VGA.v) connects the games to [VGAcontrol](VGAcontrol.sv). On the falling edge of vertical sync, the controller starts drawing the next 320×240 frame. It draws the background first, then the score digits or memory grid for the selected game, then the mouse cursor.

- `iMode` selects the menu (0), reaction game (1) or memory game (2).
- `reactScreen` selects the reaction game's ready, wait, go or score background. The score digits come from `currentScore`.
- `board[x][y]` is one cell of the 8×8 memory grid. Bit 6 marks an active cell, bit 5 shows or hides its number, and bits 4 through 0 hold that number.
- `iMouseX` and `iMouseY` position the cursor. The controller sends pixel coordinates, colour and a write enable to the [VGA adapter](vga_adapter).

The [MIF files](mifs) hold the images and digits. Several ROM wrappers instantiated by the controller, including `scorerom` and `rom0`, are missing from the public source.
