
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
name = "Especial1"   
command = ~D,DF,F,a
time = 15
[Command]
name = "Especial2"   
command = ~D,DB,B,a
time = 15
[Command]
name = "Especial3"   
command = ~D,DF,F,b
time = 15
[Command]
name = "Especial4"   
command = ~D,DB,B,b
time = 15
[Command]
name = "Especial5"   
command = ~D,DF,F,c
time = 15
[Command]
name = "Especial6"   
command = ~D,DB,B,c
time = 15
[Command]
Name  = "SUPER"
Command  = x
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

[Statedef -1]
;-----------------------------------------------------------------------------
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
value = 102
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
;-----------------------------------------------------------------
[State -1,]
type = ChangeState
Triggerall = var(2) = 0
Triggerall = Power >= 1000
value = 1000
trigger1 = command = "Especial1"
trigger1 = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
Triggerall = var(2) = 1
Triggerall = Power >= 1000
value = 32600
trigger1 = command = "Especial1"
trigger1 = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
triggerall = life < lifemax
Triggerall = var(2) = 0
Triggerall = Power >= 1000
value = 1100
trigger1 = command = "Especial2"
trigger1 = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
Triggerall = var(2) = 1
triggerall = life < lifemax
Triggerall = Power >= 1000
value = 32000
trigger1 = command = "Especial2"
trigger1 = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
Triggerall = var(2) = 0
Triggerall = Power >= 1000
value = 1200
trigger1 = command = "Especial3"
trigger1 = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
Triggerall = var(2) = 1
Triggerall = Power >= 1000
value = 32200
trigger1 = command = "Especial3"
trigger1 = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
Triggerall = var(2) = 0
Triggerall = Power >= 1000
value = 1300
trigger1 = command = "Especial4"
trigger1 = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
Triggerall = var(2) = 1
Triggerall = Power >= 1000
value = 32300
trigger1 = command = "Especial4"
trigger1 = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
triggerall = Var(2) = 0
triggerall = numhelper(1404) = 0
Triggerall = Power >= 1000
value = 1400
trigger1 = command = "Especial5"
trigger1 = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
triggerall = Var(2) = 1
triggerall = numhelper(32404) = 0
Triggerall = Power >= 1000
value = 32400
trigger1 = command = "Especial5"
trigger1 = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
Triggerall = var(2) = 0
Triggerall = Power >= 1000
value = 1500
trigger1 = command = "Especial6"
trigger1 = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
Triggerall = var(2) = 1
Triggerall = Power >= 1000
value = 32500
trigger1 = command = "Especial6"
trigger1 = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
triggerall = teammode != simul
Triggerall = var(2) = 0
triggerall = Power >= 3000
value = 3000
trigger1 = command = "SUPER"
trigger1 = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
Triggerall = var(2) = 1
triggerall = Power >= 3000
value = 32100
trigger1 = command = "SUPER"
trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
Triggerall = power < 3000
value = 500
triggerall = statetype !=A
triggerall = command = "s"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Stand Light Punch
[State -1, Stand Light Punch]
type = ChangeState
value = 200+Var(11)
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Stand Medium Punch
[State -1, Stand Medium Punch]
type = ChangeState
value = 210+Var(11)
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
value = 400+Var(11)
Triggerall = Power >= 250
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Jump Light Punch
[State -1, Jump Light Punch]
type = ChangeState
value = 600+Var(11)
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl
;----------------------------------------------------
[State -1, Jump Light Punch]
type = ChangeState
value = 610+Var(11)
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl
;----------------------------------------------------
[State -1, C Aire]
type = ChangeState
Triggerall = numhelper(620) = 0
value = 620+Var(11)
triggerall = power >= 200
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Half Demon Form]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1500
value = 700
triggerall = command = "z"
Triggerall = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
triggerall = var(2) = 1
value = 705
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl