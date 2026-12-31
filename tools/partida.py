#!/usr/bin/env python3
"""Llegar a la pista y jugar, solo con teclas. El de la izquierda juega con W, D, S, A y Q; el de la derecha, con los cursores y el espacio.

    p = Partida(1, velocidad=20)      1 contra el MSX, 2 uno contra uno. Se queda delante del primer punto
    p.punto()                         juega un punto con el piloto y devuelve 0 izquierda, 1 derecha o 2 saque malo
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import ACABA, ALTO, ANCHO, LARGO, MODO, PUNTO, ROM, SACA, SAQUE, VUELTA, Maquina  # noqa: E402

MENU, ELIGE_MANDO, ELIGE_VELOCIDAD = 3260, 4730, 3570
MANDO = ({"arriba": "w", "derecha": "d", "abajo": "s", "izquierda": "a", "boton": "q"},
         {"arriba": "arriba", "derecha": "derecha", "abajo": "abajo", "izquierda": "izquierda", "boton": "espacio"})
# el jugador 2 juega con el joystick 1, y el 3 con el 2, que el emulador no tiene: ese se queda quieto


def linea(m):
    """La linea del BASIC que se esta ejecutando (CURLIN)."""
    return m.w(0xF41C)


def espera_linea(m, *n, tope=6000):
    for _ in range(tope):
        if linea(m) in n:
            return
        m.cuadros(1)
    raise AssertionError("no llega a la linea %s, esta en %d" % (n, linea(m)))


class Partida:
    def __init__(self, modo, velocidad=11, m=None, mira=None):
        self.m = m = m or Maquina()
        self.mira = mira or (lambda: None)                              # se llama en cada vuelta del juego
        self.modo = modo
        if m.cuadro < 50:
            m.enciende()
        m.cuadros(30)
        m.toca("espacio")
        espera_linea(m, MENU)
        m.cuadros(20)
        if modo != 2:                                                   # la flecha sale en el 2
            m.pulsa("arriba" if modo == 1 else "abajo")
            espera_linea(m, 3300, 3310, 3290)
            m.cuadros(2)
            m.pulsa()
            m.cuadros(40)
        m.pulsa("espacio")
        espera_linea(m, *range(3340, 3400), *range(4960, 4990))
        m.pulsa()
        assert m.mem[MODO] == modo or modo == 3 or m.cuadros(4) or m.mem[MODO] == modo, m.mem[MODO]
        for t in ("espacio",) if modo == 1 else ("q", "espacio"):
            espera_linea(m, ELIGE_MANDO, 4780)
            m.toca(t, 12, 60)
        if modo == 3:                                                   # el tercero, con el joystick 1; al cuarto le toca el que queda
            espera_linea(m, ELIGE_MANDO, 4780)
            m.mando("boton1")
            m.cuadros(12)
            m.mando()
        espera_linea(m, ELIGE_VELOCIDAD, 3580)
        m.toca("espacio", 6, 0)
        assert m.hasta(PUNTO, tope=6000)
        self.velocidad(velocidad)

    def velocidad(self, n):
        """La que se elegiria con la barra: de 1 a 26."""
        self.m.mem[0xEF10] = 26 - n

    def teclas(self, j):
        """Lo que haria una persona con el jugador j: ponerse a la altura de la pelota y dar cuando llega."""
        m, a = self.m, 0xEF11 + 8 * j
        N = MANDO + ({k: k for k in MANDO[1]},)
        x, y, bx, by, h = m.s16(a), m.s16(a + 2), m.s16(LARGO), m.s16(ANCHO), m.w(ALTO)
        if m.mem[a + 5]:
            return ()
        if abs(x - bx) < 4 and abs(y - by) < 4 and 4 < h < 11 and not m.mem[0xEF3D]:
            return (N[j]["boton"],)
        if abs(by - y) > 1:
            return (N[j]["arriba" if by > y else "abajo"],)
        q = -46 if j == 0 else 46
        if j > 1:                                                       # los companeros, mas cerca de la red
            q //= 2
        return () if x == q else (N[j]["derecha" if q > x else "izquierda"],)

    def punto(self, juegan=None, altura=5, tope=6000):
        m = self.m
        juegan = juegan if juegan is not None else ((1,) if self.modo == 1 else (0, 1))
        s = m.mem[SACA] & 1
        while True:                                                     # el saque: apretar con la pelota a esa altura
            q = m.hasta(SAQUE, VUELTA, tope=3000)
            if q == VUELTA:
                break
            self.mira()
            if q is None:
                raise AssertionError("no empieza el punto")
            if m.mem[SACA] > 1:                                         # saca un companero: el 3 no tiene mando y se le pone el del 1
                if m.mem[SACA] == 3:
                    m.mem[0xEF0E] = 1
                m.mando(*(("boton1",) if m.mem[SACA] == 2 and ROM[m.z.hl - 0x8000] == altura else ()))
            m.pulsa(MANDO[s]["boton"]) if ROM[m.z.hl - 0x8000] == altura and s in juegan else m.pulsa()
        for _ in range(tope):
            m.pulsa(*sum((self.teclas(j) for j in juegan), ()))
            if self.modo == 3:
                m.mando(*({"boton": "boton1"}.get(x, x) for x in self.teclas(2)))
            q = m.hasta(VUELTA, ACABA, tope=300)
            self.mira()
            if q == ACABA:
                m.pulsa()
                return m.z.a
        return None

    def siguiente(self):
        """Hasta el punto siguiente (o None si se acaba el partido)."""
        for _ in range(1000):
            if self.m.hasta(PUNTO, tope=3):
                return PUNTO
            self.mira()
