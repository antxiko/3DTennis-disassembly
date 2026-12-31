; ==========================================================================
; 3D Tennis - ROM de 16 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS cabecera: "AB", sin INIT ni nada mas que la direccion del programa en
;   BASIC, 0x8012
;   0x8000..0x8010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,000h,000h,000h,000h,000h,000h,012h,080h,000h,000h,000h,000h,000h,000h	; 8000  AB..............

; ----------------------------------------------------------------------
; DATOS fin_del_codigo: 0xBE86: donde acaba el codigo maquina y empieza la
;   marca del ensamblador. No lo lee nadie
;   0x8010..0x8012  (2 bytes)
DATA_fin_del_codigo:
	defb 086h,0beh	; 8010

; ----------------------------------------------------------------------
; DATOS cero_del_basic: El cero que el BASIC exige delante del programa
;   0x8012..0x8013  (1 bytes)
DATA_cero_del_basic:
	defb 000h	; 8012

; ===== EL PROGRAMA EN BASIC: 428 lineas. En texto, src/tennis3d.bas =====
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0
;
; LAS VARIABLES
;   A    letra de DEFSNG A-Z, no es una variable
;   AS   parte de OPEN ... AS, no es una variable
;   B    la B de LINE: un recuadro
;   BF   la BF de LINE: un recuadro relleno
;   C%   color del rotulo
;   DF%  la velocidad elegida, de 1 a 26
;   DM   solo para tirar el valor de RND
;   DM%  solo para tirar lo que devuelven las USR
;   DR%  hacia donde empujan, de 0 a 8
;   FA%  falso
;   FL%  si ya se ha fallado el primer saque
;   GF$  lista que no se usa
;   I%   contador
;   IT   la hora a la que empieza una espera
;   KC%  que mandos estan ya cogidos
;   KN$  como se llama cada mando
;   KY$  la tecla apretada
;   MD%  sentido en que anda el jugador de la portada
;   ML%  sets ganados por la izquierda
;   MR%  sets ganados por la derecha
;   P0%  mando del jugador 0
;   P1%  mando del jugador 1
;   P2%  mando del jugador 2
;   P3%  mando del jugador 3
;   PM%  el modo: 0 demostracion, 1 contra el MSX, 2 uno contra uno, 3 dobles
;   PN%  el mando que se acaba de tocar
;   RF%  los dibujos de andar
;   RS%  como acaba el punto: 0 izquierda, 1 derecha, 2 saque malo
;   SC$  lista que no se usa
;   SC%  desde que lado se saca
;   SL%  puntos de la izquierda; con parentesis, juegos en cada set
;   SP%  quien saca; antes, que dibujo de sprite
;   SR%  puntos de la derecha; con parentesis, juegos en cada set
;   ST%  el set; antes, el paso al andar
;   T%   el tiempo, en la parabola
;   TI%  de que momento sale la pelota
;   TL%  en que momento llega
;   TM$  el letrero de ASCII
;   TP%  si se aprieta algun boton
;   TR%  verdadero
;   W%   para esperar
;   WP$  quien gana: LEFT o RIGHT
;   X%   columna
;   X0%  columna del cuadro de la barra
;   X1%  borde izquierdo de lo que se borra
;   X2%  borde derecho de lo que se borra
;   XF%  donde se para cada rotulo
;   XI%  de donde sale el jugador
;   XL%  hasta donde anda
;   Y%   linea
;   Y0%  linea del cuadro de la barra
;   Z    letra de DEFSNG A-Z, no es una variable

programa:

; ===== LA FICHA (comentarios del autor) =====
; El titulo, el autor (Toshiki Fujiwara, para ASCII) y un aviso: nada de este programa se puede usar sin permiso
l1000:
	defw l1000_fin,1000		;8013   1000
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;8017   '********************************
	defb 02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;802f
	defb 000h	;803a
l1000_fin:
; El titulo, el autor (Toshiki Fujiwara, para ASCII) y un aviso: nada de este programa se puede usar sin permiso
l1010:
	defw l1010_fin,1010		;803b   1010
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;803f   '***                          ***
	defb 020h,020h,020h,020h,020h,020h,020h,020h,02ah,02ah,02ah	;8057
	defb 000h	;8062
l1010_fin:
; El titulo, el autor (Toshiki Fujiwara, para ASCII) y un aviso: nada de este programa se puede usar sin permiso
l1020:
	defw l1020_fin,1020		;8063   1020
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,020h,054h,068h,072h,065h,065h,020h,064h,069h,06dh,065h,06eh,073h,069h,06fh,06eh,061h,06ch	;8067   '*** Three dimensional tennis ***
	defb 020h,074h,065h,06eh,06eh,069h,073h,020h,02ah,02ah,02ah	;807f
	defb 000h	;808a
l1020_fin:
; El titulo, el autor (Toshiki Fujiwara, para ASCII) y un aviso: nada de este programa se puede usar sin permiso
l1030:
	defw l1030_fin,1030		;808b   1030
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;808f   '***                          ***
	defb 020h,020h,020h,020h,020h,020h,020h,020h,02ah,02ah,02ah	;80a7
	defb 000h	;80b2
l1030_fin:
; El titulo, el autor (Toshiki Fujiwara, para ASCII) y un aviso: nada de este programa se puede usar sin permiso
l1040:
	defw l1040_fin,1040		;80b3   1040
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,020h,043h,06fh,070h,079h,072h,069h,067h,068h,074h,020h,028h,043h,029h,020h,031h,039h,038h	;80b7   '*** Copyright (C) 1983 by    ***
	defb 033h,020h,062h,079h,020h,020h,020h,020h,02ah,02ah,02ah	;80cf
	defb 000h	;80da
l1040_fin:
; El titulo, el autor (Toshiki Fujiwara, para ASCII) y un aviso: nada de este programa se puede usar sin permiso
l1050:
	defw l1050_fin,1050		;80db   1050
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,020h,041h,053h,043h,049h,049h,020h,02fh,020h,054h,06fh,073h,068h,069h,06bh,069h,020h,046h	;80df   '*** ASCII / Toshiki Fujiwara ***
	defb 075h,06ah,069h,077h,061h,072h,061h,020h,02ah,02ah,02ah	;80f7
	defb 000h	;8102
l1050_fin:
; El titulo, el autor (Toshiki Fujiwara, para ASCII) y un aviso: nada de este programa se puede usar sin permiso
l1060:
	defw l1060_fin,1060		;8103   1060
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8107   '***                          ***
	defb 020h,020h,020h,020h,020h,020h,020h,020h,02ah,02ah,02ah	;811f
	defb 000h	;812a
l1060_fin:
; El titulo, el autor (Toshiki Fujiwara, para ASCII) y un aviso: nada de este programa se puede usar sin permiso
l1070:
	defw l1070_fin,1070		;812b   1070
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,020h,020h,041h,06eh,079h,020h,063h,06fh,064h,065h,020h,069h,06eh,020h,020h,074h,068h,069h	;812f   '***  Any code in  this  pro- ***
	defb 073h,020h,020h,070h,072h,06fh,02dh,020h,02ah,02ah,02ah	;8147
	defb 000h	;8152
l1070_fin:
; El titulo, el autor (Toshiki Fujiwara, para ASCII) y un aviso: nada de este programa se puede usar sin permiso
l1080:
	defw l1080_fin,1080		;8153   1080
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,020h,067h,072h,061h,06dh,020h,020h,06dh,061h,079h,020h,020h,06eh,06fh,074h,020h,020h,062h	;8157   '*** gram  may  not  be  used ***
	defb 065h,020h,020h,075h,073h,065h,064h,020h,02ah,02ah,02ah	;816f
	defb 000h	;817a
l1080_fin:
; El titulo, el autor (Toshiki Fujiwara, para ASCII) y un aviso: nada de este programa se puede usar sin permiso
l1090:
	defw l1090_fin,1090		;817b   1090
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,020h,069h,06eh,020h,061h,06eh,079h,020h,066h,06fh,072h,06dh,020h,077h,069h,074h,068h,06fh	;817f   '*** in any form without per- ***
	defb 075h,074h,020h,070h,065h,072h,02dh,020h,02ah,02ah,02ah	;8197
	defb 000h	;81a2
l1090_fin:
; El titulo, el autor (Toshiki Fujiwara, para ASCII) y un aviso: nada de este programa se puede usar sin permiso
l1100:
	defw l1100_fin,1100		;81a3   1100
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,020h,06dh,069h,073h,073h,069h,06fh,06eh,073h,02eh,020h,020h,020h,020h,020h,020h,020h,020h	;81a7   '*** missions.                ***
	defb 020h,020h,020h,020h,020h,020h,020h,020h,02ah,02ah,02ah	;81bf
	defb 000h	;81ca
l1100_fin:
; El titulo, el autor (Toshiki Fujiwara, para ASCII) y un aviso: nada de este programa se puede usar sin permiso
l1110:
	defw l1110_fin,1110		;81cb   1110
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;81cf   '***                          ***
	defb 020h,020h,020h,020h,020h,020h,020h,020h,02ah,02ah,02ah	;81e7
	defb 000h	;81f2
l1110_fin:
; El titulo, el autor (Toshiki Fujiwara, para ASCII) y un aviso: nada de este programa se puede usar sin permiso
l1120:
	defw l1120_fin,1120		;81f3   1120
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;81f7   '********************************
	defb 02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;820f
	defb 000h	;821a
l1120_fin:
; El titulo, el autor (Toshiki Fujiwara, para ASCII) y un aviso: nada de este programa se puede usar sin permiso
l1130:
	defw l1130_fin,1130		;821b   1130
	defb 03ah,08fh,0e6h	;821f   '
	defb 000h	;8222
l1130_fin:

; ===== PREPARAR EL PROGRAMA =====
; 300 bytes para textos. Las variables sin signo, con decimales
l1140:
	defw l1140_fin,1140		;8223   1140
	defb 092h,020h,01ch,02ch,001h,03ah	;8227   CLEAR 300:
	defb 0adh,020h,041h,0f2h,05ah	;822d   DEFSNG A-Z
	defb 000h	;8232
l1140_fin:
; Pantalla de textos y sin ruido en las teclas
l1150:
	defw l1150_fin,1150		;8233   1150
	defb 0c5h,020h,011h,02ch,011h,02ch,011h,02ch,013h,02ch,011h,03ah	;8237   SCREEN 0,0,0,2,0:
	defb 0a0h,020h,00fh,026h	;8243   WIDTH 38
	defb 000h	;8247
l1150_fin:
; Las listas. SC$ y GF$ no se usan nunca
l1160:
	defw l1160_fin,1160		;8248   1160
	defb 086h,020h,052h,046h,025h,028h,014h,029h,02ch,053h,043h,024h,028h,013h,029h,02ch,047h,046h,024h,028h,013h,029h,02ch,053h	;824c   DIM RF%(3),SC$(2),GF$(2),SL%(2),SR%(2),KN$(3),KC%(3)
	defb 04ch,025h,028h,013h,029h,02ch,053h,052h,025h,028h,013h,029h,02ch,04bh,04eh,024h,028h,014h,029h,02ch,04bh,043h,025h,028h	;8264
	defb 014h,029h	;827c
	defb 000h	;827e
l1160_fin:
; Los dibujos de andar: 1, 2, 3, 2
l1170:
	defw l1170_fin,1170		;827f   1170
	defb 052h,046h,025h,028h,011h,029h,0efh,012h,03ah	;8283   RF%(0)=1:
	defb 052h,046h,025h,028h,012h,029h,0efh,013h,03ah	;828c   RF%(1)=2:
	defb 052h,046h,025h,028h,013h,029h,0efh,014h,03ah	;8295   RF%(2)=3:
	defb 052h,046h,025h,028h,014h,029h,0efh,013h	;829e   RF%(3)=2
	defb 000h	;82a6
l1170_fin:
; Verdadero y falso
l1180:
	defw l1180_fin,1180		;82a7   1180
	defb 054h,052h,055h,045h,025h,0efh,028h,011h,0efh,011h,029h,03ah	;82ab   TRUE%=(0=0):
	defb 046h,041h,04ch,053h,045h,025h,0efh,0e0h,020h,054h,052h,055h,045h,025h	;82b7   FALSE%=NOT TRUE%
	defb 000h	;82c5
l1180_fin:
; Como se llama cada mando
l1190:
	defw l1190_fin,1190		;82c6   1190
	defb 04bh,04eh,024h,028h,011h,029h,0efh,022h,057h,044h,053h,041h,051h,020h,0b7h,0b0h,022h	;82ca   KN$(0)="WDSAQ キー"
	defb 000h	;82db
l1190_fin:
; Como se llama cada mando
l1200:
	defw l1200_fin,1200		;82dc   1200
	defb 04bh,04eh,024h,028h,012h,029h,0efh,022h,0b6h,0b0h,0bfh,0d9h,020h,0b7h,0b0h,022h	;82e0   KN$(1)="カーソル キー"
	defb 000h	;82f0
l1200_fin:
; Como se llama cada mando
l1210:
	defw l1210_fin,1210		;82f1   1210
	defb 04bh,04eh,024h,028h,013h,029h,0efh,022h,0bch,0deh,0aeh,0b2h,0bdh,0c3h,0a8h,0afh,0b8h,020h,023h,031h,022h	;82f5   KN$(2)="シ゛ョイスティック #1"
	defb 000h	;830a
l1210_fin:
; Como se llama cada mando
l1220:
	defw l1220_fin,1220		;830b   1220
	defb 04bh,04eh,024h,028h,014h,029h,0efh,022h,0bch,0deh,0aeh,0b2h,0bdh,0c3h,0a8h,0afh,0b8h,020h,023h,032h,022h	;830f   KN$(3)="シ゛ョイスティック #2"
	defb 000h	;8324
l1220_fin:
; Las teclas F1 y F6 del autor, para volver a la pantalla de textos y a sus colores. Al jugador no le sirven de nada
l1230:
	defw l1230_fin,1230		;8325   1230
	defb 0cch,020h,012h,02ch,022h,073h,063h,072h,065h,065h,06eh,030h,03ah,077h,069h,064h,074h,068h,034h,030h,022h	;8329   KEY 1,"screen0:width40"
	defb 000h	;833e
l1230_fin:
; Las teclas F1 y F6 del autor, para volver a la pantalla de textos y a sus colores. Al jugador no le sirven de nada
l1240:
	defw l1240_fin,1240		;833f   1240
	defb 0cch,020h,017h,02ch,022h,063h,06fh,06ch,06fh,072h,020h,031h,02ch,031h,031h,02ch,031h,031h,022h,0f1h,0ffh,096h,028h,00fh	;8343   KEY 6,"color 1,11,11"+CHR$(13)
	defb 00dh,029h	;835b
	defb 000h	;835d
l1240_fin:
; Sin la linea de las teclas de funcion
l1250:
	defw l1250_fin,1250		;835e   1250
	defb 0cch,020h,0ebh	;8362   KEY OFF
	defb 000h	;8365
l1250_fin:
; Baraja el azar con el reloj
l1260:
	defw l1260_fin,1260		;8366   1260
	defb 044h,04dh,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;836a   DM=RND(-TIME)
	defb 000h	;8373
l1260_fin:
; Para escribir en la pantalla de graficos
l1270:
	defw l1270_fin,1270		;8374   1270
	defb 0b0h,020h,022h,047h,052h,050h,03ah,022h,020h,041h,053h,020h,023h,012h	;8378   OPEN "GRP:" AS #1
	defb 000h	;8386
l1270_fin:
; Lo que va dejando el jugador de la portada
l1280:
	defw l1280_fin,1280		;8387   1280
	defb 054h,04dh,024h,0efh,022h,041h,020h,047h,041h,04dh,045h,020h,042h,059h,020h,041h,053h,043h,049h,049h,020h,028h,043h,029h	;838b   TM$="A GAME BY ASCII (C) 1983"
	defb 020h,031h,039h,038h,033h,022h	;83a3
	defb 000h	;83a9
l1280_fin:
; El volumen de las tres voces
l1290:
	defw l1290_fin,1290		;83aa   1290
	defb 0c1h,020h,022h,056h,031h,035h,022h,02ch,022h,056h,031h,035h,022h,02ch,022h,056h,031h,035h,022h	;83ae   PLAY "V15","V15","V15"
	defb 000h	;83c1
l1290_fin:
; Las seis rutinas en codigo maquina, con los nombres que les puso el autor
l1300:
	defw l1300_fin,1300		;83c2   1300
	defb 03ah,08fh,0e6h	;83c6   '
	defb 000h	;83c9
l1300_fin:
; Las seis rutinas en codigo maquina, con los nombres que les puso el autor
l1310:
	defw l1310_fin,1310		;83ca   1310
	defb 03ah,08fh,0e6h,044h,065h,066h,069h,06eh,065h,020h,055h,053h,052h,020h,066h,075h,06eh,063h,074h,069h,06fh,06eh,073h	;83ce   'Define USR functions
	defb 000h	;83e5
l1310_fin:
; Llamar a una rutina de la BIOS
l1320:
	defw l1320_fin,1320		;83e6   1320
	defb 097h,0ddh,011h,0efh,00ch,000h,0b0h,03ah	;83ea   DEFUSR0=&HB000:
	defb 03ah,08fh,0e6h,043h,061h,06ch,06ch,020h,073h,075h,062h,072h,06fh,075h,074h,069h,06eh,065h	;83f2   'Call subroutine
	defb 000h	;8404
l1320_fin:
; Cargar los dibujos de los sprites
l1330:
	defw l1330_fin,1330		;8405   1330
	defb 097h,0ddh,012h,0efh,00ch,003h,0b0h,03ah	;8409   DEFUSR1=&HB003:
	defb 03ah,08fh,0e6h,053h,065h,074h,075h,070h,020h,073h,070h,072h,069h,074h,065h	;8411   'Setup sprite
	defb 000h	;8420
l1330_fin:
; Cargar las cifras y el publico
l1340:
	defw l1340_fin,1340		;8421   1340
	defb 097h,0ddh,013h,0efh,00ch,006h,0b0h,03ah	;8425   DEFUSR2=&HB006:
	defb 03ah,08fh,0e6h,053h,065h,074h,075h,070h,020h,050h,043h,047h,020h,070h,061h,074h,074h,065h,072h,06eh	;842d   'Setup PCG pattern
	defb 000h	;8441
l1340_fin:
; Colocar a los jugadores y la pelota
l1350:
	defw l1350_fin,1350		;8442   1350
	defb 097h,0ddh,014h,0efh,00ch,009h,0b0h,03ah	;8446   DEFUSR3=&HB009:
	defb 03ah,08fh,0e6h,053h,065h,074h,075h,070h,020h,070h,06ch,061h,079h,065h,072h,02ch,020h,062h,061h,06ch,06ch	;844e   'Setup player, ball
	defb 000h	;8463
l1350_fin:
; Escribir el marcador
l1360:
	defw l1360_fin,1360		;8464   1360
	defb 097h,0ddh,015h,0efh,00ch,00ch,0b0h,03ah	;8468   DEFUSR4=&HB00C:
	defb 03ah,08fh,0e6h,057h,072h,069h,074h,065h,020h,073h,063h,06fh,072h,065h,020h,062h,06fh,061h,072h,064h	;8470   'Write score board
	defb 000h	;8484
l1360_fin:
; El punto entero
l1370:
	defw l1370_fin,1370		;8485   1370
	defb 097h,0ddh,016h,0efh,00ch,00fh,0b0h,03ah	;8489   DEFUSR5=&HB00F:
	defb 03ah,08fh,0e6h,04dh,061h,069h,06eh,020h,06ch,06fh,06fh,070h	;8491   'Main loop
	defb 000h	;849d
l1370_fin:

; ===== LA PORTADA =====
; Letrero del autor: demostraciones
l2000:
	defw l2000_fin,2000		;849e   2000
	defb 03ah,08fh,0e6h	;84a2   '
	defb 000h	;84a5
l2000_fin:
; Letrero del autor: demostraciones
l2010:
	defw l2010_fin,2010		;84a6   2010
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;84aa   '******************
	defb 000h	;84bf
l2010_fin:
; Letrero del autor: demostraciones
l2020:
	defw l2020_fin,2020		;84c0   2020
	defb 03ah,08fh,0e6h,02ah,020h,044h,065h,06dh,06fh,06eh,073h,074h,072h,061h,074h,069h,06fh,06eh,073h,020h,02ah	;84c4   '* Demonstrations *
	defb 000h	;84d9
l2020_fin:
; Letrero del autor: demostraciones
l2030:
	defw l2030_fin,2030		;84da   2030
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;84de   '******************
	defb 000h	;84f3
l2030_fin:
; Pantalla de graficos, amarilla
l2040:
	defw l2040_fin,2040		;84f4   2040
	defb 0c5h,020h,013h,02ch,013h,03ah	;84f8   SCREEN 2,2:
	defb 0bdh,020h,012h,02ch,00fh,00bh,02ch,00fh,00bh,03ah	;84fe   COLOR 1,11,11:
	defb 09fh	;8508   CLS
	defb 000h	;8509
l2040_fin:
; Volumen, y carga los sprites
l2050:
	defw l2050_fin,2050		;850a   2050
	defb 0c1h,022h,056h,031h,035h,022h,02ch,022h,056h,031h,035h,022h,02ch,022h,056h,031h,035h,022h,03ah	;850e   PLAY"V15","V15","V15":
	defb 044h,04dh,025h,0efh,0ddh,012h,028h,011h,029h	;8521   DM%=USR1(0)
	defb 000h	;852a
l2050_fin:
; Cualquier boton salta la portada
l2060:
	defw l2060_fin,2060		;852b   2060
	defb 095h,020h,0ffh,0a3h,020h,08dh,020h,00eh,0aeh,010h,02ch,00eh,0aeh,010h,02ch,00eh,0aeh,010h	;852f   ON STRIG GOSUB 4270,4270,4270
	defb 000h	;8541
l2060_fin:
; A partir de ahora se miran
l2070:
	defw l2070_fin,2070		;8542   2070
	defb 0ffh,0a3h,028h,011h,029h,020h,095h,03ah	;8546   STRIG(0) ON:
	defb 0ffh,0a3h,028h,012h,029h,020h,095h,03ah	;854e   STRIG(1) ON:
	defb 0ffh,0a3h,028h,013h,029h,020h,095h	;8556   STRIG(2) ON
	defb 000h	;855d
l2070_fin:
; Siete rotulos "3D TENNIS", uno por renglon
l2080:
	defw l2080_fin,2080		;855e   2080
	defb 082h,020h,049h,025h,0efh,011h,020h,0d9h,020h,017h	;8562   FOR I%=0 TO 6
	defb 000h	;856c
l2080_fin:
; Cada uno de un color
l2090:
	defw l2090_fin,2090		;856d   2090
	defb 043h,025h,0efh,013h,0f1h,013h,0f3h,049h,025h	;8571   C%=2+2*I%
	defb 000h	;857a
l2090_fin:
; Cuatro sprites cada uno
l2100:
	defw l2100_fin,2100		;857b   2100
	defb 053h,050h,025h,0efh,012h,0f1h,015h,0f3h,049h,025h	;857f   SP%=1+4*I%
	defb 000h	;8589
l2100_fin:
; Cada rotulo acaba 24 puntos mas a la izquierda que el de arriba
l2110:
	defw l2110_fin,2110		;858a   2110
	defb 058h,046h,025h,0efh,00fh,0aah,0f2h,00fh,018h,0f3h,049h,025h	;858e   XF%=170-24*I%
	defb 000h	;859a
l2110_fin:
; y 20 lineas mas abajo
l2120:
	defw l2120_fin,2120		;859b   2120
	defb 059h,025h,0efh,00fh,014h,0f3h,049h,025h	;859f   Y%=20*I%
	defb 000h	;85a7
l2120_fin:
; Entran por la izquierda, de ocho en ocho puntos
l2130:
	defw l2130_fin,2130		;85a8   2130
	defb 082h,020h,058h,025h,0efh,0f2h,00fh,040h,020h,0d9h,020h,058h,046h,025h,020h,0dch,020h,019h	;85ac   FOR X%=-64 TO XF% STEP 8
	defb 000h	;85be
l2130_fin:
; Los trozos que aun no han entrado no se ponen
l2140:
	defw l2140_fin,2140		;85bf   2140
	defb 08bh,020h,058h,025h,0f1h,00fh,030h,0f0h,011h,020h,0dah	;85c3   IF X%+48<0 THEN
	defb 020h,00dh,051h,086h	;85ce    2200
	defb 000h	;85d2
l2140_fin:
; Los trozos que aun no han entrado no se ponen
l2150:
	defw l2150_fin,2150		;85d3   2150
	defb 08bh,020h,058h,025h,0f1h,00fh,020h,0f0h,011h,020h,0dah	;85d7   IF X%+32<0 THEN
	defb 020h,00dh,032h,086h	;85e2    2190
	defb 000h	;85e6
l2150_fin:
; Los trozos que aun no han entrado no se ponen
l2160:
	defw l2160_fin,2160		;85e7   2160
	defb 08bh,020h,058h,025h,0f1h,00fh,010h,0f0h,011h,020h,0dah	;85eb   IF X%+16<0 THEN
	defb 020h,00dh,013h,086h	;85f6    2180
	defb 000h	;85fa
l2160_fin:
; El trozo "3D", siempre negro
l2170:
	defw l2170_fin,2170		;85fb   2170
	defb 0b3h,020h,0c7h,020h,053h,050h,025h,02ch,028h,058h,025h,02ch,059h,025h,029h,02ch,012h,02ch,00fh,00bh	;85ff   PUT SPRITE SP%,(X%,Y%),1,11
	defb 000h	;8613
l2170_fin:
; "TE", "NN" e "IS", del color del rotulo
l2180:
	defw l2180_fin,2180		;8614   2180
	defb 0b3h,020h,0c7h,020h,053h,050h,025h,0f1h,012h,02ch,028h,058h,025h,0f1h,00fh,010h,02ch,059h,025h,029h,02ch,043h,025h,02ch	;8618   PUT SPRITE SP%+1,(X%+16,Y%),C%,12
	defb 00fh,00ch	;8630
	defb 000h	;8632
l2180_fin:
; "TE", "NN" e "IS", del color del rotulo
l2190:
	defw l2190_fin,2190		;8633   2190
	defb 0b3h,020h,0c7h,020h,053h,050h,025h,0f1h,013h,02ch,028h,058h,025h,0f1h,00fh,020h,02ch,059h,025h,029h,02ch,043h,025h,02ch	;8637   PUT SPRITE SP%+2,(X%+32,Y%),C%,13
	defb 00fh,00dh	;864f
	defb 000h	;8651
l2190_fin:
; "TE", "NN" e "IS", del color del rotulo
l2200:
	defw l2200_fin,2200		;8652   2200
	defb 0b3h,020h,0c7h,020h,053h,050h,025h,0f1h,014h,02ch,028h,058h,025h,0f1h,00fh,030h,02ch,059h,025h,029h,02ch,043h,025h,02ch	;8656   PUT SPRITE SP%+3,(X%+48,Y%),C%,14
	defb 00fh,00eh	;866e
	defb 000h	;8670
l2200_fin:
; Otro paso
l2210:
	defw l2210_fin,2210		;8671   2210
	defb 083h,020h,058h,025h	;8675   NEXT X%
	defb 000h	;8679
l2210_fin:
; Una raya debajo
l2220:
	defw l2220_fin,2220		;867a   2220
	defb 0afh,028h,058h,046h,025h,02ch,059h,025h,0f1h,00fh,011h,029h,0f2h,028h,058h,046h,025h,0f1h,00fh,03fh,02ch,059h,025h,0f1h	;867e   LINE(XF%,Y%+17)-(XF%+63,Y%+17),1
	defb 00fh,011h,029h,02ch,012h	;8696
	defb 000h	;869b
l2220_fin:
; El rotulo siguiente
l2230:
	defw l2230_fin,2230		;869c   2230
	defb 083h,020h,049h,025h	;86a0   NEXT I%
	defb 000h	;86a4
l2230_fin:
; Separacion
l2240:
	defw l2240_fin,2240		;86a5   2240
	defb 03ah,08fh,0e6h	;86a9   '
	defb 000h	;86ac
l2240_fin:
; Letras azules
l2250:
	defw l2250_fin,2250		;86ad   2250
	defb 0bdh,020h,015h	;86b1   COLOR 4
	defb 000h	;86b4
l2250_fin:
; El jugador cruza de izquierda a derecha y va dejando el letrero de ASCII
l2260:
	defw l2260_fin,2260		;86b5   2260
	defb 058h,049h,025h,0efh,011h,03ah	;86b9   XI%=0:
	defb 058h,04ch,025h,0efh,00fh,0f0h,03ah	;86bf   XL%=240:
	defb 04dh,044h,025h,0efh,011h,03ah	;86c6   MD%=0:
	defb 08dh,020h,00dh,0b8h,08fh	;86cc   GOSUB 4100
	defb 000h	;86d1
l2260_fin:
; Letras negras
l2270:
	defw l2270_fin,2270		;86d2   2270
	defb 0bdh,020h,012h	;86d6   COLOR 1
	defb 000h	;86d9
l2270_fin:
; Vuelve hasta la mitad y borra lo que pisa
l2280:
	defw l2280_fin,2280		;86da   2280
	defb 058h,049h,025h,0efh,00fh,0f0h,03ah	;86de   XI%=240:
	defb 058h,04ch,025h,0efh,00fh,096h,03ah	;86e5   XL%=150:
	defb 04dh,044h,025h,0efh,012h,03ah	;86ec   MD%=1:
	defb 08dh,020h,00dh,0b8h,08fh	;86f2   GOSUB 4100
	defb 000h	;86f7
l2280_fin:
; Se para
l2290:
	defw l2290_fin,2290		;86f8   2290
	defb 0b3h,020h,0c7h,020h,00fh,01eh,02ch,028h,00fh,096h,02ch,00fh,0a0h,029h,02ch,012h,02ch,012h	;86fc   PUT SPRITE 30,(150,160),1,1
	defb 000h	;870e
l2290_fin:
; La pelota grande cae por la derecha, en parabola
l2300:
	defw l2300_fin,2300		;870f   2300
	defb 054h,049h,025h,0efh,011h,03ah	;8713   TI%=0:
	defb 054h,04ch,025h,0efh,0f2h,00fh,050h,03ah	;8719   TL%=-80:
	defb 058h,025h,0efh,01ch,000h,001h,03ah	;8721   X%=256:
	defb 053h,050h,025h,0efh,011h,03ah	;8728   SP%=0:
	defb 08dh,020h,00dh,054h,08fh	;872e   GOSUB 4040
	defb 000h	;8733
l2300_fin:
; y bota otra vez hasta llegar a el
l2310:
	defw l2310_fin,2310		;8734   2310
	defb 054h,049h,025h,0efh,00fh,050h,03ah	;8738   TI%=80:
	defb 054h,04ch,025h,0efh,00fh,046h,03ah	;873f   TL%=70:
	defb 058h,025h,0efh,00fh,05fh,03ah	;8746   X%=95:
	defb 08dh,020h,00dh,054h,08fh	;874c   GOSUB 4040
	defb 000h	;8751
l2310_fin:
; Echa el brazo atras
l2320:
	defw l2320_fin,2320		;8752   2320
	defb 0b3h,020h,0c7h,020h,00fh,01eh,02ch,028h,00fh,096h,02ch,00fh,0a0h,029h,02ch,012h,02ch,015h	;8756   PUT SPRITE 30,(150,160),1,4
	defb 000h	;8768
l2320_fin:
; Un instante
l2330:
	defw l2330_fin,2330		;8769   2330
	defb 082h,020h,057h,025h,0efh,012h,020h,0d9h,020h,00fh,00ah,03ah	;876d   FOR W%=1 TO 10:
	defb 083h,020h,057h,025h	;8779   NEXT W%
	defb 000h	;877d
l2330_fin:
; y le da
l2340:
	defw l2340_fin,2340		;877e   2340
	defb 0b3h,020h,0c7h,020h,00fh,01eh,02ch,028h,00fh,096h,02ch,00fh,0a0h,029h,02ch,012h,02ch,016h	;8782   PUT SPRITE 30,(150,160),1,5
	defb 000h	;8794
l2340_fin:
; La pelota sale disparada a la derecha
l2350:
	defw l2350_fin,2350		;8795   2350
	defb 082h,020h,054h,025h,0efh,00fh,09dh,020h,0d9h,020h,00fh,0f8h	;8799   FOR T%=157 TO 248
	defb 000h	;87a5
l2350_fin:
; La pelota sale disparada a la derecha
l2360:
	defw l2360_fin,2360		;87a6   2360
	defb 0b3h,020h,0c7h,020h,00fh,01fh,02ch,028h,054h,025h,02ch,00fh,0a6h,029h,02ch,00fh,00fh,02ch,011h	;87aa   PUT SPRITE 31,(T%,166),15,0
	defb 000h	;87bd
l2360_fin:
; La pelota sale disparada a la derecha
l2370:
	defw l2370_fin,2370		;87be   2370
	defb 083h,020h,054h,025h	;87c2   NEXT T%
	defb 000h	;87c6
