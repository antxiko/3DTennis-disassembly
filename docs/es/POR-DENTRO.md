# Por dentro

| | |
|---|---|
| Bytes explicados | 16.384, el 100 % |
| Programa en BASIC | 428 líneas, 9.296 bytes |
| Código máquina | 2.689 bytes |
| Todo lo demás, con el BASIC | 13.695 bytes |
| Instrucciones | 1.209 |
| Comentadas | 706, el 58,4 % |
| Rutinas y etiquetas | 140 |
| sha1 del volcado | `8f71dddd429173df7ce52c5245af1a76b482a901` |

El listado reensambla en **el mismo cartucho, byte a byte**. El programa en texto está en `src/tennis3d.bas`, y vuelto a convertir da los mismos bytes.

De esas instrucciones comentadas, unas 450 están escritas a mano. El resto dicen qué variable o qué registro del sonido se toca, con nombres puestos por nosotros, o qué rutina de la BIOS se llama. Las 428 líneas del BASIC van todas explicadas, algunas de varias en varias.

## Mitad BASIC, mitad código máquina

El BASIC pone la portada, los menús, la pista y la cuenta. Lo que tiene que ir deprisa son seis rutinas a partir de 0xB000:

| | |
|---|---|
| `USR0` | llama a la BIOS. Solo para apagar y encender la pantalla |
| `USR1` | carga los sprites |
| `USR2` | carga las cifras y el público |
| `USR3` | coloca a todos para sacar |
| `USR4` | escribe el marcador |
| `USR5` | **juega un punto entero** y devuelve 0 (izquierda), 1 (derecha) o 2 (falta) |

Se hablan con `POKE` en 0xEF00: el modo, quién saca, los puntos y los mandos.

## Una vuelta del juego

Dentro de `USR5` (0xBD05), cada vuelta es: esperar lo que mande la velocidad, un paso de la pelota, un paso de cada jugador, mirar si alguien le da y mirar si el punto ha acabado.

La espera es un bucle vacío de 1 a 6.401 pasos. Todo se cuenta en vueltas, así que la velocidad cambia el juego entero.

## El bote

La altura sale de una tabla de veinte números: 0, 1, 3, 5, 6, 7, 8, 9, 9, 9, 10 y vuelta a bajar (0xB956). Cada bote usa la misma tabla, pero la recorre más deprisa.

## Qué se ha comprobado

- Un partido entero contra el MSX, y 300 saques más, jugados solo con las teclas en nuestro emulador.
- El trozo de *Marine Battle*, comparado con su cartucho.
- No está probado en un MSX de verdad.

El otro volcado que tenemos lleva el mismo programa en un fichero de 32 KB.
