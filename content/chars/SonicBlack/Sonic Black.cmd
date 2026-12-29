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

;-| Supers|-------------------------------------------------------

[command]
name = "ULTIMATE"
command = x
time = 30

[command]
name = "SUPER2"
command = ~D,DF,F,b+c
time = 30

[command]
name = "SUPER1"
command = ~D,DF,F,a+b
time = 30

[command]
name = "Hyper"
command = ~z
time = 15

;-| Specials |-------------------------------------------------------
[command]
name = "SPECIAL 1"
command = ~D,DF,F,a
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

;-| Dir + Button |---------------------------------------------------------
[Command]
name = "back_x"
command = /$B,x
time = 1

[command]
name = "SUPER1"
command = ~x
time = 30

[command]
name = "SPECIAL 3"
command = ~D,DF,F,b
time = 15

[command]
name = "SPECIAL 4"
command = ~D,DB,B,b
time = 15

[command]
name = "SPECIAL 4.5"
command = ~D,DB,B,z
time = 15


[command]
name = "SPECIAL 5"
command = ~D,DF,F,c
time = 15

[command]
name = "SPECIAL 5.5"
command = ~D,DF,F,y
time = 15

[command]
name = "SPECIAL 6"
command = ~D,DB,B,c
time = 15

[command]
name = "SPECIAL 2"
command = ~D,DB,B,a
time = 15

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
name = "down_x"
command = /$D,x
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
[Command]
name = "back_y"
command = /$B,y
time = 1

[Command]
name = "Super Jump"
command = ~D,U
time = 10

;-| Supers |-------------------------------------------------------

;-| Default Values |-------------------------------------------------------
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

;---------------------------Basicos-----------------------------------------
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = var(2) = 0 ||var(2) = 2||var(2) = 3||var(3) = 1||var(2) = 6
TriggerALL = AiLevel = 0
triggerall = Stateno != 61
triggerall = Stateno != 71
value = 61
triggerall = Command = "holdfwd"
triggerall = Command = "s"
trigger1 = StateType = A
trigger1 = Ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = var(2) = 0 ||var(2) = 2||var(2) = 3||var(3) = 1||var(2) = 6
TriggerALL = AiLevel = 0
triggerall = Stateno != 61
triggerall = Stateno != 71
value = 71
triggerall = Command = "holdback"
triggerall = Command = "s"
trigger1 = StateType = A
trigger1 = Ctrl
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = var(2) = 0 ||var(2) = 2||var(2) = 3||var(3) = 1||var(2) = 6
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
triggerall = var(2) = 0 ||var(2) = 2||var(2) = 3||var(3) = 1||var(2) = 6
TriggerALL = AiLevel = 0
triggerall = Stateno != 60
triggerall = Stateno != 70
value = 70
trigger1 = Command = "BB"
trigger1 = StateType != A
trigger1 = Ctrl

;---------------------------------------------------------------------------
; Teleport Adelante
[State -1, Teleport Adelante]
type = ChangeState
triggerall = var(2) = 4 ||var(2) = 5
TriggerALL = AiLevel = 0
triggerall = Stateno != 75
triggerall = Stateno != 76
value = 75
trigger1 = Command = "FF"
trigger1 = StateType != A
trigger1 = Ctrl
;---------------------------------------------------------------------------
; Teleport Atras
[State -1, Teleport Atras]
type = ChangeState
triggerall = var(2) = 4 ||var(2) = 5
TriggerALL = AiLevel = 0
triggerall = Stateno != 75
triggerall = Stateno != 76
value = 76
trigger1 = Command = "BB"
trigger1 = StateType != A
trigger1 = Ctrl
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
; Air Dash Forward
[State -1, Air Dash Forward]
type = ChangeState
TriggerALL = AiLevel = 0
triggerall = Stateno != 100
triggerall = Stateno != 110
value = 100
trigger1 = Command = "FF"
trigger1 = StateType = A
trigger1 = Ctrl
;---------------------------------------------------------------------------
; Air Dash Backwards
[State -1, Air Dash Backwards]
type = ChangeState
TriggerALL = AiLevel = 0
triggerall = stateno != 100
triggerall = stateno != 110
value = 110
trigger1 = Command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
;===========================================================================
;SUPERS:
;===========================================================================
; Super Black - Dash
[State -1, Super Black - Dash]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 3000
value = 3000
triggerall = command = "holddown"
triggerall = command = "c"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
; The Work of a God
[State -1, The Work of a God]
type = ChangeState
triggerall = var(2) = 2||var(2) = 6
Triggerall = power >= 3000
value = 30000
triggerall = command = "holddown"
triggerall = command = "c"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
; The Work of a God
[State -1, The Work of a God]
type = ChangeState
triggerall = var(2) = 3
Triggerall = power >= 3000
value = 130000
triggerall = command = "holddown"
triggerall = command = "c"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===========================================================================
;SPECIALS:
;===========================================================================
; Shock Wave
[State -1, Shock Wave]
type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
Triggerall = power >= 1000
value = 1000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
Trigger2 = numhelper(700) > 0

