;===============================================================================
;-------------------------------Comandos----------------------------------------
;===============================================================================
[Remap]
x = x
y = y
z = z
a = a
b = b
c = c
s = s

[Command]
name = "Super Jump"
command = ~D,U
time = 10

;-| Supers |-------------------------------------------------------

[command]
name = "SUPER1"
command = x
time = 30

;-| Specials |-------------------------------------------------------
[command]
name = "SPECIAL 1"
command = ~D,DF,F,a
time = 15

[command]
name = "New Special 1"
command = ~D,DF,F,x
time = 15

[command]
name = "SPECIAL 2"
command = ~D,DB,B,a
time = 15

[command]
name = "SPECIAL 3"
command = ~D,DF,F,b
time = 15

[command]
name = "SPECIAL 4"
command = ~D,DB,B,b
time = 15

[command]
name = "SPECIAL 5"
command = ~D,DF,F,c
time = 15

[command]
name = "SPECIAL 6"
command = ~D,DB,B,c
time = 15

[command]
name = "SPECIAL 7"
command = ~B,DB,D,DF,F,a
time = 30

[command]
name = "SPECIAL 8"
command = ~F,DF,D,DB,B,a
time = 30

[command]
name = "SPECIAL 9"
command = ~B,DB,D,DF,F,b
time = 30

[command]
name = "SPECIAL 10"
command = ~F,DF,D,DB,B,b
time = 30

[command]
name = "SPECIAL 11"
command = ~B,DB,D,DF,F,c
time = 30

[command]
name = "SPECIAL 12"
command = ~F,DF,D,DB,B,c
time = 30

;-| Supers |-------------------------------------------------------
[command]
name = "SUPER3"
command = x
time = 50

[command]
name = "SUPER2"
command = z
time = 50

[command]
name = "SUPER1"
command = y
time = 50

[Defaults]

;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF"     ;Required (do not remove)
command = F, F
time = 10

[Command]
name = "BB"     ;Required (do not remove)
command = B, B
time = 10
;-| 2/3 Button Combination |-----------------------------------------------
[Command]
name = "recovery" ;Required (do not remove)
command = x+y
time = 1

[Command]
name = "recovery"
command = y+z
time = 1

[Command]
name = "recovery"
command = x+z
time = 1

[Command]
name = "recovery"
command = a+b
time = 1

[Command]
name = "recovery"
command = b+c
time = 1

[Command]
name = "recovery"
command = a+c
time = 1
;-| Dir + Button |---------------------------------------------------------
[Command]
name = "back_x"
command = /$B,x
time = 1

[Command]
name = "back_y"
command = /$B,y
time = 1

[Command]
name = "back_z"
command = /$B,z
time = 1

[Command]
name = "down_x"
command = /$D,x
time = 1

[Command]
name = "down_y"
command = /$D,y
time = 1

[Command]
name = "down_z"
command = /$D,z
time = 1

[Command]
name = "fwd_x"
command = /$F,x
time = 1

[Command]
name = "fwd_y"
command = /$F,y
time = 1

[Command]
name = "fwd_z"
command = /$F,z
time = 1

[Command]
name = "up_x"
command = /$U,x
time = 1

[Command]
name = "up_y"
command = /$U,y
time = 1

[Command]
name = "up_z"
command = /$U,z
time = 1

[Command]
name = "back_a"
command = /$B,a
time = 1

[Command]
name = "back_b"
command = /$B,b
time = 1

[Command]
name = "back_c"
command = /$B,c
time = 1

[Command]
name = "down_a"
command = /$D,a
time = 1

[Command]
name = "down_b"
command = /$D,b
time = 1

[Command]
name = "down_c"
command = /$D,c
time = 1

[Command]
name = "fwd_a"
command = /$F,a
time = 1

[Command]
name = "fwd_b"
command = /$F,b
time = 1

[Command]
name = "fwd_c"
command = /$F,c
time = 1

