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
command = ~D,DF,F,a+b
time = 30
[command]
name = "SUPER2"
command = ~D,DF,F,b+c
time = 30

;-| Specials |-------------------------------------------------------
[command]
name = "SPECIAL 1"
command = ~D,DF,F,a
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
command = y+z ; con el botón A+B activamos la AI
time = 1

[Command]
name = "AI desactivado"
command = b+c ; Con el boton B+C desactivamos la AI
time = 1
;---------------------------------------------------------------------------
[Statedef -1]
;===========================================================================
;---------------------------Basicos-----------------------------------------
;---------------------------------------------------------------------------
[State -1, Double Jump]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
triggerall = !ailevel
triggerall = var(15) = 0
value = 45
Triggerall = statetype = A
trigger1 = stateno != 80
trigger1 = command = "up"
trigger1 = ctrl
; Fwd Dash
[State -1, Correr Adelante]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
triggerall = !ailevel
triggerall = var(15) = 0
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = 60
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
triggerall = !ailevel
triggerall = var(15) = 0
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = 70
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl

; Air Dash Forward
[State -1, Air Dash Forward]
type = ChangeState
triggerall = !ailevel
triggerall = stateno != 100
triggerall = stateno != 110
value = 100
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Air Dash Backwards
[State -1, Air Dash Backwards]
type = ChangeState
triggerall = !ailevel
triggerall = stateno != 100
triggerall = stateno != 110
value = 110
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
;===========================================================================
;SUPERS:
;===========================================================================
[State -1]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
Triggerall = numhelper(3050) = 0
Triggerall = power >= 3000 
value = 3000
triggerall = command = "SUPER1" ;News from the Front
Triggerall = statetype != A
trigger1 = ctrl||numhelper(700)

[State -1]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
Triggerall = numhelper(3050) = 0
Triggerall = power >= 3000 
value = 4500
triggerall = command = "SUPER2" ;News from the Front
Triggerall = statetype != A
trigger1 = ctrl||numhelper(700)
;===========================================================================
;SPECIALS:
;===========================================================================
; Getsuga Geyser
[State -1, Guetsga Geyser]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
Triggerall = power >= 500
value = 225
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700)
trigger3 = stateno = 305 && movecontact
;trigger3 = numhelper(714)
; Reiatsu Liberation
[State -1, Reiatsu Liberation]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
Triggerall = numhelper(1060) = 0
Triggerall = power >= 500
value = 1000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700)
;trigger3 = numhelper(710)
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;Counter 
[State -1]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
Triggerall = numhelper(1250) = 0
Triggerall = power >= 1000
value = 1200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700)
;trigger3 = numhelper(712)
;---------------------------------------------------------------------------
; Sword Tornado
[State -1, Sword Tornado]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
Triggerall = power >= 500
value = 1300
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700)
trigger3 = stateno = 310 && movecontact && !hitpausetime
;trigger3 = numhelper(713)
;---------------------------------------------------------------------------
; Getsuga Geyser
[State -1, Getsuga Geyser]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
Triggerall = numhelper(1450) = 0
Triggerall = power >= 1000
value = 1400
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700)
;trigger3 = numhelper(714)
;---------------------------------------------------------------------------
; 
[State -1]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
Triggerall = power >= 1000
value = 1500
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700)
;trigger3 = numhelper(715)
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
; Low A
[State -1, low A]
type = ChangeState 
Triggerall = ailevel = 0 && roundstate = 2
value = 205
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
triggerall = ailevel = 0
trigger1 = ctrl
;---------------------------------------------------------------------------
; Low B
[State -1, Low B]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 310
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
triggerall = ailevel = 0
trigger1 = ctrl
; Low B
[State -1, Low B]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 315
triggerall = command = "holdfwd"
triggerall = command = "b"
Triggerall = statetype != A
triggerall = ailevel = 0
trigger1 = ctrl
;---------------------------------------------------------------------------
; Low C
[State -1, Low C, Launcher]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 420
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
triggerall = ailevel = 0
trigger1 = ctrl
;---------------------------------------------------------------------------
; A
[State -1, A]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 200
triggerall = command = "a"
triggerall = ailevel = 0
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B
[State -1, B]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 300
triggerall = command = "b"
triggerall = ailevel = 0
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
;[State -1, C]
;type = ChangeState
;Triggerall = ailevel = 0 && roundstate = 2
;value = 220
;triggerall = command = "c"
;triggerall = ailevel = 0
;Triggerall = statetype != A
;trigger1 = ctrl
;---------------------------------------------------------------------------
; Z
[State -1, Z]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
triggerall = numhelper(405) = 0
triggerall = power >= cond(var(2)=1,0,200)
value = 400
triggerall = command = "c"
triggerall = ailevel = 0
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 310 && movecontact = 1 
;---------------------------------------------------------------------------
; Power Charge
[State -1, Shinigami Mode]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
triggerall = ailevel = 0
triggerall = command = "holddown"
triggerall = command = "s"
triggerall = statetype != A
triggerall = FVar(30) >= 4000
trigger1 = ctrl
trigger1 = Var(57) = 0
trigger2 = ctrl
trigger2 = Var(57) = -1
value = 755

[State -1, Power Charge]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
triggerall = ailevel = 0  
Triggerall = power < 3000
triggerall = command != "holddown"
value = 500
triggerall = command = "s"
Trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Down + A Aire 
[State -1, A Aire]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
triggerall = !ailevel
value = 602
triggerall = command = "a"
triggerall = command = "holddown"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
; A Aire
[State -1, A Aire Down]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 600
triggerall = ailevel = 0
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B Aire
[State -1, B Aire]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 610
triggerall = ailevel = 0
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 620
triggerall = ailevel = 0
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Z Aire
;[State -1, Z Aire] 
;type = ChangeState
;Triggerall = ailevel = 0 && roundstate = 2
;triggerall = power>=cond(var(2)=1,0,200)
;value = 650
;triggerall = ailevel = 0
;triggerall = command = "c"
;Triggerall = statetype = A
;trigger1 = ctrl
;---------------------------------------------------------------------------