; Shock Wave
[State -1, Shock Wave]
type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
Triggerall = power >= 1000
value = 1010
triggerall = command = "SPECIAL 1"
Triggerall = statetype = A
trigger1 = ctrl
Trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
; Hyper God Slicer
[State -1, Hyper God Slicer]
type = ChangeState
triggerall = var(3) = 1
Triggerall = power >= 1000
Triggerall = statetype != A
value = 21100
triggerall = command = "SPECIAL 1"
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Hyper God Slicer
[State -1, Hyper God Slicer]
type = ChangeState
triggerall = var(3) = 1
Triggerall = power >= 1000
Triggerall = statetype = A
value = 21101
triggerall = command = "SPECIAL 1"
trigger1 = ctrl
trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
; Blade Slash
[State -1, Blade Slash]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1000
value = 1100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
Trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
; Blade Slash
[State -1, Blade Slash]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1000
value = 1105
triggerall = command = "SPECIAL 2"
Triggerall = statetype = A
trigger1 = ctrl
Trigger2 = numhelper(700) > 0


;---------------------------------------------------------------------------
; Sonic Black Boost
[State -1, Sonic Black Boost]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1000
value = 1200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
Trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Sonic Black Boost
[State -1, Sonic Black Boost]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1000
value = 1204
triggerall = command = "SPECIAL 3"
Triggerall = statetype = A
trigger1 = ctrl
Trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Light speed attack
[State -1, Teleport]
type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
Triggerall = power >= 1000
value = 1300
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl
Trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
; Sonic Black Wave
[State -1, Sonic Black Wave]
type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
Triggerall = power >= 1000
value = 1400
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
Trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
; Sonic Black Wave air
[State -1, Sonic Black Wave air]
type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
Triggerall = power >= 1000
value = 1405
triggerall = command = "SPECIAL 6"
Triggerall = statetype = A
trigger1 = ctrl
Trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
; Sonic Kamehameha Charge
[State -1, Sonic Kamehameha Charge]
type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
Triggerall = power >= 1500
value = 1500
Triggerall = statetype != A
triggerall = command = "SPECIAL 5"
trigger1 = ctrl
Trigger2 = numhelper(700) > 0

;----------------------------------------------------------------------------
;Chaos Control
[State -1, Chaos Control]
type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
value = 1600
triggerall = numhelper(1350) = 0
triggerall = numhelper(1305) = 0
Triggerall = power >= 2500
triggerall = command = "SPECIAL 4.5"
Triggerall = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Blades of Judgment
[State -1,Blades of Judgment]
Type = ChangeState
triggerall = var(3) = 1
Triggerall = power >= 1000
Value = 21200
Triggerall = Command = "SPECIAL 4"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(700) > 0

; Blades of Judgment (Aire)
[State -1,Blades of Judgment (Aire)]
Type = ChangeState
triggerall = var(3) = 1
Triggerall = power >= 1000
Value = 21205
Triggerall = Command = "SPECIAL 4"
Triggerall = StateType = A
Trigger1 = Ctrl
Trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
; Divine Wrath
[State -1, Divine Wrath]
Type = ChangeState
triggerall = var(3) = 1
Triggerall = power >= 1500
Value = 21400
Triggerall = Command = "SPECIAL 5"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(700) > 0

