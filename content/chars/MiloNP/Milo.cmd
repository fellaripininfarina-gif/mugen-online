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
command = ~D,DF,F,D,DF,F,x
time = 30

;-| Special Motions |------------------------------------------------------
[command]
name = "Especial 5"
command = ~D,B,c
time = 15

b = b
[command]
name = "Especial 3"
command = ~D,B,b
time = 15

c = c
[command]
name = "Especial 1"
command = ~D,B,a
time = 15

[command]
name = "Especial 4"
command = ~D,F,b
time = 15

[command]
name = "Especial 6"
command = ~D,F,c
time = 15

[command]
name = "Especial 2"
command = ~D,F,a
time = 15

[command]
name = "Especial 7"
command = a+b
time = 15

[command]
name = "Especial 8"
command = b+c
time = 15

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
;===========================================================================
[State -1, Septimo Sentido]
type = ChangeState
value = 1400
triggerall = life < 500
triggerall = numHelper(1415) = 0
triggerall = numhelper(1450) = 0
triggerall = power >= 2000
triggerall = command = "y"
trigger1 = (statetype = s) && ctrl
trigger2 = GetHitVar(hitcount)
;===========================================================================
;===========================================================================
[State -1, Super]
type = ChangeState
value = 3000
triggerall = numhelper(1450) = 0
triggerall = power >= 3000
triggerall = command = "x"
trigger1 = (statetype = s) && ctrl
;---------------------------------------------------------------------------
[State -1, Especial 1]
type = ChangeState
value = 1000
triggerall = power >= 750
triggerall = command = "Especial 2"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 300 && movecontact
trigger7 = stateno = 310 && movecontact
trigger8 = stateno = 320 && movecontact
trigger9 = stateno = 350 && movecontact
trigger10 = stateno = 330 && movecontact
trigger11 = stateno = 250 && movecontact

;---------------------------------------------------------------------------
[State -1, Especial 2]
type = ChangeState
value = 1050
triggerall = power >= 1000
triggerall = command = "Especial 1"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 300 && movecontact
trigger7 = stateno = 310 && movecontact
trigger8 = stateno = 320 && movecontact
trigger9 = stateno = 350 && movecontact
trigger10 = stateno = 330 && movecontact
trigger11 = stateno = 250 && movecontact

;---------------------------------------------------------------------------
[State -1, Especial 3]
type = ChangeState
value = 1100
triggerall = power >= 1000
triggerall = command = "Especial 3"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 300 && movecontact
trigger7 = stateno = 310 && movecontact
trigger8 = stateno = 320 && movecontact
trigger9 = stateno = 350 && movecontact
trigger10 = stateno = 330 && movecontact
trigger11 = stateno = 250 && movecontact
trigger12 = stateno = 240 && movecontact
trigger13 = stateno = 340 && movecontact

;---------------------------------------------------------------------------
[State -1, Especial 4]
type = ChangeState
value = 1150
triggerall = power >= 1500
triggerall = command = "Especial 6"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 300 && movecontact
trigger7 = stateno = 310 && movecontact
trigger8 = stateno = 320 && movecontact
trigger9 = stateno = 350 && movecontact
trigger10 = stateno = 330 && movecontact
trigger11 = stateno = 250 && movecontact
trigger12 = stateno = 401 && helper(405), movecontact
trigger13 = stateno = 402 && helper(415), movecontact
;---------------------------------------------------------------------------
[State -1, Especial 5]
type = ChangeState
value = 1200
triggerall = power >= 2000
triggerall = command = "Especial 5"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 300 && movecontact
trigger7 = stateno = 310 && movecontact
trigger8 = stateno = 320 && movecontact
trigger9 = stateno = 350 && movecontact
trigger10 = stateno = 330 && movecontact
trigger11 = stateno = 250 && movecontact
trigger12 = stateno = 401 && helper(405), movecontact
trigger13 = stateno = 402 && helper(415), movecontact
;----------------------------------
[State -1, Especial 6]
type = ChangeState
value = 1250
triggerall = power >= 1000
triggerall = command = "Especial 4"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 300 && movecontact
trigger7 = stateno = 310 && movecontact
trigger8 = stateno = 320 && movecontact
trigger9 = stateno = 350 && movecontact
trigger10 = stateno = 330 && movecontact
trigger11 = stateno = 250 && movecontact
trigger12 = stateno = 401 && helper(405), movecontact
trigger13 = stateno = 402 && helper(415), movecontact

;---------------------------------------------------------------------------
; Run Fwd
[State -1, Correr]
type = ChangeState
value = 100
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
; Run Back
[State -1, Para atras]
type = ChangeState
value = 70
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl
;-----------------------------------------------------------------------------
[State -1, AirDash Adelante]
type = ChangeState
value = 110
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = ctrl
;-----------------------------------------------------------------------------
[State -1, AirDash Atras]
type = ChangeState
value = 112
trigger1 = command = "BB"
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
;---------------------------------------------------------------------------
;Carga
[State -1, Carga]
type = ChangeState
Triggerall = power < 3000
value = 195
triggerall = command = "s"
Trigger1 = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Combo A
[State -1, Combo A]
type = ChangeState
value = 200
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; A - Agachado
[State -1, A - Agachado]
type = ChangeState
value = 250
triggerall = command = "a"
trigger1 = statetype = C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Combo B
[State -1, Combo B]
type = ChangeState
value = 300
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; B - Agachado
[State -1, B - Agachado]
type = ChangeState
value = 350
triggerall = command = "b"
trigger1 = statetype = C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Skill C
[State -1, Skill C]
type = ChangeState
value = 400
triggerall = power >= 250
triggerall = command = "c"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; C - Agachado
[State -1, C - Agachado]
type = ChangeState
value = 450
triggerall = numhelper(455) = 0
triggerall = power >= 400
triggerall = command = "c"
trigger1 = statetype = C
trigger1 = ctrl

;---------------------------------------------------------------------------
; Combo A Aereo
[State -1, Combo A Aereo]
type = ChangeState
value = 600
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Combo B Aereo
[State -1, Combo B Aereo]
type = ChangeState
value = 700
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Skill C
[State -1, Skill C]
type = ChangeState
value = 800
triggerall = power >= 200
triggerall = command = "c"
trigger1 = statetype = A
trigger1 = ctrl