[Command]
name = "up_a"
command = /$U,a
time = 1

[Command]
name = "up_b"
command = /$U,b
time = 1

[Command]
name = "up_c"
command = /$U,c
time = 1
;-| Single Button |---------------------------------------------------------
[Command]
name = "a"
command = a
time = 1

[Command]
name = "b"
command = b
time = 1

[Command]
name = "c"
command = c
time = 1

[Command]
name = "x"
command = x
time = 1

[Command]
name = "y"
command = y
time = 1

[Command]
name = "z"
command = z
time = 1

[Command]
name = "s"
command = s
time = 1
;-| Single Dir |------------------------------------------------------------
[Command]
name = "fwd" ;Required (do not remove)
command = $F
time = 1

[Command]
name = "downfwd"
command = $DF
time = 1

[Command]
name = "down" ;Required (do not remove)
command = $D
time = 1

[Command]
name = "downback"
command = $DB
time = 1

[Command]
name = "back" ;Required (do not remove)
command = $B
time = 1

[Command]
name = "upback"
command = $UB
time = 1

[Command]
name = "up" ;Required (do not remove)
command = $U
time = 1

[Command]
name = "upfwd"
command = $UF
time = 1
;-| Hold Button |--------------------------------------------------------------
[Command]
name = "hold_x"
command = /x
time = 1

[Command]
name = "hold_y"
command = /y
time = 1

[Command]
name = "hold_z"
command = /z
time = 1

[Command]
name = "hold_a"
command = /a
time = 1

[Command]
name = "hold_b"
command = /b
time = 1

[Command]
name = "hold_c"
command = /c
time = 1

[Command]
name = "hold_s"
command = /s
time = 1
;-| Hold Dir |--------------------------------------------------------------
[Command]
name = "holdfwd" ;Required (do not remove)
command = /$F
time = 1

[Command]
name = "holddownfwd"
command = /$DF
time = 1

[Command]
name = "holddown" ;Required (do not remove)
command = /$D
time = 1

[Command]
name = "holddownback"
command = /$DB
time = 1

[Command]
name = "holdback" ;Required (do not remove)
command = /$B
time = 1

[Command]
name = "holdupback"
command = /$UB
time = 1

[Command]
name = "holdup" ;Required (do not remove)
command = /$U
time = 1

[Command]
name = "holdupfwd"
command = /$UF
time = 1
;---------- Comandos de la Inteligencia Artificial-----------------
; Comandos activadores
[Command]
name = "AI Prueba"
command = y+z ; con el bot�n A+B activamos la AI
time = 1

[Command]
name = "AI desactivado"
command = b+c ; Con el boton B+C desactivamos la AI
time = 1
;---------------------------------------------------------------------------
[Statedef -1]

[State 0, Dash or sum]
type = ChangeState
triggerall = command = "holdfwd"
triggerall = command = "s"
triggerall = Power >= 250
trigger1 = ctrl
value = 65

[State 0, Block]
type = ChangeState
triggerall = command = "y"
Triggerall = Command = "holddown"
triggerall = (statetype != A) && Power >= 250
trigger1 = ctrl
value = 99600

[State 0, Dodge fwd]
type = ChangeState
triggerall = command = "y"
Triggerall = Command = "holdfwd"
triggerall = Power >= 250 && (statetype != A)
trigger1 = ctrl
value = 106

[State 0, Dodge back i think]
type = ChangeState
triggerall = command = "y"
Triggerall = Command = "holdback"
triggerall = Power >= 250 && (statetype != A)
trigger1 = ctrl
value = 107

[State 0, Transform]
type = ChangeState
Triggerall = Var(2) != 4
triggerall = command = "x"
Triggerall = Command = "holddown"
triggerall = Power >= 1000 && (statetype != A)
trigger1 = ctrl
value = Cond(Var(2) < 2,800,Cond(Var(2) = 2,900,50192))

