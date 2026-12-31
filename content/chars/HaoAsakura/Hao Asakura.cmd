
[Remap]
x = x
y = y
z = z
a = a
b = b
c = c
s = s

[Defaults]
command.time = 30


command.buffer.time = 1


[Command]
name = "FF"     
command = F, F
time = 10

[Command]
name = "BB"    
command = B, B
time = 10

[Command]
Name = "SUPER1"
Command = x
Time = 15

[Command]
Name = "Especial1"
Command = ~D,DF,F,a
Time = 15

[Command]
Name = "Especial2"
Command = ~D,DB,B,a
Time = 15

[Command]
Name = "Especial3"
Command = ~D,DF,F,b
Time = 15

[Command]
Name = "Especial4"
Command = ~D,DB,B,b
Time = 15

[Command]
Name = "Especial5"
Command = ~D,DF,F,c
Time = 15

[Command]
Name = "Especial6"
Command = ~D,DB,B,c
Time = 15

[Command]
name = "recovery" 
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

[command]
name = "up_a"
command = /$U, a
time = 1

[command]
name = "up_b"
command = /$U, b
time = 1

[command]
name = "up_c"
command = /$U, c
time = 1

[command]
name = "holdup"
command = /$U
time = 1

[command]
name = "up_x"
command = /$U, x
time = 1

[command]
name = "up_y"
command = /$U, y
time = 1

[command]
name = "up_z"
command = /$U, z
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
;---------------------------------------------------------------------------
; Run Fwd
[State -1, Run Fwd]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 110
triggerall = stateno != 70
value = ifelse(pos y >= 0,60,110)
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
; Run Back
[State -1, Run Back]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 110
triggerall = stateno != 70
value = 70
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Air Dash Forward
[State -1, Air Dash Forward]
type = ChangeState
triggerall = stateno != 110
triggerall = stateno != 115
value = 110
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Air Dash Backwards
[State -1, Air Dash Backwards]
type = ChangeState
triggerall = stateno != 110
triggerall = stateno != 115
value = 115
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Throw
[State -1, Throw]
type = ChangeState
value = 800
triggerall = command = "y" || command = "z"
triggerall = statetype = S
triggerall = ctrl
triggerall = stateno != 100
trigger1 = command = "holdfwd"
trigger1 = p2bodydist X < 10
trigger1 = (p2statetype = S) || (p2statetype = C)
trigger1 = p2movetype != H
trigger2 = command = "holdback"
trigger2 = p2bodydist X < 10
trigger2 = (p2statetype = S) || (p2statetype = C)
trigger2 = p2movetype != H

;---------------------------------------------------------------------------
; Iniciar Fuuton
[State -1, Iniciar Fuuton]
type = ChangeState
value = 1000
triggerall = power > 1000
trigger1 = command = "Especial1"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Halharl Rasars
[State -1, Halharl Rasars]
type = ChangeState
Triggerall = power >= 1000
value = 1100
triggerall = command = "Especial2"
Triggerall = statetype != A
Trigger1 = ctrl
Trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Rayos Black
[State -1, Rayos Black]
type = ChangeState
Triggerall = power >= 1200
value = 1300
triggerall = command = "Especial4"
Triggerall = statetype != A
Trigger1 = ctrl
Trigger2 = NumHelper(900) > 0
;---------------------------------------------------------------------------
; Meteorite
[State -1, Meteorite]
type = ChangeState
Triggerall = power >= 1500
value = 1400
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Ativa Kurobina 
[State -1, Ativa Kurobina]
type = ChangeState
Triggerall = power >= 1200
value = 1200
triggerall = command = "Especial3"
Triggerall = statetype != A
Trigger1 = ctrl
;---------------------------------------------------------------------------
; Spirit of Fire Invocation
[State -1, Spirit of Fire Invocation]
type = ChangeState
triggerall = numhelper(2950) = 0
triggerall = numhelper(1600) = 0
Triggerall = power >= 2000
value = 1600
triggerall = command = "Especial5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Black Hole
[State -1, Black Hole]
type = ChangeState
Triggerall = numhelper(1750) = 0
Triggerall = power >= 2000
value = 1700
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Giant Fireball
[State -1, Giant Fireball]
type = ChangeState
Triggerall = power >= 1500
value = 1800
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;----------------------------------------------------------------------
; Borg
[State -1, Borg]
type = ChangeState
Triggerall = power >= 500
value = 1500
triggerall = command = "Especial6"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; ULTEMATE START
[State -1, ULTEMATE START]
type = ChangeState
triggerall = numhelper(1601) = 0
Triggerall = power >= 2999
value = 3000
triggerall = command = "SUPER1"
Triggerall = statetype != A
Trigger1 = ctrl
Trigger2 = NumHelper(900) > 0
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
Triggerall = power < 3000
value = 500
triggerall = command = "s"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Stand Light Punch
[State -1, Stand Light Punch]
type = ChangeState
value = 200
triggerall = command = "a"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------
; Stand Medium Punch
[State -1, Stand Medium Punch]
type = ChangeState
value = 210
triggerall = command = "b"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------
; C
[State -1, C]
type = ChangeState
triggerall = numhelper(1601) = 0
value = 401
Triggerall = Power >= 500
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;-----------------------------------------------------
; Jump Light Punch
[State -1, Jump Light Punch]
type = ChangeState
value = 600
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Jump Medium Punch
[State -1, Jump Medium Punch]
type = ChangeState
value = 610
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Jump Medium Punch
[State -1, Jump Medium Punch]
type = ChangeState
triggerall = pos y < -50
value = 620
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------

