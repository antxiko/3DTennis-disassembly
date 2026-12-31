# El juego

![el rótulo](../imagenes/rotulo.png)

*Three Dimensional Tennis* es un tenis de ASCII de 1983, firmado por **Toshiki Fujiwara**. La pista se ve de lado y en perspectiva: la red está en el centro, un jugador a la izquierda y otro a la derecha.

![contra el MSX](../imagenes/contra_el_msx.gif)

*Contra el MSX, a la velocidad más alta. El de la derecha lo lleva un programa nuestro, con las teclas.*

## La portada

![la portada](../imagenes/portada.gif)

Cualquier botón la salta. Luego se elige cómo jugar:

![los modos](../imagenes/menu_modo.png)

1. **Tú contra el MSX.** Juegas siempre a la derecha.
2. **Persona contra persona.** Es lo que sale marcado.
3. **Dobles**, con cuatro personas.

Si en unos ocho segundos no eliges, empieza una demostración: el MSX contra sí mismo, un solo punto a toda velocidad. Mover la flecha no te da más tiempo.

## Los mandos

Cada jugador aprieta el botón del mando que quiere, y ese es el suyo.

| Mando | Moverse | Raquetazo |
|---|---|---|
| Teclado, izquierda | **W**, **D**, **S**, **A** | **Q** |
| Teclado, cursores | cursores | **espacio** |
| Joystick 1 y 2 | palanca | botón |

En dobles hacen falta los cuatro. Al último jugador ya no le pregunta: le da el que queda.

![los mandos](../imagenes/menu_mando.png)

## La velocidad

![la velocidad](../imagenes/menu_velocidad.png)

La regla va del 1 al 6, pero la barra tiene **26 puntos**. Empieza en el 11.

## Dar a la pelota

Hay que cumplir tres cosas a la vez (`prueba_a_darle`, 0xB9A0):

- estar a **menos de cuatro pasos** de la pelota, tanto a lo largo como hacia el fondo;
- que la pelota esté **entre las alturas 5 y 10**. Su bote más alto llega a 10, y la red a 4;
- tener el raquetazo en marcha. Dura diez vueltas del juego, y mientras tanto no puedes andar. Dejar el botón apretado no sirve: hay que soltarlo.

**No puedes elegir adónde va.** Lo decide [el azar](SECRETOS-Y-FALLOS.html).

## El saque

La pelota sube y baja en la mano del que saca. Al apretar el botón, la altura decide:

| Altura | Saque |
|---|---|
| de 4 a 10 | largo |
| de 0 a 3 | corto |

El saque va siempre en diagonal. Si da en la red es falta, y a la segunda pierdes el punto. Quien resta **tiene que dejarlo botar**: si lo devuelve en el aire, pierde el punto.

## La cuenta

![un partido](../imagenes/fin_partido.png)

15, 30, 40 y juego, con iguales y ventaja. **Gana el set quien llega a cuatro juegos**, sin que haga falta sacar dos de diferencia. El partido es al mejor de tres sets.

Este lo hemos jugado entero contra el MSX, solo con las teclas: ganó el MSX por 4-1, 2-4, 4-2, en 17 minutos y 102 puntos.

## Dobles

![dobles](../imagenes/dobles.gif)

*Tres jugadores llevados con las teclas y el joystick. El cuarto, el segundo joystick, está quieto: nuestro emulador no lo tiene.*

En dobles la pista lleva otras rayas y **los cuatro sacan por turno**, punto a punto.
