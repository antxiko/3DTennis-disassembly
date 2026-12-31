# The court and the crowd

![the court](imagenes/uno_contra_uno.gif)

## The crowd follows the ball

![the crowd](imagenes/publico.gif)

There are **42 spectators** and they all turn their heads at once: left, centre or right.

![the three faces](imagenes/caras.png)

It is a cheap trick. All 42 are the same character repeated, so changing one eight-byte drawing moves them all (0xB43A). They look at the centre when the ball is less than 25 steps from the net.

## The perspective

The game keeps track of a flat court, 120 by 120 steps, with the net in the middle. To draw, it does two divisions (`proyecta`, 0xB55B):

| | |
|---|---|
| Column | 128 + length × (185 − depth) / 120 |
| Line | 135 − depth × 95 / 120 − height |

*Length* and *depth* go from −60 to 60. The further back, the closer together the columns: that is what gives the depth.

The ball has a shadow under it. It is the same ball drawn again with height zero.

## The players

![the one on the left](imagenes/izquierda.png)

![the one on the right](imagenes/derecha.png)

Five drawings a side: three for walking, one getting ready to hit, which only shows on the title screen, and the swing.

![the ball, the big ball, the shadow and the arrow](imagenes/sueltos.png)

*The ball, the big ball of the title screen, the shadow and the menu arrow.*

## The scoreboard

![the letters](imagenes/letras.png)

The scoreboard letters are made by hand: 0 to 6, and A, D and U for **AD** (advantage) and **DU** (deuce). That 6 never shows, because a set ends at the fourth game.

![deuce](imagenes/iguales.png)

*Deuce.*
