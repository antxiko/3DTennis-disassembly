# La pista y el público

![la pista](../imagenes/uno_contra_uno.gif)

## El público mira la pelota

![el público](../imagenes/publico.gif)

Hay **42 espectadores** y todos giran la cabeza a la vez: a la izquierda, al centro o a la derecha.

![las tres caras](../imagenes/caras.png)

El truco es barato. Los 42 son el mismo carácter repetido, así que basta con cambiar un dibujo de ocho bytes para que se muevan todos (0xB43A). Miran al centro cuando la pelota está a menos de 25 pasos de la red.

## La perspectiva

El juego lleva la cuenta en una pista plana de 120 por 120 pasos, con la red en medio. Para dibujar hace dos divisiones (`proyecta`, 0xB55B):

| | |
|---|---|
| Columna | 128 + largo × (185 − fondo) / 120 |
| Línea | 135 − fondo × 95 / 120 − altura |

*Largo* y *fondo* van de −60 a 60. Cuanto más al fondo, más juntas quedan las columnas: es lo que da la profundidad.

La pelota lleva una sombra debajo. Es la misma pelota dibujada otra vez con altura cero.

## Los jugadores

![el de la izquierda](../imagenes/izquierda.png)

![el de la derecha](../imagenes/derecha.png)

Cinco dibujos por lado: tres para andar, uno preparando el golpe, que solo sale en la portada, y el raquetazo.

![la pelota, la pelota grande, la sombra y la flecha](../imagenes/sueltos.png)

*La pelota, la pelota grande de la portada, la sombra y la flecha del menú.*

## El marcador

![las letras](../imagenes/letras.png)

Las letras del marcador están hechas a mano: del 0 al 6, y A, D y U para **AD** (ventaja) y **DU** (*deuce*, iguales). Ese 6 no sale nunca, porque el set acaba en el cuarto juego.

![iguales](../imagenes/iguales.png)

*Iguales.*
