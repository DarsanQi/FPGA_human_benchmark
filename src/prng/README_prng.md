# Pseudo-random number generator

The [generator](prng.v) is an 8-bit linear-feedback shift register in the game. It starts at 31 when `iReset` goes high. On each rising clock edge, it shifts left and inserts the XOR of bits 7, 5, 4 and 3. The reaction timer and memory game use its output.

The taps are written for the default width of eight. Changing the width also requires choosing and checking the feedback taps.