l2370_fin:
; El jugador se va por la izquierda, borrando el resto
l2380:
	defw l2380_fin,2380		;87c7   2380
	defb 058h,049h,025h,0efh,00fh,096h,03ah	;87cb   XI%=150:
	defb 058h,04ch,025h,0efh,011h,03ah	;87d2   XL%=0:
	defb 04dh,044h,025h,0efh,012h,03ah	;87d8   MD%=1:
	defb 08dh,020h,00dh,0b8h,08fh	;87de   GOSUB 4100
	defb 000h	;87e3
l2380_fin:
; y desaparece
l2390:
	defw l2390_fin,2390		;87e4   2390
	defb 0b3h,020h,0c7h,020h,00fh,01eh,02ch,028h,011h,02ch,00fh,0d1h,029h	;87e8   PUT SPRITE 30,(0,209)
	defb 000h	;87f5
l2390_fin:
; Otra pelota, negra, cruza la pantalla a botes
l2400:
	defw l2400_fin,2400		;87f6   2400
	defb 054h,049h,025h,0efh,011h,03ah	;87fa   TI%=0:
	defb 054h,04ch,025h,0efh,0f2h,00fh,050h,03ah	;8800   TL%=-80:
	defb 058h,025h,0efh,01ch,000h,001h,03ah	;8808   X%=256:
	defb 053h,050h,025h,0efh,00fh,00fh,03ah	;880f   SP%=15:
	defb 08dh,020h,00dh,054h,08fh	;8816   GOSUB 4040
	defb 000h	;881b
l2400_fin:
; Otra pelota, negra, cruza la pantalla a botes
l2410:
	defw l2410_fin,2410		;881c   2410
	defb 054h,049h,025h,0efh,00fh,050h,03ah	;8820   TI%=80:
	defb 058h,025h,0efh,00fh,060h,03ah	;8827   X%=96:
	defb 08dh,020h,00dh,054h,08fh	;882d   GOSUB 4040
	defb 000h	;8832
l2410_fin:
; Otra pelota, negra, cruza la pantalla a botes
l2420:
	defw l2420_fin,2420		;8833   2420
	defb 054h,04ch,025h,0efh,00fh,032h,03ah	;8837   TL%=50:
	defb 058h,025h,0efh,0f2h,00fh,040h,03ah	;883e   X%=-64:
	defb 08dh,020h,00dh,054h,08fh	;8845   GOSUB 4040
	defb 000h	;884a
l2420_fin:
; y desaparece
l2430:
	defw l2430_fin,2430		;884b   2430
	defb 0b3h,020h,0c7h,020h,00fh,01fh,02ch,028h,011h,02ch,00fh,0d1h,029h	;884f   PUT SPRITE 31,(0,209)
	defb 000h	;885c
l2430_fin:

; ===== ELEGIR LA PARTIDA =====
; Letrero del autor: elegir el modo de juego
l3000:
	defw l3000_fin,3000		;885d   3000
	defb 03ah,08fh,0e6h	;8861   '
	defb 000h	;8864
l3000_fin:
; Letrero del autor: elegir el modo de juego
l3010:
	defw l3010_fin,3010		;8865   3010
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;8869   '********************
	defb 000h	;8880
l3010_fin:
; Letrero del autor: elegir el modo de juego
l3020:
	defw l3020_fin,3020		;8881   3020
	defb 03ah,08fh,0e6h,02ah,020h,053h,065h,06ch,065h,063h,074h,020h,067h,061h,06dh,065h,020h,06dh,06fh,064h,065h,020h,02ah	;8885   '* Select game mode *
	defb 000h	;889c
l3020_fin:
; Letrero del autor: elegir el modo de juego
l3030:
	defw l3030_fin,3030		;889d   3030
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;88a1   '********************
	defb 000h	;88b8
l3030_fin:
; Sin efecto: quita la trampa de ON STOP, que nadie ha puesto. CTRL+STOP tampoco para el programa: el BASIC lo anula solo cuando corre desde un cartucho
l3040:
	defw l3040_fin,3040		;88b9   3040
	defb 090h,020h,0ebh	;88bd   STOP OFF
	defb 000h	;88c0
l3040_fin:
; Fuera el jugador y la pelota
l3050:
	defw l3050_fin,3050		;88c1   3050
	defb 0b3h,020h,0c7h,020h,00fh,01eh,02ch,028h,00fh,0d1h,02ch,011h,029h	;88c5   PUT SPRITE 30,(209,0)
	defb 000h	;88d2
l3050_fin:
; Fuera el jugador y la pelota
l3060:
	defw l3060_fin,3060		;88d3   3060
	defb 0b3h,020h,0c7h,020h,00fh,01fh,02ch,028h,00fh,0d1h,02ch,011h,029h	;88d7   PUT SPRITE 31,(209,0)
	defb 000h	;88e4
l3060_fin:
; Limpia la parte de abajo
l3070:
	defw l3070_fin,3070		;88e5   3070
	defb 0afh,028h,011h,02ch,00fh,08ch,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,00fh,00bh,02ch,042h,046h	;88e9   LINE(0,140)-(255,191),11,BF
	defb 000h	;88fe
l3070_fin:
; Una musiquilla
l3080:
	defw l3080_fin,3080		;88ff   3080
	defb 08dh,020h,00dh,039h,096h	;8903   GOSUB 4920
	defb 000h	;8908
l3080_fin:
; "Elige el modo de juego"
l3090:
	defw l3090_fin,3090		;8909   3090
	defb 0c2h,028h,016h,02ch,00fh,094h,029h,02ch,00fh,00bh	;890d   PSET(5,148),11
	defb 000h	;8917
l3090_fin:
; "Elige el modo de juego"
l3100:
	defw l3100_fin,3100		;8918   3100
	defb 0bdh,020h,00fh,00ch,03ah	;891c   COLOR 12:
	defb 091h,020h,023h,012h,02ch,022h,0cch,0dfh,0dah,0b2h,0d4h,0b0h,020h,0d3h,0b0h,0c4h,0deh,020h,086h,020h,09ch,0e3h,092h,020h	;8921   PRINT #1,"フ゜レイヤー モート゛ を してい して くた゛さい。";
	defb 09ch,0e3h,020h,098h,0e0h,0deh,09bh,092h,0a1h,022h,03bh	;8939
	defb 000h	;8944
l3100_fin:
; [1] Individuales: el MSX contra una persona
l3110:
	defw l3110_fin,3110		;8945   3110
	defb 0c2h,028h,00fh,014h,02ch,00fh,0a0h,029h,02ch,00fh,00bh	;8949   PSET(20,160),11
	defb 000h	;8954
l3110_fin:
; [1] Individuales: el MSX contra una persona
l3120:
	defw l3120_fin,3120		;8955   3120
	defb 0bdh,020h,012h,03ah	;8959   COLOR 1:
	defb 091h,020h,023h,012h,02ch,022h,05bh,031h,05dh,022h,03bh	;895d   PRINT #1,"[1]";
	defb 000h	;8968
l3120_fin:
; [1] Individuales: el MSX contra una persona
l3130:
	defw l3130_fin,3130		;8969   3130
	defb 0bdh,020h,017h,03ah	;896d   COLOR 6:
	defb 091h,020h,023h,012h,02ch,022h,020h,0bch,0ddh,0b8h,0deh,0d9h,0bdh,03ah,020h,022h,03bh	;8971   PRINT #1," シンク゛ルス: ";
	defb 000h	;8982
l3130_fin:
; [1] Individuales: el MSX contra una persona
l3140:
	defw l3140_fin,3140		;8983   3140
	defb 0bdh,020h,012h,03ah	;8987   COLOR 1:
	defb 091h,020h,023h,012h,02ch,022h,04dh,053h,058h,020h,056h,053h,020h,0e6h,0fdh,099h,0deh,0fdh,022h,03bh	;898b   PRINT #1,"MSX VS にんけ゛ん";
	defb 000h	;899f
l3140_fin:
; [2] Individuales: persona contra persona
l3150:
	defw l3150_fin,3150		;89a0   3150
	defb 0c2h,028h,00fh,014h,02ch,00fh,0a8h,029h,02ch,00fh,00bh	;89a4   PSET(20,168),11
	defb 000h	;89af
l3150_fin:
; [2] Individuales: persona contra persona
l3160:
	defw l3160_fin,3160		;89b0   3160
	defb 091h,020h,023h,012h,02ch,022h,05bh,032h,05dh,022h,03bh	;89b4   PRINT #1,"[2]";
	defb 000h	;89bf
l3160_fin:
; [2] Individuales: persona contra persona
l3170:
	defw l3170_fin,3170		;89c0   3170
	defb 0bdh,020h,017h,03ah	;89c4   COLOR 6:
	defb 091h,020h,023h,012h,02ch,022h,020h,0bch,0ddh,0b8h,0deh,0d9h,0bdh,03ah,020h,022h,03bh	;89c8   PRINT #1," シンク゛ルス: ";
	defb 000h	;89d9
l3170_fin:
; [2] Individuales: persona contra persona
l3180:
	defw l3180_fin,3180		;89da   3180
	defb 0bdh,020h,012h,03ah	;89de   COLOR 1:
	defb 091h,020h,023h,012h,02ch,022h,0e6h,0fdh,099h,0deh,0fdh,020h,056h,053h,020h,0e6h,0fdh,099h,0deh,0fdh,022h,03bh	;89e2   PRINT #1,"にんけ゛ん VS にんけ゛ん";
	defb 000h	;89f8
l3180_fin:
; [3] Dobles: personas en parejas
l3190:
	defw l3190_fin,3190		;89f9   3190
	defb 0c2h,028h,00fh,014h,02ch,00fh,0b0h,029h,02ch,00fh,00bh	;89fd   PSET(20,176),11
	defb 000h	;8a08
l3190_fin:
; [3] Dobles: personas en parejas
l3200:
	defw l3200_fin,3200		;8a09   3200
	defb 091h,020h,023h,012h,02ch,022h,05bh,033h,05dh,022h,03bh	;8a0d   PRINT #1,"[3]";
	defb 000h	;8a18
l3200_fin:
; [3] Dobles: personas en parejas
l3210:
	defw l3210_fin,3210		;8a19   3210
	defb 0bdh,020h,017h,03ah	;8a1d   COLOR 6:
	defb 091h,020h,023h,012h,02ch,022h,020h,0c0h,0deh,0cch,0deh,0d9h,0bdh,03ah,020h,022h,03bh	;8a21   PRINT #1," タ゛フ゛ルス: ";
	defb 000h	;8a32
l3210_fin:
; [3] Dobles: personas en parejas
l3220:
	defw l3220_fin,3220		;8a33   3220
	defb 0bdh,020h,012h,03ah	;8a37   COLOR 1:
	defb 091h,020h,023h,012h,02ch,022h,0e6h,0fdh,099h,0deh,0fdh,020h,0ech,0e0h,0f8h,020h,0e4h,0deh,093h,09ch,022h,03bh	;8a3b   PRINT #1,"にんけ゛ん ふたり と゛うし";
	defb 000h	;8a51
l3220_fin:
; Separacion
l3230:
	defw l3230_fin,3230		;8a52   3230
	defb 03ah,08fh,0e6h	;8a56   '
	defb 000h	;8a59
l3230_fin:
; De entrada, el 2. Y apunta la hora
l3240:
	defw l3240_fin,3240		;8a5a   3240
	defb 050h,04dh,025h,0efh,013h,03ah	;8a5e   PM%=2:
	defb 049h,054h,0efh,0cbh	;8a64   IT=TIME
	defb 000h	;8a68
l3240_fin:
; La flecha
l3250:
	defw l3250_fin,3250		;8a69   3250
	defb 0b3h,020h,0c7h,020h,00fh,01fh,02ch,028h,00fh,00ah,02ch,00fh,098h,0f1h,019h,0f3h,050h,04dh,025h,029h,02ch,015h,02ch,00fh	;8a6d   PUT SPRITE 31,(10,152+8*PM%),4,17
	defb 011h	;8a85
	defb 000h	;8a86
l3250_fin:
; Mas de ocho segundos sin tocar nada: la demostracion
l3260:
	defw l3260_fin,3260		;8a87   3260
	defb 08bh,020h,0cbh,0f2h,049h,054h,0eeh,01ch,0f4h,001h,020h,0dah	;8a8b   IF TIME-IT>500 THEN
	defb 020h,00dh,0c7h,08eh	;8a97    3760
	defb 000h	;8a9b
l3260_fin:
; El boton: elegido
l3270:
	defw l3270_fin,3270		;8a9c   3270
	defb 08dh,020h,00dh,06bh,095h,03ah	;8aa0   GOSUB 4800:
	defb 08bh,020h,054h,050h,025h,020h,0dah	;8aa6   IF TP% THEN
	defb 020h,00dh,040h,08bh	;8aad    3340
	defb 000h	;8ab1
l3270_fin:
; Si no se mueve nada, a mirar otra vez
l3280:
	defw l3280_fin,3280		;8ab2   3280
	defb 08dh,020h,00dh,0d0h,095h,03ah	;8ab6   GOSUB 4860:
	defb 08bh,020h,044h,052h,025h,0efh,011h,020h,0dah	;8abc   IF DR%=0 THEN
	defb 020h,00dh,086h,08ah	;8ac5    3260
	defb 000h	;8ac9
l3280_fin:
; Una espera
l3290:
	defw l3290_fin,3290		;8aca   3290
	defb 082h,020h,057h,025h,0efh,012h,020h,0d9h,020h,00fh,064h,03ah	;8ace   FOR W%=1 TO 100:
	defb 083h,020h,057h,025h	;8ada   NEXT W%
	defb 000h	;8ade
l3290_fin:
; Arriba, sin pasar del 1
l3300:
	defw l3300_fin,3300		;8adf   3300
	defb 08bh,020h,044h,052h,025h,0efh,012h,020h,0dah	;8ae3   IF DR%=1 THEN
	defb 020h,050h,04dh,025h,0efh,050h,04dh,025h,0f2h,012h,03ah	;8aec    PM%=PM%-1:
	defb 08bh,020h,050h,04dh,025h,0f0h,012h,020h,0dah	;8af7   IF PM%<1 THEN
	defb 020h,050h,04dh,025h,0efh,012h	;8b00    PM%=1
	defb 000h	;8b06
l3300_fin:
; Abajo, sin pasar del 3
l3310:
	defw l3310_fin,3310		;8b07   3310
	defb 08bh,020h,044h,052h,025h,0efh,016h,020h,0dah	;8b0b   IF DR%=5 THEN
	defb 020h,050h,04dh,025h,0efh,050h,04dh,025h,0f1h,012h,03ah	;8b14    PM%=PM%+1:
	defb 08bh,020h,050h,04dh,025h,0eeh,014h,020h,0dah	;8b1f   IF PM%>3 THEN
	defb 020h,050h,04dh,025h,0efh,014h	;8b28    PM%=3
	defb 000h	;8b2e
l3310_fin:
; Otra vez la flecha. La hora se queda: los ocho segundos cuentan desde el principio, se mueva o no
l3320:
	defw l3320_fin,3320		;8b2f   3320
	defb 089h,020h,00dh,068h,08ah	;8b33   GOTO 3250
	defb 000h	;8b38
l3320_fin:
; Separacion
l3330:
	defw l3330_fin,3330		;8b39   3330
	defb 03ah,08fh,0e6h	;8b3d   '
	defb 000h	;8b40
l3330_fin:
; Una nota, y el modo se lo pasa al codigo maquina
l3340:
	defw l3340_fin,3340		;8b41   3340
	defb 0c1h,022h,04ch,033h,032h,04fh,035h,043h,022h,03ah	;8b45   PLAY"L32O5C":
	defb 098h,020h,00ch,000h,0efh,02ch,050h,04dh,025h	;8b4f   POKE &HEF00,PM%
	defb 000h	;8b58
l3340_fin:
; Quita la flecha
l3350:
	defw l3350_fin,3350		;8b59   3350
	defb 0b3h,020h,0c7h,020h,00fh,01fh,02ch,028h,00fh,0d1h,02ch,011h,029h	;8b5d   PUT SPRITE 31,(209,0)
	defb 000h	;8b6a
l3350_fin:
; Limpia la parte de abajo
l3360:
	defw l3360_fin,3360		;8b6b   3360
	defb 0afh,028h,011h,02ch,00fh,08ch,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,00fh,00bh,02ch,042h,046h	;8b6f   LINE(0,140)-(255,191),11,BF
	defb 000h	;8b84
l3360_fin:
; La otra musiquilla
l3370:
	defw l3370_fin,3370		;8b85   3370
	defb 08dh,020h,00dh,089h,096h	;8b89   GOSUB 4960
	defb 000h	;8b8e
l3370_fin:
; "Elige el joystick"
l3380:
	defw l3380_fin,3380		;8b8f   3380
	defb 0c2h,028h,013h,02ch,00fh,08ch,029h,02ch,00fh,00bh,03ah	;8b93   PSET(2,140),11:
	defb 0bdh,020h,012h	;8b9e   COLOR 1
	defb 000h	;8ba1
l3380_fin:
; "Elige el joystick"
l3390:
	defw l3390_fin,3390		;8ba2   3390
	defb 091h,020h,023h,012h,02ch,022h,0bch,0deh,0aeh,0b2h,0bdh,0c3h,0a8h,0afh,0b8h,020h,086h,020h,094h,0f7h,0fdh,0e3h,0deh,020h	;8ba6   PRINT #1,"シ゛ョイスティック を えらんて゛ くた゛さい。";
	defb 098h,0e0h,0deh,09bh,092h,0a1h,022h,03bh	;8bbe
	defb 000h	;8bc6
l3390_fin:
; Una persona, dos o cuatro
l3400:
	defw l3400_fin,3400		;8bc7   3400
	defb 095h,020h,050h,04dh,025h,020h,08dh,020h,00dh,041h,091h,02ch,00dh,0b8h,091h,02ch,00dh,09eh,092h	;8bcb   ON PM% GOSUB 4330,4370,4470
	defb 000h	;8bde
l3400_fin:
; Una espera
l3410:
	defw l3410_fin,3410		;8bdf   3410
	defb 082h,020h,057h,025h,0efh,012h,020h,0d9h,020h,01ch,0f4h,001h,03ah	;8be3   FOR W%=1 TO 500:
	defb 083h,020h,057h,025h	;8bf0   NEXT W%
	defb 000h	;8bf4
l3410_fin:
; Separacion
l3420:
	defw l3420_fin,3420		;8bf5   3420
	defb 03ah,08fh,0e6h	;8bf9   '
	defb 000h	;8bfc
l3420_fin:

; ===== ELEGIR LA VELOCIDAD =====
; Limpia la parte de abajo
l3430:
	defw l3430_fin,3430		;8bfd   3430
	defb 0afh,028h,011h,02ch,00fh,08ch,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,00fh,00bh,02ch,042h,046h	;8c01   LINE(0,140)-(255,191),11,BF
	defb 000h	;8c16
l3430_fin:
; Una musiquilla
l3440:
	defw l3440_fin,3440		;8c17   3440
	defb 08dh,020h,00dh,039h,096h	;8c1b   GOSUB 4920
	defb 000h	;8c20
l3440_fin:
; "Elige la velocidad de la pelota"
l3450:
	defw l3450_fin,3450		;8c21   3450
	defb 0c2h,028h,016h,02ch,00fh,08ch,029h,02ch,00fh,00bh	;8c25   PSET(5,140),11
	defb 000h	;8c2f
l3450_fin:
; "Elige la velocidad de la pelota"
l3460:
	defw l3460_fin,3460		;8c30   3460
	defb 091h,020h,023h,012h,02ch,022h,0ceh,0deh,0b0h,0d9h,020h,0e9h,020h,0bdh,0cbh,0dfh,0b0h,0c4h,0deh,020h,086h,020h,094h,0f7h	;8c34   PRINT #1,"ホ゛ール の スヒ゜ート゛ を えらんて゛ くた゛さい。";
	defb 0fdh,0e3h,0deh,020h,098h,0e0h,0deh,09bh,092h,0a1h,022h,03bh	;8c4c
	defb 000h	;8c58
l3460_fin:
; "(lenta)" y "(rapida)"
l3470:
	defw l3470_fin,3470		;8c59   3470
	defb 0c2h,028h,015h,02ch,00fh,098h,029h,02ch,00fh,00bh	;8c5d   PSET(4,152),11
	defb 000h	;8c67
l3470_fin:
; "(lenta)" y "(rapida)"
l3480:
	defw l3480_fin,3480		;8c68   3480
	defb 091h,020h,023h,012h,02ch,022h,028h,095h,09fh,092h,029h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	;8c6c   PRINT #1,"(おそい)                    (はやい)";
	defb 020h,020h,020h,020h,020h,020h,020h,028h,0eah,0f4h,092h,029h,022h,03bh	;8c84
	defb 000h	;8c92
l3480_fin:
; La regla, del 1 al 6
l3490:
	defw l3490_fin,3490		;8c93   3490
	defb 0c2h,028h,00fh,014h,02ch,00fh,0a0h,029h,02ch,00fh,00bh	;8c97   PSET(20,160),11
	defb 000h	;8ca2
l3490_fin:
; La regla, del 1 al 6
l3500:
	defw l3500_fin,3500		;8ca3   3500
	defb 091h,020h,023h,012h,02ch,022h,031h,020h,020h,020h,020h,032h,020h,020h,020h,020h,033h,020h,020h,020h,020h,034h,020h,020h	;8ca7   PRINT #1,"1    2    3    4    5    6";
	defb 020h,020h,035h,020h,020h,020h,020h,036h,022h,03bh	;8cbf
	defb 000h	;8cc9
l3500_fin:
; La regla, del 1 al 6
l3510:
	defw l3510_fin,3510		;8cca   3510
	defb 0c2h,028h,00fh,014h,02ch,00fh,0a8h,029h,02ch,00fh,00bh	;8cce   PSET(20,168),11
	defb 000h	;8cd9
l3510_fin:
; La regla, del 1 al 6
l3520:
	defw l3520_fin,3520		;8cda   3520
	defb 091h,020h,023h,012h,02ch,022h,001h,054h,001h,057h,001h,057h,001h,057h,001h,057h,001h,055h,001h,057h,001h,057h,001h,057h	;8cde   PRINT #1,"├────┼────┼────┼────┼────┤";
	defb 001h,057h,001h,055h,001h,057h,001h,057h,001h,057h,001h,057h,001h,055h,001h,057h,001h,057h,001h,057h,001h,057h,001h,055h	;8cf6
	defb 001h,057h,001h,057h,001h,057h,001h,057h,001h,053h,022h,03bh	;8d0e
	defb 000h	;8d1a
l3520_fin:
; De entrada, 11 de 26
l3530:
	defw l3530_fin,3530		;8d1b   3530
	defb 044h,046h,025h,0efh,00fh,00bh	;8d1f   DF%=11
	defb 000h	;8d25
l3530_fin:
; La barra que lo ensena
l3540:
	defw l3540_fin,3540		;8d26   3540
	defb 0afh,028h,00fh,014h,02ch,00fh,0b0h,029h,0f2h,028h,00fh,06bh,02ch,00fh,0b7h,029h,02ch,015h,02ch,042h,046h	;8d2a   LINE(20,176)-(107,183),4,BF
	defb 000h	;8d3f
l3540_fin:
; Separacion
l3550:
	defw l3550_fin,3550		;8d40   3550
	defb 03ah,08fh,0e6h	;8d44   '
	defb 000h	;8d47
l3550_fin:
; Una espera
l3560:
	defw l3560_fin,3560		;8d48   3560
	defb 082h,020h,057h,025h,0efh,012h,020h,0d9h,020h,00fh,032h,03ah	;8d4c   FOR W%=1 TO 50:
	defb 083h,020h,057h,025h	;8d58   NEXT W%
	defb 000h	;8d5c
l3560_fin:
; El boton: elegida
l3570:
	defw l3570_fin,3570		;8d5d   3570
	defb 08dh,020h,00dh,06bh,095h,03ah	;8d61   GOSUB 4800:
	defb 08bh,020h,054h,050h,025h,020h,0dah	;8d67   IF TP% THEN
	defb 020h,00dh,092h,08eh	;8d6e    3730
	defb 000h	;8d72
l3570_fin:
; Si no se mueve nada, a mirar otra vez
l3580:
	defw l3580_fin,3580		;8d73   3580
	defb 08dh,020h,00dh,0d0h,095h,03ah	;8d77   GOSUB 4860:
	defb 08bh,020h,044h,052h,025h,0efh,011h,020h,0dah	;8d7d   IF DR%=0 THEN
	defb 020h,00dh,047h,08dh	;8d86    3560
	defb 000h	;8d8a
l3580_fin:
; Izquierda o derecha
l3590:
	defw l3590_fin,3590		;8d8b   3590
	defb 08bh,020h,044h,052h,025h,0efh,018h,020h,0dah	;8d8f   IF DR%=7 THEN
	defb 020h,00dh,0c0h,08dh	;8d98    3630
	defb 000h	;8d9c
l3590_fin:
; Izquierda o derecha
l3600:
	defw l3600_fin,3600		;8d9d   3600
	defb 08bh,020h,044h,052h,025h,0efh,014h,020h,0dah	;8da1   IF DR%=3 THEN
	defb 020h,00dh,029h,08eh	;8daa    3680
	defb 000h	;8dae
l3600_fin:
; Arriba y abajo no hacen nada
l3610:
	defw l3610_fin,3610		;8daf   3610
	defb 089h,020h,00dh,047h,08dh	;8db3   GOTO 3560
	defb 000h	;8db8
l3610_fin:
; Separacion
l3620:
	defw l3620_fin,3620		;8db9   3620
	defb 03ah,08fh,0e6h	;8dbd   '
	defb 000h	;8dc0
l3620_fin:
; De 1 no baja
l3630:
	defw l3630_fin,3630		;8dc1   3630
	defb 08bh,020h,044h,046h,025h,0efh,012h,020h,0dah	;8dc5   IF DF%=1 THEN
	defb 020h,00dh,047h,08dh	;8dce    3560
	defb 000h	;8dd2
l3630_fin:
; Quita un cuadro de la barra
l3640:
	defw l3640_fin,3640		;8dd3   3640
	defb 044h,046h,025h,0efh,044h,046h,025h,0f2h,012h,03ah	;8dd7   DF%=DF%-1:
	defb 058h,030h,025h,0efh,00fh,014h,0f1h,019h,0f3h,044h,046h,025h,03ah	;8de1   X0%=20+8*DF%:
	defb 059h,030h,025h,0efh,00fh,0b0h	;8dee   Y0%=176
	defb 000h	;8df4
l3640_fin:
; Quita un cuadro de la barra
l3650:
	defw l3650_fin,3650		;8df5   3650
	defb 0afh,028h,058h,030h,025h,02ch,059h,030h,025h,029h,0f2h,028h,058h,030h,025h,0f1h,018h,02ch,059h,030h,025h,0f1h,018h,029h	;8df9   LINE(X0%,Y0%)-(X0%+7,Y0%+7),11,BF
	defb 02ch,00fh,00bh,02ch,042h,046h	;8e11
	defb 000h	;8e17
l3650_fin:
; A mirar otra vez
l3660:
	defw l3660_fin,3660		;8e18   3660
	defb 089h,020h,00dh,047h,08dh	;8e1c   GOTO 3560
	defb 000h	;8e21
l3660_fin:
; Separacion
l3670:
	defw l3670_fin,3670		;8e22   3670
	defb 03ah,08fh,0e6h	;8e26   '
	defb 000h	;8e29
l3670_fin:
; De 26 no sube
l3680:
	defw l3680_fin,3680		;8e2a   3680
	defb 08bh,020h,044h,046h,025h,0efh,00fh,01ah,020h,0dah	;8e2e   IF DF%=26 THEN
	defb 020h,00dh,047h,08dh	;8e38    3560
	defb 000h	;8e3c
l3680_fin:
; Pone un cuadro mas
l3690:
	defw l3690_fin,3690		;8e3d   3690
	defb 044h,046h,025h,0efh,044h,046h,025h,0f1h,012h,03ah	;8e41   DF%=DF%+1:
	defb 058h,030h,025h,0efh,00fh,00ch,0f1h,019h,0f3h,044h,046h,025h,03ah	;8e4b   X0%=12+8*DF%:
	defb 059h,030h,025h,0efh,00fh,0b0h	;8e58   Y0%=176
	defb 000h	;8e5e
l3690_fin:
; Pone un cuadro mas
l3700:
	defw l3700_fin,3700		;8e5f   3700
	defb 0afh,028h,058h,030h,025h,02ch,059h,030h,025h,029h,0f2h,028h,058h,030h,025h,0f1h,018h,02ch,059h,030h,025h,0f1h,018h,029h	;8e63   LINE(X0%,Y0%)-(X0%+7,Y0%+7),4,BF
	defb 02ch,015h,02ch,042h,046h	;8e7b
	defb 000h	;8e80
l3700_fin:
; A mirar otra vez
l3710:
	defw l3710_fin,3710		;8e81   3710
	defb 089h,020h,00dh,047h,08dh	;8e85   GOTO 3560
	defb 000h	;8e8a
l3710_fin:
; Separacion
l3720:
	defw l3720_fin,3720		;8e8b   3720
	defb 03ah,08fh,0e6h	;8e8f   '
	defb 000h	;8e92
l3720_fin:
; La espera entre vueltas, para el codigo maquina: el byte bajo es 1 y el alto, 26 menos lo elegido. De 1 a 6.401 pasos de un bucle vacio
l3730:
	defw l3730_fin,3730		;8e93   3730
	defb 0c1h,022h,04ch,033h,032h,04fh,035h,043h,022h,03ah	;8e97   PLAY"L32O5C":
	defb 098h,020h,00ch,00fh,0efh,02ch,012h,03ah	;8ea1   POKE &HEF0F,1:
	defb 098h,020h,00ch,010h,0efh,02ch,00fh,01ah,0f2h,044h,046h,025h	;8ea9   POKE &HEF10,26-DF%
	defb 000h	;8eb5
l3730_fin:
; A jugar
l3740:
	defw l3740_fin,3740		;8eb6   3740
	defb 089h,020h,00dh,03bh,097h	;8eba   GOTO 5040
	defb 000h	;8ebf
l3740_fin:
; Separacion
l3750:
	defw l3750_fin,3750		;8ec0   3750
	defb 03ah,08fh,0e6h	;8ec4   '
	defb 000h	;8ec7
l3750_fin:
; La demostracion: modo 0
l3760:
	defw l3760_fin,3760		;8ec8   3760
	defb 050h,04dh,025h,0efh,011h,03ah	;8ecc   PM%=0:
	defb 098h,020h,00ch,000h,0efh,02ch,050h,04dh,025h	;8ed2   POKE &HEF00,PM%
	defb 000h	;8edb
l3760_fin:
; y a toda velocidad
l3770:
	defw l3770_fin,3770		;8edc   3770
	defb 044h,046h,025h,0efh,00fh,01ah,03ah	;8ee0   DF%=26:
	defb 089h,020h,00dh,092h,08eh	;8ee7   GOTO 3730
	defb 000h	;8eec
l3770_fin:

; ===== LAS SUBRUTINAS =====
; Letrero del autor: grupo de subrutinas
l4000:
	defw l4000_fin,4000		;8eed   4000
	defb 03ah,08fh,0e6h	;8ef1   '
	defb 000h	;8ef4
l4000_fin:
; Letrero del autor: grupo de subrutinas
l4010:
	defw l4010_fin,4010		;8ef5   4010
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;8ef9   '************************
	defb 02ah,02ah,02ah	;8f11
	defb 000h	;8f14
l4010_fin:
; Letrero del autor: grupo de subrutinas
l4020:
	defw l4020_fin,4020		;8f15   4020
	defb 03ah,08fh,0e6h,02ah,020h,047h,072h,06fh,075h,070h,020h,06fh,066h,020h,073h,075h,062h,072h,06fh,075h,074h,069h,06eh,065h	;8f19   '* Group of subroutines *
	defb 073h,020h,02ah	;8f31
	defb 000h	;8f34
l4020_fin:
; Letrero del autor: grupo de subrutinas
l4030:
	defw l4030_fin,4030		;8f35   4030
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;8f39   '************************
	defb 02ah,02ah,02ah	;8f51
	defb 000h	;8f54
l4030_fin:

pelota_de_la_portada:
; La pelota grande hace una parabola: la altura es 20 menos T al cuadrado entre 320
l4040:
	defw l4040_fin,4040		;8f55   4040
	defb 082h,020h,054h,025h,0efh,054h,049h,025h,020h,0d9h,020h,054h,04ch,025h,020h,0dch,020h,0f2h,012h	;8f59   FOR T%=TI% TO TL% STEP -1
	defb 000h	;8f6c
l4040_fin:
; La pelota grande hace una parabola: la altura es 20 menos T al cuadrado entre 320
l4050:
	defw l4050_fin,4050		;8f6d   4050
	defb 059h,025h,0efh,0f2h,054h,025h,0f3h,054h,025h,0f4h,01ch,040h,001h,0f1h,00fh,014h	;8f71   Y%=-T%*T%/320+20
	defb 000h	;8f81
