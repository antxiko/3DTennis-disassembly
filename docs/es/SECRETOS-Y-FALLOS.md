# Secretos y fallos

## Hay un trozo de Marine Battle dentro

Entre el programa y el código máquina hay casi tres mil bytes que no usa nadie. **1.885 son de *Marine Battle***, otro cartucho de ASCII del mismo año, y están **en la misma dirección** que allí (0xA67F a 0xAC1D, y dos trozos más hasta 0xAEF5).

La explicación más probable es que el cartucho sea una foto de la memoria de un MSX: primero tuvo dentro *Marine Battle*, y *3D Tennis* se cargó encima sin taparlo entero.

## Las variables del autor

Justo detrás del programa, en 0xA463, quedaron **las variables de su BASIC**. Con ellas se sabe qué hizo antes de grabar:

- El modo es el 0 y la velocidad, 26: **estaba viendo la demostración**. Acababa de ganar un punto la derecha.
- El reloj marcaba 19.314 al salir el menú. A 60 por segundo, son **5 minutos y 22 segundos** desde que encendió.

## La dirección del golpe es al azar

Al dar a la pelota, el juego lee el registro R del procesador, que cambia con cada instrucción, y con él decide (0xBA14 y 0xBA28):

- si el golpe es largo, o corto: uno de cada ocho;
- hacia qué lado va;
- lo cruzada que sale. Una de cada ocho veces va **casi recta**.

Da igual hacia dónde empujes.

## El MSX siempre está en su sitio

El jugador del MSX se pone a la misma profundidad que la pelota y da el raquetazo en cuanto la tiene cerca, sin las diez vueltas de descanso que esperas tú (0xB7F8). Solo falla si la pelota le llega **demasiado baja o demasiado alta**: no anda nunca hacia delante ni hacia atrás.

Un programa nuestro ha jugado contra él 150 saques a cada velocidad:

| Velocidad | Puntos del MSX | Puntos nuestros | Saques malos |
|---|---|---|---|
| 11 | 57 | 62 | 31 |
| 26 | 67 | 66 | 17 |

## Una regla que no se cumple nunca

El programa sabe qué hacer si la pelota **se para** dentro de la pista (0xBDEF a 0xBE31), pero no se para jamás. Cada bote dura menos que el anterior y, por debajo de 20 vueltas, una división da cero y deja de contar los botes: la pelota **rueda hasta salirse**. En los 300 saques de la tabla no ha pasado ni una vez.

## Otros detalles

- **Una suma que no suma.** En 0xBA0A hay un `INC A` donde parece que tocaba `INC (HL)`. No se nota: ese valor se borra enseguida.
- **CTRL+STOP no lo para.** El programa hace `STOP OFF`, que ahí no sirve de nada, pero el BASIC anula la parada él solo cuando el programa está en un cartucho. Lo hemos probado: quitando esa marca de la memoria (0xFBB1), se para y sale *Break in 3260*.
- **Las teclas del autor.** F1 y F6 están preparadas para volver a la pantalla de textos y a sus colores.
- **Listas que no se usan**: `SC$` y `GF$`.
- **Una marca de fábrica.** Detrás del código pone `ASC99-MSX`. No la lee nadie; quizá sea del ensamblador.
