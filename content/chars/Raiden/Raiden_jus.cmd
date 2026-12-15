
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
value = 100
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
; Run Back
[State -1, Run Back]
type = ChangeState
value = 105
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
; Counter Start
[State -1, Counter Start]
type = ChangeState
value = 1000
triggerall = power > 800
trigger1 = command = "Especial1"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Rayos Explod
[State -1, Rayos Explod]
type = ChangeState
Triggerall = power >= 1000
value = 1100
triggerall = command = "Especial2"
Triggerall = statetype != A
Trigger1 = ctrl
Trigger2 = NumHelper(900) > 0
;---------------------------------------------------------------------------
; Teleport
[State -1, Rayos Explod]
type = ChangeState
Triggerall = power >= 900
value = 1200
triggerall = command = "y"
Triggerall = statetype != A
Trigger1 = ctrl
Trigger2 = NumHelper(900) > 0
;---------------------------------------------------------------------------
; Chidori Nagashi
[State -1, Chidori Nagashi]
type = ChangeState
Triggerall = power >= 2999
value = 3000
triggerall = command = "SUPER1"
Triggerall = statetype != A
Trigger1 = ctrl
Trigger2 = NumHelper(900) > 0
;---------------------------------------------------------------------------
; Attack Eletrik Air
[State -1, Attack Eletrik Air ]
type = ChangeState
Triggerall = power >= 1000
value = 1300
triggerall = command = "Especial4"
Triggerall = statetype != A
Trigger1 = ctrl
Trigger2 = NumHelper(900) > 0
;---------------------------------------------------------------------------
; High Voltage Fist
[State -1, High Voltage Fist ]
type = ChangeState
Triggerall = power >= 1000
value = 1500
triggerall = command = "Especial3"
Triggerall = statetype != A
Trigger1 = ctrl
Trigger2 = NumHelper(900) > 0
;---------------------------------------------------------------------------
; Lighting Energy
[State -1, Discharge]
type = ChangeState
Triggerall = power >= 1700
value = 1400
triggerall = command = "Especial5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 300 && movecontact
trigger4 = stateno = 310 && movecontact
trigger5 = stateno = 320 && movecontact
trigger6 = stateno = 400 && Helper(405), Movecontact
;----------------------------------------------------------------------
; Bola de rayos
[State -1, Bola de rayos]
type = ChangeState
triggerall = numhelper(1650) = 0
Triggerall = power >= 2000
value = 1600
triggerall = command = "Especial6"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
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
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------
; Stand Medium Punch
[State -1, Stand Medium Punch]
type = ChangeState
value = 210
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------
; Stand Medium Punch
[State -1, Stand Medium Punch]
type = ChangeState
value = 401
Triggerall = Power >= 100
triggerall = command = "c"
trigger1 = statetype = S
trigger1 = ctrl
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

