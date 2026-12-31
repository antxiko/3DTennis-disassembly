#!/usr/bin/env python3
"""Todas las imagenes y los sonidos, de una pasada. Los dibujos salen de la ROM; los GIF, del cartucho en marcha y manejado solo con las teclas.
Deja en work/medidas.json lo que cuenta la web.   Uso: escenas.py <carpeta de imagenes> <carpeta de sonidos>"""
import collections
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import partida as J  # noqa: E402
import psg_sintesis as ps  # noqa: E402
from maquina import PUNTO, ROM, SACA, VUELTA, Maquina, imagen  # noqa: E402
from PIL import Image  # noqa: E402

CAR = sys.argv[1] if len(sys.argv) > 1 else "work/web/img"
SON = sys.argv[2] if len(sys.argv) > 2 else "work/web/audio"
MED = {}
CPU = 3579545.0


def gif(t, nombre, corte=None, escala=1, pausa=0):
    ims, cu = [], []
    for c, ix in t:
        im = imagen(ix)
        im = im.crop(corte) if corte else im
        im = im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im
        if ims and ims[-1].tobytes() == im.tobytes():
            continue
        ims.append(im)
        cu.append(c)
    cu.append(t[-1][0] + 2)
    ms = [10 * max(2, round(b * 100 / 60) - round(a * 100 / 60)) for a, b in zip(cu, cu[1:])]
    ms[-1] += pausa
    p = os.path.join(CAR, nombre + ".gif")
    ims[0].save(p, save_all=True, append_images=ims[1:], duration=ms, loop=0, optimize=False, disposal=1)
    print("%-16s %4d imagenes %5.1f s %5d KB" % (nombre, len(ims), sum(ms) / 1000, os.path.getsize(p) // 1024), flush=True)


def png(m, nombre, corte=None, escala=2):
    im = imagen(m.indices())
    im = im.crop(corte) if corte else im
    im.convert("RGB").resize((im.width * escala, im.height * escala), Image.NEAREST).save(os.path.join(CAR, nombre + ".png"))


def dibujos():
    """Los sprites, las letras del marcador y las tres caras, tal como estan en la ROM."""
    def spr(k):
        b, im = ROM[0x3102 + 32 * k:][:32], Image.new("RGB", (16, 16), (245, 240, 225))
        for i in range(32):
            for x in range(8):
                if b[i] >> (7 - x) & 1:
                    im.putpixel((x + (8 if i > 15 else 0), i % 16), (30, 30, 30))
        return im

    def tira(ims, nombre, e):
        w = Image.new("RGB", (sum(i.width + 2 for i in ims) + 2, ims[0].height + 4), (245, 240, 225))
        x = 2
        for i in ims:
            w.paste(i, (x, 2))
            x += i.width + 2
        w.resize((w.width * e, w.height * e), Image.NEAREST).save(os.path.join(CAR, nombre + ".png"))
    tira([spr(k) for k in range(1, 6)], "izquierda", 5)
    tira([spr(k) for k in range(6, 11)], "derecha", 5)
    w = Image.new("RGB", (64, 16))
    for i in range(4):
        w.paste(spr(11 + i), (16 * i, 0))
    w.resize((512, 128), Image.NEAREST).save(os.path.join(CAR, "rotulo.png"))
    tira([spr(k) for k in (0, 15, 16, 17)], "sueltos", 5)

    def letra(a, n=8):
        im = Image.new("RGB", (8, n))
        for y in range(n):
            for x in range(8):
                if ROM[a - 0x8000 + y] >> (7 - x) & 1:
                    im.putpixel((x, y), (255, 255, 255))
        return im
    tira([letra(0xB012 + 8 * k) for k in range(10)], "letras", 6)
    caras = []
    for a in (0xB07A, 0xB072, 0xB082):
        im = Image.new("RGB", (8, 16))
        im.paste(letra(0xB06A), (0, 0))
        im.paste(letra(a), (0, 8))
        caras.append(im)
    tira(caras, "caras", 10)


def onda(ev, ini, fin):
    """Los registros del PSG, escritos cada uno en su momento, a sonido."""
    reg, cuadros, k = [0] * 16, [], 0
    reg[7] = 0xBF
    paso = CPU / 240
    for q in range(int((fin - ini) / paso) + 1):
        c = {}
        while k < len(ev) and ev[k][0] < ini + (q + 1) * paso:
            if ev[k][1] < 16:
                c[ev[k][1]] = ev[k][2]
            k += 1
        cuadros.append(sorted(c.items()))
    return ps.sintetiza(cuadros, 240, {7: 0xB8})


def graba(m, nombre, corre):
    m.sonidos()
    a = m.reloj
    corre()
    o = onda(m.sonidos(), a, m.reloj)
    ps.a_mp3(o, os.path.join(SON, nombre + ".mp3"))
    print("%-16s %5.1f s  maximo %.2f" % (nombre, len(o) / ps.MUESTREO, float(np.abs(o).max())), flush=True)


def portada():
    m, t = Maquina(), []
    m.enciende()
    m.cuadros(20)
    while not 3040 <= J.linea(m) < 4000:
        m.cuadros(2)
        t.append((m.cuadro, m.indices()))
        if len(t) > 2500:
            break
    gif(t, "portada", pausa=1500)
    MED["portada_s"] = round((t[-1][0] - t[0][0]) / 60)


def menus():
    m = Maquina()
    m.enciende()
    m.cuadros(60)
    m.toca("espacio")
    graba(m, "musica_1", lambda: m.cuadros(110))
    m.cuadros(60)
    png(m, "menu_modo", (0, 136, 256, 192))
    m.pulsa("espacio")
    J.espera_linea(m, *range(3340, 3400), *range(4960, 4990))
    m.pulsa()
    graba(m, "musica_2", lambda: m.cuadros(110))
    J.espera_linea(m, J.ELIGE_MANDO, 4780)
    m.toca("q", 12, 60)
    J.espera_linea(m, J.ELIGE_MANDO, 4780)
    m.toca("espacio", 12, 90)
    png(m, "menu_mando", (0, 136, 256, 192))
    J.espera_linea(m, J.ELIGE_VELOCIDAD, 3580)
    m.cuadros(60)
    png(m, "menu_velocidad", (0, 136, 256, 192))


def juega(modo, vel, nombre, puntos, corte=None, **k):
    """Un GIF de unos cuantos puntos seguidos."""
    p = J.Partida(modo, vel)
    m, t = p.m, []

    def mira():
        if not t or m.cuadro - t[-1][0] >= 2:
            t.append((m.cuadro, m.indices()))
    p.mira = mira
    r = []
    for i in range(puntos):
        r.append(p.punto(**k))
        p.siguiente()
        p.velocidad(vel)
    gif(t, nombre, corte)
    return p, r


def ruidos():
    """Los tres ruidos del punto, desde que el juego los pide. El de la red, poniendo la pelota en la red."""
    for nombre, a in (("ruido_bote", 0xB917), ("ruido_raqueta", 0xB9E1), ("ruido_red", 0xB884)):
        p = J.Partida(2, 14)
        m, q = p.m, None

        def mira():
            pass
        while q != a:
            q = m.hasta(J.SAQUE, VUELTA, a, tope=3000)
            if q == VUELTA:
                m.pulsa(*(p.teclas(0) + p.teclas(1)))
                if a == 0xB884 and m.mem[0xEF3D] < 30:
                    m.pw(0xEF3E, 0)
                    m.pw(0xEF42, 2)
            elif q == J.SAQUE:
                m.pulsa("q" if m.mem[SACA] == 0 else "espacio")
        m.pulsa()
        graba(m, nombre, lambda: m.cuadros(30))


def mide(puntos=150):
    """Como acaban los puntos contra el MSX, con el piloto delante y jugados de seguido, a dos velocidades."""
    for vel in (11, 26):
        c, golpes = collections.Counter(), []
        while sum(c[k] for k in (0, 1, 2)) < puntos:
            p = J.Partida(1, vel)
            m = p.m
            m.cuadros(1)
            n = [0, None]

            def mira():
                if m.mem[0xEF35] != n[1]:
                    n[0], n[1] = n[0] + 1, m.mem[0xEF35]
            p.mira = mira
            while sum(c[k] for k in (0, 1, 2)) < puntos:
                n[:] = [0, None]
                r = p.punto(altura=(4, 5, 6, 7)[len(golpes) % 4])
                c[r] += 1
                c["para"] += m.mem[0xEF3A] != 0
                golpes.append(n[0])
                if not p.siguiente():
                    break
                p.velocidad(vel)
        MED["msx_%d" % vel] = dict(msx=c[0], piloto=c[1], malos=c[2], paradas=c["para"], golpes=round(sum(golpes) / len(golpes), 1), mas=max(golpes))
        print(vel, MED["msx_%d" % vel], flush=True)


def partido():
    """Un partido entero contra el MSX, solo con teclas, hasta que pregunta si se juega otra vez."""
    p = J.Partida(1, 26)
    m, ini, r, avisos, antes, sets = p.m, p.m.cuadro, [], [], [0], []

    def mira():
        l = J.linea(m)
        if l == 6870 != antes[0]:                                       # el letrero de un set, o el del partido
            m.cuadros(2)
            avisos.append(m.guarda())
            sets.append([m.mem[a] for a in range(0xEF05, 0xEF0B)])
        antes[0] = l
    p.mira = mira
    MED.pop("iguales", None)
    while True:
        r.append(p.punto())
        while J.linea(m) not in (6830, 6840, 6850):
            if m.hasta(PUNTO, tope=2):
                break
            mira()
        else:
            break
        if m.mem[0xEF03] == m.mem[0xEF04] == 4 and "iguales" not in MED:
            MED["iguales"] = len(r)
            png(m, "iguales")
        p.velocidad(26)
    MED["partido"] = dict(puntos=len(r) - r.count(2), minutos=round((m.cuadro - ini) / 3600), izquierda=r.count(0), derecha=r.count(1), malos=r.count(2), sets=sets[-1])
    png(m, "otra_vez")
    for n, e in (("un_set", avisos[0]), ("fin_partido", avisos[-1])):
        m.recupera(e)
        png(m, n)
    print(MED["partido"], sets)


if __name__ == "__main__":
    for d in (CAR, SON):
        os.makedirs(d, exist_ok=True)
    que = sys.argv[3:] or ["dibujos", "portada", "menus", "juego", "ruidos", "mide", "partido"]
    if os.path.exists("work/medidas.json"):
        MED.update(json.load(open("work/medidas.json", encoding="utf-8")))
    for q in que:
        if q == "juego":
            juega(1, 26, "contra_el_msx", 2)
            juega(2, 26, "uno_contra_uno", 2)
            juega(2, 26, "publico", 1, (0, 0, 256, 52))
            juega(3, 26, "dobles", 2)
        else:
            globals()[q]()
    json.dump(MED, open("work/medidas.json", "w", encoding="utf-8"), indent=1)