; Divine Wrath (Aire)
[State -1, Divine Wrath (Aire)]
Type = ChangeState
triggerall = var(3) = 1
Triggerall = power >= 1500
Value = 21405
Triggerall = Command = "SPECIAL 5"
Triggerall = StateType = A
Trigger1 = Ctrl
Trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
; Wall of Light
[State -1, Wall of Light]
Type = ChangeState
triggerall = var(3) = 1
Triggerall = power >= 1500
Value = 21500
Triggerall = Command = "SPECIAL 6"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(700) > 0
;===========================================================================
; Super Saiyan Rose
;===========================================================================
;Chaos Control
[State -1, Chaos Control]
type = ChangeState
triggerall = var(2) = 2||var(2) = 3||var(2) = 6
triggerall = var(3) = 0
value = 21600
triggerall = numhelper(1350) = 0
triggerall = numhelper(1305) = 0
Triggerall = power >= 2500
triggerall = command = "SPECIAL 4.5"
Triggerall = statetype != A
trigger1 = ctrl
;--------------------------------------------------------------------------
; Divine Retribution
[State -1, Divine Retribution]
type = ChangeState
triggerall = var(2) = 2||var(2) = 3||var(2) = 6
triggerall = var(3) = 0
Triggerall = power >= 1000
value = 29000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
Trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
; Sudden Death
[State -1, Sudden Death]
type = ChangeState
triggerall = var(2) = 2||var(2) = 3||var(2) = 6
Triggerall = power >= 1000
value = 29100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
Trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
; Slicer Dash
[State -1, Slicer Dash]
type = ChangeState
triggerall = var(2) = 2||var(2) = 3||var(2) = 6
Triggerall = power >= 1000
value = 29200
triggerall = command = "SPECIAL 3"
trigger1 = ctrl
Trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
; Dive Kick
[State -1, Dive Kick]
type = ChangeState
triggerall = var(2) = 2||var(2) = 3||var(2) = 6
triggerall = var(3) = 0
Triggerall = power >= 1000
Value = IfElse(pos y < 0,29306,29300)
Triggerall = Command = "SPECIAL 4"
Trigger1 = Ctrl
Trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
; Super Black sonic Rose Wave
[State -1, Super Black sonic Rose Wave]
type = ChangeState
triggerall = var(2) = 2||var(2) = 3||var(2) = 6
triggerall = var(3) = 0
Triggerall = power >= 1000
value = 29400
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
Trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
; God Slicer Dance
[State -1, God Slicer Dance]
type = ChangeState
triggerall = var(2) = 2||var(2) = 6
triggerall = var(3) = 0
Triggerall = power >= 1500
value = 29500
triggerall = command = "SPECIAL 6"
trigger1 = ctrl
Trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; God Slicer Dance
[State -1, God Slicer Dance]
type = ChangeState
triggerall = var(2) = 3
triggerall = var(3) = 0
Triggerall = power >= 1500
value = 129500
triggerall = command = "SPECIAL 6"
trigger1 = ctrl
Trigger2 = numhelper(700) > 0
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
; SSR
[State -1, SSR]
type = ChangeState
triggerall = power >= 2000
triggerall = var(2) = 3
value = 800
triggerall = ailevel = 0
triggerall = command != "holddown"
triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Sonic Black
[State -1, Super Sonic Black]
type = ChangeState
triggerall = power >= 1500
triggerall = var(2) = 0
value = 801
triggerall = ailevel = 0
triggerall = command != "holddown"
triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Rose Sonic Black
[State -1, Rose Sonic Black]
type = ChangeState
triggerall = power >= 1500
triggerall = var(2) = 0
value = 810
triggerall = ailevel = 0
triggerall = command = "holddown"
triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Super Rose Sonic Black
[State -1, Super Rose Sonic Black]
type = ChangeState
triggerall = power >= 1500
triggerall = var(2) = 6
value = 802
triggerall = ailevel = 0
triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl
 
;-----------------------------------------------------------------------
[State -1, Hyper SSR]
type = ChangeState
;triggerall = life <= lifemax/1.5
triggerall = power >= 3000
triggerall = var(2) = 4
value = 804
triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl
;-----------------------------------------------------------------------
; Hyper Sonic Black transform
[State -1, Base to Hyper Sonic Black transform]
type = ChangeState
;triggerall = life <= lifemax/2
triggerall = var(6) =! 1
triggerall = var(2) = 0
triggerall = var(3) = 0
triggerall = power = 3000
triggerall = ailevel = 0
triggerall = stateno != 802
value = 802
triggerall = command = "holddown"
triggerall = command = "z"
Triggerall = statetype != A
trigger1 = ctrl

; Hyper Sonic Black transform
[State -1, Super Sonic to Hyper Sonic Black transform]
type = ChangeState
;triggerall = life <= lifemax/2
triggerall = var(6) =! 1
triggerall = var(2) = 3
triggerall = power = 3000
triggerall = ailevel = 0
triggerall = stateno != 8020
value = 8020
triggerall = command = "holddown"
triggerall = command = "z"
Triggerall = statetype != A
trigger1 = ctrl

; Hyper Sonic Black transform
[State -1, Super Rose Sonic to Hyper Rose Sonic Black transform]
type = ChangeState
;triggerall = life <= lifemax/1.5
triggerall = var(6) =! 1
triggerall = var(2) = 2
triggerall = power = 3000
triggerall = ailevel = 0
triggerall = stateno != 8500
value = 8500
triggerall = command = "holddown"
triggerall = command = "z"
Triggerall = statetype != A
trigger1 = ctrl

; Hyper Sonic Black turn off
[State -1, Hyper Sonic Black turn off]
type = ChangeState
triggerall = var(2) = 4
triggerall = numhelper(1350) = 0
triggerall = ailevel = 0
triggerall = stateno != 814
value = 814
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl

; Hyper Sonic Blackturn off
[State -1, Hyper Sonic Black turn off]
type = ChangeState
triggerall = var(2) = 5
triggerall = numhelper(1350) = 0
triggerall = ailevel = 0
triggerall = stateno != 814
value = 814
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Sonic Black Cancelar
[State -1, Super Sonic Black Cancelar]
type = ChangeState
triggerall = var(2) = 3
triggerall = var(3) = 0
value = 811
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl
;-------------------------------------------------------------
; SSR Cancelar
[State -1, SSR Cancelar]
type = ChangeState
triggerall = var(2) = 2
triggerall = var(3) = 0
value = 805
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl

;-------------------------------------------------------------
; SSR Cancelar
[State -1, SSR Cancelar]
type = ChangeState
triggerall = var(2) = 6
triggerall = var(3) = 0
value = 805
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl

; Super Sonic transform
[State -1, Super Sonic transform]
type = ChangeState
triggerall = numhelper(1350) = 0
triggerall = var(2) = 0
triggerall = var(3) = 0
triggerall = power >= 1500
triggerall = ailevel = 0
triggerall = stateno != 801
value = 830
triggerall = command != "holddown"
triggerall = command = "x"
Triggerall = statetype = A
trigger1 = ctrl

; Super Sonic transform
[State -1, Super Sonic transform]
type = ChangeState
triggerall = numhelper(1350) = 0
triggerall = var(2) = 3
triggerall = var(3) = 0
triggerall = power >= 1500
triggerall = ailevel = 0
triggerall = stateno != 800
value = 835
triggerall = command != "holddown"
triggerall = command = "x"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Down + A
[State -1, Down + A]
type = ChangeState
triggerall = var(2) = 0
value = 280
triggerall = command = "holddown"
triggerall = command = "a"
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
; Down + B
[State -1, Down + B ]
type = ChangeState
triggerall = var(2) = 0
value = 370
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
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
triggerall = var(3) = 0
value = 400
triggerall = power >= 500
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, Base TP]
type = ChangeState
value = 305
triggerall = var(2) = 0
triggerall = numhelper(1350) = 0
Triggerall = power >= 200
triggerall = Command = "holdfwd"
triggerall = Command = "s"
trigger1 = ctrl

[State -1, SSR TP]
type = ChangeState
value = 305
triggerall = var(2) = 2||var(2) = 3||var(2) = 6
triggerall = numhelper(1350) = 0
Triggerall = power >= 200
triggerall = Command = "holdfwd"
triggerall = Command = "s"
trigger1 = ctrl
;-----------------------------------------------------------------------------
; Down + Y
[State -1, Down+Y]
type = ChangeState
triggerall = var(2) = 0
value = 301
Triggerall = power >= 200
triggerall = command = "y" && command = "holddown" 
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Down + Y
[State -1, Down+Y]
type = ChangeState
triggerall = var(2) = 2||var(2) = 3||var(2) = 6
value = 11301
Triggerall = power >= 200
triggerall = command = "y" && command = "holddown" 
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
Triggerall = power < 3000
value = 500
triggerall = command != "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
triggerall = var(3) = 1
Triggerall = power < 3000
value = 510
triggerall = command != "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl


;---------------------------------------------------------------------------
; Power Charge - Full Power
[State -1, Power Charge - Full Power]
type = ChangeState
Triggerall = var(2) = 0
Triggerall = var(3) = 0
;Triggerall = life < lifemax/2
Triggerall = power = 3000
value = 520
triggerall = command = "s"
trigger1 = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Power Charge - Full Power
[State -1, Power Charge - Full Power]
type = ChangeState
Triggerall = var(2) = 2||var(2) = 6
Triggerall = var(3) = 0
;Triggerall = life < lifemax/2
Triggerall = power = 3000
value = 11520
triggerall = command = "s"
trigger1 = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Power Charge - Full Power
[State -1, Power Charge - Full Power]
type = ChangeState
Triggerall = var(2) = 3
Triggerall = var(3) = 0
;Triggerall = life < lifemax/2
Triggerall = power = 3000
value = 11520
triggerall = command = "s"
trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = ChangeState
triggerall = var(2) = 0
value = 600
triggerall = command = "a"
Trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B Aire
[State -1, B Aire]
type = ChangeState
triggerall = var(2) = 0
value = 610
triggerall = command = "b"
Trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Down + B Aire
[State -1, Down + B Aire]
Type = ChangeState
Value = 615
triggerall = var(2) = 0
Triggerall = power >= 100
Triggerall = Command = "b"
Triggerall = command = "holddown"
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
Triggerall = Power >= 200
value = 620
triggerall = command = "c"
Trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Down + C
[State -1,Down + C]
type=ChangeState
value = 640
triggerall = var(3) = 1
triggerall = numhelper(1475) = 0
triggerall = power >= 250
triggerall = Command = "c"
triggerall = Command = "holddown"
Triggerall = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Down + C
[State -1,Down + C]
type=ChangeState
value = 640
triggerall = var(2) = 2 ||var(2) = 3||var(2) = 6
triggerall = numhelper(1475) = 0
triggerall = power >= 250
triggerall = Command = "c"
triggerall = Command = "holddown"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; Super Dash
[State -1, Super Dash]
Type = ChangeState
triggerall = var(2) = 0
Value = 750
Triggerall = NumHelper(780) = 0
Triggerall = Power >= 200
Triggerall = Command = "y"
Trigger1 = Ctrl
;Trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; C SSR
[State -1, C]
type = ChangeState
triggerall = var(2) = 2||var(2) = 3||var(2) = 6
value = 11205
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
triggerall = ailevel = 0
;---------------------------------------------------------------------------
; Down + A
[State -1, Down + A]
type = ChangeState
triggerall = var(2) = 2||var(2) = 3||var(2) = 6
value = 11270
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A SSR
[State -1, A SSR]
type = ChangeState
triggerall = var(2) = 2
value = 11200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
; A  Super Sonic Black
[State -1, A  Super Sonic Black]
type = ChangeState
triggerall = var(2) = 3||var(2) = 6
value = 11201
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Down + B
[State -1, Down + B]
type = ChangeState
triggerall = var(2) = 2||var(2) = 3||var(2) = 6
value = 11370
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B SSR
[State -1, B SSR]
type = ChangeState
triggerall = var(2) = 2
value = 11300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl

; B SSR
[State -1, B SSR]
type = ChangeState
triggerall = var(2) = 3||var(2) = 6
value = 111301
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl


;---------------------------------------------------------------------------
; B  Super Sonic Black
[State -1, B  Super Sonic Black]
type = ChangeState
triggerall = var(2) = 3||var(2) = 6
value = 11341
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
triggerall = var(2) = 2||var(2) = 3||var(2) = 6
value = 11400
triggerall = power >= 500
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
triggerall = var(3) = 1
value = 11400
triggerall = power >= 500
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
triggerall = var(2) = 2||var(2) = 6
Triggerall = power < 3000
value = 11500
triggerall = command != "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
triggerall = var(2) = 3
Triggerall = power < 3000
value = 111500
triggerall = command != "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Down + B Air
[State -1, Down + B Air]
type = ChangeState
triggerall = var(2) = 2
value = 11617
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Down + B Air
[State -1, Down + B Air]
type = ChangeState
triggerall = var(2) = 3||var(2) = 6
value = 111617
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire SSR
[State -1, A Aire SSR]
type = ChangeState
triggerall = var(2) = 2||var(2) = 3||var(2) = 6
value = 11600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B Aire SSR
[State -1, B Aire SSR]
type = ChangeState
triggerall = var(2) = 2||var(2) = 3||var(2) = 6
value = 11610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
triggerall = var(2) = 2||var(2) = 3||var(2) = 6
value = 11620
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
triggerall = var(3) = 1
value = 11620
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Sonic Black Boost Air
[State -1, Sonic Black Boost Air]
type = ChangeState
triggerall = var(2) = 2||var(2) = 3||var(2) = 6
value = 11750
triggerall = power >= 1000
triggerall = command = "SPECIAL 5.5"
Triggerall = statetype != A
trigger1 = ctrl

; Sonic Black Boost
[State -1, Sonic Black Boost]
type = ChangeState
triggerall = var(2) = 2||var(2) = 3||var(2) = 6
Triggerall = power >= 1000
value = 11753
triggerall = command = "SPECIAL 5.5"
Triggerall = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Super Dash
[State -1, Super Dash]
Type = ChangeState
triggerall = var(2) = 2||var(2) = 3||var(2) = 6
Value = 21750
Triggerall = NumHelper(21780) = 0
Triggerall = Power >= 200
Triggerall = Command = "y"
Trigger1 = Ctrl
;Trigger2 = numhelper(700) > 0