l4050_fin:
; La pelota grande hace una parabola: la altura es 20 menos T al cuadrado entre 320
l4060:
	defw l4060_fin,4060		;8f82   4060
	defb 0b3h,020h,0c7h,020h,00fh,01fh,02ch,028h,058h,025h,0f1h,054h,025h,02ch,00fh,0aah,0f2h,059h,025h,029h,02ch,00fh,00fh,02ch	;8f86   PUT SPRITE 31,(X%+T%,170-Y%),15,SP%
	defb 053h,050h,025h	;8f9e
	defb 000h	;8fa1
l4060_fin:
; La pelota grande hace una parabola: la altura es 20 menos T al cuadrado entre 320
l4070:
	defw l4070_fin,4070		;8fa2   4070
	defb 083h,020h,054h,025h	;8fa6   NEXT T%
	defb 000h	;8faa
l4070_fin:
; La pelota grande hace una parabola: la altura es 20 menos T al cuadrado entre 320
l4080:
	defw l4080_fin,4080		;8fab   4080
	defb 08eh	;8faf   RETURN
	defb 000h	;8fb0
l4080_fin:
; Separacion
l4090:
	defw l4090_fin,4090		;8fb1   4090
	defb 03ah,08fh,0e6h	;8fb5   '
	defb 000h	;8fb8
l4090_fin:

anda_por_la_portada:
; Hacia la derecha o hacia la izquierda, de cuatro en cuatro puntos
l4100:
	defw l4100_fin,4100		;8fb9   4100
	defb 08bh,020h,04dh,044h,025h,0efh,011h,020h,0dah	;8fbd   IF MD%=0 THEN
	defb 020h,053h,054h,025h,0efh,015h,020h	;8fc6    ST%=4 
	defb 03ah,0a1h,020h,053h,054h,025h,0efh,0f2h,015h	;8fcd   ELSE ST%=-4
	defb 000h	;8fd6
l4100_fin:
; De donde a donde
l4110:
	defw l4110_fin,4110		;8fd7   4110
	defb 082h,020h,058h,025h,0efh,058h,049h,025h,020h,0d9h,020h,058h,04ch,025h,020h,0dch,020h,053h,054h,025h	;8fdb   FOR X%=XI% TO XL% STEP ST%
	defb 000h	;8fef
l4110_fin:
; Que dibujo: los de la derecha empiezan en el 6
l4120:
	defw l4120_fin,4120		;8ff0   4120
	defb 053h,050h,025h,0efh,052h,046h,025h,028h,028h,058h,025h,0fch,015h,029h,0fbh,015h,029h,0f1h,04dh,044h,025h,0f3h,016h	;8ff4   SP%=RF%((X%\4)MOD4)+MD%*5
	defb 000h	;900b
l4120_fin:
; El jugador
l4130:
	defw l4130_fin,4130		;900c   4130
	defb 0b3h,020h,0c7h,020h,00fh,01eh,02ch,028h,058h,025h,02ch,00fh,0a0h,029h,02ch,012h,02ch,053h,050h,025h	;9010   PUT SPRITE 30,(X%,160),1,SP%
	defb 000h	;9024
l4130_fin:
; Deja una letra o la borra
l4140:
	defw l4140_fin,4140		;9025   4140
	defb 095h,020h,04dh,044h,025h,0f1h,012h,020h,08dh,020h,00dh,051h,090h,02ch,00dh,09fh,090h	;9029   ON MD%+1 GOSUB 4180,4230
	defb 000h	;903a
l4140_fin:
; Hasta el final
l4150:
	defw l4150_fin,4150		;903b   4150
	defb 083h,020h,058h,025h	;903f   NEXT X%
	defb 000h	;9043
l4150_fin:
; Hasta el final
l4160:
	defw l4160_fin,4160		;9044   4160
	defb 08eh	;9048   RETURN
	defb 000h	;9049
l4160_fin:
; Separacion
l4170:
	defw l4170_fin,4170		;904a   4170
	defb 03ah,08fh,0e6h	;904e   '
	defb 000h	;9051
l4170_fin:

deja_una_letra:
; La letra que toca de TM$, detras de el
l4180:
	defw l4180_fin,4180		;9052   4180
	defb 0c2h,028h,019h,0f3h,028h,058h,025h,0fch,019h,029h,02ch,00fh,0a0h,029h,02ch,00fh,00bh	;9056   PSET(8*(X%\8),160),11
	defb 000h	;9067
l4180_fin:
; La letra que toca de TM$, detras de el
l4190:
	defw l4190_fin,4190		;9068   4190
	defb 08bh,020h,058h,025h,0f0h,019h,020h,0dah	;906c   IF X%<8 THEN
	defb 020h,00dh,091h,090h	;9074    4210
	defb 000h	;9078
l4190_fin:
; La letra que toca de TM$, detras de el
l4200:
	defw l4200_fin,4200		;9079   4200
	defb 091h,020h,023h,012h,02ch,0ffh,083h,028h,054h,04dh,024h,02ch,058h,025h,0fch,019h,02ch,012h,029h,03bh	;907d   PRINT #1,MID$(TM$,X%\8,1);
	defb 000h	;9091
l4200_fin:
; La letra que toca de TM$, detras de el
l4210:
	defw l4210_fin,4210		;9092   4210
	defb 08eh	;9096   RETURN
	defb 000h	;9097
l4210_fin:
; Separacion
l4220:
	defw l4220_fin,4220		;9098   4220
	defb 03ah,08fh,0e6h	;909c   '
	defb 000h	;909f
l4220_fin:

borra_una_letra:
; Borra la casilla que pisa
l4230:
	defw l4230_fin,4230		;90a0   4230
	defb 058h,031h,025h,0efh,019h,0f3h,028h,058h,025h,0fch,019h,029h,03ah	;90a4   X1%=8*(X%\8):
	defb 058h,032h,025h,0efh,058h,031h,025h,0f1h,018h	;90b1   X2%=X1%+7
	defb 000h	;90ba
l4230_fin:
; Borra la casilla que pisa
l4240:
	defw l4240_fin,4240		;90bb   4240
	defb 0afh,028h,058h,031h,025h,02ch,00fh,0a0h,029h,0f2h,028h,058h,032h,025h,02ch,00fh,0a7h,029h,02ch,00fh,00bh,02ch,042h,046h	;90bf   LINE(X1%,160)-(X2%,167),11,BF
	defb 000h	;90d7
l4240_fin:
; Borra la casilla que pisa
l4250:
	defw l4250_fin,4250		;90d8   4250
	defb 08eh	;90dc   RETURN
	defb 000h	;90dd
l4250_fin:
; Separacion
l4260:
	defw l4260_fin,4260		;90de   4260
	defb 03ah,08fh,0e6h	;90e2   '
	defb 000h	;90e5
l4260_fin:

salta_la_portada:
; Ya no se miran los botones
l4270:
	defw l4270_fin,4270		;90e6   4270
	defb 0ffh,0a3h,028h,011h,029h,020h,0ebh,03ah	;90ea   STRIG(0) OFF:
	defb 0ffh,0a3h,028h,012h,029h,020h,0ebh,03ah	;90f2   STRIG(1) OFF:
	defb 0ffh,0a3h,028h,013h,029h,020h,0ebh	;90fa   STRIG(2) OFF
	defb 000h	;9101
l4270_fin:
; y a elegir la partida, sin volver a donde estaba
l4280:
	defw l4280_fin,4280		;9102   4280
	defb 08eh,020h,00dh,0b8h,088h	;9106   RETURN 3040
	defb 000h	;910b
l4280_fin:
; Separacion
l4290:
	defw l4290_fin,4290		;910c   4290
	defb 03ah,08fh,0e6h	;9110   '
	defb 000h	;9113
l4290_fin:

mando_de_uno:
; Teclas para todos. Aqui no se llega nunca: el modo 0 no pasa por la pregunta
l4300:
	defw l4300_fin,4300		;9114   4300
	defb 050h,030h,025h,0efh,011h,03ah	;9118   P0%=0:
	defb 050h,031h,025h,0efh,011h,03ah	;911e   P1%=0:
	defb 050h,032h,025h,0efh,011h,03ah	;9124   P2%=0:
	defb 050h,033h,025h,0efh,011h	;912a   P3%=0
	defb 000h	;912f
l4300_fin:
; Teclas para todos. Aqui no se llega nunca: el modo 0 no pasa por la pregunta
l4310:
	defw l4310_fin,4310		;9130   4310
	defb 089h,020h,00dh,0a5h,094h	;9134   GOTO 4670
	defb 000h	;9139
l4310_fin:
; Separacion
l4320:
	defw l4320_fin,4320		;913a   4320
	defb 03ah,08fh,0e6h	;913e   '
	defb 000h	;9141
l4320_fin:

pregunta_a_uno:
; Que mando ha tocado
l4330:
	defw l4330_fin,4330		;9142   4330
	defb 0c2h,028h,00fh,00ah,02ch,00fh,096h,029h,02ch,00fh,00bh,03ah	;9146   PSET(10,150),11:
	defb 08dh,020h,00dh,0ebh,094h,03ah	;9152   GOSUB 4730:
	defb 050h,031h,025h,0efh,050h,04eh,025h	;9158   P1%=PN%
	defb 000h	;915f
l4330_fin:
; "Tu juegas con..."
l4340:
	defw l4340_fin,4340		;9160   4340
	defb 0c1h,022h,04ch,033h,032h,04fh,035h,043h,022h,03ah	;9164   PLAY"L32O5C":
	defb 091h,020h,023h,012h,02ch,022h,091h,0e5h,0e0h,0eah,020h,022h,03bh,04bh,04eh,024h,028h,050h,031h,025h,029h,03bh,022h,020h	;916e   PRINT #1,"あなたは ";KN$(P1%);" て゛ ケ゛ーム します。";
	defb 0e3h,0deh,020h,0b9h,0deh,0b0h,0d1h,020h,09ch,0efh,09dh,0a1h,022h,03bh	;9186
	defb 000h	;9194
l4340_fin:
; El jugador 1, a la derecha: contra el MSX se juega siempre en ese lado
l4350:
	defw l4350_fin,4350		;9195   4350
	defb 050h,030h,025h,0efh,011h,03ah	;9199   P0%=0:
	defb 050h,032h,025h,0efh,011h,03ah	;919f   P2%=0:
	defb 050h,033h,025h,0efh,011h,03ah	;91a5   P3%=0:
	defb 089h,020h,00dh,0a5h,094h	;91ab   GOTO 4670
	defb 000h	;91b0
l4350_fin:
; Separacion
l4360:
	defw l4360_fin,4360		;91b1   4360
	defb 03ah,08fh,0e6h	;91b5   '
	defb 000h	;91b8
l4360_fin:

pregunta_a_dos:
; "Jugador de la izquierda:"
l4370:
	defw l4370_fin,4370		;91b9   4370
	defb 0c2h,028h,00fh,00ah,02ch,00fh,096h,029h,02ch,00fh,00bh	;91bd   PSET(10,150),11
	defb 000h	;91c8
l4370_fin:
; "Jugador de la izquierda:"
l4380:
	defw l4380_fin,4380		;91c9   4380
	defb 091h,020h,023h,012h,02ch,022h,0ebh,0e0h,0deh,0f8h,096h,0deh,0fch,020h,0cch,0dfh,0dah,0b2h,0d4h,0b0h,03ah,020h,022h,03bh	;91cd   PRINT #1,"ひた゛りか゛わ フ゜レイヤー: ";
	defb 000h	;91e5
l4380_fin:
; El mando que toque
l4390:
	defw l4390_fin,4390		;91e6   4390
	defb 08dh,020h,00dh,0ebh,094h,03ah	;91ea   GOSUB 4730:
	defb 050h,030h,025h,0efh,050h,04eh,025h	;91f0   P0%=PN%
	defb 000h	;91f7
l4390_fin:
; El mando que toque
l4400:
	defw l4400_fin,4400		;91f8   4400
	defb 0c1h,022h,04ch,033h,032h,04fh,035h,043h,022h,03ah	;91fc   PLAY"L32O5C":
	defb 091h,020h,023h,012h,02ch,04bh,04eh,024h,028h,050h,030h,025h,029h,03bh	;9206   PRINT #1,KN$(P0%);
	defb 000h	;9214
l4400_fin:
; "Jugador de la derecha:"
l4410:
	defw l4410_fin,4410		;9215   4410
	defb 0c2h,028h,00fh,00ah,02ch,00fh,09eh,029h,02ch,00fh,00bh	;9219   PSET(10,158),11
	defb 000h	;9224
l4410_fin:
; "Jugador de la derecha:"
l4420:
	defw l4420_fin,4420		;9225   4420
	defb 091h,020h,023h,012h,02ch,022h,020h,0f0h,097h,0deh,096h,0deh,0fch,020h,0cch,0dfh,0dah,0b2h,0d4h,0b0h,03ah,020h,022h,03bh	;9229   PRINT #1," みき゛か゛わ フ゜レイヤー: ";
	defb 000h	;9241
l4420_fin:
; Otro distinto: si es el mismo, espera
l4430:
	defw l4430_fin,4430		;9242   4430
	defb 08dh,020h,00dh,0ebh,094h,03ah	;9246   GOSUB 4730:
	defb 050h,031h,025h,0efh,050h,04eh,025h,03ah	;924c   P1%=PN%:
	defb 08bh,020h,050h,030h,025h,0efh,050h,031h,025h,020h,0dah	;9254   IF P0%=P1% THEN
	defb 020h,00dh,041h,092h	;925f    4430
	defb 000h	;9263
l4430_fin:
; y lo escribe
l4440:
	defw l4440_fin,4440		;9264   4440
	defb 0c1h,022h,04ch,033h,032h,04fh,035h,043h,022h,03ah	;9268   PLAY"L32O5C":
	defb 091h,020h,023h,012h,02ch,04bh,04eh,024h,028h,050h,031h,025h,029h,03bh	;9272   PRINT #1,KN$(P1%);
	defb 000h	;9280
l4440_fin:
; Hecho
l4450:
	defw l4450_fin,4450		;9281   4450
	defb 050h,032h,025h,0efh,011h,03ah	;9285   P2%=0:
	defb 050h,033h,025h,0efh,011h,03ah	;928b   P3%=0:
	defb 089h,020h,00dh,0a5h,094h	;9291   GOTO 4670
	defb 000h	;9296
l4450_fin:
; Separacion
l4460:
	defw l4460_fin,4460		;9297   4460
	defb 03ah,08fh,0e6h	;929b   '
	defb 000h	;929e
l4460_fin:

pregunta_a_cuatro:
; Ningun mando cogido
l4470:
	defw l4470_fin,4470		;929f   4470
	defb 082h,020h,049h,025h,0efh,011h,020h,0d9h,020h,014h,03ah	;92a3   FOR I%=0 TO 3:
	defb 04bh,043h,025h,028h,049h,025h,029h,0efh,011h,03ah	;92ae   KC%(I%)=0:
	defb 083h,020h,049h,025h	;92b8   NEXT I%
	defb 000h	;92bc
l4470_fin:
; "Primer jugador de la izquierda:"
l4480:
	defw l4480_fin,4480		;92bd   4480
	defb 0c2h,028h,00fh,00ah,02ch,00fh,096h,029h,02ch,00fh,00bh	;92c1   PSET(10,150),11
	defb 000h	;92cc
l4480_fin:
; "Primer jugador de la izquierda:"
l4490:
	defw l4490_fin,4490		;92cd   4490
	defb 091h,020h,023h,012h,02ch,022h,0ebh,0e0h,0deh,0f8h,020h,0e0h,0deh,092h,031h,020h,0cch,0dfh,0dah,0b2h,0d4h,0b0h,03ah,020h	;92d1   PRINT #1,"ひた゛り た゛い1 フ゜レイヤー: ";
	defb 022h,03bh	;92e9
	defb 000h	;92eb
l4490_fin:
; "Primer jugador de la izquierda:"
l4500:
	defw l4500_fin,4500		;92ec   4500
	defb 08dh,020h,00dh,0ebh,094h,03ah	;92f0   GOSUB 4730:
	defb 050h,030h,025h,0efh,050h,04eh,025h	;92f6   P0%=PN%
	defb 000h	;92fd
l4500_fin:
; "Primer jugador de la izquierda:"
l4510:
	defw l4510_fin,4510		;92fe   4510
	defb 0c1h,022h,04ch,033h,032h,04fh,035h,043h,022h,03ah	;9302   PLAY"L32O5C":
	defb 091h,020h,023h,012h,02ch,04bh,04eh,024h,028h,050h,030h,025h,029h,03bh,03ah	;930c   PRINT #1,KN$(P0%);:
	defb 04bh,043h,025h,028h,050h,030h,025h,029h,0efh,012h	;931b   KC%(P0%)=1
	defb 000h	;9325
l4510_fin:
; "Primer jugador de la derecha:"
l4520:
	defw l4520_fin,4520		;9326   4520
	defb 0c2h,028h,00fh,00ah,02ch,00fh,09eh,029h,02ch,00fh,00bh	;932a   PSET(10,158),11
	defb 000h	;9335
l4520_fin:
; "Primer jugador de la derecha:"
l4530:
	defw l4530_fin,4530		;9336   4530
	defb 091h,020h,023h,012h,02ch,022h,020h,0f0h,097h,0deh,020h,0e0h,0deh,092h,031h,020h,0cch,0dfh,0dah,0b2h,0d4h,0b0h,03ah,020h	;933a   PRINT #1," みき゛ た゛い1 フ゜レイヤー: ";
	defb 022h,03bh	;9352
	defb 000h	;9354
l4530_fin:
; "Primer jugador de la derecha:"
l4540:
	defw l4540_fin,4540		;9355   4540
	defb 08dh,020h,00dh,0ebh,094h,03ah	;9359   GOSUB 4730:
	defb 050h,031h,025h,0efh,050h,04eh,025h,03ah	;935f   P1%=PN%:
	defb 08bh,020h,050h,030h,025h,0efh,050h,031h,025h,020h,0dah	;9367   IF P0%=P1% THEN
	defb 020h,00dh,054h,093h	;9372    4540
	defb 000h	;9376
l4540_fin:
; "Primer jugador de la derecha:"
l4550:
	defw l4550_fin,4550		;9377   4550
	defb 0c1h,022h,04ch,033h,032h,04fh,035h,043h,022h,03ah	;937b   PLAY"L32O5C":
	defb 091h,020h,023h,012h,02ch,04bh,04eh,024h,028h,050h,031h,025h,029h,03bh,03ah	;9385   PRINT #1,KN$(P1%);:
	defb 04bh,043h,025h,028h,050h,031h,025h,029h,0efh,012h	;9394   KC%(P1%)=1
	defb 000h	;939e
l4550_fin:
; "Segundo jugador de la izquierda:"
l4560:
	defw l4560_fin,4560		;939f   4560
	defb 0c2h,028h,00fh,00ah,02ch,00fh,0a6h,029h,02ch,00fh,00bh	;93a3   PSET(10,166),11
	defb 000h	;93ae
l4560_fin:
; "Segundo jugador de la izquierda:"
l4570:
	defw l4570_fin,4570		;93af   4570
	defb 091h,020h,023h,012h,02ch,022h,0ebh,0e0h,0deh,0f8h,020h,0e0h,0deh,092h,032h,020h,0cch,0dfh,0dah,0b2h,0d4h,0b0h,03ah,020h	;93b3   PRINT #1,"ひた゛り た゛い2 フ゜レイヤー: ";
	defb 022h,03bh	;93cb
	defb 000h	;93cd
l4570_fin:
; "Segundo jugador de la izquierda:"
l4580:
	defw l4580_fin,4580		;93ce   4580
	defb 08dh,020h,00dh,0ebh,094h,03ah	;93d2   GOSUB 4730:
	defb 050h,032h,025h,0efh,050h,04eh,025h,03ah	;93d8   P2%=PN%:
	defb 08bh,020h,050h,030h,025h,0efh,050h,032h,025h,020h,0f7h,020h,050h,031h,025h,0efh,050h,032h,025h,020h,0dah	;93e0   IF P0%=P2% OR P1%=P2% THEN
	defb 020h,00dh,0cdh,093h	;93f5    4580
	defb 000h	;93f9
l4580_fin:
; "Segundo jugador de la izquierda:"
l4590:
	defw l4590_fin,4590		;93fa   4590
	defb 0c1h,022h,04ch,033h,032h,04fh,035h,043h,022h,03ah	;93fe   PLAY"L32O5C":
	defb 091h,020h,023h,012h,02ch,04bh,04eh,024h,028h,050h,032h,025h,029h,03bh,03ah	;9408   PRINT #1,KN$(P2%);:
	defb 04bh,043h,025h,028h,050h,032h,025h,029h,0efh,012h	;9417   KC%(P2%)=1
	defb 000h	;9421
l4590_fin:
; "Segundo jugador de la derecha:"
l4600:
	defw l4600_fin,4600		;9422   4600
	defb 0c2h,028h,00fh,00ah,02ch,00fh,0aeh,029h,02ch,00fh,00bh	;9426   PSET(10,174),11
	defb 000h	;9431
l4600_fin:
; "Segundo jugador de la derecha:"
l4610:
	defw l4610_fin,4610		;9432   4610
	defb 091h,020h,023h,012h,02ch,022h,020h,0f0h,097h,0deh,020h,0e0h,0deh,092h,032h,020h,0cch,0dfh,0dah,0b2h,0d4h,0b0h,03ah,020h	;9436   PRINT #1," みき゛ た゛い2 フ゜レイヤー: ";
	defb 022h,03bh	;944e
	defb 000h	;9450
l4610_fin:
; Para el ultimo no pregunta: busca el mando que queda libre
l4620:
	defw l4620_fin,4620		;9451   4620
	defb 049h,025h,0efh,011h	;9455   I%=0
	defb 000h	;9459
l4620_fin:
; Para el ultimo no pregunta: busca el mando que queda libre
l4630:
	defw l4630_fin,4630		;945a   4630
	defb 08bh,020h,04bh,043h,025h,028h,049h,025h,029h,0efh,011h,020h,0dah	;945e   IF KC%(I%)=0 THEN
	defb 020h,050h,033h,025h,0efh,049h,025h,03ah	;946b    P3%=I%:
	defb 089h,020h,00dh,08ah,094h	;9473   GOTO 4650
	defb 000h	;9478
l4630_fin:
; Para el ultimo no pregunta: busca el mando que queda libre
l4640:
	defw l4640_fin,4640		;9479   4640
	defb 049h,025h,0efh,049h,025h,0f1h,012h,03ah	;947d   I%=I%+1:
	defb 089h,020h,00dh,059h,094h	;9485   GOTO 4630
	defb 000h	;948a
l4640_fin:
; y lo escribe
l4650:
	defw l4650_fin,4650		;948b   4650
	defb 091h,020h,023h,012h,02ch,04bh,04eh,024h,028h,050h,033h,025h,029h,03bh	;948f   PRINT #1,KN$(P3%);
	defb 000h	;949d
l4650_fin:
; Separacion
l4660:
	defw l4660_fin,4660		;949e   4660
	defb 03ah,08fh,0e6h	;94a2   '
	defb 000h	;94a5
l4660_fin:
; Los cuatro mandos, para el codigo maquina
l4670:
	defw l4670_fin,4670		;94a6   4670
	defb 098h,020h,00ch,00bh,0efh,02ch,050h,030h,025h	;94aa   POKE &HEF0B,P0%
	defb 000h	;94b3
l4670_fin:
; Los cuatro mandos, para el codigo maquina
l4680:
	defw l4680_fin,4680		;94b4   4680
	defb 098h,020h,00ch,00ch,0efh,02ch,050h,031h,025h	;94b8   POKE &HEF0C,P1%
	defb 000h	;94c1
l4680_fin:
; Los cuatro mandos, para el codigo maquina
l4690:
	defw l4690_fin,4690		;94c2   4690
	defb 098h,020h,00ch,00dh,0efh,02ch,050h,032h,025h	;94c6   POKE &HEF0D,P2%
	defb 000h	;94cf
l4690_fin:
; Los cuatro mandos, para el codigo maquina
l4700:
	defw l4700_fin,4700		;94d0   4700
	defb 098h,020h,00ch,00eh,0efh,02ch,050h,033h,025h	;94d4   POKE &HEF0E,P3%
	defb 000h	;94dd
l4700_fin:
; Los cuatro mandos, para el codigo maquina
l4710:
	defw l4710_fin,4710		;94de   4710
	defb 08eh	;94e2   RETURN
	defb 000h	;94e3
l4710_fin:
; Separacion
l4720:
	defw l4720_fin,4720		;94e4   4720
	defb 03ah,08fh,0e6h	;94e8   '
	defb 000h	;94eb
l4720_fin:

que_mando:
; La Q: las teclas W, D, S y A
l4730:
	defw l4730_fin,4730		;94ec   4730
	defb 04bh,059h,024h,0efh,0ech	;94f0   KY$=INKEY$
	defb 000h	;94f5
l4730_fin:
; La Q: las teclas W, D, S y A
l4740:
	defw l4740_fin,4740		;94f6   4740
	defb 08bh,020h,04bh,059h,024h,0efh,022h,071h,022h,020h,0f7h,020h,04bh,059h,024h,0efh,022h,051h,022h,020h,0dah	;94fa   IF KY$="q" OR KY$="Q" THEN
	defb 020h,050h,04eh,025h,0efh,011h,03ah	;950f    PN%=0:
	defb 08eh	;9516   RETURN
	defb 000h	;9517
l4740_fin:
; El espacio: los cursores
l4750:
	defw l4750_fin,4750		;9518   4750
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0dah	;951c   IF STRIG(0) THEN
	defb 020h,050h,04eh,025h,0efh,012h,03ah	;9525    PN%=1:
	defb 08eh	;952c   RETURN
	defb 000h	;952d
l4750_fin:
; El boton del joystick 1
l4760:
	defw l4760_fin,4760		;952e   4760
	defb 08bh,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9532   IF STRIG(1) THEN
	defb 020h,050h,04eh,025h,0efh,013h,03ah	;953b    PN%=2:
	defb 08eh	;9542   RETURN
	defb 000h	;9543
l4760_fin:
; El del 2
l4770:
	defw l4770_fin,4770		;9544   4770
	defb 08bh,020h,0ffh,0a3h,028h,013h,029h,020h,0dah	;9548   IF STRIG(2) THEN
	defb 020h,050h,04eh,025h,0efh,014h,03ah	;9551    PN%=3:
	defb 08eh	;9558   RETURN
	defb 000h	;9559
l4770_fin:
; Hasta que alguien toque algo
l4780:
	defw l4780_fin,4780		;955a   4780
	defb 089h,020h,00dh,0ebh,094h	;955e   GOTO 4730
	defb 000h	;9563
l4780_fin:
; Separacion
l4790:
	defw l4790_fin,4790		;9564   4790
	defb 03ah,08fh,0e6h	;9568   '
	defb 000h	;956b
l4790_fin:

mira_los_botones:
; TP%, verdadero si se aprieta cualquiera: el espacio o un joystick
l4800:
	defw l4800_fin,4800		;956c   4800
	defb 054h,050h,025h,0efh,046h,041h,04ch,053h,045h,025h	;9570   TP%=FALSE%
	defb 000h	;957a
l4800_fin:
; TP%, verdadero si se aprieta cualquiera: el espacio o un joystick
l4810:
	defw l4810_fin,4810		;957b   4810
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0dah	;957f   IF STRIG(0) THEN
	defb 020h,054h,050h,025h,0efh,054h,052h,055h,045h,025h	;9588    TP%=TRUE%
	defb 000h	;9592
l4810_fin:
; TP%, verdadero si se aprieta cualquiera: el espacio o un joystick
l4820:
	defw l4820_fin,4820		;9593   4820
	defb 08bh,020h,0ffh,0a3h,028h,012h,029h,020h,0dah	;9597   IF STRIG(1) THEN
	defb 020h,054h,050h,025h,0efh,054h,052h,055h,045h,025h	;95a0    TP%=TRUE%
	defb 000h	;95aa
l4820_fin:
; TP%, verdadero si se aprieta cualquiera: el espacio o un joystick
l4830:
	defw l4830_fin,4830		;95ab   4830
	defb 08bh,020h,0ffh,0a3h,028h,013h,029h,020h,0dah	;95af   IF STRIG(2) THEN
	defb 020h,054h,050h,025h,0efh,054h,052h,055h,045h,025h	;95b8    TP%=TRUE%
	defb 000h	;95c2
l4830_fin:
; TP%, verdadero si se aprieta cualquiera: el espacio o un joystick
l4840:
	defw l4840_fin,4840		;95c3   4840
	defb 08eh	;95c7   RETURN
	defb 000h	;95c8
l4840_fin:
; Separacion
l4850:
	defw l4850_fin,4850		;95c9   4850
	defb 03ah,08fh,0e6h	;95cd   '
	defb 000h	;95d0
l4850_fin:

mira_las_direcciones:
; DR%, hacia donde empujan los cursores o un joystick
l4860:
	defw l4860_fin,4860		;95d1   4860
	defb 044h,052h,025h,0efh,011h	;95d5   DR%=0
	defb 000h	;95da
l4860_fin:
; DR%, hacia donde empujan los cursores o un joystick
l4870:
	defw l4870_fin,4870		;95db   4870
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,0f0h,0eeh,011h,020h,0dah	;95df   IF STICK(0)<>0 THEN
	defb 020h,044h,052h,025h,0efh,0ffh,0a2h,028h,011h,029h	;95eb    DR%=STICK(0)
	defb 000h	;95f5
l4870_fin:
; DR%, hacia donde empujan los cursores o un joystick
l4880:
	defw l4880_fin,4880		;95f6   4880
	defb 08bh,020h,0ffh,0a2h,028h,012h,029h,0f0h,0eeh,011h,020h,0dah	;95fa   IF STICK(1)<>0 THEN
	defb 020h,044h,052h,025h,0efh,0ffh,0a2h,028h,012h,029h	;9606    DR%=STICK(1)
	defb 000h	;9610
l4880_fin:
; DR%, hacia donde empujan los cursores o un joystick
l4890:
	defw l4890_fin,4890		;9611   4890
	defb 08bh,020h,0ffh,0a2h,028h,013h,029h,0f0h,0eeh,011h,020h,0dah	;9615   IF STICK(2)<>0 THEN
	defb 020h,044h,052h,025h,0efh,0ffh,0a2h,028h,013h,029h	;9621    DR%=STICK(2)
	defb 000h	;962b
l4890_fin:
; DR%, hacia donde empujan los cursores o un joystick
l4900:
	defw l4900_fin,4900		;962c   4900
	defb 08eh	;9630   RETURN
	defb 000h	;9631
l4900_fin:
; Separacion
l4910:
	defw l4910_fin,4910		;9632   4910
	defb 03ah,08fh,0e6h	;9636   '
	defb 000h	;9639
l4910_fin:

musica_1:
; Do, mi, sol, a tres voces
l4920:
	defw l4920_fin,4920		;963a   4920
	defb 0c1h,022h,056h,031h,035h,04ch,031h,036h,022h,02ch,022h,056h,031h,035h,04ch,031h,036h,022h,02ch,022h,056h,031h,035h,04ch	;963e   PLAY"V15L16","V15L16","V15L16"
	defb 031h,036h,022h	;9656
	defb 000h	;9659
l4920_fin:
; Do, mi, sol, a tres voces
l4930:
	defw l4930_fin,4930		;965a   4930
	defb 0c1h,022h,04fh,034h,043h,045h,047h,04fh,035h,043h,022h,02ch,022h,04fh,034h,043h,043h,047h,045h,022h,02ch,022h,04fh,034h	;965e   PLAY"O4CEGO5C","O4CCGE","O4EGCC"
	defb 045h,047h,043h,043h,022h	;9676
	defb 000h	;967b
l4930_fin:
; Do, mi, sol, a tres voces
l4940:
	defw l4940_fin,4940		;967c   4940
	defb 08eh	;9680   RETURN
	defb 000h	;9681
l4940_fin:
; Separacion
l4950:
	defw l4950_fin,4950		;9682   4950
	defb 03ah,08fh,0e6h	;9686   '
	defb 000h	;9689
l4950_fin:

musica_2:
; La otra, en fa
l4960:
	defw l4960_fin,4960		;968a   4960
	defb 0c1h,022h,056h,031h,035h,04ch,031h,036h,022h,02ch,022h,056h,031h,035h,04ch,031h,036h,022h,02ch,022h,056h,031h,035h,04ch	;968e   PLAY"V15L16","V15L16","V15L16"
	defb 031h,036h,022h	;96a6
	defb 000h	;96a9
l4960_fin:
; La otra, en fa
l4970:
	defw l4970_fin,4970		;96aa   4970
	defb 0c1h,022h,04fh,035h,046h,04fh,034h,041h,043h,046h,022h,02ch,022h,04fh,033h,046h,04fh,032h,041h,043h,046h,022h,02ch,022h	;96ae   PLAY"O5FO4ACF","O3FO2ACF","O4CCCC"
	defb 04fh,034h,043h,043h,043h,043h,022h	;96c6
	defb 000h	;96cd
l4970_fin:
; La otra, en fa
l4980:
	defw l4980_fin,4980		;96ce   4980
	defb 08eh	;96d2   RETURN
	defb 000h	;96d3
l4980_fin:

; ===== LA PISTA =====
; Letrero del autor: dibujar la pantalla principal
l5000:
	defw l5000_fin,5000		;96d4   5000
	defb 03ah,08fh,0e6h	;96d8   '
	defb 000h	;96db
l5000_fin:
; Letrero del autor: dibujar la pantalla principal
l5010:
	defw l5010_fin,5010		;96dc   5010
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;96e0   '************************
	defb 02ah,02ah,02ah	;96f8
	defb 000h	;96fb
l5010_fin:
; Letrero del autor: dibujar la pantalla principal
l5020:
	defw l5020_fin,5020		;96fc   5020
	defb 03ah,08fh,0e6h,02ah,020h,044h,072h,061h,077h,020h,074h,068h,065h,020h,06dh,061h,069h,06eh,020h,073h,063h,072h,065h,065h	;9700   '* Draw the main screen *
	defb 06eh,020h,02ah	;9718
	defb 000h	;971b
l5020_fin:
; Letrero del autor: dibujar la pantalla principal
l5030:
	defw l5030_fin,5030		;971c   5030
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;9720   '************************
	defb 02ah,02ah,02ah	;9738
	defb 000h	;973b
l5030_fin:
; Pantalla de graficos, verde y con el borde amarillo
l5040:
	defw l5040_fin,5040		;973c   5040
	defb 0c5h,020h,013h,02ch,013h,03ah	;9740   SCREEN 2,2:
	defb 0bdh,020h,012h,02ch,014h,02ch,00fh,00ah,03ah	;9746   COLOR 1,3,10:
	defb 09fh	;974f   CLS
	defb 000h	;9750
l5040_fin:
; Apaga la pantalla mientras dibuja (DISSCR, 41h) y carga los sprites
l5050:
	defw l5050_fin,5050		;9751   5050
	defb 044h,04dh,025h,0efh,0ddh,011h,028h,00ch,041h,000h,029h,03ah	;9755   DM%=USR0(&H41):
	defb 044h,04dh,025h,0efh,0ddh,012h,028h,011h,029h	;9761   DM%=USR1(0)
	defb 000h	;976a
l5050_fin:
; Los 32 sprites, fuera
l5060:
	defw l5060_fin,5060		;976b   5060
	defb 082h,020h,053h,050h,025h,0efh,011h,020h,0d9h,020h,00fh,01fh	;976f   FOR SP%=0 TO 31
	defb 000h	;977b
l5060_fin:
; Los 32 sprites, fuera
l5070:
	defw l5070_fin,5070		;977c   5070
	defb 0b3h,020h,0c7h,020h,053h,050h,025h,02ch,028h,011h,02ch,00fh,0d1h,029h,02ch,012h,02ch,011h	;9780   PUT SPRITE SP%,(0,209),1,0
	defb 000h	;9792
l5070_fin:
; Los 32 sprites, fuera
l5080:
	defw l5080_fin,5080		;9793   5080
	defb 083h,020h,053h,050h,025h	;9797   NEXT SP%
	defb 000h	;979c
l5080_fin:
; La grada, morada
l5090:
	defw l5090_fin,5090		;979d   5090
	defb 0afh,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,03fh,029h,02ch,00fh,00dh,02ch,042h,046h	;97a1   LINE(0,0)-(255,63),13,BF
	defb 000h	;97b5
l5090_fin:
; El muro, rojo
l5100:
	defw l5100_fin,5100		;97b6   5100
	defb 0afh,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,04fh,029h,02ch,017h,02ch,042h,046h	;97ba   LINE(0,64)-(255,79),6,BF
	defb 000h	;97ce
l5100_fin:
; El pie del muro
l5110:
	defw l5110_fin,5110		;97cf   5110
	defb 0afh,028h,011h,02ch,00fh,050h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,050h,029h,02ch,00fh,00fh	;97d3   LINE(0,80)-(255,80),15
	defb 000h	;97e5
l5110_fin:
; Las filas de asientos
l5120:
	defw l5120_fin,5120		;97e6   5120
	defb 082h,020h,059h,025h,0efh,00fh,00fh,020h,0d9h,020h,00fh,03fh,020h,0dch,020h,00fh,010h	;97ea   FOR Y%=15 TO 63 STEP 16
	defb 000h	;97fb
l5120_fin:
; Las filas de asientos
l5130:
	defw l5130_fin,5130		;97fc   5130
	defb 020h,020h,0afh,028h,011h,02ch,059h,025h,029h,0f2h,028h,00fh,0ffh,02ch,059h,025h,029h,02ch,00fh,00fh	;9800     LINE(0,Y%)-(255,Y%),15
	defb 000h	;9814
l5130_fin:
; Las filas de asientos
l5140:
	defw l5140_fin,5140		;9815   5140
	defb 083h,020h,059h,025h	;9819   NEXT Y%
	defb 000h	;981d
l5140_fin:
; La escalera de la izquierda
l5150:
	defw l5150_fin,5150		;981e   5150
	defb 0beh,022h,043h,031h,035h,042h,04dh,033h,030h,02ch,036h,033h,022h	;9822   DRAW"C15BM30,63"
	defb 000h	;982f
l5150_fin:
; La escalera de la izquierda
l5160:
	defw l5160_fin,5160		;9830   5160
	defb 0beh,022h,055h,035h,045h,031h,037h,044h,035h,045h,032h,030h,044h,035h,045h,032h,031h,044h,035h,045h,031h,035h,022h	;9834   DRAW"U5E17D5E20D5E21D5E15"
	defb 000h	;984b
l5160_fin:
; La de la derecha
l5170:
	defw l5170_fin,5170		;984c   5170
	defb 0beh,022h,043h,031h,035h,042h,04dh,032h,032h,035h,02ch,036h,033h,022h	;9850   DRAW"C15BM225,63"
	defb 000h	;985e
l5170_fin:
; La de la derecha
l5180:
	defw l5180_fin,5180		;985f   5180
	defb 0beh,022h,055h,035h,048h,031h,037h,044h,035h,048h,032h,030h,044h,035h,048h,032h,031h,044h,035h,048h,031h,035h,022h	;9863   DRAW"U5H17D5H20D5H21D5H15"
	defb 000h	;987a
l5180_fin:
; La raya del centro de la grada
l5190:
	defw l5190_fin,5190		;987b   5190
	defb 0afh,028h,00fh,083h,02ch,011h,029h,0f2h,028h,00fh,083h,02ch,00fh,033h,029h,02ch,00fh,00fh	;987f   LINE(131,0)-(131,51),15
	defb 000h	;9891
l5190_fin:
; Separacion
l5200:
	defw l5200_fin,5200		;9892   5200
	defb 03ah,08fh,0e6h	;9896   '
	defb 000h	;9899
l5200_fin:
; El marcador de los puntos
l5210:
	defw l5210_fin,5210		;989a   5210
	defb 0afh,028h,00fh,068h,02ch,00fh,034h,029h,0f2h,028h,00fh,09fh,02ch,00fh,042h,029h,02ch,012h,02ch,042h,046h	;989e   LINE(104,52)-(159,66),1,BF
	defb 000h	;98b3
l5210_fin:
; El marcador de los puntos
l5220:
	defw l5220_fin,5220		;98b4   5220
	defb 0afh,028h,00fh,068h,02ch,00fh,034h,029h,0f2h,028h,00fh,09fh,02ch,00fh,042h,029h,02ch,00fh,00fh,02ch,042h	;98b8   LINE(104,52)-(159,66),15,B
	defb 000h	;98cd
l5220_fin:
; El marcador de los puntos
l5230:
	defw l5230_fin,5230		;98ce   5230
	defb 0afh,028h,00fh,083h,02ch,00fh,034h,029h,0f2h,028h,00fh,083h,02ch,00fh,042h,029h,02ch,00fh,00fh	;98d2   LINE(131,52)-(131,66),15
	defb 000h	;98e5
l5230_fin:
; El marcador de los puntos
l5240:
	defw l5240_fin,5240		;98e6   5240
	defb 0afh,028h,00fh,084h,02ch,00fh,034h,029h,0f2h,028h,00fh,084h,02ch,00fh,042h,029h,02ch,00fh,00fh	;98ea   LINE(132,52)-(132,66),15
	defb 000h	;98fd
l5240_fin:
; Separacion
l5250:
	defw l5250_fin,5250		;98fe   5250
	defb 03ah,08fh,0e6h	;9902   '
	defb 000h	;9905
l5250_fin:
; El del primer set
l5260:
	defw l5260_fin,5260		;9906   5260
	defb 0afh,028h,00fh,070h,02ch,00fh,024h,029h,0f2h,028h,00fh,097h,02ch,00fh,032h,029h,02ch,012h,02ch,042h,046h	;990a   LINE(112,36)-(151,50),1,BF
	defb 000h	;991f
l5260_fin:
; El del primer set
l5270:
	defw l5270_fin,5270		;9920   5270
	defb 0afh,028h,00fh,070h,02ch,00fh,024h,029h,0f2h,028h,00fh,097h,02ch,00fh,032h,029h,02ch,00fh,00fh,02ch,042h	;9924   LINE(112,36)-(151,50),15,B
	defb 000h	;9939
l5270_fin:
; El del primer set
l5280:
	defw l5280_fin,5280		;993a   5280
	defb 0afh,028h,00fh,081h,02ch,00fh,02bh,029h,0f2h,028h,00fh,085h,02ch,00fh,02bh,029h,02ch,00fh,00fh	;993e   LINE(129,43)-(133,43),15
	defb 000h	;9951
l5280_fin:
; El del segundo
l5290:
	defw l5290_fin,5290		;9952   5290
	defb 0afh,028h,00fh,070h,02ch,00fh,014h,029h,0f2h,028h,00fh,097h,02ch,00fh,022h,029h,02ch,012h,02ch,042h,046h	;9956   LINE(112,20)-(151,34),1,BF
	defb 000h	;996b
l5290_fin:
; El del segundo
l5300:
	defw l5300_fin,5300		;996c   5300
	defb 0afh,028h,00fh,070h,02ch,00fh,014h,029h,0f2h,028h,00fh,097h,02ch,00fh,022h,029h,02ch,00fh,00fh,02ch,042h	;9970   LINE(112,20)-(151,34),15,B
	defb 000h	;9985
l5300_fin:
; El del segundo
l5310:
	defw l5310_fin,5310		;9986   5310
	defb 0afh,028h,00fh,081h,02ch,00fh,01bh,029h,0f2h,028h,00fh,085h,02ch,00fh,01bh,029h,02ch,00fh,00fh	;998a   LINE(129,27)-(133,27),15
	defb 000h	;999d
l5310_fin:
; El del tercero
l5320:
	defw l5320_fin,5320		;999e   5320
	defb 0afh,028h,00fh,070h,02ch,015h,029h,0f2h,028h,00fh,097h,02ch,00fh,012h,029h,02ch,012h,02ch,042h,046h	;99a2   LINE(112,4)-(151,18),1,BF
	defb 000h	;99b6
l5320_fin:
; El del tercero
l5330:
	defw l5330_fin,5330		;99b7   5330
	defb 0afh,028h,00fh,070h,02ch,015h,029h,0f2h,028h,00fh,097h,02ch,00fh,012h,029h,02ch,00fh,00fh,02ch,042h	;99bb   LINE(112,4)-(151,18),15,B
	defb 000h	;99cf
l5330_fin:
; El del tercero
l5340:
	defw l5340_fin,5340		;99d0   5340
	defb 0afh,028h,00fh,081h,02ch,00fh,00bh,029h,0f2h,028h,00fh,085h,02ch,00fh,00bh,029h,02ch,00fh,00fh	;99d4   LINE(129,11)-(133,11),15
	defb 000h	;99e7
l5340_fin:
; Separacion
l5350:
	defw l5350_fin,5350		;99e8   5350
	defb 03ah,08fh,0e6h	;99ec   '
	defb 000h	;99ef
l5350_fin:
; Las cifras y las 42 personas del publico
l5360:
	defw l5360_fin,5360		;99f0   5360
	defb 044h,04dh,025h,0efh,0ddh,013h,028h,011h,029h	;99f4   DM%=USR2(0)
	defb 000h	;99fd
l5360_fin:
; Separacion
l5370:
	defw l5370_fin,5370		;99fe   5370
	defb 03ah,08fh,0e6h	;9a02   '
	defb 000h	;9a05
l5370_fin:
; El borde de la pista, en perspectiva
l5380:
	defw l5380_fin,5380		;9a06   5380
	defb 0afh,028h,00fh,042h,02ch,00fh,058h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,058h,029h,02ch,00fh,00fh	;9a0a   LINE(66,88)-(191,88),15
	defb 000h	;9a1d
l5380_fin:
; El borde de la pista, en perspectiva
l5390:
	defw l5390_fin,5390		;9a1e   5390
	defb 0afh,028h,017h,02ch,00fh,0b7h,029h,0f2h,028h,00fh,0fbh,02ch,00fh,0b7h,029h,02ch,00fh,00fh	;9a22   LINE(6,183)-(251,183),15
	defb 000h	;9a34
l5390_fin:
; El borde de la pista, en perspectiva
l5400:
	defw l5400_fin,5400		;9a35   5400
	defb 0afh,028h,00fh,042h,02ch,00fh,058h,029h,0f2h,028h,017h,02ch,00fh,0b7h,029h,02ch,00fh,00fh	;9a39   LINE(66,88)-(6,183),15
	defb 000h	;9a4b
l5400_fin:
; El borde de la pista, en perspectiva
l5410:
	defw l5410_fin,5410		;9a4c   5410
	defb 0afh,028h,00fh,0bfh,02ch,00fh,058h,029h,0f2h,028h,00fh,0fbh,02ch,00fh,0b7h,029h,02ch,00fh,00fh	;9a50   LINE(191,88)-(251,183),15
	defb 000h	;9a63
l5410_fin:
; La raya del medio
l5420:
	defw l5420_fin,5420		;9a64   5420
	defb 0afh,028h,00fh,042h,02ch,00fh,087h,029h,0f2h,028h,00fh,0beh,02ch,00fh,087h,029h,02ch,00fh,00fh	;9a68   LINE(66,135)-(190,135),15
	defb 000h	;9a7b
l5420_fin:
; La red
l5430:
	defw l5430_fin,5430		;9a7c   5430
	defb 0afh,028h,00fh,080h,02ch,00fh,058h,029h,0f2h,028h,00fh,080h,02ch,00fh,0b7h,029h,02ch,00fh,00fh	;9a80   LINE(128,88)-(128,183),15
	defb 000h	;9a93
l5430_fin:
; La red
l5440:
	defw l5440_fin,5440		;9a94   5440
	defb 0afh,028h,00fh,082h,02ch,00fh,051h,029h,0f2h,028h,00fh,082h,02ch,00fh,0b0h,029h,02ch,00fh,00fh	;9a98   LINE(130,81)-(130,176),15
	defb 000h	;9aab
l5440_fin:
; La red
l5450:
	defw l5450_fin,5450		;9aac   5450
	defb 0afh,028h,00fh,080h,02ch,00fh,058h,029h,0f2h,028h,00fh,082h,02ch,00fh,051h,029h,02ch,00fh,00fh	;9ab0   LINE(128,88)-(130,81),15
	defb 000h	;9ac3
l5450_fin:
; La red
l5460:
	defw l5460_fin,5460		;9ac4   5460
	defb 0afh,028h,00fh,080h,02ch,00fh,0b7h,029h,0f2h,028h,00fh,082h,02ch,00fh,0b0h,029h,02ch,00fh,00fh	;9ac8   LINE(128,183)-(130,176),15
	defb 000h	;9adb
l5460_fin:
; Separacion
l5470:
	defw l5470_fin,5470		;9adc   5470
	defb 03ah,08fh,0e6h	;9ae0   '
	defb 000h	;9ae3
l5470_fin:
; En dobles, otras rayas
l5480:
	defw l5480_fin,5480		;9ae4   5480
	defb 08bh,020h,050h,04dh,025h,0efh,014h,020h,0dah	;9ae8   IF PM%=3 THEN
	defb 020h,00dh,037h,09bh	;9af1    5530
	defb 000h	;9af5
l5480_fin:
; Individuales: las lineas de saque
l5490:
	defw l5490_fin,5490		;9af6   5490
	defb 0afh,028h,00fh,056h,02ch,00fh,058h,029h,0f2h,028h,00fh,02eh,02ch,00fh,0b7h,029h,02ch,00fh,00fh	;9afa   LINE(86,88)-(46,183),15
	defb 000h	;9b0d
l5490_fin:
; Individuales: las lineas de saque
l5500:
	defw l5500_fin,5500		;9b0e   5500
	defb 0afh,028h,00fh,0aah,02ch,00fh,058h,029h,0f2h,028h,00fh,0d2h,02ch,00fh,0b7h,029h,02ch,00fh,00fh	;9b12   LINE(170,88)-(210,183),15
	defb 000h	;9b25
l5500_fin:
; Sigue
l5510:
	defw l5510_fin,5510		;9b26   5510
	defb 089h,020h,00dh,09fh,09bh	;9b2a   GOTO 5580
	defb 000h	;9b2f
l5510_fin:
; Separacion
l5520:
	defw l5520_fin,5520		;9b30   5520
	defb 03ah,08fh,0e6h	;9b34   '
	defb 000h	;9b37
l5520_fin:
; Dobles: las lineas de saque y los pasillos
l5530:
	defw l5530_fin,5530		;9b38   5530
	defb 0afh,028h,00fh,053h,02ch,00fh,05fh,029h,0f2h,028h,00fh,032h,02ch,00fh,0afh,029h,02ch,00fh,00fh	;9b3c   LINE(83,95)-(50,175),15
	defb 000h	;9b4f
l5530_fin:
; Dobles: las lineas de saque y los pasillos
l5540:
	defw l5540_fin,5540		;9b50   5540
	defb 0afh,028h,00fh,0adh,02ch,00fh,05fh,029h,0f2h,028h,00fh,0ceh,02ch,00fh,0afh,029h,02ch,00fh,00fh	;9b54   LINE(173,95)-(206,175),15
	defb 000h	;9b67
l5540_fin:
; Dobles: las lineas de saque y los pasillos
l5550:
	defw l5550_fin,5550		;9b68   5550
	defb 0afh,028h,00fh,03dh,02ch,00fh,05fh,029h,0f2h,028h,00fh,0c4h,02ch,00fh,05fh,029h,02ch,00fh,00fh	;9b6c   LINE(61,95)-(196,95),15
	defb 000h	;9b7f
l5550_fin:
; Dobles: las lineas de saque y los pasillos
l5560:
	defw l5560_fin,5560		;9b80   5560
	defb 0afh,028h,00fh,00bh,02ch,00fh,0afh,029h,0f2h,028h,00fh,0f6h,02ch,00fh,0afh,029h,02ch,00fh,00fh	;9b84   LINE(11,175)-(246,175),15
	defb 000h	;9b97
l5560_fin:
; Separacion
l5570:
	defw l5570_fin,5570		;9b98   5570
	defb 03ah,08fh,0e6h	;9b9c   '
	defb 000h	;9b9f
l5570_fin:
; El cartel del muro
l5580:
	defw l5580_fin,5580		;9ba0   5580
	defb 0afh,028h,00fh,018h,02ch,00fh,044h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,04ch,029h,02ch,00fh,00bh,02ch,042h,046h	;9ba4   LINE(24,68)-(223,76),11,BF
	defb 000h	;9bba
l5580_fin:
; El cartel del muro
l5590:
	defw l5590_fin,5590		;9bbb   5590
	defb 0afh,028h,00fh,018h,02ch,00fh,044h,029h,0f2h,028h,00fh,014h,02ch,00fh,040h,029h,02ch,00fh,00bh	;9bbf   LINE(24,68)-(20,64),11
	defb 000h	;9bd2
l5590_fin:
; El cartel del muro
l5600:
	defw l5600_fin,5600		;9bd3   5600
	defb 0afh,028h,00fh,0dfh,02ch,00fh,044h,029h,0f2h,028h,00fh,0e6h,02ch,00fh,040h,029h,02ch,00fh,00bh	;9bd7   LINE(223,68)-(230,64),11
	defb 000h	;9bea
l5600_fin:
; El cartel del muro
l5610:
	defw l5610_fin,5610		;9beb   5610
	defb 0afh,028h,00fh,018h,02ch,00fh,04ch,029h,0f2h,028h,00fh,012h,02ch,00fh,050h,029h,02ch,00fh,00bh	;9bef   LINE(24,76)-(18,80),11
	defb 000h	;9c02
l5610_fin:
; El cartel del muro
l5620:
	defw l5620_fin,5620		;9c03   5620
	defb 0afh,028h,00fh,0dfh,02ch,00fh,04ch,029h,0f2h,028h,00fh,0e2h,02ch,00fh,050h,029h,02ch,00fh,00bh	;9c07   LINE(223,76)-(226,80),11
	defb 000h	;9c1a
l5620_fin:
; "MSX Challenge cup series"
l5630:
	defw l5630_fin,5630		;9c1b   5630
	defb 0c2h,028h,00fh,01eh,02ch,00fh,045h,029h,02ch,00fh,00ch,03ah	;9c1f   PSET(30,69),12:
	defb 0bdh,020h,012h	;9c2b   COLOR 1
	defb 000h	;9c2e
l5630_fin:
; "MSX Challenge cup series"
l5640:
	defw l5640_fin,5640		;9c2f   5640
	defb 091h,020h,023h,012h,02ch,022h,04dh,053h,058h,020h,043h,068h,061h,06ch,06ch,065h,06eh,067h,065h,020h,063h,075h,070h,020h	;9c33   PRINT #1,"MSX Challenge cup series";
	defb 073h,065h,072h,069h,065h,073h,022h,03bh	;9c4b
	defb 000h	;9c53
l5640_fin:
; Los sprites otra vez, y enciende la pantalla (ENASCR, 44h)
l5650:
	defw l5650_fin,5650		;9c54   5650
	defb 044h,04dh,025h,0efh,0ddh,012h,028h,011h,029h,03ah	;9c58   DM%=USR1(0):
	defb 044h,04dh,025h,0efh,0ddh,011h,028h,00ch,044h,000h,029h	;9c62   DM%=USR0(&H44)
	defb 000h	;9c6d
l5650_fin:

; ===== EL PARTIDO =====
; Letrero del autor: jugar el partido
l6000:
	defw l6000_fin,6000		;9c6e   6000
	defb 03ah,08fh,0e6h	;9c72   '
	defb 000h	;9c75
l6000_fin:
; Letrero del autor: jugar el partido
l6010:
	defw l6010_fin,6010		;9c76   6010
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;9c7a   '******************
	defb 000h	;9c8f
l6010_fin:
; Letrero del autor: jugar el partido
l6020:
	defw l6020_fin,6020		;9c90   6020
	defb 03ah,08fh,0e6h,02ah,020h,050h,06ch,061h,079h,020h,074h,068h,065h,020h,06dh,061h,074h,063h,068h,020h,02ah	;9c94   '* Play the match *
	defb 000h	;9ca9
l6020_fin:
; Letrero del autor: jugar el partido
l6030:
	defw l6030_fin,6030		;9caa   6030
	defb 03ah,08fh,0e6h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah,02ah	;9cae   '******************
	defb 000h	;9cc3
l6030_fin:
; A cero los puntos y los sets ganados
l6040:
	defw l6040_fin,6040		;9cc4   6040
	defb 053h,04ch,025h,0efh,011h,03ah	;9cc8   SL%=0:
	defb 053h,052h,025h,0efh,011h,03ah	;9cce   SR%=0:
	defb 04dh,04ch,025h,0efh,011h,03ah	;9cd4   ML%=0:
	defb 04dh,052h,025h,0efh,011h	;9cda   MR%=0
	defb 000h	;9cdf
l6040_fin:
; y los juegos de los tres sets
l6050:
	defw l6050_fin,6050		;9ce0   6050
	defb 082h,020h,053h,054h,025h,0efh,011h,020h,0d9h,020h,013h	;9ce4   FOR ST%=0 TO 2
	defb 000h	;9cef
l6050_fin:
; y los juegos de los tres sets
l6060:
	defw l6060_fin,6060		;9cf0   6060
	defb 053h,04ch,025h,028h,053h,054h,025h,029h,0efh,011h,03ah	;9cf4   SL%(ST%)=0:
	defb 053h,052h,025h,028h,053h,054h,025h,029h,0efh,011h	;9cff   SR%(ST%)=0
	defb 000h	;9d09
l6060_fin:
; y los juegos de los tres sets
l6070:
	defw l6070_fin,6070		;9d0a   6070
	defb 083h,020h,053h,054h,025h	;9d0e   NEXT ST%
	defb 000h	;9d13
l6070_fin:
; El marcador
l6080:
	defw l6080_fin,6080		;9d14   6080
	defb 08dh,020h,00dh,096h,0a3h	;9d18   GOSUB 6920
	defb 000h	;9d1d
l6080_fin:
; Quien saca primero, a suertes
l6090:
	defw l6090_fin,6090		;9d1e   6090
	defb 053h,050h,025h,0efh,0ffh,085h,028h,0ffh,088h,028h,018h,029h,0f3h,013h,029h,03ah	;9d22   SP%=INT(RND(7)*2):
	defb 053h,043h,025h,0efh,011h	;9d32   SC%=0
	defb 000h	;9d37
l6090_fin:
; El primer set
l6100:
	defw l6100_fin,6100		;9d38   6100
	defb 053h,054h,025h,0efh,011h	;9d3c   ST%=0
	defb 000h	;9d41
l6100_fin:
; La demostracion no se anuncia
l6110:
	defw l6110_fin,6110		;9d42   6110
	defb 08bh,020h,050h,04dh,025h,0efh,011h,020h,0dah	;9d46   IF PM%=0 THEN
	defb 020h,00dh,0d6h,09dh	;9d4f    6190
	defb 000h	;9d53
l6110_fin:
; "Al mejor de tres sets"
l6120:
	defw l6120_fin,6120		;9d54   6120
	defb 0c2h,028h,00fh,016h,02ch,00fh,0b8h,029h,02ch,014h,03ah	;9d58   PSET(22,184),3:
	defb 0bdh,020h,012h	;9d63   COLOR 1
	defb 000h	;9d66
l6120_fin:
; "Al mejor de tres sets"
l6130:
	defw l6130_fin,6130		;9d67   6130
	defb 091h,020h,023h,012h,02ch,022h,054h,048h,045h,020h,042h,045h,053h,054h,020h,04fh,046h,020h,054h,048h,052h,045h,045h,020h	;9d6b   PRINT #1,"THE BEST OF THREE SET MATCH";
	defb 053h,045h,054h,020h,04dh,041h,054h,043h,048h,022h,03bh	;9d83
	defb 000h	;9d8e
l6130_fin:
; Un rato
l6140:
	defw l6140_fin,6140		;9d8f   6140
	defb 08dh,020h,00dh,041h,0a3h	;9d93   GOSUB 6870
	defb 000h	;9d98
l6140_fin:
; "¡A jugar!"
l6150:
	defw l6150_fin,6150		;9d99   6150
	defb 0c2h,028h,00fh,070h,02ch,00fh,0b8h,029h,02ch,014h,03ah	;9d9d   PSET(112,184),3:
	defb 091h,020h,023h,012h,02ch,022h,050h,04ch,041h,059h,020h,021h,022h,03bh	;9da8   PRINT #1,"PLAY !";
	defb 000h	;9db6
l6150_fin:
; "¡A jugar!"
l6160:
	defw l6160_fin,6160		;9db7   6160
	defb 08dh,020h,00dh,041h,0a3h	;9dbb   GOSUB 6870
	defb 000h	;9dc0
l6160_fin:
; Un punto
l6170:
	defw l6170_fin,6170		;9dc1   6170
	defb 03ah,08fh,0e6h	;9dc5   '
	defb 000h	;9dc8
l6170_fin:
; Un punto
l6180:
	defw l6180_fin,6180		;9dc9   6180
	defb 03ah,08fh,0e6h,041h,020h,067h,061h,06dh,065h	;9dcd   'A game
	defb 000h	;9dd6
l6180_fin:
; Quien saca y desde que lado, para el codigo maquina
l6190:
	defw l6190_fin,6190		;9dd7   6190
	defb 098h,020h,00ch,001h,0efh,02ch,053h,050h,025h	;9ddb   POKE &HEF01,SP%
	defb 000h	;9de4
l6190_fin:
; Quien saca y desde que lado, para el codigo maquina
l6200:
	defw l6200_fin,6200		;9de5   6200
	defb 098h,020h,00ch,002h,0efh,02ch,053h,043h,025h	;9de9   POKE &HEF02,SC%
	defb 000h	;9df2
l6200_fin:
; Aun no ha fallado el primer saque
l6210:
	defw l6210_fin,6210		;9df3   6210
	defb 046h,04ch,025h,0efh,046h,041h,04ch,053h,045h,025h	;9df7   FL%=FALSE%
	defb 000h	;9e01
l6210_fin:
; Separacion
l6220:
	defw l6220_fin,6220		;9e02   6220
	defb 03ah,08fh,0e6h	;9e06   '
	defb 000h	;9e09
l6220_fin:
; Una espera
l6230:
	defw l6230_fin,6230		;9e0a   6230
	defb 082h,020h,057h,025h,0efh,012h,020h,0d9h,020h,01ch,0e8h,003h,03ah	;9e0e   FOR W%=1 TO 1000:
	defb 083h,020h,057h,025h	;9e1b   NEXT W%
	defb 000h	;9e1f
l6230_fin:
; Coloca a los jugadores y la pelota
l6240:
	defw l6240_fin,6240		;9e20   6240
	defb 044h,04dh,025h,0efh,0ddh,014h,028h,011h,029h	;9e24   DM%=USR3(0)
	defb 000h	;9e2d
l6240_fin:
; Un pitido
l6250:
	defw l6250_fin,6250		;9e2e   6250
	defb 0c1h,022h,056h,031h,035h,04ch,034h,04fh,035h,043h,022h,02ch,022h,056h,031h,035h,04ch,034h,04fh,035h,047h,022h	;9e32   PLAY"V15L4O5C","V15L4O5G"
	defb 000h	;9e48
l6250_fin:
; Juega el punto. En la demostracion, con uno basta: a la portada
l6260:
	defw l6260_fin,6260		;9e49   6260
	defb 052h,053h,025h,0efh,0ddh,016h,028h,011h,029h,03ah	;9e4d   RS%=USR5(0):
	defb 08bh,020h,050h,04dh,025h,0efh,011h,020h,0dah	;9e57   IF PM%=0 THEN
	defb 020h,00dh,0f3h,084h	;9e60    2040
	defb 000h	;9e64
l6260_fin:
; ¿Saque malo?
l6270:
	defw l6270_fin,6270		;9e65   6270
	defb 08bh,020h,052h,053h,025h,0f0h,0eeh,013h,020h,0dah	;9e69   IF RS%<>2 THEN
	defb 020h,00dh,003h,09fh	;9e73    6350
	defb 000h	;9e77
l6270_fin:
; "¡FALTA!"
l6280:
	defw l6280_fin,6280		;9e78   6280
	defb 0c2h,028h,00fh,06eh,02ch,00fh,0b8h,029h,02ch,014h	;9e7c   PSET(110,184),3
	defb 000h	;9e86
l6280_fin:
; "¡FALTA!"
l6290:
	defw l6290_fin,6290		;9e87   6290
	defb 091h,020h,023h,012h,02ch,022h,046h,041h,055h,04ch,054h,020h,021h,022h,03bh	;9e8b   PRINT #1,"FAULT !";
	defb 000h	;9e9a
l6290_fin:
; "¡FALTA!"
l6300:
	defw l6300_fin,6300		;9e9b   6300
	defb 082h,020h,057h,025h,0efh,012h,020h,0d9h,020h,01ch,0e8h,003h,03ah	;9e9f   FOR W%=1 TO 1000:
	defb 083h,020h,057h,025h	;9eac   NEXT W%
	defb 000h	;9eb0
l6300_fin:
; "¡FALTA!"
l6310:
	defw l6310_fin,6310		;9eb1   6310
	defb 0afh,028h,011h,02ch,00fh,0b8h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,014h,02ch,042h,046h	;9eb5   LINE(0,184)-(255,191),3,BF
	defb 000h	;9ec9
l6310_fin:
; La primera vez se repite el saque
l6320:
	defw l6320_fin,6320		;9eca   6320
	defb 08bh,020h,0e0h,020h,046h,04ch,025h,020h,0dah	;9ece   IF NOT FL% THEN
	defb 020h,046h,04ch,025h,0efh,054h,052h,055h,045h,025h,03ah	;9ed7    FL%=TRUE%:
	defb 089h,020h,00dh,009h,09eh	;9ee2   GOTO 6230
	defb 000h	;9ee7
l6320_fin:
; A la segunda, doble falta: el punto es del otro
l6330:
	defw l6330_fin,6330		;9ee8   6330
	defb 052h,053h,025h,0efh,012h,0f2h,028h,053h,050h,025h,020h,0fbh,020h,013h,029h	;9eec   RS%=1-(SP% MOD 2)
	defb 000h	;9efb
