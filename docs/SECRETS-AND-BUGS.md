# Secrets and bugs

## There is a piece of Marine Battle inside

Between the program and the machine code there are almost three thousand bytes nobody uses. **1,885 of them belong to *Marine Battle***, another ASCII cartridge from the same year, and they sit **at the same address** as there (0xA67F to 0xAC1D, plus two more pieces up to 0xAEF5).

The likeliest explanation is that the cartridge is a snapshot of an MSX's memory: it held *Marine Battle* first, and *3D Tennis* was loaded on top without covering all of it.

## The author's variables

Right after the program, at 0xA463, **the variables of their BASIC** were left behind. They tell us what they did before saving:

- The mode is 0 and the speed 26: **they were watching the demo**. The right had just won a point.
- The clock read 19,314 when the menu came up. At 60 a second, that is **5 minutes and 22 seconds** after switching on.

## Where the ball goes is chance

When you hit the ball, the game reads the processor's R register, which changes with every instruction, and uses it to decide (0xBA14 and 0xBA28):

- whether the shot is long, or short: one in eight;
- which way it drifts;
- how wide it goes. One time in eight it goes **almost straight**.

It makes no difference which way you are pushing.

## The MSX is always in place

The MSX's player moves to the same depth as the ball and swings as soon as it is near, without the ten-turn wait you get (0xB7F8). It only misses if the ball reaches it **too low or too high**: it never walks forwards or backwards.

A program of ours played 150 serves against it at each speed:

| Speed | Points to the MSX | Points to us | Faults |
|---|---|---|---|
| 11 | 57 | 62 | 31 |
| 26 | 67 | 66 | 17 |

## A rule that never applies

The program knows what to do if the ball **stops** inside the court (0xBDEF to 0xBE31), but it never does. Each bounce is shorter than the last and, below 20 turns, a division gives zero and the bounces stop being counted: the ball **rolls until it goes out**. In the 300 serves of the table it didn't happen once.

## Other details

- **A sum that doesn't add.** At 0xBA0A there is an `INC A` where `INC (HL)` seems to be meant. It doesn't show: that value is cleared right away.
- **CTRL+STOP doesn't stop it.** The program does `STOP OFF`, which is no use there, but BASIC disables the break by itself when the program is in a cartridge. We tried it: clearing that mark in memory (0xFBB1) makes it stop with *Break in 3260*.
- **The author's keys.** F1 and F6 are set to go back to the text screen and to their colours.
- **Lists that are never used**: `SC$` and `GF$`.
- **A maker's mark.** After the code it says `ASC99-MSX`. Nothing reads it; it may come from the assembler.
