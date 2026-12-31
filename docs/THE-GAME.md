# The game

![the title](imagenes/rotulo.png)

*Three Dimensional Tennis* is a tennis game by ASCII from 1983, signed by **Toshiki Fujiwara**. You see the court from the side and in perspective: the net is in the middle, with one player on the left and the other on the right.

![against the MSX](imagenes/contra_el_msx.gif)

*Against the MSX at top speed. The player on the right is run by a program of ours, using the keys.*

## The title screen

![the title screen](imagenes/portada.gif)

Any button skips it. Then you choose how to play:

![the modes](imagenes/menu_modo.png)

1. **You against the MSX.** You always play on the right.
2. **Person against person.** This is the one marked at the start.
3. **Doubles**, with four people.

If you don't choose within about eight seconds, a demo starts: the MSX against itself, a single point at top speed. Moving the arrow doesn't give you more time.

## The controls

Each player presses the button of the control they want, and that one is theirs.

| Control | Move | Swing |
|---|---|---|
| Keyboard, left | **W**, **D**, **S**, **A** | **Q** |
| Keyboard, cursor keys | cursor keys | **space** |
| Joystick 1 and 2 | stick | button |

Doubles needs all four. The last player isn't asked: they get whatever is left.

![the controls](imagenes/menu_mando.png)

## The speed

![the speed](imagenes/menu_velocidad.png)

The scale goes from 1 to 6, but the bar has **26 steps**. It starts at 11.

## Hitting the ball

Three things have to be true at once (`prueba_a_darle`, 0xB9A0):

- you are **less than four steps** from the ball, both along the court and in depth;
- the ball is **between heights 5 and 10**. Its highest bounce reaches 10, and the net 4;
- your swing is under way. It lasts ten turns of the game, and you can't walk meanwhile. Holding the button down doesn't work: you have to let go of it.

**You can't choose where it goes.** [Chance](SECRETS-AND-BUGS.html) decides.

## The serve

The ball goes up and down in the server's hand. When you press the button, its height decides:

| Height | Serve |
|---|---|
| 4 to 10 | long |
| 0 to 3 | short |

The serve always goes diagonally. Into the net is a fault, and the second one loses you the point. The receiver **has to let it bounce**: returning it in the air loses the point.

## Scoring

![a match](imagenes/fin_partido.png)

15, 30, 40 and game, with deuce and advantage. **The set goes to the first to win four games**, with no need for a two-game lead. The match is the best of three sets.

We played this one in full against the MSX, using only the keys: the MSX won 4-1, 2-4, 4-2, in 17 minutes and 102 points.

## Doubles

![doubles](imagenes/dobles.gif)

*Three players run with the keys and the joystick. The fourth, on the second joystick, stands still: our emulator doesn't have one.*

In doubles the court has different lines and **all four serve in turn**, point by point.