l6330_fin:
; Separacion
l6340:
	defw l6340_fin,6340		;9efc   6340
	defb 03ah,08fh,0e6h	;9f00   '
	defb 000h	;9f03
l6340_fin:
; ¿De quien es el punto?
l6350:
	defw l6350_fin,6350		;9f04   6350
	defb 08bh,020h,052h,053h,025h,0efh,012h,020h,0dah	;9f08   IF RS%=1 THEN
	defb 020h,00dh,0c9h,09fh	;9f11    6460
	defb 000h	;9f15
l6350_fin:
; De la izquierda: baja la musica
l6360:
	defw l6360_fin,6360		;9f16   6360
	defb 0c1h,022h,056h,031h,035h,04ch,031h,036h,046h,045h,044h,04ch,038h,043h,022h,03ah	;9f1a   PLAY"V15L16FEDL8C":
	defb 053h,04ch,025h,0efh,053h,04ch,025h,0f1h,012h	;9f2a   SL%=SL%+1
	defb 000h	;9f33
l6360_fin:
; 40, o iguales
l6370:
	defw l6370_fin,6370		;9f34   6370
	defb 08bh,020h,053h,04ch,025h,0efh,014h,020h,0dah	;9f38   IF SL%=3 THEN
	defb 020h,00dh,042h,0a0h	;9f41    6530
	defb 000h	;9f45
l6370_fin:
; Gana el juego
l6380:
	defw l6380_fin,6380		;9f46   6380
	defb 08bh,020h,053h,04ch,025h,0efh,015h,020h,0dah	;9f4a   IF SL%=4 THEN
	defb 020h,00dh,070h,0a0h	;9f53    6560
	defb 000h	;9f57
l6380_fin:
; Iguales a cinco es volver a iguales
l6390:
	defw l6390_fin,6390		;9f58   6390
	defb 08bh,020h,053h,04ch,025h,0efh,016h,020h,0dah	;9f5c   IF SL%=5 THEN
	defb 020h,00dh,042h,0a0h	;9f65    6530
	defb 000h	;9f69
l6390_fin:
; Dos seguidos desde iguales: gana el juego
l6400:
	defw l6400_fin,6400		;9f6a   6400
	defb 08bh,020h,053h,04ch,025h,0efh,017h,020h,0dah	;9f6e   IF SL%=6 THEN
	defb 020h,00dh,070h,0a0h	;9f77    6560
	defb 000h	;9f7b
l6400_fin:
; El marcador
l6410:
	defw l6410_fin,6410		;9f7c   6410
	defb 08dh,020h,00dh,096h,0a3h	;9f80   GOSUB 6920
	defb 000h	;9f85
l6410_fin:
; Se cambia de lado para sacar
l6420:
	defw l6420_fin,6420		;9f86   6420
	defb 053h,043h,025h,0efh,028h,053h,043h,025h,0f1h,012h,029h,020h,0fbh,020h,013h	;9f8a   SC%=(SC%+1) MOD 2
	defb 000h	;9f99
l6420_fin:
; En dobles sacan los cuatro por turno, tambien dentro del mismo juego
l6430:
	defw l6430_fin,6430		;9f9a   6430
	defb 08bh,020h,050h,04dh,025h,0efh,014h,020h,0dah	;9f9e   IF PM%=3 THEN
	defb 020h,053h,050h,025h,0efh,028h,053h,050h,025h,0f1h,012h,029h,020h,0fbh,020h,015h	;9fa7    SP%=(SP%+1) MOD 4
	defb 000h	;9fb7
l6430_fin:
; Otro punto
l6440:
	defw l6440_fin,6440		;9fb8   6440
	defb 089h,020h,00dh,0d6h,09dh	;9fbc   GOTO 6190
	defb 000h	;9fc1
l6440_fin:
; Separacion
l6450:
	defw l6450_fin,6450		;9fc2   6450
	defb 03ah,08fh,0e6h	;9fc6   '
	defb 000h	;9fc9
l6450_fin:
; De la derecha: sube la musica
l6460:
	defw l6460_fin,6460		;9fca   6460
	defb 0c1h,022h,056h,031h,035h,04ch,031h,036h,043h,045h,047h,045h,04ch,038h,043h,022h,03ah	;9fce   PLAY"V15L16CEGEL8C":
	defb 053h,052h,025h,0efh,053h,052h,025h,0f1h,012h	;9fdf   SR%=SR%+1
	defb 000h	;9fe8
l6460_fin:
; Lo mismo que para la izquierda
l6470:
	defw l6470_fin,6470		;9fe9   6470
	defb 08bh,020h,053h,052h,025h,0efh,014h,020h,0dah	;9fed   IF SR%=3 THEN
	defb 020h,00dh,042h,0a0h	;9ff6    6530
	defb 000h	;9ffa
l6470_fin:
; Lo mismo que para la izquierda
l6480:
	defw l6480_fin,6480		;9ffb   6480
	defb 08bh,020h,053h,052h,025h,0efh,015h,020h,0dah	;9fff   IF SR%=4 THEN
	defb 020h,00dh,070h,0a0h	;a008    6560
	defb 000h	;a00c
l6480_fin:
; Lo mismo que para la izquierda
l6490:
	defw l6490_fin,6490		;a00d   6490
	defb 08bh,020h,053h,052h,025h,0efh,016h,020h,0dah	;a011   IF SR%=5 THEN
	defb 020h,00dh,042h,0a0h	;a01a    6530
	defb 000h	;a01e
l6490_fin:
; Lo mismo que para la izquierda
l6500:
	defw l6500_fin,6500		;a01f   6500
	defb 08bh,020h,053h,052h,025h,0efh,017h,020h,0dah	;a023   IF SR%=6 THEN
	defb 020h,00dh,070h,0a0h	;a02c    6560
	defb 000h	;a030
l6500_fin:
; Lo mismo que para la izquierda
l6510:
	defw l6510_fin,6510		;a031   6510
	defb 089h,020h,00dh,07bh,09fh	;a035   GOTO 6410
	defb 000h	;a03a
l6510_fin:
; Separacion
l6520:
	defw l6520_fin,6520		;a03b   6520
	defb 03ah,08fh,0e6h	;a03f   '
	defb 000h	;a042
l6520_fin:
; Si van iguales, los dos a 4: "DU" en el marcador
l6530:
	defw l6530_fin,6530		;a043   6530
	defb 08bh,020h,053h,04ch,025h,0efh,053h,052h,025h,020h,0dah	;a047   IF SL%=SR% THEN
	defb 020h,053h,04ch,025h,0efh,015h,03ah	;a052    SL%=4:
	defb 053h,052h,025h,0efh,015h	;a059   SR%=4
	defb 000h	;a05e
l6530_fin:
; y a seguir
l6540:
	defw l6540_fin,6540		;a05f   6540
	defb 089h,020h,00dh,07bh,09fh	;a063   GOTO 6410
	defb 000h	;a068
l6540_fin:
; Separacion
l6550:
	defw l6550_fin,6550		;a069   6550
	defb 03ah,08fh,0e6h	;a06d   '
	defb 000h	;a070
l6550_fin:
; Acaba un juego: espera y musiquilla
l6560:
	defw l6560_fin,6560		;a071   6560
	defb 082h,020h,057h,025h,0efh,012h,020h,0d9h,020h,01ch,0e8h,003h,03ah	;a075   FOR W%=1 TO 1000:
	defb 083h,020h,057h,025h	;a082   NEXT W%
	defb 000h	;a086
l6560_fin:
; Acaba un juego: espera y musiquilla
l6570:
	defw l6570_fin,6570		;a087   6570
	defb 08dh,020h,00dh,039h,096h	;a08b   GOSUB 4920
	defb 000h	;a090
l6570_fin:
; Un juego mas para quien lo gana
l6580:
	defw l6580_fin,6580		;a091   6580
	defb 08bh,020h,053h,04ch,025h,0eeh,053h,052h,025h,020h,0dah	;a095   IF SL%>SR% THEN
	defb 020h,053h,04ch,025h,028h,053h,054h,025h,029h,0efh,053h,04ch,025h,028h,053h,054h,025h,029h,0f1h,012h,020h	;a0a0    SL%(ST%)=SL%(ST%)+1 
	defb 03ah,0a1h,020h,053h,052h,025h,028h,053h,054h,025h,029h,0efh,053h,052h,025h,028h,053h,054h,025h,029h,0f1h,012h	;a0b5   ELSE SR%(ST%)=SR%(ST%)+1
	defb 000h	;a0cb
l6580_fin:
; Los puntos a cero
l6590:
	defw l6590_fin,6590		;a0cc   6590
	defb 053h,04ch,025h,0efh,011h,03ah	;a0d0   SL%=0:
	defb 053h,052h,025h,0efh,011h,03ah	;a0d6   SR%=0:
	defb 08dh,020h,00dh,096h,0a3h	;a0dc   GOSUB 6920
	defb 000h	;a0e1
l6590_fin:
; Saca el siguiente
l6600:
	defw l6600_fin,6600		;a0e2   6600
	defb 08bh,020h,050h,04dh,025h,0f0h,0eeh,014h,020h,0dah	;a0e6   IF PM%<>3 THEN
	defb 020h,053h,050h,025h,0efh,028h,053h,050h,025h,0f1h,012h,029h,020h,0fbh,020h,013h,020h	;a0f0    SP%=(SP%+1) MOD 2 
	defb 03ah,0a1h,020h,053h,050h,025h,0efh,028h,053h,050h,025h,0f1h,012h,029h,020h,0fbh,020h,015h	;a101   ELSE SP%=(SP%+1) MOD 4
	defb 000h	;a113
l6600_fin:
; desde el primer lado
l6610:
	defw l6610_fin,6610		;a114   6610
	defb 053h,043h,025h,0efh,011h	;a118   SC%=0
	defb 000h	;a11d
l6610_fin:
; El set es del primero que llega a cuatro juegos, sin dos de diferencia
l6620:
	defw l6620_fin,6620		;a11e   6620
	defb 08bh,020h,053h,04ch,025h,028h,053h,054h,025h,029h,0f0h,0eeh,015h,020h,0f6h,020h,053h,052h,025h,028h,053h,054h,025h,029h	;a122   IF SL%(ST%)<>4 AND SR%(ST%)<>4 THEN
	defb 0f0h,0eeh,015h,020h,0dah	;a13a
	defb 020h,00dh,0d6h,09dh	;a13f    6190
	defb 000h	;a143
l6620_fin:
; Separacion
l6630:
	defw l6630_fin,6630		;a144   6630
	defb 03ah,08fh,0e6h	;a148   '
	defb 000h	;a14b
l6630_fin:
; Quien gana el set
l6640:
	defw l6640_fin,6640		;a14c   6640
	defb 08bh,020h,053h,04ch,025h,028h,053h,054h,025h,029h,0eeh,053h,052h,025h,028h,053h,054h,025h,029h,020h,0dah	;a150   IF SL%(ST%)>SR%(ST%) THEN
	defb 020h,04dh,04ch,025h,0efh,04dh,04ch,025h,0f1h,012h,03ah	;a165    ML%=ML%+1:
	defb 057h,050h,024h,0efh,022h,04ch,045h,046h,054h,022h,020h	;a170   WP$="LEFT" 
	defb 03ah,0a1h,020h,04dh,052h,025h,0efh,04dh,052h,025h,0f1h,012h,03ah	;a17b   ELSE MR%=MR%+1:
	defb 057h,050h,024h,0efh,022h,052h,049h,047h,048h,054h,022h	;a188   WP$="RIGHT"
	defb 000h	;a193
l6640_fin:
; Si era el tercero, o si uno gana los dos primeros, se acaba el partido
l6650:
	defw l6650_fin,6650		;a194   6650
	defb 053h,054h,025h,0efh,053h,054h,025h,0f1h,012h,03ah	;a198   ST%=ST%+1:
	defb 08bh,020h,053h,054h,025h,0efh,014h,020h,0dah	;a1a2   IF ST%=3 THEN
	defb 020h,00dh,047h,0a2h	;a1ab    6740
	defb 000h	;a1af
l6650_fin:
; Si era el tercero, o si uno gana los dos primeros, se acaba el partido
l6660:
	defw l6660_fin,6660		;a1b0   6660
	defb 08bh,020h,053h,054h,025h,0efh,013h,020h,0f6h,020h,04dh,04ch,025h,0f2h,04dh,052h,025h,0f0h,0eeh,011h,020h,0dah	;a1b4   IF ST%=2 AND ML%-MR%<>0 THEN
	defb 020h,00dh,047h,0a2h	;a1ca    6740
	defb 000h	;a1ce
l6660_fin:
; Separacion
l6670:
	defw l6670_fin,6670		;a1cf   6670
	defb 03ah,08fh,0e6h	;a1d3   '
	defb 000h	;a1d6
l6670_fin:
; "Un set para..." LEFT o RIGHT
l6680:
	defw l6680_fin,6680		;a1d7   6680
	defb 0c2h,028h,00fh,034h,02ch,00fh,0b8h,029h,02ch,014h	;a1db   PSET(52,184),3
	defb 000h	;a1e5
l6680_fin:
; "Un set para..." LEFT o RIGHT
l6690:
	defw l6690_fin,6690		;a1e6   6690
	defb 0bdh,020h,012h,03ah	;a1ea   COLOR 1:
	defb 091h,020h,023h,012h,02ch,022h,041h,020h,053h,045h,054h,020h,057h,04fh,04eh,020h,042h,059h,020h,0a2h,022h,03bh	;a1ee   PRINT #1,"A SET WON BY 「";
	defb 000h	;a204
l6690_fin:
; "Un set para..." LEFT o RIGHT
l6700:
	defw l6700_fin,6700		;a205   6700
	defb 0bdh,020h,00fh,00fh,03ah	;a209   COLOR 15:
	defb 091h,020h,023h,012h,02ch,057h,050h,024h,03bh	;a20e   PRINT #1,WP$;
	defb 000h	;a217
l6700_fin:
; "Un set para..." LEFT o RIGHT
l6710:
	defw l6710_fin,6710		;a218   6710
	defb 0bdh,020h,012h,03ah	;a21c   COLOR 1:
	defb 091h,020h,023h,012h,02ch,022h,0a3h,022h,03bh	;a220   PRINT #1,"」";
	defb 000h	;a229
l6710_fin:
; y a por el siguiente
l6720:
	defw l6720_fin,6720		;a22a   6720
	defb 08dh,020h,00dh,041h,0a3h,03ah	;a22e   GOSUB 6870:
	defb 053h,043h,025h,0efh,011h,03ah	;a234   SC%=0:
	defb 089h,020h,00dh,0d6h,09dh	;a23a   GOTO 6190
	defb 000h	;a23f
l6720_fin:
; Separacion
l6730:
	defw l6730_fin,6730		;a240   6730
	defb 03ah,08fh,0e6h	;a244   '
	defb 000h	;a247
l6730_fin:
; "El partido es de..." LEFT o RIGHT
l6740:
	defw l6740_fin,6740		;a248   6740
	defb 08bh,020h,04dh,04ch,025h,0eeh,04dh,052h,025h,020h,0dah	;a24c   IF ML%>MR% THEN
	defb 020h,057h,050h,024h,0efh,022h,04ch,045h,046h,054h,022h,020h	;a257    WP$="LEFT" 
	defb 03ah,0a1h,020h,057h,050h,024h,0efh,022h,052h,049h,047h,048h,054h,022h	;a263   ELSE WP$="RIGHT"
	defb 000h	;a271
l6740_fin:
; "El partido es de..." LEFT o RIGHT
l6750:
	defw l6750_fin,6750		;a272   6750
	defb 0c2h,028h,00fh,02ah,02ch,00fh,0b8h,029h,02ch,014h	;a276   PSET(42,184),3
	defb 000h	;a280
l6750_fin:
; "El partido es de..." LEFT o RIGHT
l6760:
	defw l6760_fin,6760		;a281   6760
	defb 0bdh,020h,012h,03ah	;a285   COLOR 1:
	defb 091h,020h,023h,012h,02ch,022h,041h,020h,04dh,041h,054h,043h,048h,020h,057h,04fh,04eh,020h,042h,059h,020h,0a2h,022h,03bh	;a289   PRINT #1,"A MATCH WON BY 「";
	defb 000h	;a2a1
l6760_fin:
; "El partido es de..." LEFT o RIGHT
l6770:
	defw l6770_fin,6770		;a2a2   6770
	defb 0bdh,020h,00fh,00fh,03ah	;a2a6   COLOR 15:
	defb 091h,020h,023h,012h,02ch,057h,050h,024h,03bh	;a2ab   PRINT #1,WP$;
	defb 000h	;a2b4
l6770_fin:
; "El partido es de..." LEFT o RIGHT
l6780:
	defw l6780_fin,6780		;a2b5   6780
	defb 0bdh,020h,012h,03ah	;a2b9   COLOR 1:
	defb 091h,020h,023h,012h,02ch,022h,0a3h,022h,03bh	;a2bd   PRINT #1,"」";
	defb 000h	;a2c6
l6780_fin:
; "El partido es de..." LEFT o RIGHT
l6790:
	defw l6790_fin,6790		;a2c7   6790
	defb 08dh,020h,00dh,041h,0a3h	;a2cb   GOSUB 6870
	defb 000h	;a2d0
l6790_fin:
; "¿Otra partida?"
l6800:
	defw l6800_fin,6800		;a2d1   6800
	defb 0c2h,028h,00fh,014h,02ch,00fh,0b8h,029h,02ch,014h	;a2d5   PSET(20,184),3
	defb 000h	;a2df
l6800_fin:
; "¿Otra partida?"
l6810:
	defw l6810_fin,6810		;a2e0   6810
	defb 091h,020h,023h,012h,02ch,022h,0f3h,093h,092h,0e1h,0e4h,0deh,020h,0f4h,0f8h,0efh,09dh,096h,020h,03fh,020h,022h,03bh	;a2e4   PRINT #1,"もういちと゛ やりますか ? ";
	defb 000h	;a2fb
l6810_fin:
; Con un boton, otra igual; si pasan ocho segundos, a la portada
l6820:
	defw l6820_fin,6820		;a2fc   6820
	defb 049h,054h,0efh,0cbh	;a300   IT=TIME
	defb 000h	;a304
l6820_fin:
; Con un boton, otra igual; si pasan ocho segundos, a la portada
l6830:
	defw l6830_fin,6830		;a305   6830
	defb 08bh,020h,0cbh,0f2h,049h,054h,0eeh,01ch,0f4h,001h,020h,0dah	;a309   IF TIME-IT>500 THEN
	defb 020h,00dh,0f3h,084h	;a315    2040
	defb 000h	;a319
l6830_fin:
; Con un boton, otra igual; si pasan ocho segundos, a la portada
l6840:
	defw l6840_fin,6840		;a31a   6840
	defb 08dh,020h,00dh,06bh,095h,03ah	;a31e   GOSUB 4800:
	defb 08bh,020h,054h,050h,025h,020h,0dah	;a324   IF TP% THEN
	defb 020h,00dh,03bh,097h	;a32b    5040
	defb 000h	;a32f
l6840_fin:
; Con un boton, otra igual; si pasan ocho segundos, a la portada
l6850:
	defw l6850_fin,6850		;a330   6850
	defb 089h,020h,00dh,004h,0a3h	;a334   GOTO 6830
	defb 000h	;a339
l6850_fin:
; Separacion
l6860:
	defw l6860_fin,6860		;a33a   6860
	defb 03ah,08fh,0e6h	;a33e   '
	defb 000h	;a341
l6860_fin:

espera_y_borra:
; Un rato con el letrero, y lo quita
l6870:
	defw l6870_fin,6870		;a342   6870
	defb 082h,020h,057h,025h,0efh,012h,020h,0d9h,020h,01ch,0dch,005h,03ah	;a346   FOR W%=1 TO 1500:
	defb 083h,020h,057h,025h	;a353   NEXT W%
	defb 000h	;a357
l6870_fin:
; Un rato con el letrero, y lo quita
l6880:
	defw l6880_fin,6880		;a358   6880
	defb 0afh,028h,011h,02ch,00fh,0b8h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,014h,02ch,042h,046h	;a35c   LINE(0,184)-(255,191),3,BF
	defb 000h	;a370
l6880_fin:
; Un rato con el letrero, y lo quita
l6890:
	defw l6890_fin,6890		;a371   6890
	defb 08eh	;a375   RETURN
	defb 000h	;a376
l6890_fin:
; Separacion
l6900:
	defw l6900_fin,6900		;a377   6900
	defb 03ah,08fh,0e6h	;a37b   '
	defb 000h	;a37e
l6900_fin:
; Los puntos y los juegos, para el codigo maquina, que los escribe
l6910:
	defw l6910_fin,6910		;a37f   6910
	defb 03ah,08fh,0e6h,044h,072h,061h,077h,020h,073h,063h,06fh,072h,065h,020h,062h,06fh,061h,072h,064h	;a383   'Draw score board
	defb 000h	;a396
l6910_fin:

marcador:
; Los puntos y los juegos, para el codigo maquina, que los escribe
l6920:
	defw l6920_fin,6920		;a397   6920
	defb 098h,020h,00ch,003h,0efh,02ch,053h,04ch,025h	;a39b   POKE &HEF03,SL%
	defb 000h	;a3a4
l6920_fin:
; Los puntos y los juegos, para el codigo maquina, que los escribe
l6930:
	defw l6930_fin,6930		;a3a5   6930
	defb 098h,020h,00ch,004h,0efh,02ch,053h,052h,025h	;a3a9   POKE &HEF04,SR%
	defb 000h	;a3b2
l6930_fin:
; Los puntos y los juegos, para el codigo maquina, que los escribe
l6940:
	defw l6940_fin,6940		;a3b3   6940
	defb 082h,020h,049h,025h,0efh,011h,020h,0d9h,020h,013h	;a3b7   FOR I%=0 TO 2
	defb 000h	;a3c1
l6940_fin:
; Los puntos y los juegos, para el codigo maquina, que los escribe
l6950:
	defw l6950_fin,6950		;a3c2   6950
	defb 098h,020h,00ch,005h,0efh,0f1h,013h,0f3h,049h,025h,02ch,053h,04ch,025h,028h,049h,025h,029h	;a3c6   POKE &HEF05+2*I%,SL%(I%)
	defb 000h	;a3d8
l6950_fin:
; Los puntos y los juegos, para el codigo maquina, que los escribe
l6960:
	defw l6960_fin,6960		;a3d9   6960
	defb 098h,020h,00ch,006h,0efh,0f1h,013h,0f3h,049h,025h,02ch,053h,052h,025h,028h,049h,025h,029h	;a3dd   POKE &HEF06+2*I%,SR%(I%)
	defb 000h	;a3ef
l6960_fin:
; Los puntos y los juegos, para el codigo maquina, que los escribe
l6970:
	defw l6970_fin,6970		;a3f0   6970
	defb 083h,020h,049h,025h	;a3f4   NEXT I%
	defb 000h	;a3f8
l6970_fin:
; Los puntos y los juegos, para el codigo maquina, que los escribe
l6980:
	defw l6980_fin,6980		;a3f9   6980
	defb 044h,04dh,025h,0efh,0ddh,015h,028h,011h,029h	;a3fd   DM%=USR4(0)
	defb 000h	;a406
l6980_fin:
; Los puntos y los juegos, para el codigo maquina, que los escribe
l6990:
	defw l6990_fin,6990		;a407   6990
	defb 08eh	;a40b   RETURN
	defb 000h	;a40c
l6990_fin:
; "Este es el final del programa"
l7000:
	defw l7000_fin,7000		;a40d   7000
	defb 03ah,08fh,0e6h	;a411   '
	defb 000h	;a414
l7000_fin:
; "Este es el final del programa"
l7010:
	defw l7010_fin,7010		;a415   7010
	defb 03ah,08fh,0e6h,054h,068h,069h,073h,020h,069h,073h,020h,074h,068h,065h,020h,065h,06eh,064h,020h,06fh,066h,020h,074h,068h	;a419   'This is the end of this program !
	defb 069h,073h,020h,070h,072h,06fh,067h,072h,061h,06dh,020h,021h	;a431
	defb 000h	;a43d
l7010_fin:
; "Gracias en especial a M. Mazda"
l7020:
	defw l7020_fin,7020		;a43e   7020
	defb 03ah,08fh,0e6h,053h,070h,065h,063h,069h,061h,06ch,020h,074h,068h,061h,06eh,06bh,073h,020h,074h,06fh,020h,04dh,02eh,020h	;a442   'Special thanks to M. Mazda.
	defb 04dh,061h,07ah,064h,061h,02eh	;a45a
	defb 000h	;a460
l7020_fin:

; No hay mas lineas
	defw 00000h		;a461

; ----------------------------------------------------------------------
; DATOS resto_variables: Restos: las variables del BASIC del autor cuando
;   grabo la memoria. No las lee nadie
;   0xa463..0xa67f  (540 bytes)
DATA_resto_variables:
	defb 000h,06eh,000h,000h,000h,06fh,0ffh,002h,046h,041h,000h,000h,004h,044h,04dh,040h	; a463  .n...o..FA...DM@
	defb 054h,078h,098h,003h,054h,04dh,018h,091h,083h,002h,044h,04dh,000h,000h,002h,049h	; a473  Tx..TM....DM...I
	defb 000h,003h,000h,002h,043h,000h,00eh,000h,002h,053h,050h,000h,000h,002h,058h,046h	; a483  ....C....SP...XF
	defb 01ah,000h,002h,059h,000h,04fh,000h,002h,058h,000h,0c0h,0ffh,002h,058h,049h,096h	; a493  ...Y.O..X....XI.
	defb 000h,002h,058h,04ch,000h,000h,002h,04dh,044h,001h,000h,002h,053h,054h,000h,000h	; a4a3  ..XL...MD...ST..
	defb 002h,058h,031h,000h,000h,002h,058h,032h,007h,000h,002h,054h,049h,050h,000h,002h	; a4b3  .X1...X2...TIP..
	defb 054h,04ch,032h,000h,002h,054h,000h,031h,000h,002h,057h,000h,0cah,003h,002h,050h	; a4c3  TL2..T.1..W....P
	defb 04dh,000h,000h,004h,049h,054h,045h,019h,031h,040h,002h,054h,050h,000h,000h,002h	; a4d3  M...ITE.1@.TP...
	defb 044h,052h,000h,000h,002h,044h,046h,01ah,000h,002h,053h,04ch,000h,000h,002h,053h	; a4e3  DR...DF...SL...S
	defb 052h,000h,000h,002h,04dh,04ch,000h,000h,002h,04dh,052h,000h,000h,002h,053h,043h	; a4f3  R...ML...MR...SC
	defb 000h,000h,002h,046h,04ch,000h,000h,002h,052h,053h,001h,000h,002h,052h,046h,00bh	; a503  ...FL...RS...RF.
	defb 000h,001h,004h,000h,001h,000h,002h,000h,003h,000h,002h,000h,003h,053h,043h,00ch	; a513  .............SC.
	defb 000h,001h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,047h,046h	; a523  ..............GF
	defb 00ch,000h,001h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,053h	; a533  ...............S
	defb 04ch,009h,000h,001h,003h,000h,000h,000h,000h,000h,000h,000h,002h,053h,052h,009h	; a543  L............SR.
	defb 000h,001h,003h,000h,000h,000h,000h,000h,000h,000h,003h,04bh,04eh,00fh,000h,001h	; a553  ...........KN...
	defb 004h,000h,008h,0d3h,082h,007h,0e9h,082h,00ch,0feh,082h,00ch,018h,083h,002h,04bh	; a563  ...............K
	defb 043h,00bh,000h,001h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,000h	; a573  C...............
	defb 001h,000h,002h,053h,052h,009h,000h,001h,003h,000h,001h,000h,004h,000h,004h,000h	; a583  ...SR...........
	defb 003h,04bh,04eh,00fh,000h,001h,004h,000h,008h,0d3h,082h,007h,0e9h,082h,00ch,0feh	; a593  .KN.............
	defb 082h,00ch,018h,083h,002h,04bh,043h,00bh,000h,001h,004h,000h,001h,000h,001h,000h	; a5a3  .....KC.........
	defb 001h,000h,000h,000h,000h,003h,000h,000h,000h,000h,000h,000h,000h,002h,053h,052h	; a5b3  ..............SR
	defb 009h,000h,001h,003h,000h,000h,000h,000h,000h,000h,000h,003h,04bh,04eh,00fh,000h	; a5c3  ............KN..
	defb 001h,004h,000h,008h,0d3h,082h,007h,0e9h,082h,00ch,0feh,082h,00ch,018h,083h,002h	; a5d3  ................
	defb 04bh,043h,00bh,000h,001h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a5e3  KC..............
	defb 000h,002h,000h,003h,053h,043h,00ch,000h,001h,003h,000h,000h,000h,000h,000h,000h	; a5f3  ....SC..........
	defb 000h,000h,000h,000h,003h,047h,046h,00ch,000h,001h,003h,000h,000h,000h,000h,000h	; a603  .....GF.........
	defb 000h,000h,000h,000h,000h,002h,053h,04ch,009h,000h,001h,003h,000h,000h,000h,000h	; a613  ......SL........
	defb 000h,000h,000h,002h,053h,052h,009h,000h,001h,003h,000h,000h,000h,000h,000h,000h	; a623  ....SR..........
	defb 000h,003h,04bh,04eh,00fh,000h,001h,004h,000h,008h,0d3h,082h,007h,0e9h,082h,00ch	; a633  ..KN............
	defb 0feh,082h,00ch,018h,083h,002h,04bh,043h,00bh,000h,001h,004h,000h,001h,000h,001h	; a643  ......KC........
	defb 000h,000h,000h,000h,000h,043h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h	; a653  .....C..........
	defb 000h,001h,000h,000h,000h,001h,000h,001h,000h,003h,083h,002h,04bh,043h,00bh,000h	; a663  ............KC..
	defb 001h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,043h	; a673  ...........C

