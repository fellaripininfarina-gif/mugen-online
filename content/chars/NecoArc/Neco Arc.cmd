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
name = "ULTIMATE"
command = x
time = 30

;-| Supers |-------------------------------------------------------

[command]
name = "SUPER1"
command = ~D,DF,F,a+b
time = 30

;---------------

;-| Specials |-------------------------------------------------------
[command]
name = "SPECIAL 1"
command = ~D,DF,F,a
time = 15

[command]
name = "SPECIAL 22"
command = ~D,DF,F,a
time = 16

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
command = ~D,DF,F,a
time = 15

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
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
TriggerALL = AiLevel = 0
triggerall = Stateno != 60
triggerall = Stateno != 70
value = 60
trigger1 = Command = "FF"
trigger1 = StateType != A
trigger1 = Ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
TriggerALL = AiLevel = 0
triggerall = Stateno != 60
triggerall = Stateno != 70
value = 70
trigger1 = Command = "BB"
trigger1 = StateType != A
trigger1 = Ctrl
;---------------------------------------------------------------------------
; Air Dash Forward
[State -1, Air Dash Forward]
type = ChangeState
TriggerALL = AiLevel = 0
triggerall = Stateno != 110
triggerall = Stateno != 115
value = 110
trigger1 = Command = "FF"
trigger1 = StateType = A
trigger1 = Ctrl
;---------------------------------------------------------------------------
; Air Dash Backwards
[State -1, Air Dash Backwards]
type = ChangeState
TriggerALL = AiLevel = 0
triggerall = stateno != 110
triggerall = stateno != 115
value = 115
trigger1 = Command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl
;===========================================================================
;SUPERS:
;===========================================================================
; Neco Chaos Impacto
[State -1, Neco Chaos Impacto]
type = ChangeState
triggerall = numhelper(25210) = 0
triggerall = var(2) = 0
Triggerall = power >= 3000
value = 3000
triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 300 && movecontact
trigger6 = stateno = 310 && movecontact
trigger7 = stateno = 320 && movecontact
trigger8 = stateno = 401 && movecontact
trigger9 = stateno = 402 && movecontact
;--------------------------------------------------------------------------
; TP
[State -1, TP]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 500
value = 790
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 300 && movecontact
trigger6 = stateno = 310 && movecontact
trigger7 = stateno = 320 && movecontact
trigger8 = stateno = 401 && movecontact
trigger9 = stateno = 402 && movecontact
;--------------------------------------------------------------------------
; Gran Formacion Neco
[State -1, Gran Formacion Neco]
type = ChangeState
triggerall = numhelper(25210) = 0
triggerall = numhelper(25211) = 0
triggerall = numhelper(25212) = 0
triggerall = var(2) = 1
Triggerall = power >= 3000
value = 3100
triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 2200 && movecontact
trigger3 = stateno = 2210 && movecontact
trigger4 = stateno = 2300 && movecontact
trigger5 = stateno = 2310 && movecontact
trigger6 = stateno = 2320 && movecontact
;--------------------------------------------------------------------------
; TP
[State -1, TP]
type = ChangeState
triggerall = var(2) = 1
Triggerall = power >= 500
value = 2790
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 2200 && movecontact
trigger3 = stateno = 2210 && movecontact
trigger4 = stateno = 2300 && movecontact
trigger5 = stateno = 2310 && movecontact
trigger6 = stateno = 2320 && movecontact
;--------------------------------------------------------------------------
; Neco Flame
[State -1, Neco Flame]
type = ChangeState
triggerall = var(2) = 1
Triggerall = power >= 1000
value = 25600
triggerall = command = "z"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 2200 && movecontact
trigger3 = stateno = 2210 && movecontact
trigger4 = stateno = 2300 && movecontact
trigger5 = stateno = 2310 && movecontact
trigger6 = stateno = 2320 && movecontact
;--------------------------------------------------------------------------
; Flote 
[State -1, Flote]
type = ChangeState
triggerall = var(2) = 1
Triggerall = power >= 500
value = 25601
triggerall = command = "z"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 2600 && movecontact
trigger3 = stateno = 2601 && movecontact
trigger4 = stateno = 2610 && movecontact
trigger5 = stateno = 2611 && movecontact
;===========================================================================
;SPECIALS Base:
;===========================================================================
; Neco Garrazo
[State -1, Neco Garrazo]
type = ChangeState
trigger1 = var(2) = 0
Triggerall = power >= 500
value = 1000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 300 && movecontact
trigger6 = stateno = 310 && movecontact
trigger7 = stateno = 320 && movecontact
trigger8 = stateno = 401 && movecontact
trigger9 = stateno = 402 && movecontact
;---------------------------------------------------------------------------
; Ataque Con cabeza
[State -1, Ataque Con cabeza]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 500
value = 1100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 300 && movecontact
trigger6 = stateno = 310 && movecontact
trigger7 = stateno = 320 && movecontact
trigger8 = stateno = 401 && movecontact
trigger9 = stateno = 402 && movecontact
;---------------------------------------------------------------------------
; Llamando a los Necos
[State -1, Llamando a los Necos]
type = ChangeState
triggerall = var(2) = 0
triggerall = numhelper(1210) = 0
Triggerall = power >= 1000
value = 1200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 300 && movecontact
trigger6 = stateno = 310 && movecontact
trigger7 = stateno = 320 && movecontact
trigger8 = stateno = 401 && movecontact
trigger9 = stateno = 402 && movecontact
;---------------------------------------------------------------------------
; Neco Flame
[State -1, Neco Flame]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1000
value = 1300
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 300 && movecontact
trigger6 = stateno = 310 && movecontact
trigger7 = stateno = 320 && movecontact
trigger8 = stateno = 401 && movecontact
trigger9 = stateno = 402 && movecontact
;---------------------------------------------------------------------------
; Rayo Morado
[State -1, Rayo Morado]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1500
value = 1400
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 300 && movecontact
trigger6 = stateno = 310 && movecontact
trigger7 = stateno = 320 && movecontact
trigger8 = stateno = 401 && movecontact
trigger9 = stateno = 402 && movecontact
;---------------------------------------------------------------------------
; All Neco
[State -1, All Neco]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1500
value = 1500
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 300 && movecontact
trigger6 = stateno = 310 && movecontact
trigger7 = stateno = 320 && movecontact
trigger8 = stateno = 401 && movecontact
trigger9 = stateno = 402 && movecontact
;===========================================================================
;Neco Luminous Body Phenomenon:
;===========================================================================
; Neco Garrazo
[State -1, Neco Garrazo]
type = ChangeState
triggerall = var(2) = 1
Triggerall = power >= 500
value = 25000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 2200 && movecontact
trigger3 = stateno = 2210 && movecontact
trigger4 = stateno = 2300 && movecontact
trigger5 = stateno = 2310 && movecontact
trigger6 = stateno = 2320 && movecontact
;---------------------------------------------------------------------------
; Neco ataque rapido
[State -1, Neco ataque rapido]
type = ChangeState
triggerall = var(2) = 1
Triggerall = power >= 500
value = 25100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 2200 && movecontact
trigger3 = stateno = 2210 && movecontact
trigger4 = stateno = 2300 && movecontact
trigger5 = stateno = 2310 && movecontact
trigger6 = stateno = 2320 && movecontact
;---------------------------------------------------------------------------
; Llamando a los Necos
[State -1, Llamando a los Necos]
type = ChangeState
triggerall = numhelper(1210) = 0
triggerall = numhelper(25210) = 0
triggerall = numhelper(25211) = 0
triggerall = numhelper(25212) = 0
triggerall = var(2) = 1
Triggerall = power >= 1000
value = 25200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 2200 && movecontact
trigger3 = stateno = 2210 && movecontact
trigger4 = stateno = 2300 && movecontact
trigger5 = stateno = 2310 && movecontact
trigger6 = stateno = 2320 && movecontact
;---------------------------------------------------------------------------
; Rayos Morados
[State -1, Rayos Morados]
type = ChangeState
triggerall = var(2) = 1
Triggerall = power >= 1000
value = 25300
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 2200 && movecontact
trigger3 = stateno = 2210 && movecontact
trigger4 = stateno = 2300 && movecontact
trigger5 = stateno = 2310 && movecontact
trigger6 = stateno = 2320 && movecontact
;---------------------------------------------------------------------------
; Esfera Celeste
[State -1, Esfera Celeste]
type = ChangeState
triggerall = var(2) = 1
Triggerall = power >= 1500
value = 25400
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 2200 && movecontact
trigger3 = stateno = 2210 && movecontact
trigger4 = stateno = 2300 && movecontact
trigger5 = stateno = 2310 && movecontact
trigger6 = stateno = 2320 && movecontact
;---------------------------------------------------------------------------
; Gran Explocion
[State -1, Gran Explocion]
type = ChangeState
triggerall = var(2) = 1
Triggerall = power >= 1500
value = 25500
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 2200 && movecontact
trigger3 = stateno = 2210 && movecontact
trigger4 = stateno = 2300 && movecontact
trigger5 = stateno = 2310 && movecontact
trigger6 = stateno = 2320 && movecontact
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
; Neco Luminous Body Phenomenon
[State -1, Neco Luminous Body Phenomenon]
type = ChangeState
triggerall = numhelper(761) = 0
triggerall = life <= lifemax/2
triggerall = power >= 2000
triggerall = var(2) = 0
Triggerall = var(3) = 0
value = 700
triggerall = command = "z"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A
[State -1, A]
type = ChangeState
triggerall = var(2) = 0
value = 200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Down + A
[State -1, Down + A]
Type = ChangeState
Value = 240
triggerall = Var(2) = 0
Triggerall = Command = "a"
Triggerall = Command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; B
[State -1, B]
type = ChangeState
triggerall = var(2) = 0
value = 300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
triggerall = var(2) = 0
value = 400
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
triggerall = power < 3000
value = 500
Triggerall = statetype != A
triggerall = command = "s"
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = ChangeState
triggerall = var(2) = 0
value = 600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B Aire
[State -1, B Aire]
type = ChangeState
triggerall = var(2) = 0
value = 610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
triggerall = var(2) = 0
value = 620
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A NLBP
[State -1, A NLBP]
type = ChangeState
triggerall = var(2) = 1
value = 2200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B NLBP
[State -1, B NLBP]
type = ChangeState
triggerall = var(2) = 1
value = 2300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
triggerall = var(2) = 1
value = 2400
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire NLBP
[State -1, A Aire NLBP]
type = ChangeState
triggerall = var(2) = 1
value = 2600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B Aire NLBP
[State -1, B Aire NLBP]
type = ChangeState
triggerall = var(2) = 1
value = 2610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire NLBP
[State -1, C Aire NLBP]
type = ChangeState
Triggerall = numhelper(2625) = 0
triggerall = var(2) = 1
triggerall = power >= 200
value = 2620
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl