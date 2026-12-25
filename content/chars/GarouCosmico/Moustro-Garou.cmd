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

[command]
name = "z"
command = z
time = 100

[command]
name = "Cosmic-comando"
command = ~D,DF,F,D,DF,F,y+z
time = 30

[command]
name = "Ira-A"
command = /U,a
time = 15

;-| Supers |-------------------------------------------------------

[command]
name = "ULTIMATE"
command = ~x
time = 30

[command]
name = "Palmada"
command = D,B,D,B,b+c
time = 30

[command]
name = "garou-tecnica-1"
command = ~D,DF,F,D,DF,F,a+b
time = 30

[command]
name = "garou-tecnica-2"
command = D,F,D,B,a+c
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
;---------------------------------------------------------------------------
[Statedef -1]
;===========================================================================
;---------------------------Basicos-----------------------------------------
;---------------------------------------------------------------------------
;===========================================================================
;ULTIMATE:
;===========================================================================
; Cosmic-mode
[State -1, Cosmic-mode]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 3000
value = 11400
Triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl
;
;---------------------------------------------------------------------------
; Air Dash Forward
[State -1, Air Dash Forward]
type = ChangeState
triggerall = var(2) = 0
triggerall = stateno != 100
triggerall = stateno != 110
value = 110
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Air Dash Backwards
[State -1, Air Dash Backwards]
type = ChangeState
triggerall = var(2) = 0
triggerall = stateno != 100
triggerall = stateno != 110
value = 110
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = var(2) = 0
triggerall = stateno != 60
triggerall = stateno != 70
value = 100
trigger1 = command = "FF"
trigger1 = ctrl
;---------------------------------------------------------------------------

; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = var(2) = 1
triggerall = stateno != 11060
triggerall = stateno != 11070
value = 100
trigger1 = command = "FF"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = var(2) = 1
triggerall = stateno != 11060
triggerall = stateno != 11070
value = 70
trigger1 = command = "BB"
trigger1 = ctrl
;---------------------------------------------------------------------------
;===========================================================================
;GER SPECIALS:
;===========================================================================
; Life Bullet
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;===========================================================================
;SUPERS:
;===========================================================================
; Super Fleetway Light Speed
[State -1, Super Fleetway Light Speed]
Type = ChangeState
triggerall = var(2) = 1
Triggerall = power >= 1000
Value = 3500
Triggerall = Command = "z"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0


; Super Fleetway Light Speed
[State -1, Super Fleetway Light Speed]
Type = ChangeState
Triggerall = power >= 1000
Value = 9800
Triggerall = Command = "y"
Triggerall = StateType != A
Trigger1 = Ctrl


[State -1, KillU]
type = ChangeState
Triggerall = power >= 3000
value = 11400
trigger1 = command = "x"
trigger1 = statetype != A
trigger1 = ctrl

; Stance Change
[State -1, Stance Change Cancelar]
type = ChangeState
triggerall = var(2) = 0
value = 950
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl

; Stance Change Cancelar
[State -1, Stance Change Cancelar]
type = ChangeState
triggerall = var(2) = 1
value = 953
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl

;===========================================================================
;SPECIALS:
;===========================================================================
; Garou move: portal cosmico e soco
[State -1, Garou move: portal cosmico]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 500
value = 1100
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Garou move: velocidade no portal cosmico
[State -1,Garou move: velocidade no portal cosmico]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 500
value = 1250
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Garou move: ficcao nuclear
[State -1,Garou move: ficcao nuclear]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1500
value = 1200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
;---------------------------------------------------------------------------
[State -1, Garou move: Perfurar cosmico]
type = ChangeState
Triggerall = power >= 3000
triggerall = var(2) = 0
value = 6700
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3 = movecontact

;---------------------------------------------------------------------------
; Garou move: Golpes cosmicos
[State -1, Garou move: Golpes cosmicos]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1500
value = 1000
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Garou move: Portal comico + ficcao nuclear
[State -1,Garou move: Presença]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1500
value = 598
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
;SPECIALS Modo saitama:
;===========================================================================
; Modo saitama: Soco Serio
[State -1, Modo saitama: Soco Serio]
type = ChangeState
triggerall = var(2) = 1
Triggerall = power >= 500
value = 61000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Modo saitama: Reflexos Serios
[State -1,Modo saitama: Reflexos Serios]
type = ChangeState
triggerall = var(2) = 1
Triggerall = power >= 500
value = 111100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
;---------------------------------------------------------------------------
; Modo saitama: Socos consecutivos Serio
[State -1,Modo saitama: Socos consecutivos Serio]
type = ChangeState
triggerall = var(2) = 1
Triggerall = power >= 500
value = 11900
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Modo saitama: Soco distante Serio
[State -1, Consecutivos]
type = ChangeState
triggerall = var(2) = 1
value = 61400
Triggerall = power >= 1500
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
;
[State -1, Modo saitama: Soco Serio Death]
type = ChangeState
Triggerall = power >= 3000
value = 111200
triggerall = var(2) = 1
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3 = movecontact

;---------------------------------------------------------------------------
; Modo saitama: Soco Serio Death
[State -1, Modo saitama move: Portal comico + ficcao nuclear]
type = ChangeState
triggerall = var(2) = 1
Triggerall = power >= 500
value = 2032
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; A
[State -1, A]
type = ChangeState
value = 594
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;----------------------------------------------------------------------------
; A
[State -1, A]
type = ChangeState
triggerall = var(2) = 1
value = 11200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;-----------------------------------------------------------------------------
[State -1, Detroit Smash]
type = ChangeState
triggerall = numhelper(1850) = 0
Triggerall = power >= 1500
value = 1000
triggerall = command = "a" && command = "holddown"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
;-----------------------------------------------------------------------------
[State -1, Detroit Smash]
type = ChangeState
triggerall = numhelper(1850) = 0
Triggerall = power >= 1500
value = 30306
triggerall = command = "c" && command = "holddown"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------

; B
[State -1, B]
type = ChangeState
value = 300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl

; C
[State -1, C]
type = ChangeState
value = 30306
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;----------------------------------------------------------------------------
[State -1, C]
type = ChangeState
triggerall = numexplod(11456) = 0
value = 3500
triggerall = command = "z"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
[State -1, Y]
type = ChangeState
value = 380
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
Triggerall = power < 3000
value = 500
triggerall = command = "s"
Trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = ChangeState
value = 600
triggerall = command = "a" || command = "b"|| command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;----------------------------------------------------------------------------
