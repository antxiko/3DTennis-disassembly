# Under the hood

| | |
|---|---|
| Bytes explained | 16,384, 100% |
| BASIC program | 428 lines, 9,296 bytes |
| Machine code | 2,689 bytes |
| Everything else, BASIC included | 13,695 bytes |
| Instructions | 1,209 |
| Commented | 706, 58.4% |
| Routines and labels | 140 |
| sha1 of the dump | `8f71dddd429173df7ce52c5245af1a76b482a901` |

The listing reassembles into **the same cartridge, byte for byte**. The program as text is in `src/tennis3d.bas`, and converting it back gives the same bytes.

Of those commented instructions, about 450 were written by hand. The rest say which variable or which sound register is touched, with names we gave them, or which BIOS routine is called. All 428 lines of BASIC are explained, some of them several at a time. The comments are in Spanish.

## Half BASIC, half machine code

The BASIC does the title screen, the menus, the court and the scoring. What has to be fast is six routines from 0xB000 on:

| | |
|---|---|
| `USR0` | calls the BIOS. Only to blank and unblank the screen |
| `USR1` | loads the sprites |
| `USR2` | loads the digits and the crowd |
| `USR3` | places everyone for the serve |
| `USR4` | writes the scoreboard |
| `USR5` | **plays a whole point** and returns 0 (left), 1 (right) or 2 (fault) |

They talk through `POKE`s at 0xEF00: the mode, who serves, the points and the controls.

## One turn of the game

Inside `USR5` (0xBD05), each turn is: wait as long as the speed says, one step for the ball, one step for each player, check whether anyone hits it and check whether the point is over.

The wait is an empty loop of 1 to 6,401 steps. Everything is counted in turns, so the speed changes the whole game.

## The bounce

The height comes from a table of twenty numbers: 0, 1, 3, 5, 6, 7, 8, 9, 9, 9, 10 and back down (0xB956). Every bounce uses the same table, but goes through it faster.

## What we checked

- A whole match against the MSX, and 300 more serves, played only with the keys on our emulator.
- The piece of *Marine Battle*, compared with its cartridge.
- It has not been tried on a real MSX.

The other dump we have carries the same program in a 32 KB file.