[State 0, Parry or some shit i forgot]
type = ChangeState
Triggerall = !Var(2)
triggerall = command = "y"
triggerall = Power >= 1000 && (statetype != A)
trigger1 = ctrl
value = 112
;---------------------------------------------------------------------------
; Down B
[State -1, Down B]
type = ChangeState
value = 616
Triggerall = Var(2) = 0
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Down A
[State -1, Down A]
type = ChangeState
value = 606
triggerall = var(2) = 0
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Down A
[State -1, Down A]
type = ChangeState
value = 206
triggerall = var(2) = 0
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Down B
[State -1, Down B]
type = ChangeState
value = 311
triggerall = var(2) = 0
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Down A
[State -1, Down A]
type = ChangeState
value = 50270
triggerall = Var(2) = 4
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Down B
[State -1, Down B]
type = ChangeState
value = 50250
triggerall = Var(2) = 4
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Down C
[State -1, Down C]
type = ChangeState
value = 50470
triggerall = Var(2) = 4
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; B+C
[State -1, B+C]
type = ChangeState
value = 1501
triggerall = !AILevel
triggerall = Var(2) = 0
triggerall = command = "b"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; A+B
[State -1, A+B]
type = ChangeState
value = 10005
triggerall = !AILevel
triggerall = Var(2) = 0
triggerall = command = "a"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; A+B
[State -1, A+C]
type = ChangeState
value = 1280
triggerall = !AILevel
triggerall = Var(2) = 0
triggerall = command = "a"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===========================================================================
;---------------------------Basicos-----------------------------------------
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 70
value = 60
trigger1 = ailevel = 0 && command = "FF"
trigger1 = statetype != C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 70
value = 70
trigger1 = ailevel = 0 && command = "BB"
trigger1 = statetype != C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
value = 80
trigger1 = ailevel = 0 && command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl
;===========================================================================
;SUPERS:
;===========================================================================
; Saigo no Getsuga Tenshou
[State -1, Saigo no Getsuga Tenshou]
type = ChangeState
triggerall = var(2) = 0
value = 3000
Triggerall = numhelper(3050) = 0
Triggerall = power >= 3000
triggerall = ailevel = 0 && command = "SUPER1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Hollow Rave
[State -1, Hollow Rave]
type = ChangeState
triggerall = var(2) = 2
value = 3100
Triggerall = power >= 3000
triggerall = ailevel = 0 && command = "SUPER1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Getsuga Cero
[State -1, Getsuga Cero]
type = ChangeState
triggerall = var(2) = 3
value = 3200
Triggerall = numhelper(3250) = 0
Triggerall = numhelper(3220) = 0
Triggerall = power >= 3000
triggerall = ailevel = 0 && command = "SUPER1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===========================================================================
;SUPERS:
;===========================================================================
; Saigo no Getsuga Tenshou
[State -1, Saigo no Getsuga Tenshou]
type = ChangeState
Triggerall = Var(2) = 4
Triggerall = numhelper(3050) = 0
value = 50490
triggerall = command = "SUPER2"
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
; Saigo no Getsuga Tenshou
[State -1, Saigo no Getsuga Tenshou]
type = ChangeState
Triggerall = Var(2) = 4
Triggerall = numhelper(3050) = 0
Triggerall = power >= 3000
value = 53000
triggerall = command = "SUPER3"
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
; Saigo no Getsuga Tenshou: Mugetsu
[State -1, Saigo no Getsuga Tenshou: Mugetsu]
type = ChangeState
Triggerall = Var(2) = 4
Triggerall = numhelper(3050) = 0
triggerall = NumHelper(1340) = 0
Triggerall = power >= 3000
value = 53100
triggerall = command = "SUPER1"
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
;SPECIALS:
;===========================================================================
; Reiatsu Liberation
[State -1, Reiatsu Liberation]
type = ChangeState
triggerall = var(2) = 0
Triggerall = numhelper(1060) = 0
Triggerall = power >= 500
value = 1000
triggerall = ailevel = 0 && command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===========================================================================
; New Special 1
[State -1, New Special 1]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1000
value = 1005
triggerall = ailevel = 0 && command = "New Special 1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Counter
[State -1, Counter]
type = ChangeState
triggerall = var(2) = 0
value = Cond(Power < 1000,1500,1100)
triggerall = ailevel = 0 && command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Crescend Getsuga Tenshou
[State -1, Crescend Getsuga Tenshou]
type = ChangeState
triggerall = var(2) = 0
Triggerall = numhelper(1250) = 0
Triggerall = power >= 1500
value = 1200
triggerall = ailevel = 0 && command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Giratory Sword
[State -1, Giratory Sword]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1000
value = 1300
triggerall = ailevel = 0 && command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Getsuga Tenshou
[State -1, Getsuga Tenshou]
type = ChangeState
triggerall = var(2) = 0
Triggerall = numhelper(1450) = 0
Triggerall = power >= 1000
value = 1400
triggerall = ailevel = 0 && command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Reiatsu Explosion
[State -1, Reiatsu Explosion]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1500
value = 1540
triggerall = ailevel = 0 && command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===========================================================================
;Bankai SPECIALS:
;===========================================================================
; Dash Execution
[State -1, Dash Execution]
type = ChangeState
triggerall = var(2) = 2
Triggerall = numhelper(27060) = 0
Triggerall = power >= 1000
value = 27000
triggerall = ailevel = 0 && command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Counter
[State -1, Counter]
type = ChangeState
triggerall = var(2) = 2
Triggerall = power >= 1000
value = Cond(Power < 1000,4100,27100)
triggerall = ailevel = 0 && command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Cero Impact
[State -1, Cero Impact]
type = ChangeState
triggerall = var(2) = 2
Triggerall = power >= 1500
value = 27200
triggerall = ailevel = 0 && command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Low Getsuga Tenshou
[State -1, Low Getsuga Tenshou]
type = ChangeState
triggerall = var(2) = 2
Triggerall = numhelper(27350) = 0
Triggerall = power >= 1000
value = 27300
triggerall = ailevel = 0 && command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Sword Tornado
[State -1, Sword Tornado]
type = ChangeState
triggerall = var(2) = 2
Triggerall = power >= 1500
value = 27400
triggerall = ailevel = 0 && command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Reiatsu Dark Explosion
[State -1, Reiatsu Dark Explosion]
type = ChangeState
triggerall = var(2) = 2
Triggerall = power >= 1500
value = 27500
triggerall = ailevel = 0 && command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===========================================================================
;Vastolord SPECIALS:
;===========================================================================
; Silent Flash
[State -1, Silent Flash]
type = ChangeState
triggerall = var(2) = 3
Triggerall = numhelper(29050) = 0
Triggerall = power >= 1000
value = 29000
triggerall = ailevel = 0 && command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Sword Tornado
[State -1, Sword Tornado]
type = ChangeState
triggerall = var(2) = 3
Triggerall = power >= 1000
value = 29100
triggerall = ailevel = 0 && command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; High Cero
[State -1, High Cero]
type = ChangeState
triggerall = var(2) = 3
Triggerall = power >= 1500
value = 29200
triggerall = ailevel = 0 && command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Super Reiatsu Dark Explosion
[State -1, Super Reiatsu Dark Explosion]
type = ChangeState
triggerall = var(2) = 3
Triggerall = power >= 1500
value = 29300
triggerall = ailevel = 0 && command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Saigo no Cero
[State -1, Saigo no Cero]
type = ChangeState
Triggerall = numhelper(29450) = 0
triggerall = var(2) = 3
Triggerall = power >= 1500
value = 29400
triggerall = ailevel = 0 && command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Saigo no Getsuga Tenshou
[State -1, Saigo no Getsuga Tenshou]
type = ChangeState
Triggerall = numhelper(29550) = 0
triggerall = var(2) = 3
Triggerall = power >= 1500
value = 29500
triggerall = ailevel = 0 && command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===========================================================================
;Vastolord SPECIALS:
;===========================================================================
; Silent Flash
[State -1, Silent Flash]
type = ChangeState
triggerall = var(2) = 4
Triggerall = numhelper(29050) = 0
Triggerall = power >= 1000
value = 51000
triggerall = ailevel = 0 && command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Sword Tornado
[State -1, Sword Tornado]
type = ChangeState
triggerall = var(2) = 4
Triggerall = power >= 1000
value = 51100
triggerall = ailevel = 0 && command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; High Cero
[State -1, High Cero]
type = ChangeState
triggerall = var(2) = 4
Triggerall = power >= 1500
value = 51200
triggerall = ailevel = 0 && command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Super Reiatsu Dark Explosion
[State -1, Super Reiatsu Dark Explosion]
type = ChangeState
triggerall = var(2) = 4
Triggerall = power >= 1500
value = 51300
triggerall = ailevel = 0 && command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Saigo no Cero
[State -1, Saigo no Cero]
type = ChangeState
Triggerall = numhelper(29450) = 0
triggerall = var(2) = 4
Triggerall = power >= 1500
value = 51400
triggerall = ailevel = 0 && command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Saigo no Getsuga Tenshou
[State -1, Saigo no Getsuga Tenshou]
type = ChangeState
Triggerall = numhelper(29550) = 0
triggerall = var(2) = 4
Triggerall = power >= 1500
value = 51500
triggerall = ailevel = 0 && command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
; Bankai
[State -1, Bankai]
type = ChangeState
triggerall = power >= 1500
triggerall = var(2) = 0
value = 800
triggerall = ailevel = 0 && command = "holddown"
triggerall = ailevel = 0 && command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Bankai Cancelar
[State -1, Bankai Cancelar]
type = ChangeState
triggerall = var(2) = 2
value = 805
triggerall = ailevel = 0 && command = "holddown"
triggerall = ailevel = 0 && command = "s"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Vastolord
[State -1, Vastolord]
type = ChangeState
triggerall = power >= 1500
triggerall = var(2) = 2
value = 900
triggerall = ailevel = 0 && command = "holddown"
triggerall = ailevel = 0 && command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Vastolord Cancelar
[State -1, Vastolord Cancelar]
type = ChangeState
triggerall = var(2) = 3
value = 905
triggerall = ailevel = 0 && command = "holddown"
triggerall = ailevel = 0 && command = "s"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Merged
[State -1, Vastolord]
type = ChangeState
triggerall = power >= 1500
triggerall = var(2) = 3
value = 50192
triggerall = ailevel = 0 && command = "holddown"
triggerall = ailevel = 0 && command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A
[State -1, A]
type = ChangeState
value = 200+var(11)
triggerall = ailevel = 0 && command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B
[State -1, B]
type = ChangeState
value = 300+var(11)
triggerall = ailevel = 0 && command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
Triggerall = numhelper(405) = 0
Triggerall = numhelper(11405) = 0
Triggerall = numhelper(13405) = 0
value = 400+var(11)
triggerall = power >= 400
triggerall = ailevel = 0 && command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
Triggerall = power < 3000
value = Cond(Var(2) = 4,50500,500)
triggerall = ailevel = 0 && command = "s"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = ChangeState
value = 600+var(11)
triggerall = ailevel = 0 && command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B Aire
[State -1, B Aire]
type = ChangeState
Triggerall = numhelper(13615) = 0
value = 610+var(11)
triggerall = ailevel = 0 && command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
Triggerall = numhelper(405) = 0
Triggerall = numhelper(11405) = 0
Triggerall = numhelper(13405) = 0
value = 620+var(11)
triggerall = power >= 400
triggerall = ailevel = 0 && command = "c"
Triggerall = statetype = A
trigger1 = ctrl