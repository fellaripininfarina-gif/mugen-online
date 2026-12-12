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
name = "Ultimate"
command = ~D,DF,F,a+b
time = 30

[command]
name = "Ultimate"
command = ~D,DF,F,b+c
time = 30

;-| Specials |-------------------------------------------------------
[command]
name = "Super"
command = ~D,DF,F,c
time = 30

[command]
name = "Super2"
command = ~D,DB,B,c
time = 30

[command]
name = "Super3"
command = ~D,DF,F,b
time = 30

[command]
name = "SPECIAL 1"
command = ~D,DF,F,x
time = 30


[command]
name = "SPECIAL 2"
command = ~D,DB,B,x
time = 15

[command]
name = "SPECIAL 3"
command = ~D,DF,F,a
time = 15

[command]
name = "SPECIAL 4"
command = ~D,DB,B,a
time = 15

[command]
name = "SPECIAL 5"
command = ~D,DB,B,b
time = 15

[command]
name = "SPECIAL 6"
command = ~D,DF,F,x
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
; AIR DASH FORWARD
[State -1, AIR DASH FORWARD]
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
; Run FWD
[State -1, Run FWD]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 70
Triggerall = statetype != A
value = 60
trigger1 = command = "FF"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Run BACK
[State -1, Run BACK]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 70
Triggerall = statetype != A
value = 70
trigger1 = command = "BB"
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
;ULTIMATE:
;===========================================================================
;ULTIMATE
[State -1, ULTIMATE]
type = ChangeState
Triggerall = teammode != simul
Triggerall = var(2) = 0
Triggerall = power >= 3000
value = 3000
triggerall = command = "Ultimate"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; SUPER
[State -1, SUPER 1]
type = ChangeState
Triggerall = power >= 2000
value = 1600
triggerall = command = "Super"
trigger1 = ctrl
Triggerall = statetype != A
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; SUPER 2
[State -1, SUPER 2]
type = ChangeState
Triggerall = power >= 2000
value = 1700
Triggerall = statetype != A
triggerall = command = "Super2"
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; SUPER 3
[State -1, SUPER 3]
type = ChangeState
Triggerall = power >= 2000
value = 1800
Triggerall = statetype != A
triggerall = command = "Super3"
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===========================================================================
;SPECIALS:
;===========================================================================;---------------------------------------------------------------------------
;SPECIAL 1
[State -1,  SPECIAL 1]
type = ChangeState
triggerall = power >= 500
triggerall = command = "SPECIAL 1"
value = 1000
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; SPECIAL 2
[State -1,  SPECIAL 2]
type = ChangeState
triggerall = power >= 500
triggerall = command = "holddown"
triggerall = command = "b"
value = 1100
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; SPECIAL 3
[State -1, SPECIAL 3]
type = ChangeState
triggerall = power >= 500
triggerall = command = "SPECIAL 3"
value = 1250
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; SPECIAL 4
[State -1, SPECIAL 4]
type = ChangeState
triggerall = command = "SPECIAL 4"
value = 1200
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; SPECIAL 5
[State -1,SPECIAL 5]
type = ChangeState
triggerall = power >= 500
value = 1400
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
;SPECIAL 6
[State -1,  SPECIAL 6]
type = ChangeState
triggerall = power >= 500
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
value = 1500
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Full Power
[State -1, Full Power]
type = ChangeState
triggerall = ailevel = 0
triggerall=NumHelper(1315)=0
triggerall = power >= 1000
Triggerall = var(3) = 0
value = 1300
triggerall = command = "holddown"
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; x+y+z
[State -1, x+y+z]
type = ChangeState
triggerall = power >= 500
value = 350
triggerall = ailevel = 0 && roundstate = 2
triggerall = (command = "x"&&command="y"&&command="z")
trigger1 = ctrl
;---------------------------------------------------------------------------
; x+y+z
[State -1,  x+y+z]
type = ChangeState
triggerall = power >= 500
value = 350
triggerall = ailevel = 0 && roundstate = 2
triggerall = (command = "x"&&command="y"&&command="z")
trigger1 = stateno = 150 || stateno = 151 || stateno = 152 || stateno = 153 || stateno = 5000 || stateno = 5001 || stateno = 5020
trigger1 = ctrl
;---------------------------------------------------------------------------

;---------------------------------------------------------------------------
; Z
[State -1, Z]
type = ChangeState
value = 1340
trigger1 = ctrl
triggerall = statetype!=A && (command = "back_y") && power >= 500
trigger1 = stateno = 150 || stateno = 151 || stateno = 152 || stateno = 153 || stateno = 5000 || stateno = 5001 || stateno = 5020
;---------------------------------------------------------------------------
; Z
[State -1, Z]
type = ChangeState
value = 481
trigger1 = ctrl
triggerall = statetype!=A && (command = "back_z") && power >= 500
trigger1 = stateno = 150 || stateno = 151 || stateno = 152 || stateno = 153 || stateno = 5000 || stateno = 5001 || stateno = 5020
;---------------------------------------------------------------------------
; DODGE
;---------------------------------------------------------------------------
;HOLDDOWN + X
[State -1, HOLDDOWN + X]
type = ChangeState
value = 270
triggerall = command = "holddown"
triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
;HOLDDOWN + z
[State -1, HOLDDOWN + z]
type = ChangeState
value = 750
triggerall = command = "holddown"
triggerall = command = "z"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; z
[State -1, z]
type = ChangeState
value = 280
triggerall = power >= 300
Triggerall = statetype != A
triggerall = command = "z"
trigger1 = ctrl
trigger2 = stateno = 281
;---------------------------------------------------------------------------
; Super Dash
[State -1, Super Dash]
type = ChangeState
value = 480
triggerall = power >= 200
Triggerall = statetype != A
triggerall = command = "x"
trigger1 = ctrl
;---------------------------------------------------------------------------
;a+b
[State -1, a+b]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
triggerall = (command = "a"&&command="b")
value = Cond((enemy,movetype = H && enemy,stateno != [120,150]),(cond(stateno = 200, 1900,1901)),1900)
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
;---------------------------------------------------------------------------
;b+c
[State -1, b+c]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
Triggerall = power >= 1000
value = Cond((enemy,movetype = H && enemy,stateno != [120,150]),650,655)
triggerall = command = "b"&&command="c"
trigger1 = ctrl
trigger2 = numhelper(700)>0
trigger2 = stateno != [650,1380]
trigger3 = numhelper(900)
trigger3 = stateno != [650,1380]
ignorehitpause = 1
;HOLDDOWN + A
[State -1,HOLDDOWN + A]
type = ChangeState
value = 225
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; HOLDDOWN + B
[State -1, HOLDDOWN + B]
type = ChangeState
value = 325
triggerall = power >= 200
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
;HOLDDOWN + C
[State -1, HOLDDOWN + C]
type = ChangeState
value = 230
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A
[State -1, A]
type = ChangeState
value = 200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B
[State -1, B]
type = ChangeState
value = 300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
value = 400
triggerall = command = "c"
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
;HOLDDOWN +  a Aire
[State -1,HOLDDOWN +  a Aire]
type = ChangeState
value = 605
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = ChangeState
value = 600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
;HOLDDOWN +  B Aire
[State -1,HOLDDOWN +  B Aire]
type = ChangeState
value = 615
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B Aire
[State -1, B Aire]
type = ChangeState
value = 610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
;HOLDDOWN +  B Aire
[State -1,HOLDDOWN +  B Aire]
type = ChangeState
value = 620
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
value = 625
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
