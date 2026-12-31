"""Lo que el reensamblado no puede cazar. Sin numpy ni PIL ni BIOS: solo la ROM y el listado."""
import collections
import hashlib
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic as B  # noqa: E402
import listado as L  # noqa: E402


def lee(*r):
    with open(os.path.join(RAIZ, *r), encoding="utf-8") as f:
        return f.read()


with open(os.path.join(RAIZ, "tennis3d.rom"), "rb") as _f:
    ROM = _f.read()
ASM, NOTAS = lee("src", "tennis3d.asm"), lee("src", "tennis3d.notes")
INS = [(int(m.group(2), 16), re.sub(r"\s+", " ", m.group(1).strip()), ";" in m.group(3))
       for m in re.finditer(r"^\t(?!def[bwms])([^;\n]+?)\s*;([0-9a-f]{4})(.*)$", ASM, re.M)]
DATOS = [(int(a, 16), int(b, 16)) for a, b in re.findall(r"^D 0x([0-9A-F]{4}) 0x([0-9A-F]{4})", NOTAS, re.M)]


class Listado(unittest.TestCase):
    def test_la_rom(self):
        self.assertEqual(hashlib.sha1(ROM).hexdigest(), "8f71dddd429173df7ce52c5245af1a76b482a901")
        self.assertEqual((ROM[:4], ROM[8] | ROM[9] << 8), (b"AB\0\0", 0x8012))

    def test_cuarenta_por_ciento_comentado(self):
        self.assertGreaterEqual(100 * sum(c for _, _, c in INS), 40 * len(INS))

    def test_las_llamadas_tienen_nombre(self):
        self.assertEqual(re.findall(r"call (?:n?[zc],|p[oe]?,|m,)?L_[0-9A-F]{4}", ASM), [])

    def test_notas_en_su_sitio(self):
        donde, hay = [int(x, 16) for x in re.findall(r"^C 0x([0-9A-F]{4})", NOTAS, re.M)], {a for a, _, _ in INS}
        self.assertEqual([hex(d) for d in donde if d not in hay], [])
        self.assertEqual([hex(d) for d, n in collections.Counter(donde).items() if n > 1], [])

    def test_ni_un_byte_sin_explicar(self):
        dueno = bytearray(0x4000)
        for k, a, b in json.loads(lee("work", "tennis3d.trace.json"))["blocks"]:
            if k == "c":
                dueno[a - 0x8000:b - 0x8000] = b"\x01" * (b - a)
        for a, b in DATOS:
            self.assertFalse(any(dueno[a - 0x8000:b - 0x8000]), hex(a))
            dueno[a - 0x8000:b - 0x8000] = b"\x02" * (b - a)
        self.assertEqual(dueno.count(0), 0)

    def test_el_basic_da_los_mismos_bytes(self):
        t = B.programa(lee("src", "tennis3d.bas"))
        self.assertEqual((len(t), t), (9296, B.leido()[:len(t)]))

    def test_todas_las_lineas_explicadas(self):
        co = L.notas()[2]
        self.assertEqual([n for _, n, _ in B.lineas(B.leido())[0] if n not in co], [])

    def test_las_variables_del_autor(self):
        """Lo que quedo detras del programa: el modo 0, la velocidad 26, el reloj en 19314 y el ultimo punto para la derecha."""
        r = ROM[0x2463:0x2680]

        def entero(n):
            i = r.index(b"\2" + n)
            return r[i + 3] | r[i + 4] << 8
        self.assertEqual([entero(n) for n in (b"PM", b"DF", b"RS")], [0, 26, 1])
        i = r.index(b"\4IT")
        self.assertEqual((r[i + 3], r[i + 4:i + 7].hex()), (0x45, "193140"))

    def test_los_espectadores(self):
        self.assertEqual(len(ROM[0x335A:0x3384]), 42)
        self.assertEqual(ROM[0x3411:0x3413], b"\x06\x2a")
        self.assertEqual((max(ROM[0x3956:0x396A]), len(ROM[0x3956:0x396A])), (10, 20))


if __name__ == "__main__":
    unittest.main()