; ----------------------------------------------------------------------
; DATOS resto_marine_battle: Restos: codigo maquina de Marine Battle, otro
;   cartucho de ASCII de 1983, en la misma direccion que alli. No lo ejecuta
;   nadie
;   0xa67f..0xac00  (1409 bytes)
DATA_resto_marine_battle:
	defb 000h,0c9h,087h,026h,000h,06fh,001h,0efh,0a6h,009h,07eh,05fh,0afh,0cdh,093h,000h	; a67f  ...&.o....~_....
	defb 023h,07eh,05fh,03eh,001h,0cdh,093h,000h,03eh,008h,01eh,00fh,0cdh,093h,000h,0c9h	; a68f  #~_>....>.......
	defb 0b7h,020h,01ch,03ch,032h,099h,0e0h,021h,0a0h,018h,0cdh,034h,0a8h,0e6h,001h,03eh	; a69f  . .<2..!...4...>
	defb 0bbh,028h,005h,03dh,001h,017h,000h,009h,022h,09ah,0e0h,0cdh,04dh,000h,0c9h,03ch	; a6af  .(.=...."...M..<
	defb 032h,099h,0e0h,03ah,09ah,0e0h,0feh,0a0h,028h,008h,03ah,00dh,0e0h,0feh,029h,0c0h	; a6bf  2..:....(.:...).
	defb 018h,006h,03ah,00dh,0e0h,0feh,002h,0c0h,03eh,014h,032h,09ch,0e0h,03eh,002h,021h	; a6cf  ..:.....>.2..>.!
	defb 05dh,019h,0cdh,04dh,000h,0afh,023h,0cdh,04dh,000h,03eh,005h,032h,0a1h,0e0h,0c3h	; a6df  ]..M..#.M.>.2...
	defb 057h,0a6h,035h,000h,047h,000h,055h,000h,06bh,000h,03ah,0a0h,0e0h,0b7h,020h,053h	; a6ef  W.5.G.U.k.:... S
	defb 03ah,09eh,0e0h,0feh,0d1h,020h,032h,03ah,017h,0e0h,0feh,001h,028h,013h,0b7h,0c2h	; a6ff  :.... 2:....(...
	defb 0b7h,0a7h,03ah,013h,0e0h,0feh,02ch,0d2h,0b7h,0a7h,0cdh,034h,0a8h,0b7h,0c2h,0b7h	; a70f  ..:...,....4....
	defb 0a7h,03eh,008h,032h,09eh,0e0h,03eh,00ch,021h,006h,01bh,0cdh,04dh,000h,03ah,013h	; a71f  .>.2..>.!...M.:.
	defb 0e0h,03ch,03ch,087h,087h,032h,09fh,0e0h,0c9h,03ah,09eh,0e0h,03ch,032h,09eh,0e0h	; a72f  .<<..2...:..<2..
	defb 0feh,02ah,020h,074h,03eh,001h,032h,0a0h,0e0h,03eh,00eh,021h,006h,01bh,0cdh,04dh	; a73f  .* t>.2..>.!...M
	defb 000h,018h,065h,03ch,032h,0a0h,0e0h,0feh,020h,020h,039h,0afh,032h,0a0h,0e0h,032h	; a74f  ..e<2...  9.2..2
	defb 0a2h,0e0h,03eh,004h,032h,0a3h,0e0h,03eh,0d1h,032h,09eh,0e0h,021h,008h,0e0h,006h	; a75f  ..>.2..>.2..!...
	defb 003h,0afh,086h,023h,010h,0fch,0b7h,028h,03fh,021h,00ah,0e0h,07eh,0b7h,020h,005h	; a76f  ...#...(?!..~. .
	defb 036h,009h,02bh,018h,0f7h,035h,011h,09ah,018h,021h,008h,0e0h,001h,004h,000h,0cdh	; a77f  6.+..5...!......
	defb 05ch,000h,018h,024h,03ah,00dh,0e0h,087h,087h,047h,03ah,09fh,0e0h,090h,0feh,011h	; a78f  \..$:....G:.....
	defb 038h,004h,0feh,0fch,038h,012h,0afh,032h,0a0h,0e0h,03ch,032h,0a2h,0e0h,03eh,004h	; a79f  8...8..2..<2..>.
	defb 032h,0a3h,0e0h,03eh,0d1h,032h,09eh,0e0h,021h,006h,01bh,0cdh,04ah,000h,0feh,00ch	; a7af  2..>.2..!...J...
	defb 020h,003h,03ch,018h,00fh,0feh,00dh,020h,003h,03dh,018h,008h,0feh,00eh,020h,003h	; a7bf   .<.... .=.... .
	defb 03ch,018h,001h,03dh,0cdh,04dh,000h,03ah,09eh,0e0h,021h,004h,01bh,0cdh,04dh,000h	; a7cf  <..=.M.:..!...M.
	defb 03ah,09fh,0e0h,023h,0cdh,04dh,000h,03eh,007h,01eh,0a8h,0cdh,093h,000h,03ah,0a3h	; a7df  :..#.M.>......:.
	defb 0e0h,0b7h,0c8h,03dh,032h,0a3h,0e0h,020h,008h,03eh,008h,01eh,000h,0cdh,093h,000h	; a7ef  ...=2.. .>......
	defb 0c9h,087h,026h,000h,06fh,001h,026h,0a8h,009h,03ah,0a2h,0e0h,0b7h,028h,004h,001h	; a7ff  ..&.o.&..:...(..
	defb 006h,000h,009h,07eh,05fh,0afh,0cdh,093h,000h,023h,07eh,05fh,03eh,001h,0cdh,093h	; a80f  ...~_....#~_>...
	defb 000h,03eh,008h,01eh,00fh,0cdh,093h,000h,0c9h,057h,003h,03bh,002h,0ach,001h,040h	; a81f  .>.......W.;...@
	defb 000h,050h,000h,06bh,000h,0c5h,03ah,08fh,0e0h,047h,087h,087h,080h,03ch,032h,08fh	; a82f  .P.k..:..G...<2.
	defb 0e0h,0c1h,0c9h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a83f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a84f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a85f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a86f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a87f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a88f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a89f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a90f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a91f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a92f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a93f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a94f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a95f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a96f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a97f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a98f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a99f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9df  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9ff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aaaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aabf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aacf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aadf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aaef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aaff  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab0f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab1f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab2f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab3f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab5f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab6f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab7f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab8f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab9f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abaf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abbf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abcf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abdf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abef  ................
	defb 000h	; abff

; ----------------------------------------------------------------------
; DATOS resto_marine_battle_2: Mas restos, en buena parte tambien de Marine
;   Battle. Nada del programa lee de aqui
;   0xac00..0xb000  (1024 bytes)
DATA_resto_marine_battle_2:
	defb 071h,071h,051h,041h,041h,051h,071h,071h,071h,051h,041h,041h,051h,071h,071h,071h	; ac00  qqQAAQqqqQAAQqqq
	defb 051h,041h,041h,051h,071h,071h,071h,071h,041h,041h,051h,071h,071h,071h,0fdh,014h	; ac10  QAAQqqqqAAQqqq..
	defb 0fdh,014h,05ah,005h,000h,00ch,000h,0fdh,014h,066h,0f9h,0ebh,011h,002h,002h,08fh	; ac20  ..Z......f......
	defb 001h,000h,005h,07eh,011h,0c0h,000h,084h,002h,048h,06ch,0e0h,000h,0c0h,000h,0c0h	; ac30  ...~.....Hl.....
	defb 0c0h,000h,024h,012h,0aeh,00ch,024h,012h,024h,012h,0aeh,00ch,002h,00dh,024h,012h	; ac40  ..$...$.$.....$.
	defb 0aeh,00ch,002h,00dh,048h,06ch,024h,012h,0aeh,00ch,002h,00dh,048h,024h,012h,0c0h	; ac50  ....Hl$.....H$..
	defb 000h,084h,002h,048h,05ch,00fh,05ch,00fh,09dh,05ch,00fh,09dh,00dh,001h,000h,03fh	; ac60  ...H\.\..\.....?
	defb 001h,07fh,004h,0ech,0fbh,0e1h,0fbh,05eh,00dh,0e8h,00ch,066h,046h,0b0h,000h,054h	; ac70  .......^...fF..T
	defb 008h,0f3h,000h,00ch,000h,066h,046h,044h,006h,024h,012h,024h,012h,0c0h,000h,084h	; ac80  .....fFD.$.$....
	defb 002h,0c0h,000h,024h,012h,0aeh,00ch,0e8h,00ch,066h,046h,0b0h,000h,010h,000h,0f3h	; ac90  ...$.....fF.....
	defb 000h,00ch,000h,066h,046h,042h,000h,0ffh,000h,0f2h,000h,007h,001h,0d9h,010h,0dbh	; aca0  ...fFB..........
	defb 03fh,0d6h,000h,000h,0f4h,0eah,023h,067h,041h,000h,000h,000h,000h,000h,000h,000h	; acb0  ?.....#gA.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acc0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acd0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ace0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acf0  ................
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh	; ad00  ................
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,027h,027h,027h,027h,027h,027h,027h,027h	; ad10  ........''''''''
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh	; ad20  ................
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,027h,027h,027h,027h,027h,027h,027h,027h	; ad30  ........''''''''
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh	; ad40  ................
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,027h,027h,01ch,00ch,018h,01bh,00eh,027h	; ad50  ........''.....'
	defb 02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh	; ad60  ................
	defb 02eh,02eh,02eh,02eh,02eh,02eh,020h,071h,071h,071h,071h,071h,071h,041h,041h,041h	; ad70  ...... qqqqqqAAA
	defb 041h,044h,044h,044h,044h,044h,044h,041h,051h,051h,051h,051h,051h,051h,051h,051h	; ad80  ADDDDDDAQQQQQQQQ
	defb 041h,041h,041h,041h,041h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,041h	; ad90  AAAAADDDDDDDDDDA
	defb 041h,041h,041h,041h,041h,041h,041h,041h,041h,071h,071h,071h,071h,071h,071h,071h	; ada0  AAAAAAAAAqqqqqqq
	defb 071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h,071h	; adb0  qqqqqqqqqqqqqqqq
	defb 071h,071h,071h,064h,01ch,01dh,01dh,01dh,064h,064h,064h,064h,064h,064h,064h,064h	; adc0  qqqd....dddddddd
	defb 064h,071h,071h,020h,01fh,01eh,01eh,01eh,01eh,01eh,063h,06fh,06ch,06fh,072h,020h	; add0  dqq ......color 
	defb 031h,02ch,031h,031h,02ch,031h,031h,033h,00dh,0edh,0adh,0f6h,0aeh,000h,02fh,02fh	; ade0  1,11,113......//
	defb 02fh,02fh,02fh,02fh,000h,02fh,02fh,02fh,027h,027h,027h,027h,027h,027h,027h,027h	; adf0  ////.///''''''''
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; ae00  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,020h,00eh,00ah,019h,018h,017h,027h	; ae10  ////////' .....'
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; ae20  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,027h,027h,027h,027h,027h,027h,027h	; ae30  ////////''''''''
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; ae40  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,027h,027h,027h,027h,027h,027h,027h	; ae50  ////////''''''''
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; ae60  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,027h,027h,027h,027h,027h,027h,027h	; ae70  ////////''''''''
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; ae80  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,027h,027h,011h,012h,010h,011h,027h	; ae90  ////////'''....'
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; aea0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,027h,027h,027h,027h,027h,027h,027h	; aeb0  ////////''''''''
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; aec0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,027h,027h,000h,000h,000h,000h,000h,027h	; aed0  ////////''.....'
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; aee0  ////////////////
	defb 02fh,02fh,02fh,02fh,02fh,02fh,000h,02fh,027h,027h,0fch,027h,027h,000h,027h,000h	; aef0  //////./''.''.'.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af40  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af70  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af80  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af90  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afa0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afb0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afc0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afd0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afe0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,027h	; aff0  ...............'

; ======================================================================
; CODIGO 0xb000..0xb012  (18 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS SEIS PUERTAS: las llama el BASIC con USR0 a USR5 =====
; ----------------------------------------------------------------------
usr0:		; "Call subroutine": llama a la rutina de la BIOS cuya direccion trae el parametro
	jp llama_a_la_bios		;b000
usr1:		; "Setup sprite": carga los dibujos de los sprites
	jp carga_sprites		;b003
usr2:		; "Setup PCG pattern": carga las cifras y el publico
	jp carga_cifras_y_publico		;b006
usr3:		; "Setup player, ball": coloca a los jugadores y la pelota para sacar
	jp coloca_para_sacar		;b009
usr4:		; "Write score board": pone el marcador
	jp pon_marcador		;b00c
usr5:		; "Main loop": juega un punto entero y devuelve quien lo gana
	jp juega_un_punto		;b00f

; ----------------------------------------------------------------------
; DATOS letras_marcador: Las once letras del marcador: 0, 1, 2, 3, 4, 5, 6, A,
;   D, U y el hueco
;   0xb012..0xb06a  (88 bytes)
DATA_letras_marcador:
	defb 0feh,082h,082h,082h,082h,082h,0feh,000h,002h,002h,002h,002h,002h,002h,002h,000h	; b012  ................
	defb 0feh,002h,002h,0feh,080h,080h,0feh,000h,0feh,002h,002h,0feh,002h,002h,0feh,000h	; b022  ................
	defb 082h,082h,082h,0feh,002h,002h,002h,000h,0feh,080h,080h,0feh,002h,002h,0feh,000h	; b032  ................
	defb 0feh,080h,080h,0feh,082h,082h,0feh,000h,010h,028h,044h,082h,0feh,082h,082h,000h	; b042  .........(D.....
	defb 0f8h,044h,042h,042h,042h,044h,0f8h,000h,082h,082h,082h,082h,082h,044h,038h,000h	; b052  .DBBBD.......D8.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b062  ........

; ----------------------------------------------------------------------
; DATOS coronilla: La coronilla del espectador
;   0xb06a..0xb072  (8 bytes)
DATA_coronilla:
	defb 000h,000h,000h,000h,000h,000h,000h,038h	; b06a  .......8

; ----------------------------------------------------------------------
; DATOS cara_de_frente: El espectador, mirando al centro
;   0xb072..0xb07a  (8 bytes)
DATA_cara_de_frente:
	defb 07ch,0d6h,0d6h,0d6h,07ch,010h,07ch,0ffh	; b072  |...|.|.

; ----------------------------------------------------------------------
; DATOS cara_a_la_izquierda: El espectador, mirando a la izquierda
;   0xb07a..0xb082  (8 bytes)
DATA_cara_a_la_izquierda:
	defb 07ch,0aeh,0aeh,0aeh,07ch,010h,07ch,0ffh	; b07a  |...|.|.

; ----------------------------------------------------------------------
; DATOS cara_a_la_derecha: El espectador, mirando a la derecha
;   0xb082..0xb08a  (8 bytes)
DATA_cara_a_la_derecha:
	defb 07ch,0eah,0eah,0eah,07ch,010h,07ch,0ffh	; b082  |...|.|.

; ----------------------------------------------------------------------
; DATOS color_marcador: Los colores de las once letras
;   0xb08a..0xb0e2  (88 bytes)
DATA_color_marcador:
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; b08a  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; b09a  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; b0aa  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; b0ba  ................
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; b0ca  ................
	defb 01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh	; b0da  ........

; ----------------------------------------------------------------------
; DATOS color_publico: Los colores de la coronilla y de la cara
;   0xb0e2..0xb0f2  (16 bytes)
DATA_color_publico:
	defb 01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,0fdh	; b0e2  ................

; ----------------------------------------------------------------------
; DATOS color_sobrante: Colores que no se cargan: serian los de otros dos
;   caracteres
;   0xb0f2..0xb102  (16 bytes)
DATA_color_sobrante:
	defb 01dh,01dh,01dh,01dh,01dh,01dh,01dh,0fdh,01dh,01dh,01dh,01dh,01dh,01dh,01dh,0fdh	; b0f2  ................

; ----------------------------------------------------------------------
; DATOS sprites: 18 dibujos de 16x16: la pelota, cinco del jugador de la
;   izquierda, cinco del de la derecha, cuatro con el rotulo "3D TENNIS", la
;   pelota grande de la portada, la sombra y la flecha
;   0xb102..0xb342  (576 bytes)
DATA_sprites:
	defb 000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,000h,000h,000h,000h,000h,000h	; b102  ................
	defb 000h,000h,000h,000h,000h,000h,000h,080h,080h,000h,000h,000h,000h,000h,000h,000h	; b112  ................
	defb 003h,007h,007h,0c3h,0c1h,023h,015h,009h,015h,001h,002h,002h,004h,004h,008h,008h	; b122  .....#..........
	defb 080h,0c0h,0c0h,080h,000h,0c0h,030h,00ch,000h,000h,080h,080h,040h,040h,020h,020h	; b132  ......0.....@@  
	defb 003h,007h,007h,003h,001h,003h,0c5h,0fdh,0d1h,001h,001h,001h,001h,003h,005h,001h	; b142  ................
	defb 080h,0c0h,0c0h,080h,000h,080h,040h,020h,010h,000h,080h,040h,040h,080h,000h,000h	; b152  ......@ ...@@...
	defb 003h,007h,007h,003h,001h,003h,005h,009h,011h,021h,0c1h,0c1h,001h,002h,004h,008h	; b162  .........!......
	defb 080h,0c0h,0c0h,080h,000h,080h,040h,040h,020h,020h,080h,040h,020h,020h,040h,080h	; b172  ......@@  .@  @.
	defb 003h,007h,007h,003h,001h,003h,005h,009h,005h,001h,002h,002h,004h,004h,008h,008h	; b182  ................
	defb 080h,0c0h,0c0h,080h,000h,080h,040h,040h,020h,020h,098h,098h,040h,040h,020h,020h	; b192  ......@@  ..@@  
	defb 003h,007h,007h,003h,001h,003h,00dh,031h,001h,001h,002h,002h,004h,004h,008h,008h	; b1a2  .......1........
	defb 080h,0c0h,0c0h,080h,000h,080h,067h,01fh,007h,000h,080h,080h,040h,040h,020h,020h	; b1b2  ......g.....@@  
	defb 001h,003h,003h,001h,000h,003h,00ch,030h,000h,000h,001h,001h,002h,002h,004h,004h	; b1c2  .......0........
	defb 0c0h,0e0h,0e0h,0c3h,083h,0c4h,0a8h,090h,0a8h,080h,040h,040h,020h,020h,010h,010h	; b1d2  ..........@@  ..
	defb 001h,003h,003h,001h,000h,001h,002h,004h,008h,000h,001h,002h,002h,001h,000h,000h	; b1e2  ................
	defb 0c0h,0e0h,0e0h,0c0h,080h,0c0h,0a3h,0bfh,08bh,080h,080h,080h,080h,0c0h,0a0h,080h	; b1f2  ................
	defb 001h,003h,003h,001h,000h,001h,002h,002h,004h,004h,001h,002h,004h,004h,002h,001h	; b202  ................
	defb 0c0h,0e0h,0e0h,0c0h,080h,0c0h,0a0h,090h,088h,084h,083h,083h,080h,040h,020h,010h	; b212  .............@ .
	defb 001h,003h,003h,001h,000h,001h,002h,002h,004h,004h,019h,019h,002h,002h,004h,004h	; b222  ................
	defb 0c0h,0e0h,0e0h,0c0h,080h,0c0h,0a0h,090h,0a0h,080h,040h,040h,020h,020h,010h,010h	; b232  ..........@@  ..
	defb 001h,003h,003h,001h,000h,001h,0e6h,0f8h,0e0h,000h,001h,001h,002h,002h,004h,004h	; b242  ................
	defb 0c0h,0e0h,0e0h,0c0h,080h,0c0h,0b0h,08ch,080h,080h,040h,040h,020h,020h,010h,010h	; b252  ..........@@  ..
	defb 0feh,0feh,002h,002h,002h,002h,002h,0feh,0feh,006h,006h,006h,006h,006h,0feh,0feh	; b262  ................
	defb 0feh,0feh,082h,082h,082h,082h,082h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0feh,0feh	; b272  ................
	defb 0feh,0feh,010h,010h,010h,010h,010h,018h,018h,018h,018h,018h,018h,018h,018h,018h	; b282  ................
	defb 0feh,0feh,080h,080h,080h,080h,080h,0feh,0feh,0c0h,0c0h,0c0h,0c0h,0c0h,0feh,0feh	; b292  ................
	defb 0feh,0feh,082h,082h,082h,082h,082h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h	; b2a2  ................
	defb 0feh,0feh,082h,082h,082h,082h,082h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h	; b2b2  ................
	defb 010h,010h,010h,010h,010h,010h,010h,018h,018h,018h,018h,018h,018h,018h,018h,018h	; b2c2  ................
	defb 0ffh,0ffh,080h,080h,080h,080h,080h,0ffh,0ffh,003h,003h,003h,003h,003h,0ffh,0ffh	; b2d2  ................
	defb 000h,003h,00fh,01fh,03fh,03fh,07fh,07fh,06fh,06fh,037h,039h,01fh,00fh,003h,000h	; b2e2  ....??..oo79....
	defb 000h,0c0h,0f0h,0f8h,0fch,0fch,0feh,0feh,0feh,0feh,0fch,0fch,0f8h,0f0h,0c0h,000h	; b2f2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; b302  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b312  ................
	defb 008h,00ch,0feh,0ffh,0feh,00ch,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b322  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b332  ................

; ----------------------------------------------------------------------
; DATOS fichas_al_sacar: Seis fichas de sprite: linea, columna, dibujo y
;   color. 0D1h: fuera de la pantalla
;   0xb342..0xb35a  (24 bytes)
DATA_fichas_al_sacar:
	defb 0d1h,000h,000h,00fh,0d1h,000h,004h,084h,0d1h,000h,018h,006h,0d1h,000h,004h,084h	; b342  ................
	defb 0d1h,000h,018h,006h,0d0h,000h,000h,000h	; b352  ........

; ----------------------------------------------------------------------
; DATOS asientos: Las 42 casillas donde se sienta el publico, desde 1800h
;   0xb35a..0xb384  (42 bytes)
DATA_asientos:
	defb 022h,025h,026h,028h,02dh,037h,039h,03bh,064h,065h,066h,06bh,06ch,073h,074h,079h	; b35a  "%&(-79;defklsty
	defb 07ah,07bh,0a3h,0a4h,0a8h,0a9h,0aah,0abh,0adh,0b3h,0b4h,0b5h,0b7h,0e2h,0e6h,0e7h	; b36a  z{..............
	defb 0e8h,0e9h,0eah,0ech,0f4h,0f5h,0f7h,0f8h,0f9h,0fdh	; b37a  ..........

; ======================================================================
; CODIGO 0xb384..0xb4a1  (285 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LLAMAR A LA BIOS DESDE EL BASIC =====
; ----------------------------------------------------------------------
llama_a_la_bios:		; USR0(n) llama a la direccion n. El programa solo la usa con 41h y 44h: apagar y encender la pantalla
	ld (0ef60h),sp		;b384   ; la pila del BASIC, guardada
	ld sp,0efe2h		;b388   ; pila propia, para no tocar la del BASIC
	push af			;b38b
	push hl			;b38c   ; HL apunta a DAC, donde el BASIC deja el parametro
	inc hl			;b38d
	inc hl			;b38e   ; el entero esta dos bytes mas alla
	ld e,(hl)			;b38f   ; DE, la direccion pedida
	inc hl			;b390
	ld d,(hl)			;b391
	ld hl,vuelve_de_la_bios		;b392   ; donde volver
	push hl			;b395   ; la direccion de vuelta, a la pila a mano: el Z80 no tiene CALL (HL)
	ex de,hl			;b396
	jp (hl)			;b397   ; y se salta
vuelve_de_la_bios:		; Aqui cae el RET de la BIOS
	pop hl			;b398
	pop af			;b399
	ld sp,(0ef60h)		;b39a   ; la pila del BASIC, otra vez en su sitio
	ret			;b39e

; ----------------------------------------------------------------------
; ===== PREPARAR LOS DIBUJOS =====
; ----------------------------------------------------------------------
carga_sprites:		; USR1: los 18 dibujos de 16x16 de B102 a la tabla de sprites
	ld (0ef60h),sp		;b39f   ; la pila del BASIC, guardada
	ld sp,0efe2h		;b3a3
	push af			;b3a6
	push hl			;b3a7
	call 00069h		;b3a8   ; BIOS CLRSPR - Initialises all sprites
	ld hl,0b102h		;b3ab   ; los dibujos
	ld de,03800h		;b3ae   ; donde estan los patrones de sprite en la VRAM
	ld bc,00240h		;b3b1   ; 18 dibujos de 32 bytes
	call 0005ch		;b3b4   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;b3b7
	pop af			;b3b8
	ld sp,(0ef60h)		;b3b9   ; la pila del BASIC, guardada
	ret			;b3bd
carga_cifras_y_publico:		; USR2: el marcador y los espectadores se hacen redefiniendo caracteres del primer tercio de la pantalla
	ld (0ef60h),sp		;b3be   ; la pila del BASIC, guardada
	ld sp,0efe2h		;b3c2
	push af			;b3c5
	push hl			;b3c6
	ld hl,0b012h		;b3c7   ; las once letras del marcador
	ld de,00000h		;b3ca   ; los caracteres 0 a 10
	ld bc,00058h		;b3cd   ; once de ocho bytes
	call 0005ch		;b3d0   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0b06ah		;b3d3   ; el espectador: la coronilla y la cara
	ld de,00200h		;b3d6   ; los caracteres 40h y 41h
	ld bc,00010h		;b3d9   ; dos de ocho bytes
	call 0005ch		;b3dc   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0b08ah		;b3df   ; el color de las cifras: blanco sobre negro
	ld de,02000h		;b3e2   ; los colores de los caracteres 0 a 10
	ld bc,00058h		;b3e5   ; ochenta y ocho bytes
	call 0005ch		;b3e8   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0b0e2h		;b3eb   ; los colores del espectador
	ld de,02200h		;b3ee   ; los de los caracteres 40h y 41h
	ld bc,00010h		;b3f1   ; dieciseis bytes
	call 0005ch		;b3f4   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,01800h		;b3f7   ; arriba a la izquierda, diez casillas
	ld bc,0000ah		;b3fa   ; con el caracter 10, que es un hueco: SCREEN 2 las traia puestas con los caracteres 0 a 9, que ahora son cifras
	ld a,00ah		;b3fd   ; el hueco
	call 00056h		;b3ff   ; BIOS FILVRM - Fills VRAM with value
	ld hl,01840h		;b402   ; y dos mas dos filas abajo
	ld bc,00002h		;b405   ; las que tenian el 40h y el 41h
	ld a,00ah		;b408   ; el hueco
	call 00056h		;b40a   ; BIOS FILVRM - Fills VRAM with value
	ld ix,0b35ah		;b40d   ; donde se sienta cada espectador
	ld b,02ah		;b411   ; son 42
sienta_a_uno:
	ld e,(ix+000h)		;b413   ; la casilla de su cara
	ld d,000h		;b416
	ld hl,01800h		;b418   ; la primera fila de la pantalla
	add hl,de			;b41b
	ld a,041h		;b41c   ; 41h, la cara
	call 0004dh		;b41e   ; BIOS WRTVRM - Writes data in VRAM
	ld de,00020h		;b421   ; una fila son 32 casillas
	or a			;b424
	sbc hl,de		;b425   ; la de encima
	ld a,040h		;b427   ; 40h, la coronilla
	call 0004dh		;b429   ; BIOS WRTVRM - Writes data in VRAM
	inc ix		;b42c   ; el siguiente espectador
	djnz sienta_a_uno		;b42e   ; hasta los 42
	pop hl			;b430
	pop af			;b431
	ld sp,(0ef60h)		;b432   ; la pila del BASIC, guardada
	ret			;b436
publico_mira_a_la_izquierda:		; Los 42 vuelven la cabeza a la izquierda: basta con cambiar el dibujo del caracter 41h
	ld hl,0b07ah		;b437   ; la cara mirando a la izquierda
cambia_la_cara:
	ld de,00208h		;b43a   ; el dibujo del caracter 41h
	ld bc,00008h		;b43d   ; ocho bytes, y cambian las 42 caras a la vez
	call 0005ch		;b440   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;b443
publico_mira_al_centro:		; La pelota esta cerca de la red
	ld hl,0b072h		;b444   ; la cara de frente
	jr cambia_la_cara		;b447
publico_mira_a_la_derecha:		; Los 42 vuelven la cabeza a la derecha
	ld hl,0b082h		;b449   ; la cara mirando a la derecha
	jr cambia_la_cara		;b44c

; ----------------------------------------------------------------------
; ===== EL MARCADOR =====
; ----------------------------------------------------------------------
pon_marcador:		; USR4: los juegos de los tres sets y los puntos
	ld (0ef60h),sp		;b44e   ; la pila del BASIC, guardada
	ld sp,0efe2h		;b452
	push af			;b455
	push hl			;b456
	ld hl,0182fh		;b457   ; la casilla de la izquierda del primer set
	ld de,0ef05h		;b45a   ; los juegos de cada uno en los tres sets
	ld b,003h		;b45d   ; tres sets
pon_un_set:
	ld a,(de)			;b45f   ; los juegos del de la izquierda; la cifra es ya el numero del caracter
	call 0004dh		;b460   ; BIOS WRTVRM - Writes data in VRAM
	inc de			;b463   ; los del de la derecha
	inc hl			;b464   ; dos casillas a la derecha
	inc hl			;b465
	ld a,(de)			;b466   ; sus juegos
	call 0004dh		;b467   ; BIOS WRTVRM - Writes data in VRAM
	inc de			;b46a   ; el set siguiente
	push de			;b46b
	ld de,0003eh		;b46c   ; dos filas mas abajo, menos las dos casillas de antes
	add hl,de			;b46f
	pop de			;b470
	djnz pon_un_set		;b471   ; los tres
	ld a,(0ef03h)		;b473   ; los puntos del de la izquierda
	ld hl,018eeh		;b476   ; su sitio en el marcador
	call pon_puntos		;b479
	ld a,(0ef04h)		;b47c   ; los del de la derecha
	inc hl			;b47f
	inc hl			;b480   ; a dos casillas
	call pon_puntos		;b481
	pop hl			;b484
	pop af			;b485
	ld sp,(0ef60h)		;b486   ; la pila del BASIC, guardada
	ret			;b48a
pon_puntos:		; A, cuantos puntos lleva: 0, 1, 2, 3, igualados o ventaja. Los pone con dos letras
	push hl			;b48b
	ld l,a			;b48c   ; los puntos, de dos en dos bytes
	ld h,000h		;b48d
	add hl,hl			;b48f
	ld de,0b4a1h		;b490   ; las parejas: 00, 15, 30, 40, DU (iguales) y AD (ventaja)
	add hl,de			;b493
	ld b,(hl)			;b494   ; la primera letra
	inc hl			;b495
	ld c,(hl)			;b496   ; la segunda
	pop hl			;b497
	ld a,b			;b498
	call 0004dh		;b499   ; BIOS WRTVRM - Writes data in VRAM | la primera, a la pantalla
	inc hl			;b49c   ; la casilla de al lado
	ld a,c			;b49d
	jp 0004dh		;b49e   ; BIOS WRTVRM - Writes data in VRAM | y la segunda

; ----------------------------------------------------------------------
; DATOS puntos_en_letras: Las dos letras de cada tanteo: 00, 15, 30, 40, DU
;   (iguales) y AD (ventaja)
;   0xb4a1..0xb4ad  (12 bytes)
DATA_puntos_en_letras:
	defb 000h,000h,001h,005h,003h,000h,004h,000h,008h,009h,007h,008h	; b4a1  ............

; ======================================================================
; CODIGO 0xb4ad..0xb4d0  (35 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS MANDOS =====
; ----------------------------------------------------------------------
lee_mando_0:		; Devuelve en A: 0 nada, 1 arriba, 2 derecha, 3 abajo, 4 izquierda, 5 el boton
	ld hl,0ef0bh		;b4ad   ; con que mando juega el 0
	jp lee_el_que_toque		;b4b0
lee_mando_1:		; El del jugador 1
	ld hl,0ef0ch		;b4b3   ; con que mando juega el 1
	jp lee_el_que_toque		;b4b6
lee_mando_2:		; El del jugador 2
	ld hl,0ef0dh		;b4b9   ; con que mando juega el 2
	jp lee_el_que_toque		;b4bc
lee_mando_3:		; El del jugador 3
	ld hl,0ef0eh		;b4bf   ; con que mando juega el 3
lee_el_que_toque:
	ld a,(hl)			;b4c2
	add a,a			;b4c3   ; cada direccion son dos bytes
	ld e,a			;b4c4
	ld d,000h		;b4c5
	ld hl,0b4d0h		;b4c7   ; las cuatro maneras de jugar: teclas, cursores y los dos joysticks
	add hl,de			;b4ca
	ld a,(hl)			;b4cb
	inc hl			;b4cc   ; la direccion de su rutina
	ld h,(hl)			;b4cd
	ld l,a			;b4ce
	jp (hl)			;b4cf   ; y se va a ella

; ----------------------------------------------------------------------
; DATOS tabla_mandos: Las rutinas de los cuatro mandos
;   0xb4d0..0xb4d8  (8 bytes)
DATA_tabla_mandos:
	defb 0d8h,0b4h,01bh,0b5h,02fh,0b5h,045h,0b5h	; b4d0  ..../.E.

; ======================================================================
; CODIGO 0xb4d8..0xb645  (365 bytes)
; ======================================================================


mando_wdsa:		; Las teclas W, D, S y A, y la Q de boton
	ld a,005h		;b4d8   ; la fila de la W
	call 00141h		;b4da   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 4,a		;b4dd   ; la W
	jp z,es_arriba		;b4df
	ld a,003h		;b4e2   ; la fila de la D
	call 00141h		;b4e4   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 1,a		;b4e7   ; la D
	jp z,es_derecha		;b4e9
	ld a,005h		;b4ec   ; la fila de la S
	call 00141h		;b4ee   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 0,a		;b4f1   ; la S
	jp z,es_abajo		;b4f3
	ld a,002h		;b4f6   ; la fila de la A
	call 00141h		;b4f8   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 6,a		;b4fb   ; la A
	jp z,es_izquierda		;b4fd
	ld a,004h		;b500   ; la fila de la Q
	call 00141h		;b502   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 6,a		;b505   ; la Q: se mira la ultima, asi que andando no se puede dar el raquetazo
	jp z,es_boton		;b507
	xor a			;b50a   ; ninguna
	ret			;b50b
es_arriba:
	ld a,001h		;b50c   ; arriba, hacia el fondo
	ret			;b50e
es_derecha:
	ld a,002h		;b50f   ; derecha
	ret			;b511
es_abajo:
	ld a,003h		;b512   ; abajo, hacia el que mira
	ret			;b514
es_izquierda:
	ld a,004h		;b515   ; izquierda
	ret			;b517
es_boton:
	ld a,005h		;b518   ; el raquetazo
	ret			;b51a
mando_cursores:		; Los cursores y el espacio. Aqui el boton manda sobre la direccion
	xor a			;b51b   ; el espacio
	call 000d8h		;b51c   ; BIOS GTTRIG - Returns current trigger status
	or a			;b51f
	jr z,cursores_direccion		;b520
	ld a,005h		;b522   ; el raquetazo
	ret			;b524
cursores_direccion:
	xor a			;b525   ; los cursores
	call 000d5h		;b526   ; BIOS GTSTCK - Returns the joystick status
	or a			;b529
	ret z			;b52a
	inc a			;b52b   ; de las ocho direcciones a cuatro
	srl a		;b52c   ; (d + 1) / 2: las diagonales cuentan como la recta siguiente
	ret			;b52e
mando_joystick_1:		; El joystick del primer puerto
	ld a,001h		;b52f   ; su boton
	call 000d8h		;b531   ; BIOS GTTRIG - Returns current trigger status
	or a			;b534
	jr z,joystick_1_direccion		;b535
	ld a,005h		;b537   ; el raquetazo
	ret			;b539
joystick_1_direccion:
	ld a,001h		;b53a   ; su palanca
	call 000d5h		;b53c   ; BIOS GTSTCK - Returns the joystick status
	or a			;b53f
	ret z			;b540
	inc a			;b541   ; de ocho a cuatro
	srl a		;b542   ; (d + 1) / 2
	ret			;b544
mando_joystick_2:		; El joystick del segundo puerto
	ld a,002h		;b545   ; su boton
	call 000d8h		;b547   ; BIOS GTTRIG - Returns current trigger status
	or a			;b54a
	jr z,joystick_2_direccion		;b54b
	ld a,005h		;b54d   ; el raquetazo
	ret			;b54f
joystick_2_direccion:
	ld a,002h		;b550   ; su palanca
	call 000d5h		;b552   ; BIOS GTSTCK - Returns the joystick status
	or a			;b555
	ret z			;b556
	inc a			;b557   ; de ocho a cuatro
	srl a		;b558   ; (d + 1) / 2
	ret			;b55a

; ----------------------------------------------------------------------
; ===== DEL CAMPO A LA PANTALLA: la perspectiva =====
; ----------------------------------------------------------------------
proyecta:		; De largo (EF52), ancho (EF54) y altura (EF56) a columna y linea. Columna = 128 + largo x (185 - ancho) / 120; linea = 135 - ancho x 95 / 120 - altura
	ld de,000b9h		;b55b   ; 185: cuanto mas al fondo, mas estrecho
	ld hl,(0ef54h)		;b55e   ; lo que se va a dibujar: a lo ancho
	call resta_de_hl		;b561   ; 185 menos lo que esta hacia el fondo
	ld hl,(0ef52h)		;b564   ; lo que se va a dibujar: a lo largo
	call multiplica		;b567   ; por lo que esta a lo largo
	ld hl,00078h		;b56a   ; entre 120
	call divide		;b56d
	ld hl,00080h		;b570   ; 128, el centro de la pantalla
	add hl,de			;b573
	ld (0ef58h),hl		;b574   ; su columna en la pantalla
	ld de,0005fh		;b577   ; 95 lineas ocupa medio campo
	ld hl,(0ef54h)		;b57a   ; lo que se va a dibujar: a lo ancho
	call multiplica		;b57d   ; por lo que esta hacia el fondo
	ld hl,00078h		;b580   ; entre 120
	call divide		;b583
	ld hl,00087h		;b586   ; 135, la linea del centro
	ex de,hl			;b589
	call resta_de_hl		;b58a   ; le resta la profundidad
	ld hl,(0ef56h)		;b58d   ; lo que se va a dibujar: la altura
	call resta_de_hl		;b590   ; y la altura
	ld (0ef5ah),de		;b593   ; su linea en la pantalla
	ret			;b597
multiplica:		; HL = DE x HL, a sumas y desplazamientos
	push de			;b598
	ld c,010h		;b599   ; dieciseis bits
	ld de,00000h		;b59b   ; aqui se va sumando
otro_bit:
	ex (sp),hl			;b59e
	call hl_a_la_mitad		;b59f   ; sale el bit mas bajo de uno de los dos
	ex (sp),hl			;b5a2
	jr nc,dobla		;b5a3   ; era un cero: no se suma
	ex de,hl			;b5a5
	add hl,de			;b5a6   ; se suma el otro
	ex de,hl			;b5a7
dobla:
	add hl,hl			;b5a8   ; el otro, al doble
	dec c			;b5a9
	jr nz,otro_bit		;b5aa   ; hasta los dieciseis
	pop bc			;b5ac   ; lo que quedaba en la pila sobra
	ret			;b5ad
divide:		; DE = DE / HL, con signo
	ld b,000h		;b5ae   ; B cuenta los signos menos
	ld a,h			;b5b0
	or a			;b5b1
	jr nz,mira_signo_divisor		;b5b2
	or l			;b5b4   ; ¿es cero?
	jr nz,mira_signo_dividendo		;b5b5
	ret			;b5b7   ; entre cero no divide
mira_signo_divisor:
	jp p,mira_signo_dividendo		;b5b8
	inc b			;b5bb   ; uno negativo
	ex de,hl			;b5bc
	call cambia_signo_de		;b5bd   ; le quita el signo
	ex de,hl			;b5c0
mira_signo_dividendo:
	ld a,d			;b5c1
	or a			;b5c2
	jp p,divide_sin_signo		;b5c3
	dec b			;b5c6   ; el otro negativo: con dos se compensan
	call cambia_signo_de		;b5c7   ; le quita el signo
divide_sin_signo:
	call division_larga		;b5ca
	ld a,000h		;b5cd
	cp b			;b5cf   ; ¿signos distintos?
	ret z			;b5d0   ; iguales: ya esta
cambia_signo_de:		; DE = -DE
	ld a,d			;b5d1
	cpl			;b5d2   ; se le da la vuelta
	ld d,a			;b5d3
	ld a,e			;b5d4
	cpl			;b5d5
	ld e,a			;b5d6   ; y uno mas
	inc de			;b5d7
	ret			;b5d8
division_larga:		; La de papel y lapiz, en binario
	ld c,000h		;b5d9   ; C, cuantas cifras tendra el cociente
alinea:
	inc c			;b5db
	add hl,hl			;b5dc   ; el divisor, a la izquierda hasta que se sale
	jr nc,alinea		;b5dd
	call rota_hl		;b5df   ; y un paso atras
	push hl			;b5e2
	ld hl,00000h		;b5e3   ; el cociente empieza en cero
	ex (sp),hl			;b5e6
prueba_una_cifra:
	call resta_de_hl		;b5e7   ; resta el divisor
	ccf			;b5ea
	jr c,apunta_la_cifra		;b5eb   ; cabia: un uno
	ex de,hl			;b5ed
	add hl,de			;b5ee   ; no cabia: se devuelve
	ex de,hl			;b5ef
	or a			;b5f0
apunta_la_cifra:
	ex (sp),hl			;b5f1
	rl l		;b5f2   ; la cifra entra en el cociente
	rl h		;b5f4
	ex (sp),hl			;b5f6
	dec c			;b5f7
	jr z,cociente		;b5f8
	call hl_a_la_mitad		;b5fa   ; el divisor, a la mitad
	jr prueba_una_cifra		;b5fd
cociente:
	pop hl			;b5ff
	ex de,hl			;b600   ; el cociente, a DE
	ret			;b601
hl_a_la_mitad:		; HL = HL / 2; en el acarreo, el bit que sale
	or a			;b602
rota_hl:
	rr h		;b603
	rr l		;b605
	ret			;b607
resta_de_hl:		; DE = DE - HL
	ld a,e			;b608   ; la parte baja
	sub l			;b609
	ld e,a			;b60a
	ld a,d			;b60b   ; la alta, con lo que se llevaba
	sbc a,h			;b60c
	ld d,a			;b60d
	ret			;b60e
cambia_signo_hl:		; HL = -HL
	ld a,l			;b60f
	cpl			;b610   ; se le da la vuelta
	ld l,a			;b611
	ld a,h			;b612
	cpl			;b613
	ld h,a			;b614   ; y uno mas
	inc hl			;b615
	ret			;b616
mira_tope_60:		; 60 - HL: sale negativo si se pasa del borde
	ex de,hl			;b617
	ld hl,0003ch		;b618   ; 60, el borde del campo
	or a			;b61b
	sbc hl,de		;b61c   ; lo que falta para llegar
	ex de,hl			;b61e
	ret			;b61f
mira_tope_menos_60:		; -61 - HL: sale positivo si se pasa del otro borde
	ex de,hl			;b620
	ld hl,0ffc3h		;b621   ; -61
	or a			;b624
	sbc hl,de		;b625   ; lo que falta para llegar
	ex de,hl			;b627
	ret			;b628

; ----------------------------------------------------------------------
; ===== EL SONIDO =====
; ----------------------------------------------------------------------
suena:		; HL, parejas de registro del PSG y valor, hasta un 0FFh
	ld a,(hl)			;b629
	cp 0ffh		;b62a   ; ¿se acabo?
	ret z			;b62c
	inc hl			;b62d   ; el valor
	ld e,(hl)			;b62e
	inc hl			;b62f
	cp 007h		;b630   ; el registro 7 se toca con cuidado
	call z,mezclador		;b632
	call 00093h		;b635   ; BIOS WRTPSG - Writes data to PSG-register
	jp suena		;b638   ; la pareja siguiente
mezclador:		; Los dos bits de arriba del registro 7 son los puertos del joystick
	call 00096h		;b63b   ; BIOS RDPSG - Reads value from PSG-register
	and 0c0h		;b63e   ; se quedan como estaban
	or e			;b640   ; y el resto, lo pedido
	ld e,a			;b641
	ld a,007h		;b642   ; el registro 7
	ret			;b644

; ----------------------------------------------------------------------
; DATOS ruido_bote: El ruido del bote: registro y valor, hasta 0FFh
;   0xb645..0xb654  (15 bytes)
DATA_ruido_bote:
	defb 000h,0f4h,001h,001h,007h,03eh,008h,010h,00bh,0e8h,00ch,003h,00dh,000h,0ffh	; b645  .....>.........

; ----------------------------------------------------------------------
; DATOS ruido_raqueta: El del raquetazo
;   0xb654..0xb663  (15 bytes)
DATA_ruido_raqueta:
	defb 000h,090h,001h,001h,007h,03ch,008h,010h,00bh,058h,00ch,01bh,00dh,000h,0ffh	; b654  .....<...X.....

; ----------------------------------------------------------------------
; DATOS ruido_red: El de la red
;   0xb663..0xb674  (17 bytes)
DATA_ruido_red:
	defb 000h,0d0h,001h,007h,006h,00ah,007h,036h,008h,010h,00bh,0e8h,00ch,003h,00dh,000h	; b663  .......6........
	defb 0ffh	; b673

; ======================================================================
; CODIGO 0xb674..0xb6f2  (126 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PONER LOS SPRITES =====
; ----------------------------------------------------------------------
pon_sprite:		; A, que sprite. La ficha esta en EF5C
	ld b,a			;b674
	ld a,(0ef5ch)		;b675   ; la ficha del sprite: linea
	sub 008h		;b678   ; la mitad de un sprite de 16: el punto es su centro
	ld (0ef5ch),a		;b67a   ; la ficha del sprite: linea
	ld a,(0ef5dh)		;b67d   ; la ficha del sprite: columna
	sub 008h		;b680   ; y lo mismo de lado
	ld (0ef5dh),a		;b682   ; la ficha del sprite: columna
	ld a,b			;b685   ; cuatro bytes por sprite
	add a,a			;b686
	add a,a			;b687
	ld hl,01b00h		;b688   ; la tabla de atributos
	ld e,a			;b68b
	ld d,000h		;b68c
	add hl,de			;b68e
	ld de,0ef5ch		;b68f   ; la ficha
	ex de,hl			;b692
	ld bc,00004h		;b693   ; cuatro bytes
	jp 0005ch		;b696   ; BIOS LDIRVM - Block transfers to VRAM from memory
dibuja_jugador:		; A, que jugador. Copia donde esta, lo proyecta y elige su dibujo
	ld (0ef33h),a		;b699   ; de que jugador se trata
	add a,a			;b69c   ; ocho bytes por jugador
	add a,a			;b69d
	add a,a			;b69e
	ld e,a			;b69f
	ld d,000h		;b6a0
	ld hl,0ef11h		;b6a2   ; las fichas de los jugadores
	add hl,de			;b6a5
	ld de,0ef52h		;b6a6   ; lo que se va a dibujar
	ld bc,00004h		;b6a9   ; largo y ancho
	ldir		;b6ac
	push hl			;b6ae
	xor a			;b6af   ; los pies, en el suelo
	ld (de),a			;b6b0
	inc de			;b6b1
	ld (de),a			;b6b2
	call proyecta		;b6b3   ; su sitio en la pantalla
	ld b,000h		;b6b6   ; los de la derecha se dibujan tal cual
	ld a,(0ef33h)		;b6b8   ; de que jugador se trata
	and 001h		;b6bb   ; ¿es de los de la derecha?
	jp nz,jugador_columna		;b6bd
	ld b,020h		;b6c0   ; a los de la izquierda, 32 puntos de mas: su color lleva el bit que corre el sprite 32 a la izquierda, para que pueda asomar por el borde
jugador_columna:
	ld a,(0ef58h)		;b6c2   ; su columna en la pantalla
	add a,b			;b6c5
	ld (0ef5dh),a		;b6c6   ; la ficha del sprite: columna
	ld a,(0ef5ah)		;b6c9   ; su linea en la pantalla
	ld (0ef5ch),a		;b6cc   ; la ficha del sprite: linea
	ld a,(0ef33h)		;b6cf   ; ocho bytes por jugador tambien en la tabla de dibujos
	add a,a			;b6d2
	add a,a			;b6d3
	add a,a			;b6d4
	ld e,a			;b6d5
	ld d,000h		;b6d6
	ld hl,0b6f2h		;b6d8   ; su color y sus dibujos
	add hl,de			;b6db
	ld a,(hl)			;b6dc   ; el color
	ld (0ef5fh),a		;b6dd   ; la ficha del sprite: color
	inc hl			;b6e0
	pop bc			;b6e1   ; donde esta que dibujo le toca
	ld a,(bc)			;b6e2
	ld e,a			;b6e3
	ld d,000h		;b6e4
	add hl,de			;b6e6
	ld a,(hl)			;b6e7   ; el dibujo
	ld (0ef5eh),a		;b6e8   ; la ficha del sprite: dibujo
	ld a,(0ef33h)		;b6eb   ; de que jugador se trata
	inc a			;b6ee   ; el sprite 0 es la pelota; los jugadores, del 1 al 4
	jp pon_sprite		;b6ef

; ----------------------------------------------------------------------
; DATOS dibujos_jugadores: De cada jugador, ocho bytes: el color y los dibujos
;   de andar (cuatro), preparandose (solo sale en la portada) y del raquetazo
;   0xb6f2..0xb712  (32 bytes)
DATA_dibujos_jugadores:
	defb 084h,004h,008h,00ch,008h,010h,014h,000h,006h,018h,01ch,020h,01ch,024h,028h,000h	; b6f2  ........... .$(.
	defb 084h,004h,008h,00ch,008h,010h,014h,000h,006h,018h,01ch,020h,01ch,024h,028h,000h	; b702  ........... .$(.

; ======================================================================
; CODIGO 0xb712..0xb956  (580 bytes)
; ======================================================================


dibuja_pelota:
	ld hl,0ef3eh		;b712   ; la pelota, con su altura
	ld de,0ef52h		;b715   ; lo que se va a dibujar: a lo largo
	ld bc,00006h		;b718   ; largo, ancho y altura
	ldir		;b71b
	call proyecta		;b71d
	ld a,(0ef58h)		;b720   ; su columna en la pantalla
	ld (0ef5dh),a		;b723   ; la ficha del sprite: columna
	ld a,(0ef5ah)		;b726   ; su linea en la pantalla
	ld (0ef5ch),a		;b729   ; la ficha del sprite: linea
	xor a			;b72c   ; el dibujo 0
	ld (0ef5eh),a		;b72d   ; la ficha del sprite: dibujo
	ld a,00fh		;b730   ; blanca
	ld (0ef5fh),a		;b732   ; la ficha del sprite: color
	xor a			;b735   ; el sprite 0, delante de todos
	jp pon_sprite		;b736
dibuja_sombra:		; La sombra es la pelota otra vez, con la altura a cero
	ld hl,0ef3eh		;b739   ; la pelota, a lo largo
	ld de,0ef52h		;b73c   ; lo que se va a dibujar: a lo largo
	ld bc,00006h		;b73f   ; largo, ancho y altura
	ldir		;b742
	call proyecta		;b744
	ld a,(0ef58h)		;b747   ; su columna en la pantalla
	ld (0ef5dh),a		;b74a   ; la ficha del sprite: columna
	ld a,(0ef5ah)		;b74d   ; su linea en la pantalla
	ld (0ef5ch),a		;b750   ; la ficha del sprite: linea
	ld a,040h		;b753   ; el dibujo 16
	ld (0ef5eh),a		;b755   ; la ficha del sprite: dibujo
	ld a,001h		;b758   ; negra
	ld (0ef5fh),a		;b75a   ; la ficha del sprite: color
	ld a,005h		;b75d   ; el sprite 5, detras de todos
	jp pon_sprite		;b75f

; ----------------------------------------------------------------------
; ===== MOVER A LOS JUGADORES =====
; ----------------------------------------------------------------------
mueve_jugador:		; IX, su ficha; A, lo que manda. Quien esta dando un raquetazo no anda
	ld b,a			;b762
	ld a,(ix+005h)		;b763   ; ¿raquetazo en marcha?
	inc a			;b766
	jp nz,que_manda		;b767
	dec (ix+007h)		;b76a   ; uno menos para acabarlo
	call z,acaba_el_raquetazo		;b76d
	ld a,005h		;b770   ; el dibujo del raquetazo
	jp guarda_el_dibujo		;b772
acaba_el_raquetazo:
	ld (ix+005h),a		;b775
	ret			;b778
quieto:		; Sin tocar nada: se suelta el boton
	ld (ix+006h),a		;b779
	jp guarda_el_dibujo		;b77c
que_manda:
	ld a,b			;b77f
	or a			;b780   ; nada
	jp z,quieto		;b781
	dec a			;b784   ; arriba
	jp z,al_fondo		;b785
	dec a			;b788   ; derecha
	jp z,a_la_derecha		;b789
	dec a			;b78c   ; abajo
	jp z,hacia_aqui		;b78d
	dec a			;b790   ; izquierda
	jp z,a_la_izquierda		;b791
	ld a,(ix+006h)		;b794   ; el boton: ¿estaba ya apretado?
	inc a			;b797
	jp z,guarda_el_dibujo		;b798   ; si: dejarlo apretado no vale
	ld (ix+006h),0ffh		;b79b   ; queda apretado
	ld (ix+005h),0ffh		;b79f   ; empieza el raquetazo
	ld (ix+007h),00ah		;b7a3   ; dura diez vueltas
	ld a,005h		;b7a7   ; el dibujo del raquetazo
	jp guarda_el_dibujo		;b7a9
a_la_izquierda:
	ld l,(ix+000h)		;b7ac
	ld h,(ix+001h)		;b7af
	call paso_a_la_izquierda		;b7b2   ; un paso, sin cruzar la red ni salirse
	ld (ix+000h),l		;b7b5
	ld (ix+001h),h		;b7b8
	jr mueve_los_pies		;b7bb
a_la_derecha:
	ld l,(ix+000h)		;b7bd
	ld h,(ix+001h)		;b7c0
	call paso_a_la_derecha		;b7c3   ; un paso, sin cruzar la red ni salirse
	ld (ix+000h),l		;b7c6
	ld (ix+001h),h		;b7c9
	jr mueve_los_pies		;b7cc
al_fondo:
	ld l,(ix+002h)		;b7ce
	ld h,(ix+003h)		;b7d1
	call paso_mas		;b7d4   ; un paso hacia el fondo
	ld (ix+002h),l		;b7d7
	ld (ix+003h),h		;b7da
	jr mueve_los_pies		;b7dd
hacia_aqui:
	ld l,(ix+002h)		;b7df
	ld h,(ix+003h)		;b7e2
	call paso_menos		;b7e5   ; un paso hacia delante
	ld (ix+002h),l		;b7e8
	ld (ix+003h),h		;b7eb
mueve_los_pies:
	ld a,(ix+004h)		;b7ee
	inc a			;b7f1   ; el dibujo siguiente
	and 003h		;b7f2   ; son cuatro andando
guarda_el_dibujo:
	ld (ix+004h),a		;b7f4
	ret			;b7f7
mueve_al_msx:		; El jugador que lleva el MSX: se pone siempre a la misma profundidad que la pelota. No falla nunca de sitio
	ld hl,(0ef3eh)		;b7f8   ; la pelota, a lo largo
	ld e,(ix+000h)		;b7fb
	ld d,(ix+001h)		;b7fe
	or a			;b801
	sbc hl,de		;b802   ; a que distancia esta la pelota
	call m,cambia_signo_hl		;b804
	ld a,l			;b807
	and 0fch		;b808   ; ¿a menos de cuatro pasos?
	or h			;b80a
	jp nz,msx_se_coloca		;b80b
	ld a,005h		;b80e   ; raquetazo, y sin el descanso de diez vueltas de los demas
	jp guarda_el_dibujo		;b810
msx_se_coloca:
	ld hl,(0ef40h)		;b813   ; la pelota, a lo ancho
	ld e,(ix+002h)		;b816
	ld d,(ix+003h)		;b819
	or a			;b81c
	sbc hl,de		;b81d   ; ¿a que lado queda la pelota?
	ex de,hl			;b81f
	jp z,msx_quieto		;b820
	jp p,msx_al_fondo		;b823
	call paso_menos		;b826   ; un paso hacia aqui
	ld (ix+002h),l		;b829
	ld (ix+003h),h		;b82c
	jp mueve_los_pies		;b82f
msx_al_fondo:
	call paso_mas		;b832   ; un paso hacia el fondo
	ld (ix+002h),l		;b835
	ld (ix+003h),h		;b838
	jp mueve_los_pies		;b83b
msx_quieto:
	xor a			;b83e   ; ya esta en su sitio
	jp guarda_el_dibujo		;b83f
paso_a_la_izquierda:		; HL menos uno
	push hl			;b842
	ld de,00005h		;b843   ; 5: el sitio pegado a la red para los de la derecha
	or a			;b846
	sbc hl,de		;b847
	pop hl			;b849
	ret z			;b84a   ; de ahi no pasa
paso_menos:
	dec hl			;b84b
	call mira_tope_menos_60		;b84c   ; ¿se sale por ese borde?
	ret m			;b84f
	ld hl,0ffc4h		;b850   ; -60: se queda en el borde
	ret			;b853
paso_a_la_derecha:		; HL mas uno
	push hl			;b854
	ld de,0fffbh		;b855   ; -5: el sitio pegado a la red para los de la izquierda
	or a			;b858
	sbc hl,de		;b859
	pop hl			;b85b
	ret z			;b85c   ; de ahi no pasa
paso_mas:
	inc hl			;b85d
	call mira_tope_60		;b85e   ; ¿se sale por ese borde?
	ret p			;b861
	ld hl,0003ch		;b862   ; 60: se queda en el borde
	ret			;b865

; ----------------------------------------------------------------------
; ===== LA PELOTA =====
; ----------------------------------------------------------------------
mueve_pelota:		; Un paso de la pelota: la red, el avance, el bote y la sombra
	ld hl,(0ef3eh)		;b866   ; la pelota, a lo largo
	ld a,h			;b869   ; ¿esta justo en la red?
	or l			;b86a
	jp nz,avanza_a_lo_largo		;b86b
	ld hl,(0ef42h)		;b86e   ; la pelota, su altura
	ld a,004h		;b871   ; la red llega hasta la altura 4
	cp l			;b873
	jp c,avanza_a_lo_largo		;b874   ; pasa por encima
	ld hl,0ef38h		;b877   ; 0FFh si la pelota ha dado en la red
	dec (hl)			;b87a   ; ha dado en la red
	ld hl,(0ef44h)		;b87b   ; hacia donde va la pelota a lo largo: 1 o -1
	call cambia_signo_hl		;b87e   ; rebota y vuelve
	ld (0ef44h),hl		;b881   ; hacia donde va la pelota a lo largo: 1 o -1
	ld hl,0b663h		;b884   ; el ruido de la red
	call suena		;b887
avanza_a_lo_largo:
	ld hl,0ef4ah		;b88a   ; lo que falta para el siguiente paso a lo largo
	dec (hl)			;b88d   ; ¿toca dar un paso?
	jp nz,avanza_a_lo_ancho		;b88e
	ld a,(0ef48h)		;b891   ; cada cuantas vueltas avanza a lo largo
	ld (hl),a			;b894   ; otra vez la cuenta entera
	ld hl,(0ef3eh)		;b895   ; la pelota, a lo largo
	ld de,(0ef44h)		;b898   ; hacia donde va la pelota a lo largo: 1 o -1
	add hl,de			;b89c   ; un paso
	ld (0ef3eh),hl		;b89d   ; la pelota, a lo largo
	call mira_tope_60		;b8a0   ; ¿se ha salido por la derecha?
	jp m,se_ha_ido_fuera		;b8a3
	call mira_tope_menos_60		;b8a6   ; ¿y por la izquierda?
	jp p,se_ha_ido_fuera		;b8a9
avanza_a_lo_ancho:
	ld hl,0ef4bh		;b8ac   ; lo que falta para el siguiente paso a lo ancho
	dec (hl)			;b8af   ; ¿toca dar un paso?
	jp nz,altura_de_la_pelota		;b8b0
	ld a,(0ef49h)		;b8b3   ; cada cuantas vueltas avanza a lo ancho
	ld (hl),a			;b8b6   ; otra vez la cuenta entera
	ld hl,(0ef40h)		;b8b7   ; la pelota, a lo ancho
	ld de,(0ef46h)		;b8ba   ; hacia donde va la pelota a lo ancho: 1 o -1
	add hl,de			;b8be   ; un paso
	ld (0ef40h),hl		;b8bf   ; la pelota, a lo ancho
	call mira_tope_60		;b8c2   ; ¿se ha salido por el fondo?
	jp m,se_ha_ido_fuera		;b8c5
	call mira_tope_menos_60		;b8c8   ; ¿y por delante?
	jp p,se_ha_ido_fuera		;b8cb
altura_de_la_pelota:
	ld hl,00000h		;b8ce   ; para la sombra, altura cero
	ld (0ef42h),hl		;b8d1   ; la pelota, su altura
	call dibuja_sombra		;b8d4
	ld hl,(0ef50h)		;b8d7   ; por donde va en la tabla de alturas
	ld l,(hl)			;b8da   ; la altura que toca, de la tabla
	ld h,000h		;b8db
	ld (0ef42h),hl		;b8dd   ; la pelota, su altura
	call dibuja_pelota		;b8e0
	ld a,(0ef4eh)		;b8e3   ; vueltas que pasa en cada altura de la tabla
	or a			;b8e6   ; cero vueltas por altura: la pelota ya no bota, rueda
	ret z			;b8e7
	ld hl,0ef4fh		;b8e8   ; vueltas que lleva en esta altura
	inc (hl)			;b8eb   ; una vuelta mas en esta altura
	ld a,(0ef4eh)		;b8ec   ; vueltas que pasa en cada altura de la tabla
	cp (hl)			;b8ef   ; ¿cambia de altura?
	call z,siguiente_altura		;b8f0
	ld hl,0ef4dh		;b8f3   ; lo que falta para que toque el suelo
	dec (hl)			;b8f6   ; ¿toca el suelo?
	call z,bota		;b8f7
	ret			;b8fa
se_ha_ido_fuera:
	ld hl,0ef39h		;b8fb   ; 0FFh si la pelota se ha ido fuera
	dec (hl)			;b8fe
	ret			;b8ff
siguiente_altura:
	ld hl,(0ef50h)		;b900   ; por donde va en la tabla de alturas
	inc hl			;b903   ; la siguiente de la tabla
	ld (0ef50h),hl		;b904   ; por donde va en la tabla de alturas
	xor a			;b907
	ld (0ef4fh),a		;b908   ; vueltas que lleva en esta altura
	ret			;b90b
bota:		; Cuenta el bote en el campo en que ha caido
	ld hl,(0ef3eh)		;b90c   ; la pelota, a lo largo
	bit 7,h		;b90f   ; ¿en cual?
	ld hl,0ef37h		;b911   ; el de la derecha
	call nz,campo_de_la_izquierda		;b914
	inc (hl)			;b917   ; un bote mas
	ld hl,0b645h		;b918   ; el ruido del bote
	call suena		;b91b
prepara_el_bote:		; Cada bote dura menos que el anterior: 20 vueltas menos o, si ya eran 20 o menos, la mitad
	ld a,(0ef4ch)		;b91e   ; cuanto dura el bote, en vueltas
	cp 015h		;b921   ; ¿mas de 20?
	jp nc,veinte_menos		;b923
	srl a		;b926   ; la mitad
	jr guarda_el_bote		;b928
veinte_menos:
	sub 014h		;b92a   ; 20 vueltas menos
guarda_el_bote:
	ld (0ef4ch),a		;b92c   ; cuanto dura el bote, en vueltas
	jp z,pelota_parada		;b92f   ; ¿se ha parado?
	ld (0ef4dh),a		;b932   ; lo que falta para que toque el suelo
	ld e,a			;b935
	ld d,000h		;b936
	ld hl,00014h		;b938   ; la tabla tiene 20 alturas
	call divide		;b93b   ; vueltas en cada una
	ld a,e			;b93e
	ld (0ef4eh),a		;b93f   ; vueltas que pasa en cada altura de la tabla
	xor a			;b942
	ld (0ef4fh),a		;b943   ; vueltas que lleva en esta altura
	ld hl,0b956h		;b946   ; la tabla de alturas, desde el principio
	ld (0ef50h),hl		;b949   ; por donde va en la tabla de alturas
	ret			;b94c
pelota_parada:		; No llega nunca: por debajo de 20 las vueltas por altura salen cero y la pelota rueda hasta salirse
	ld hl,0ef3ah		;b94d   ; 0FFh si la pelota se ha parado
	dec (hl)			;b950
	ret			;b951
campo_de_la_izquierda:
	ld hl,0ef36h		;b952   ; botes en el campo de la izquierda
	ret			;b955

; ----------------------------------------------------------------------
; DATOS alturas_del_bote: La altura de la pelota en cada uno de los veinte
;   trozos de un bote
;   0xb956..0xb96a  (20 bytes)
DATA_alturas_del_bote:
	defb 000h,001h,003h,005h,006h,007h,008h,009h,009h,009h,00ah,009h,009h,009h,008h,007h	; b956  ................
	defb 006h,005h,003h,001h	; b966

; ======================================================================
; CODIGO 0xb96a..0xbcb5  (843 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== DARLE A LA PELOTA =====
; ----------------------------------------------------------------------
mira_los_raquetazos:		; Prueba con los cuatro jugadores hasta que uno le da
	xor a			;b96a
	ld (0ef34h),a		;b96b   ; 0FFh si alguien acaba de darle a la pelota
	ld ix,0ef11h		;b96e   ; el 0
	call prueba_a_darle		;b972
	ld a,(0ef34h)		;b975   ; 0FFh si alguien acaba de darle a la pelota
	inc a			;b978   ; 0FFh: le ha dado
	ret z			;b979
	ld a,001h		;b97a
	ld ix,0ef19h		;b97c   ; el 1
	call prueba_a_darle		;b980
	ld a,(0ef34h)		;b983   ; 0FFh si alguien acaba de darle a la pelota
	inc a			;b986
	ret z			;b987   ; le ha dado
	ld a,002h		;b988
	ld ix,0ef21h		;b98a   ; el 2
	call prueba_a_darle		;b98e
	ld a,(0ef34h)		;b991   ; 0FFh si alguien acaba de darle a la pelota
	inc a			;b994
	ret z			;b995   ; le ha dado
	ld a,003h		;b996
	ld ix,0ef29h		;b998   ; el 3
	call prueba_a_darle		;b99c
	ret			;b99f
prueba_a_darle:		; A, que jugador; IX, su ficha. Tiene que estar a menos de cuatro pasos a lo largo y a lo ancho, con la pelota entre las alturas 5 y 10 y el raquetazo en marcha
	ld (0ef33h),a		;b9a0   ; de que jugador se trata
	ld de,(0ef3eh)		;b9a3   ; la pelota, a lo largo
	ld l,(ix+000h)		;b9a7
	ld h,(ix+001h)		;b9aa
	or a			;b9ad
	sbc hl,de		;b9ae   ; la distancia a lo largo
	call m,cambia_signo_hl		;b9b0
	ld a,l			;b9b3
	and 0fch		;b9b4   ; ¿menos de cuatro?
	or h			;b9b6
	ret nz			;b9b7   ; no llega
	ld de,(0ef40h)		;b9b8   ; la pelota, a lo ancho
	ld l,(ix+002h)		;b9bc
	ld h,(ix+003h)		;b9bf
	or a			;b9c2
	sbc hl,de		;b9c3   ; la distancia a lo ancho
	call m,cambia_signo_hl		;b9c5
	ld a,l			;b9c8
	and 0fch		;b9c9   ; ¿menos de cuatro?
	or h			;b9cb
	ret nz			;b9cc   ; no llega
	ld hl,(0ef42h)		;b9cd   ; la pelota, su altura
	ld de,00005h		;b9d0   ; por debajo de 5
	or a			;b9d3
	sbc hl,de		;b9d4
	ret m			;b9d6   ; va demasiado baja
	inc de			;b9d7   ; y por encima de 10
	sbc hl,de		;b9d8
	ret nc			;b9da   ; va demasiado alta
	ld a,(ix+004h)		;b9db
	cp 005h		;b9de   ; 5 es el dibujo del raquetazo
	ret nz			;b9e0   ; no la esta dando
	ld hl,0b654h		;b9e1   ; el ruido del raquetazo
	call suena		;b9e4
	ld a,(0ef3ch)		;b9e7   ; distinto de cero mientras dura el saque
	or a			;b9ea
	jp z,devuelve_la_pelota		;b9eb   ; ya no es la devolucion del saque
	ld a,(0ef35h)		;b9ee   ; quien le ha dado el ultimo
	and 001h		;b9f1   ; ¿quien la ha mandado?
	jp z,saque_al_otro_lado		;b9f3
	ld a,(0ef36h)		;b9f6   ; botes en el campo de la izquierda
	or a			;b9f9   ; ¿ha botado en el campo de la izquierda?
	call z,saque_sin_botar		;b9fa   ; no: devolver un saque sin que bote es perder el punto
	jp acaba_el_saque		;b9fd
saque_al_otro_lado:
	ld a,(0ef37h)		;ba00   ; botes en el campo de la derecha
	or a			;ba03   ; ¿ha botado en el campo de la derecha?
	call z,saque_sin_botar		;ba04   ; no: lo mismo
acaba_el_saque:
	ld hl,0ef3ch		;ba07   ; distinto de cero mientras dura el saque
	inc a			;ba0a   ; lo suyo seria INC (HL): suma en A, que se pisa enseguida, y no hace nada
devuelve_la_pelota:		; A partir de aqui decide el azar: el registro R
	ld hl,(0ef44h)		;ba0b   ; hacia donde va la pelota a lo largo: 1 o -1
	call cambia_signo_hl		;ba0e   ; la pelota se da la vuelta
	ld (0ef44h),hl		;ba11   ; hacia donde va la pelota a lo largo: 1 o -1
	ld a,r		;ba14   ; el registro R, que cambia con cada instruccion
	and 070h		;ba16   ; una de cada ocho veces sale todo a cero
	jp nz,golpe_largo		;ba18
	ld a,028h		;ba1b   ; 40: un golpe corto
	jp elige_el_efecto		;ba1d
golpe_largo:
	ld a,050h		;ba20   ; 80: el normal
elige_el_efecto:
	ld (0ef4ch),a		;ba22   ; cuanto dura el bote, en vueltas
	call prepara_el_bote		;ba25
	ld a,r		;ba28   ; otra vez R
	ld b,a			;ba2a
	and 007h		;ba2b   ; de 0 a 7: cada cuantas vueltas se mueve a lo ancho. Un 0 vale 256: va casi recta
	ld (0ef49h),a		;ba2d   ; cada cuantas vueltas avanza a lo ancho
	ld a,b			;ba30
	ld hl,(0ef46h)		;ba31   ; hacia donde va la pelota a lo ancho: 1 o -1
	and 008h		;ba34   ; y otro bit decide si se va hacia el otro lado
	call z,cambia_signo_hl		;ba36
	ld (0ef46h),hl		;ba39   ; el jugador no elige la direccion: la pone R
	ld hl,0ef34h		;ba3c   ; 0FFh si alguien acaba de darle a la pelota
	dec (hl)			;ba3f   ; ya le ha dado alguien
	ld a,(0ef33h)		;ba40   ; de que jugador se trata
	ld (0ef35h),a		;ba43   ; quien le ha dado el ultimo
	xor a			;ba46   ; los botes, a cero
	ld (0ef37h),a		;ba47   ; botes en el campo de la derecha
	ld (0ef36h),a		;ba4a   ; botes en el campo de la izquierda
	ld (0ef3ch),a		;ba4d   ; distinto de cero mientras dura el saque
	ret			;ba50
saque_sin_botar:
	ld a,0ffh		;ba51
	ld (0ef3bh),a		;ba53   ; 0FFh si se ha devuelto un saque sin dejarlo botar
	ret			;ba56

; ----------------------------------------------------------------------
; ===== COLOCARLOS PARA SACAR =====
; ----------------------------------------------------------------------
coloca_para_sacar:		; USR3
	ld (0ef60h),sp		;ba57   ; la pila del BASIC, guardada
	ld sp,0efe2h		;ba5b
	push af			;ba5e
	push hl			;ba5f
	ld hl,0b342h		;ba60   ; seis fichas de sprite: la pelota, los cuatro jugadores y la sombra
	ld de,01b00h		;ba63   ; la tabla de atributos
	ld bc,00018h		;ba66   ; 24 bytes
	call 0005ch		;ba69   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld a,(0ef00h)		;ba6c   ; el modo: 0 demostracion, 1 contra el MSX, 2 uno contra uno, 3 dobles
	cp 003h		;ba6f   ; ¿dobles?
	jp nz,coloca_a_dos		;ba71
	ld hl,0ffc4h		;ba74   ; -60: el fondo de la izquierda
	ld (0ef11h),hl		;ba77   ; el jugador 0: donde esta a lo largo
	ld hl,00028h		;ba7a   ; 40: hacia el fondo
	ld (0ef13h),hl		;ba7d   ; el jugador 0: donde esta a lo ancho
	xor a			;ba80
	ld (0ef15h),a		;ba81   ; el jugador 0: que dibujo
	call dibuja_jugador		;ba84   ; lo dibuja
	ld hl,0003ch		;ba87   ; 60: el fondo de la derecha
	ld (0ef19h),hl		;ba8a   ; el jugador 1: donde esta a lo largo
	ld hl,0ffd8h		;ba8d   ; -40: hacia aqui
	ld (0ef1bh),hl		;ba90   ; el jugador 1: donde esta a lo ancho
	xor a			;ba93
	ld (0ef1dh),a		;ba94   ; el jugador 1: que dibujo
	inc a			;ba97
	call dibuja_jugador		;ba98   ; lo dibuja
	ld hl,0ffc4h		;ba9b   ; el companero de la izquierda
	ld (0ef21h),hl		;ba9e   ; el jugador 2: donde esta a lo largo
	ld hl,0ffd8h		;baa1   ; en el otro lado
	ld (0ef23h),hl		;baa4   ; el jugador 2: donde esta a lo ancho
	xor a			;baa7
	ld (0ef25h),a		;baa8   ; el jugador 2: que dibujo
	ld a,002h		;baab   ; el jugador 2
	call dibuja_jugador		;baad
	ld hl,0003ch		;bab0   ; el companero de la derecha
	ld (0ef29h),hl		;bab3   ; el jugador 3: donde esta a lo largo
	ld hl,00028h		;bab6   ; en el otro lado
	ld (0ef2bh),hl		;bab9   ; el jugador 3: donde esta a lo ancho
	xor a			;babc
	ld (0ef2dh),a		;babd   ; el jugador 3: que dibujo
	ld a,003h		;bac0   ; el jugador 3
	call dibuja_jugador		;bac2
	ld hl,0003ah		;bac5   ; la pelota, dos pasos por delante del que saca
	ld a,(0ef01h)		;bac8   ; quien saca
	and 001h		;bacb   ; ¿saca la izquierda?
	ld b,a			;bacd
	call z,cambia_signo_hl		;bace   ; a su campo
	ld (0ef3eh),hl		;bad1   ; la pelota, a lo largo
	ld hl,00026h		;bad4   ; y a su lado
	ld a,(0ef01h)		;bad7   ; quien saca
	srl a		;bada   ; el segundo que saca de cada pareja
	xor b			;badc   ; o el primero
	call nz,cambia_signo_hl		;badd   ; al otro lado
	ld (0ef40h),hl		;bae0   ; la pelota, a lo ancho
	ld hl,00001h		;bae3   ; hacia la derecha
	ld a,(0ef01h)		;bae6   ; quien saca
	and 001h		;bae9   ; ¿saca la derecha?
	ld b,a			;baeb
	call nz,cambia_signo_hl		;baec   ; hacia la izquierda
	ld (0ef44h),hl		;baef   ; hacia donde va la pelota a lo largo: 1 o -1
	ld hl,00001h		;baf2   ; cruzada: el saque va siempre en diagonal
	ld a,(0ef01h)		;baf5   ; quien saca
	srl a		;baf8
	xor b			;bafa
	call z,cambia_signo_hl		;bafb   ; hacia el otro lado
	ld (0ef46h),hl		;bafe   ; hacia donde va la pelota a lo ancho: 1 o -1
	jp publico_mira_al_que_saca		;bb01
coloca_a_dos:
	ld hl,0ffc4h		;bb04   ; -60: el fondo de la izquierda
	ld (0ef11h),hl		;bb07   ; el jugador 0: donde esta a lo largo
	ld a,(0ef02h)		;bb0a   ; desde que lado del fondo se saca: 0 o 1
	and 001h		;bb0d   ; ¿desde que lado se saca?
	push af			;bb0f
	ld hl,0ffd8h		;bb10   ; -40
	call nz,cambia_signo_hl		;bb13   ; o 40
	ld (0ef13h),hl		;bb16   ; el jugador 0: donde esta a lo ancho
	xor a			;bb19
	ld (0ef15h),a		;bb1a   ; el jugador 0: que dibujo
	call dibuja_jugador		;bb1d   ; lo dibuja
	ld hl,0003ch		;bb20   ; 60: el fondo de la derecha
	ld (0ef19h),hl		;bb23   ; el jugador 1: donde esta a lo largo
	pop af			;bb26
	ld hl,00028h		;bb27   ; 40: los dos se ponen en diagonal
	call nz,cambia_signo_hl		;bb2a   ; o -40
	ld (0ef1bh),hl		;bb2d   ; el jugador 1: donde esta a lo ancho
	xor a			;bb30
	ld (0ef1dh),a		;bb31   ; el jugador 1: que dibujo
	inc a			;bb34
	call dibuja_jugador		;bb35   ; lo dibuja
	ld hl,0003ah		;bb38   ; la pelota, dos pasos por delante del que saca
	ld a,(0ef01h)		;bb3b   ; quien saca
	ld b,a			;bb3e
	or a			;bb3f
	call z,cambia_signo_hl		;bb40   ; a su campo
	ld (0ef3eh),hl		;bb43   ; la pelota, a lo largo
	ld hl,00026h		;bb46   ; y a su lado
	ld a,(0ef02h)		;bb49   ; desde que lado del fondo se saca: 0 o 1
	xor b			;bb4c   ; segun quien saca y desde donde
	and 001h		;bb4d
	call z,cambia_signo_hl		;bb4f   ; al otro lado
	ld (0ef40h),hl		;bb52   ; la pelota, a lo ancho
	ld hl,00001h		;bb55   ; hacia la derecha
	ld a,(0ef01h)		;bb58   ; quien saca
	ld b,a			;bb5b
	or a			;bb5c
	call nz,cambia_signo_hl		;bb5d   ; o hacia la izquierda
	ld (0ef44h),hl		;bb60   ; hacia donde va la pelota a lo largo: 1 o -1
	ld hl,00001h		;bb63   ; cruzada
	ld a,(0ef02h)		;bb66   ; desde que lado del fondo se saca: 0 o 1
	xor b			;bb69   ; segun quien saca y desde donde
	and 001h		;bb6a
	call nz,cambia_signo_hl		;bb6c   ; hacia el otro lado
	ld (0ef46h),hl		;bb6f   ; hacia donde va la pelota a lo ancho: 1 o -1
publico_mira_al_que_saca:
	call publico_mira_a_la_izquierda		;bb72   ; de entrada, a la izquierda
	ld a,(0ef01h)		;bb75   ; quien saca
	and 001h		;bb78   ; ¿saca la derecha?
	call nz,publico_mira_a_la_derecha		;bb7a   ; pues a la derecha
	pop hl			;bb7d
	pop af			;bb7e
	ld sp,(0ef60h)		;bb7f   ; la pila del BASIC, guardada
	ret			;bb83

; ----------------------------------------------------------------------
; ===== EL PUNTO =====
; ----------------------------------------------------------------------
juega_un_punto:		; USR5: del saque a que alguien lo gana. Devuelve 0 si es de la izquierda, 1 si es de la derecha y 2 si el saque ha sido malo
	ld (0ef60h),sp		;bb84   ; la pila del BASIC, guardada
	ld sp,0efe2h		;bb88
	push af			;bb8b
	push hl			;bb8c
	inc hl			;bb8d   ; el resultado va donde estaba el parametro
	inc hl			;bb8e
	ld (0ef31h),hl		;bb8f   ; donde quiere el BASIC el resultado
	ld a,(0ef01h)		;bb92   ; quien saca
	ld (0ef35h),a		;bb95   ; quien le ha dado el ultimo
	ld a,00fh		;bb98   ; cualquier cosa menos cero: hay saque
	ld (0ef3ch),a		;bb9a   ; distinto de cero mientras dura el saque
	ld a,001h		;bb9d   ; un paso a lo largo en cada vuelta
	ld (0ef48h),a		;bb9f   ; cada cuantas vueltas avanza a lo largo
	ld (0ef4ah),a		;bba2   ; lo que falta para el siguiente paso a lo largo
	ld a,002h		;bba5   ; y a lo ancho, uno de cada dos: el saque sale en diagonal
	ld (0ef49h),a		;bba7   ; cada cuantas vueltas avanza a lo ancho
	ld (0ef4bh),a		;bbaa   ; lo que falta para el siguiente paso a lo ancho
	xor a			;bbad   ; nadie esta dando un raquetazo, y no ha pasado nada
	ld (0ef17h),a		;bbae   ; el jugador 0: boton ya apretado
	ld (0ef16h),a		;bbb1   ; el jugador 0: el raquetazo en marcha
	ld (0ef1fh),a		;bbb4   ; el jugador 1: boton ya apretado
	ld (0ef1eh),a		;bbb7   ; el jugador 1: el raquetazo en marcha
	ld (0ef27h),a		;bbba   ; el jugador 2: boton ya apretado
	ld (0ef26h),a		;bbbd   ; el jugador 2: el raquetazo en marcha
	ld (0ef2fh),a		;bbc0   ; el jugador 3: boton ya apretado
	ld (0ef2eh),a		;bbc3   ; el jugador 3: el raquetazo en marcha
	ld (0ef36h),a		;bbc6   ; botes en el campo de la izquierda
	ld (0ef37h),a		;bbc9   ; botes en el campo de la derecha
	ld (0ef38h),a		;bbcc   ; 0FFh si la pelota ha dado en la red
	ld (0ef39h),a		;bbcf   ; 0FFh si la pelota se ha ido fuera
	ld (0ef3ah),a		;bbd2   ; 0FFh si la pelota se ha parado
	ld (0ef3bh),a		;bbd5   ; 0FFh si se ha devuelto un saque sin dejarlo botar
	ld a,03ch		;bbd8   ; 60 vueltas sin que nadie pueda darle: el saque no se toca hasta que pasa la red
	ld (0ef3dh),a		;bbda   ; vueltas que faltan para que se pueda dar a la pelota
	ld a,(0ef00h)		;bbdd   ; el modo: 0 demostracion, 1 contra el MSX, 2 uno contra uno, 3 dobles
	cp 002h		;bbe0   ; ¿saca una persona?
	jp nc,bota_la_pelota		;bbe2
	or a			;bbe5
	jp z,saca_el_msx		;bbe6   ; en la demostracion saca el MSX
	ld a,(0ef01h)		;bbe9   ; quien saca
	or a			;bbec
	jp nz,bota_la_pelota		;bbed   ; y contra el MSX, cuando saca la izquierda
saca_el_msx:
	ld b,003h		;bbf0   ; tres esperas
	ld hl,00000h		;bbf2   ; de 65.536 vueltas
espera_del_msx:
	dec hl			;bbf5
	ld a,h			;bbf6
	or l			;bbf7
	jp nz,espera_del_msx		;bbf8
	djnz espera_del_msx		;bbfb
	ld a,r		;bbfd   ; el azar, otra vez R
	and 003h		;bbff
	add a,003h		;bc01   ; de 3 a 6: la altura a la que le da
	jp saque		;bc03   ; y saca
bota_la_pelota:		; Mientras el que saca no aprieta el boton, la pelota sube y baja en su mano
	ld b,014h		;bc06   ; veinte alturas
	ld hl,0bcb5h		;bc08   ; el sube y baja
una_altura:
	push bc			;bc0b
	ld a,(hl)			;bc0c   ; la altura de ahora
	inc hl			;bc0d
	push hl			;bc0e
	ld e,a			;bc0f
	ld d,000h		;bc10
	ld (0ef42h),de		;bc12   ; la pelota, su altura
	call dibuja_pelota		;bc16
	ld hl,00000h		;bc19
	ld (0ef42h),hl		;bc1c   ; la pelota, su altura
	call dibuja_sombra		;bc1f
	ld a,(0ef01h)		;bc22   ; quien saca
	add a,a			;bc25
	ld e,a			;bc26   ; dos bytes por mando
	ld d,000h		;bc27
	ld hl,0bcc9h		;bc29   ; la rutina que lee al que saca
	add hl,de			;bc2c
	ld a,(hl)			;bc2d
	inc hl			;bc2e
	ld h,(hl)			;bc2f
	ld l,a			;bc30
	ld de,mira_si_saca		;bc31   ; donde volver
	push de			;bc34
	jp (hl)			;bc35   ; la lee
mira_si_saca:
	cp 005h		;bc36   ; el boton
	jp z,la_tira		;bc38   ; saca
	ld hl,00fa0h		;bc3b   ; una espera de 4.000 vueltas
espera_del_saque:
	dec hl			;bc3e
	ld a,h			;bc3f
	or l			;bc40
	jp nz,espera_del_saque		;bc41
	ld a,(0ef00h)		;bc44   ; el modo: 0 demostracion, 1 contra el MSX, 2 uno contra uno, 3 dobles
	dec a			;bc47   ; contra el MSX, la izquierda no tiene mando
	jp z,mueve_al_1		;bc48
	ld a,(0ef01h)		;bc4b   ; quien saca
	or a			;bc4e
	jp z,mueve_al_1		;bc4f   ; el que saca no se mueve
	call lee_mando_0		;bc52   ; los demas, si
	ld ix,0ef11h		;bc55   ; el jugador 0: donde esta a lo largo
	call mueve_jugador		;bc59   ; mueve al 0
	xor a			;bc5c
	call dibuja_jugador		;bc5d   ; lo dibuja
mueve_al_1:
	ld a,(0ef01h)		;bc60   ; quien saca
	dec a			;bc63
	jp z,mueve_al_2		;bc64   ; si saca el, no
	call lee_mando_1		;bc67
	ld ix,0ef19h		;bc6a   ; el jugador 1: donde esta a lo largo
	call mueve_jugador		;bc6e   ; mueve al 1
	ld a,001h		;bc71
	call dibuja_jugador		;bc73   ; lo dibuja
mueve_al_2:
	ld a,(0ef00h)		;bc76   ; el modo: 0 demostracion, 1 contra el MSX, 2 uno contra uno, 3 dobles
	cp 003h		;bc79
	jp nz,siguiente_altura_de_la_mano		;bc7b   ; solo en dobles
	ld a,(0ef01h)		;bc7e   ; quien saca
	cp 002h		;bc81
	jp z,mueve_al_3		;bc83   ; si saca el, no
	call lee_mando_2		;bc86
	ld ix,0ef21h		;bc89   ; el jugador 2: donde esta a lo largo
	call mueve_jugador		;bc8d   ; mueve al 2
	ld a,002h		;bc90
	call dibuja_jugador		;bc92   ; lo dibuja
mueve_al_3:
	ld a,(0ef01h)		;bc95   ; quien saca
	cp 003h		;bc98
	jp z,siguiente_altura_de_la_mano		;bc9a   ; si saca el, no
	call lee_mando_3		;bc9d
	ld ix,0ef29h		;bca0   ; el jugador 3: donde esta a lo largo
	call mueve_jugador		;bca4   ; mueve al 3
	ld a,003h		;bca7
	call dibuja_jugador		;bca9   ; lo dibuja
siguiente_altura_de_la_mano:
	pop hl			;bcac
	pop bc			;bcad
	dec b			;bcae
	jp nz,una_altura		;bcaf   ; las veinte
	jp bota_la_pelota		;bcb2   ; y otra vez

; ----------------------------------------------------------------------
; DATOS alturas_de_la_mano: El sube y baja de la pelota antes de sacar
;   0xbcb5..0xbcc9  (20 bytes)
DATA_alturas_de_la_mano:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,009h,008h,007h,006h,005h	; bcb5  ................
	defb 004h,003h,002h,001h	; bcc5

; ----------------------------------------------------------------------
; DATOS tabla_del_que_saca: Quien lee el mando del que saca
;   0xbcc9..0xbcd1  (8 bytes)
DATA_tabla_del_que_saca:
	defb 0adh,0b4h,0b3h,0b4h,0b9h,0b4h,0bfh,0b4h	; bcc9  ........

; ======================================================================
; CODIGO 0xbcd1..0xbe86  (437 bytes)
; ======================================================================


la_tira:		; Aprieta el boton: la altura de ahora decide el saque
	pop hl			;bcd1
	pop bc			;bcd2
	dec hl			;bcd3   ; la altura a la que estaba
	ld a,(hl)			;bcd4
saque:
	cp 004h		;bcd5   ; por debajo de 4
	jp c,saque_bajo		;bcd7
	ld a,064h		;bcda   ; 100, que se queda en 80: la pelota pasa la red
	jp sale_el_saque		;bcdc
saque_bajo:
	ld a,050h		;bcdf   ; 80, que se queda en 60: saque corto
sale_el_saque:
	ld (0ef4ch),a		;bce1   ; cuanto dura el bote, en vueltas
	call prepara_el_bote		;bce4
	ld hl,0b654h		;bce7   ; el ruido del raquetazo
	call suena		;bcea
	ld a,(0ef00h)		;bced   ; el modo: 0 demostracion, 1 contra el MSX, 2 uno contra uno, 3 dobles
	cp 002h		;bcf0
	jp nc,vuelta		;bcf2   ; si juegan personas, cada uno donde este
	ld hl,0ffd3h		;bcf5   ; -45: el jugador del MSX se adelanta un poco
	ld (0ef11h),hl		;bcf8   ; el jugador 0: donde esta a lo largo
	dec a			;bcfb
	jp z,vuelta		;bcfc   ; contra el MSX, solo ese
	ld hl,0002dh		;bcff   ; 45: en la demostracion, tambien el otro
	ld (0ef19h),hl		;bd02   ; el jugador 1: donde esta a lo largo
vuelta:		; Una vuelta del juego: espera, pelota, jugadores, raquetazos y mirar si ha acabado
	ld hl,(0ef0fh)		;bd05   ; la velocidad elegida al empezar
espera_de_la_vuelta:
	dec hl			;bd08
	ld a,h			;bd09
	or l			;bd0a
	nop			;bd0b   ; un NOP para afinar la espera
	jr nz,espera_de_la_vuelta		;bd0c
	call mueve_pelota		;bd0e   ; un paso de la pelota
	call lee_mando_0		;bd11   ; lo que manda el 0
	ld ix,0ef11h		;bd14   ; el jugador 0: donde esta a lo largo
	ld b,a			;bd18
	ld a,(0ef00h)		;bd19   ; el modo: 0 demostracion, 1 contra el MSX, 2 uno contra uno, 3 dobles
	cp 002h		;bd1c   ; con dos o cuatro personas, lo lleva una
	jp nc,el_0_es_una_persona		;bd1e
	call mueve_al_msx		;bd21   ; y si no, el MSX
	jp dibuja_al_0		;bd24
el_0_es_una_persona:
	ld a,b			;bd27
	call mueve_jugador		;bd28   ; lo mueve
dibuja_al_0:
	xor a			;bd2b
	call dibuja_jugador		;bd2c   ; lo dibuja
	call lee_mando_1		;bd2f   ; lo que manda el 1
	ld ix,0ef19h		;bd32   ; el jugador 1: donde esta a lo largo
	ld b,a			;bd36
	ld a,(0ef00h)		;bd37   ; el modo: 0 demostracion, 1 contra el MSX, 2 uno contra uno, 3 dobles
	or a			;bd3a
	jp nz,el_1_es_una_persona		;bd3b   ; al 1 solo lo lleva el MSX en la demostracion
	call mueve_al_msx		;bd3e
	jp dibuja_al_1		;bd41
el_1_es_una_persona:
	ld a,b			;bd44
	call mueve_jugador		;bd45   ; lo mueve
dibuja_al_1:
	ld a,001h		;bd48
	call dibuja_jugador		;bd4a   ; lo dibuja
	ld a,(0ef00h)		;bd4d   ; el modo: 0 demostracion, 1 contra el MSX, 2 uno contra uno, 3 dobles
	cp 003h		;bd50
	jp nz,cuenta_del_saque		;bd52   ; solo en dobles
	call lee_mando_2		;bd55   ; lo que manda el 2
	ld ix,0ef21h		;bd58   ; el jugador 2: donde esta a lo largo
	call mueve_jugador		;bd5c   ; lo mueve
	ld a,002h		;bd5f
	call dibuja_jugador		;bd61   ; lo dibuja
	call lee_mando_3		;bd64   ; lo que manda el 3
	ld ix,0ef29h		;bd67   ; el jugador 3: donde esta a lo largo
	call mueve_jugador		;bd6b   ; lo mueve
	ld a,003h		;bd6e
	call dibuja_jugador		;bd70   ; lo dibuja
cuenta_del_saque:
	ld a,(0ef3dh)		;bd73   ; vueltas que faltan para que se pueda dar a la pelota
	or a			;bd76
	jp z,se_puede_dar		;bd77   ; ya se puede dar
	dec a			;bd7a   ; una vuelta menos
	ld (0ef3dh),a		;bd7b   ; vueltas que faltan para que se pueda dar a la pelota
	jp mira_si_acaba		;bd7e
se_puede_dar:
	ld a,(0ef38h)		;bd81   ; 0FFh si la pelota ha dado en la red
	or a			;bd84
	jp nz,mira_si_acaba		;bd85   ; si ha dado en la red, no
	ld a,(0ef3bh)		;bd88   ; 0FFh si se ha devuelto un saque sin dejarlo botar
	or a			;bd8b
	jp nz,mira_si_acaba		;bd8c   ; ni si el saque se ha devuelto mal
	ld a,(0ef37h)		;bd8f   ; botes en el campo de la derecha
	cp 002h		;bd92   ; ni si ha botado dos veces en la derecha
	jp nc,mira_si_acaba		;bd94
	ld a,(0ef36h)		;bd97   ; botes en el campo de la izquierda
	cp 002h		;bd9a   ; ni dos en la izquierda
	jp nc,mira_si_acaba		;bd9c
	call mira_los_raquetazos		;bd9f   ; mira si alguien le da
mira_si_acaba:
	ld a,(0ef39h)		;bda2   ; 0FFh si la pelota se ha ido fuera
	or a			;bda5
	jp z,sigue_dentro		;bda6   ; la pelota sigue dentro
	ld a,(0ef3ch)		;bda9   ; distinto de cero mientras dura el saque
	or a			;bdac
	jp z,fuera		;bdad   ; ¿era el saque?
	ld a,(0ef38h)		;bdb0   ; 0FFh si la pelota ha dado en la red
	or a			;bdb3
	jp nz,saque_malo		;bdb4   ; un saque a la red: es malo
fuera:
	ld a,(0ef3bh)		;bdb7   ; ¿saque devuelto sin botar?
	inc a			;bdba
	jp z,punto_del_contrario		;bdbb   ; lo pierde el que lo devolvio
	ld a,(0ef35h)		;bdbe   ; quien le ha dado el ultimo
	and 001h		;bdc1   ; ¿quien le dio el ultimo?
	jp z,fuera_y_le_dio_la_izquierda		;bdc3
	ld a,(0ef37h)		;bdc6   ; le dio la derecha: si boto en la derecha
	or a			;bdc9
	jp nz,gana_la_izquierda		;bdca   ; es punto de la izquierda
	ld a,(0ef36h)		;bdcd   ; botes en el campo de la izquierda
	or a			;bdd0
	jp z,gana_la_izquierda		;bdd1   ; y si no boto en la izquierda, se fue fuera: tambien
	jp gana_la_derecha		;bdd4   ; boto en la izquierda y se salio: punto de la derecha
fuera_y_le_dio_la_izquierda:
	ld a,(0ef36h)		;bdd7   ; botes en el campo de la izquierda
	or a			;bdda
	jp nz,gana_la_derecha		;bddb   ; si boto en la izquierda, punto de la derecha
	ld a,(0ef37h)		;bdde   ; botes en el campo de la derecha
	or a			;bde1
	jp z,gana_la_derecha		;bde2   ; y si no boto en la derecha, tambien
	jp gana_la_izquierda		;bde5   ; boto bien: punto de la izquierda
sigue_dentro:
	ld a,(0ef3ah)		;bde8   ; 0FFh si la pelota se ha parado
	or a			;bdeb
	jp z,mira_el_publico		;bdec   ; si no se ha parado, otra vuelta. Lo que sigue no se ejecuta nunca
	ld a,(0ef38h)		;bdef   ; 0FFh si la pelota ha dado en la red
	or a			;bdf2
	jp z,parada_en_el_campo		;bdf3   ; parada sin tocar la red
punto_del_contrario:
	ld a,(0ef35h)		;bdf6   ; quien le ha dado el ultimo
	and 001h		;bdf9
	jp z,gana_la_derecha		;bdfb   ; le dio la izquierda: punto de la derecha
	jp gana_la_izquierda		;bdfe   ; le dio la derecha: punto de la izquierda
parada_en_el_campo:		; Solo se llega con la pelota parada, y no se para nunca
	ld a,(0ef3bh)		;be01   ; 0FFh si se ha devuelto un saque sin dejarlo botar
	inc a			;be04
	jp z,punto_del_contrario		;be05
	ld hl,(0ef3eh)		;be08   ; la pelota, a lo largo
	bit 7,h		;be0b   ; ¿en que campo?
	jp z,parada_en_la_derecha		;be0d
	ld a,(0ef35h)		;be10   ; quien le ha dado el ultimo
	and 001h		;be13
	jp z,gana_la_derecha		;be15   ; en la izquierda, y le dio la izquierda
	ld a,(0ef37h)		;be18   ; botes en el campo de la derecha
	or a			;be1b
	jp z,gana_la_derecha		;be1c   ; en la izquierda sin botar en la derecha
	jp gana_la_izquierda		;be1f
parada_en_la_derecha:
	ld a,(0ef35h)		;be22   ; quien le ha dado el ultimo
	and 001h		;be25
	jp nz,gana_la_izquierda		;be27   ; en la derecha, y le dio la derecha
	ld a,(0ef36h)		;be2a   ; botes en el campo de la izquierda
	or a			;be2d
	jp z,gana_la_izquierda		;be2e   ; en la derecha sin botar en la izquierda
	jp gana_la_derecha		;be31
mira_el_publico:		; Los espectadores siguen la pelota con la cabeza
	ld hl,(0ef3eh)		;be34   ; la pelota, a lo largo
	bit 7,h		;be37
	push af			;be39
	call nz,cambia_signo_hl		;be3a   ; cuanto se ha alejado de la red
	ld de,00019h		;be3d   ; 25 pasos
	or a			;be40
	sbc hl,de		;be41
	jp nc,publico_sigue_la_pelota		;be43   ; mas lejos
	call publico_mira_al_centro		;be46   ; cerca: de frente
	pop af			;be49
	jp vuelta		;be4a
publico_sigue_la_pelota:
	pop af			;be4d
	jp nz,publico_a_la_izquierda		;be4e   ; la pelota esta en la izquierda
	call publico_mira_a_la_derecha		;be51   ; esta en la derecha
	jp vuelta		;be54
publico_a_la_izquierda:
	call publico_mira_a_la_izquierda		;be57   ; hacia la izquierda
	jp vuelta		;be5a
gana_la_izquierda:
	xor a			;be5d   ; 0
	jp acaba_el_punto		;be5e
gana_la_derecha:
	ld a,001h		;be61   ; 1
	jp acaba_el_punto		;be63
saque_malo:
	ld a,002h		;be66   ; 2
acaba_el_punto:
	ld hl,(0ef31h)		;be68   ; donde quiere el BASIC el resultado
	ld (hl),a			;be6b   ; al BASIC, como valor de USR5
	inc hl			;be6c
	ld (hl),000h		;be6d   ; el byte alto, a cero
	ld a,007h		;be6f
	call 00096h		;be71   ; BIOS RDPSG - Reads value from PSG-register
	or 03fh		;be74   ; las tres voces, calladas
	ld e,a			;be76
	ld a,007h		;be77   ; que voces suenan, y cual lleva ruido
	call 00093h		;be79   ; BIOS WRTPSG - Writes data to PSG-register
	call 00090h		;be7c   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | y el PSG, como al encender
	pop hl			;be7f
	pop af			;be80
	ld sp,(0ef60h)		;be81   ; la pila del BASIC, guardada
	ret			;be85

; ----------------------------------------------------------------------
; DATOS resto_ensamblador: "ASC99-MSX" y cinco bytes: una marca que no lee
;   nadie
;   0xbe86..0xbe94  (14 bytes)
DATA_resto_ensamblador:
	defb 041h,053h,043h,039h,039h,02dh,04dh,053h,058h,011h,04dh,006h,000h,008h	; be86  ASC99-MSX.M...

; ----------------------------------------------------------------------
; DATOS relleno: Relleno: la memoria tal como estaba al encender
;   0xbe94..0xc000  (364 bytes)
DATA_relleno:
	defb 000h,030h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; be94  .0..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bea4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; beb4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bec4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bed4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bee4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0dch,000h,0ffh,000h	; bef4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bf04  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bf14  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bf24  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bf34  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bf44  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bf54  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bf64  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0afh,000h,0ffh,000h	; bf74  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bf84  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bf94  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bfa4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bfb4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bfc4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bfd4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bfe4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bff4  ............
