# 3D Tennis - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **3D Tennis** (ASCII, 1983) para MSX, un cartucho de 16 KB.

- **100 %** del binario explicado: 2.689 bytes de código y 13.695 de datos con nombre; ni un byte sin asignar.
- **58,4 %** de las instrucciones comentadas, 140 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Las 428 líneas de BASIC, explicadas, y en texto en `src/tennis3d.bas`.
- El trozo de otro cartucho que se quedó dentro y lo que decide el azar: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Cada imagen y cada sonido sale de leer la ROM o de ejecutarla en un MSX emulado por nosotros.

La web: <https://antxiko.github.io/3DTennis-disassembly/es/>
(en inglés: <https://antxiko.github.io/3DTennis-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `tennis3d.rom` (sha1 `8f71dddd...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
