#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = '3D Tennis'
EDITOR = 'ASCII'
ANIO = 1983
REPOSITORIO = 'https://github.com/antxiko/3DTennis-disassembly'
SHA1 = '8f71dddd429173df7ce52c5245af1a76b482a901'
TAM = 16384
CODIGO = 2689
DATOS = 13695
RUTINAS = 140
INSTRUCCIONES = 1209
COMENTARIOS = 706


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>3D Tennis</em> es un juego de ASCII de 1983 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>3D Tennis</em> is a 1983 ASCII game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': '3D Tennis - desensamblado comentado',
        'claim': 'Un tenis en perspectiva, <b>mitad en BASIC</b>, con <b>42 espectadores que giran la cabeza</b> detr&aacute;s '
                 'de la pelota. Dentro se qued&oacute; <b>un trozo de otro cartucho</b>, Marine Battle, y las variables del '
                 'autor. Y ad&oacute;nde va tu golpe <b>lo decide el azar</b>.',
        'ficha': ['<b>ASCII, 1983</b>',
                  'firma <b>Toshiki Fujiwara</b>',
                  'de <b>uno a cuatro</b> jugadores',
                  '<b>16 KB</b>',
                  '<b>MSX</b>',
                  'Volcado <b>8f71dddd...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': '3D Tennis - commented disassembly',
        'claim': 'A tennis game in perspective, <b>half of it in BASIC</b>, with <b>42 spectators who turn their heads</b> after '
                 "the ball. <b>A piece of another cartridge</b>, Marine Battle, was left inside, along with the author's "
                 'variables. And where your shot goes <b>is down to chance</b>.',
        'ficha': ['<b>ASCII, 1983</b>',
                  'signed by <b>Toshiki Fujiwara</b>',
                  '<b>one to four</b> players',
                  '<b>16 KB</b>',
                  '<b>MSX</b>',
                  'Dump <b>8f71dddd...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the ROM</b> or '
                 '<b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'controls, serve, scoring and doubles',
   'mandos, saque, cuenta y dobles'),
  ('THE-COURT.html',
   'LA-PISTA.html',
   'The court and the crowd',
   'La pista y el p&uacute;blico',
   'the perspective and the 42 heads',
   'la perspectiva y las 42 cabezas'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'three noises and two tunes, in MP3',
   'tres ruidos y dos musiquillas, en MP3'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   "everything it says, and the author's comments",
   'todo lo que dice, y los comentarios del autor')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'Marine Battle inside, and what chance decides',
   'Marine Battle dentro, y lo que decide el azar')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'rotulo.png'
