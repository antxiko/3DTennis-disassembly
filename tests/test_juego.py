"""El cartucho ejecutado. Hace falta la BIOS de un MSX1 japones (variable MSX_BIOS)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import maquina as M  # noqa: E402
import partida as J  # noqa: E402

M.TECLAS["stop"] = (7, 4)


class Juego(unittest.TestCase):
    def test_diez_puntos_contra_el_msx(self):
        p, r = J.Partida(1, 26), []
        for _ in range(10):
            r.append(p.punto())
            self.assertEqual(p.m.mem[0xEF3A], 0)                        # la pelota no se para nunca
            self.assertEqual(p.siguiente(), M.PUNTO)
            p.velocidad(26)
        self.assertTrue(set(r) <= {0, 1, 2})

    def test_dobles(self):
        p = J.Partida(3, 26)
        self.assertEqual([p.m.mem[a] for a in range(0xEF0B, 0xEF0F)], [0, 1, 2, 3])
        self.assertIn(p.punto(), (0, 1, 2))

    def test_ctrl_stop_solo_para_sin_la_marca_del_cartucho(self):
        for marca, para in ((None, False), (0, True)):
            m = M.Maquina()
            m.enciende()
            m.cuadros(60)
            m.toca("espacio")
            m.cuadros(200)
            if marca is not None:
                m.mem[0xFBB1] = marca
            m.pulsa("ctrl", "stop")
            m.cuadros(10)
            m.pulsa()
            m.cuadros(30)
            self.assertEqual(J.linea(m) == 0xFFFF, para)


if __name__ == "__main__":
    unittest.main()
