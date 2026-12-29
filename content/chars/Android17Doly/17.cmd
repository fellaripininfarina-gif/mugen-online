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
command = ~D,DF,F,x
time = 15

[command]
name = "SPECIAL 6"
command = ~D,DB,B,x
time = 15

[command]
name = "SPECIAL 7"
command = ~D,DF,F,c
time = 15
[command]
name = "SPECIAL 8"
command = ~D,DB,B,c
time = 15
[command]
name = "SPECIAL 9"
command = ~D,DF,F,a+b
time = 15
[command]
name = "SPECIAL 9"
command = ~D,DF,F,y
time = 15

[command]
name = "SPECIAL 10"
command = ~D,DF,F,b+c
time = 15

[command]
name = "SPECIAL 11"
command = ~D,DB,B,a+b
time = 15
[command]
name = "SPECIAL 11"
command = ~D,DB,B,y
time = 15
[command]
name = "SPECIAL 12"
command = ~D,DB,B,b+c
time = 15
[command]
name = "x_release"
command = ~x
time = 15

[command]
name = "SPECIAL 14"
command = ~D,D,x
time = 20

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
name = "release"
command = ~$U
time = 1

[Command]
name = "holdupfwd"
command = /$UF
time = 1
;---------------------------------------------------------------------------
[Statedef -1]

[State -1, C]
type = ChangeState
triggerall = power >= 1000
triggerall = ailevel = 0 && roundstate = 2
value = 2100
triggerall = command = "SPECIAL 10"
trigger1 = ctrl
trigger2 = numhelper(700)
trigger3 = numhelper(900)
[State -1, Vanish]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
Triggerall = power >= 1000
value = Cond((enemy,movetype = H && enemy,stateno != [120,150]),1300,1305)
triggerall = command = "b"&&command="c"
trigger1 = ctrl || stateno = 400 || stateno = 620
trigger2 = numhelper(700)>0
trigger2 = stateno != [1300,1380]
trigger3 =  stateno = 1400 && movehit
trigger4 =  stateno = 1760 && movehit
trigger5 =  stateno = [1800,1830]
trigger5 =  movecontact
trigger6 =  stateno = [1100,1290]
trigger6 =  movecontact
trigger7 =  stateno = [1800,1890]
trigger7 =  movecontact
trigger8 =stateno = 1281 && animelemtime(6)>2
[State -1, C]
type = ChangeState
triggerall = power >= 1000
triggerall = ailevel = 0 && roundstate = 2
value = 2000
triggerall = Statetype != A
triggerall = command = "SPECIAL 9"
trigger1 = ctrl
trigger2 = numhelper(700)
trigger3 = numhelper(900)

[State -1, C]
type = ChangeState
triggerall = power >= 3000
triggerall = ailevel = 0 && roundstate = 2
triggerall = command = "SPECIAL 11"||command = "SPECIAL 12"
value = 3000
trigger1 = ctrl
trigger2 = numhelper(700)
trigger3 = numhelper(900)
;---------------------------------------------------------------------------
[State -1,]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 1802
triggerall = power >= 500
triggerall = Statetype = A
triggerall = command = "SPECIAL 7"
trigger1 = ctrl 
trigger2 = numhelper(700) > 0
[State -1,]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 1902
triggerall = power >= 500
triggerall = Statetype = A
triggerall = command = "SPECIAL 8"
trigger1 = ctrl 
trigger2 = numhelper(700) > 0
[State -1,]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 1760
triggerall = power >= 500
triggerall = Statetype != A
triggerall = command = "SPECIAL 8"
trigger1 = ctrl 
trigger2 = numhelper(700) > 0
[State -1,]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 1260
triggerall = power >= 500
triggerall = Statetype != A
triggerall = command = "SPECIAL 7"
trigger1 = ctrl 
trigger2 = numhelper(700) > 0

[State -1, B]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 380
triggerall = command = "holddownfwd"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, B]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 350
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, A]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
Triggerall = statetype != A
triggerall = command = "c"
value = 360
trigger1 = ctrl
[State -1, A]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
triggerall = command = "a"&&command="b"
value = Cond((enemy,movetype = H && enemy,stateno != [120,150]),(cond(stateno = 200, 1700,1701)),1700)
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact

[State -1,]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 1501
triggerall = numexplod(1550)=0
triggerall = command = "SPECIAL 5"
trigger1 = ctrl 
trigger2 = numhelper(700) > 0

[State -1,]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 1500
triggerall = numexplod(1550)=0
triggerall = command = "SPECIAL 6"
trigger1 = ctrl 
trigger2 = numhelper(700) > 0

[State -1,]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 1000
triggerall = Statetype != A
triggerall = command = "SPECIAL 1"
trigger1 = ctrl 
trigger2 = numhelper(700) > 0
trigger3 = stateno = 1806
[State -1,]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 1800
triggerall = Statetype = A
triggerall = command = "SPECIAL 1"
trigger1 = ctrl 
trigger2 = numhelper(700) > 0

[State -1,]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = Cond(numexplod(1400),1410,1400)
triggerall = Cond(numexplod(1400),1,Statetype != A)
triggerall = command = "SPECIAL 14"
trigger1 = ctrl 
trigger2 = numhelper(700) > 0

[State -1,]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 1200
triggerall = Statetype != A
triggerall = command = "SPECIAL 3"
trigger1 = ctrl 
trigger2 = numhelper(700) > 0
trigger3 = stateno = 1806

[State -1,]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 1900
triggerall = statetype = A
triggerall = command = "SPECIAL 2"
trigger1 = ctrl 
trigger2 = numhelper(700) > 0
trigger3 = stateno = 1806

[State -1,]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 1901
triggerall = statetype = A
triggerall = command = "SPECIAL 4"
trigger1 = ctrl 
trigger2 = numhelper(700) > 0
trigger3 = stateno = 1806

[State -1,]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 1100
triggerall = statetype != A
triggerall = command = "SPECIAL 2"
trigger1 = ctrl 
trigger2 = numhelper(700) > 0
trigger3 = stateno = 1806

[State -1,]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 1150
triggerall = statetype != A
triggerall = command = "SPECIAL 4"
trigger1 = ctrl 
trigger2 = numhelper(700) > 0
trigger3 = stateno = 1806

[State -1,]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 1801
triggerall = Statetype = A
triggerall = command = "SPECIAL 3"
trigger1 = ctrl 
trigger2 = numhelper(700) > 0


[State -1, Super Dash]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
triggerall = numexplod(75)=0
value = 750
triggerall = (command = "holdfwd" && command = "s")||command = "y"
trigger1 = ctrl
trigger2 = numhelper(700) > 0

[State -1, Power Charge]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
Triggerall = power < powermax
value = 500
triggerall = command != "holddown"
triggerall = command != "holdfwd"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, A]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
triggerall = (command = "up")&&numexplod(45)=0
value = 45
trigger1 = (stateno = 600||stateno = 610||stateno = 611||stateno = 615||stateno = 616) && movecontact
trigger2 = var(50)&&numhelper(700)
; Air Dash Forward
[State -1, Air Dash Forward]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
triggerall = numexplod(45) = 0
triggerall = stateno != 100
triggerall = stateno != 110
value = 100
triggerall = command = "FF"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = numhelper(700)
trigger2 = Var(50)
[State -1, SPARKING]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
triggerall = var(50) = 0
triggerall = numexplod(30) = 0
triggerall = command = "holddown"
triggerall = command = "s"
value = 1600
trigger1 = ctrl
trigger2 = numhelper(700)
trigger3 = numhelper(900)
;---------------------------------------------------------------------------
; Air Dash Backwards
[State -1, Air Dash Backwards]
type = ChangeState
triggerall = numexplod(45) = 0
triggerall = ailevel = 0 && roundstate = 2
triggerall = stateno != 100
triggerall = stateno != 110
value = 110
triggerall = command = "BB"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = numhelper(700)
trigger2 = Var(50)
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
triggerall = statetype != A
triggerall = stateno != 60
triggerall = stateno != 70
value = 60
triggerall = command = "FF"
trigger1 = ctrl
trigger2 = numhelper(700) = 1
trigger2 = Var(50) = 1
;---------------------------------------------------------------------------
; Backdash
[State -1, Backdash]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
triggerall = statetype != A
triggerall = stateno != 60
triggerall = stateno != 70
value = 70
triggerall = command = "BB"
trigger1 = ctrl
trigger2 = numhelper(700) = 1
trigger2 = Var(50) = 1
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 80
trigger1 = command = "Super Jump"|| (command = "hold_x"&& command = "up")
trigger1 = statetype = S
trigger1 = ctrl

;----------------------------------------------------------------

;Dragon Rush
[State -1, A]
type = ChangeState
triggerall = Power >= 250
triggerall = ailevel = 0 && roundstate = 2
triggerall = command = "b"&&command="c"
value = Cond((enemy,movetype = H && enemy,stateno != [120,150]),1701,1700)
trigger1 = ctrl
; A
[State -1, A ]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 230
trigger1 = command = "a" && command = "holddown"
Triggerall = statetype != A
trigger1 = ctrl
[State -1, Partner Assist]
type = VarSet
triggerall=numhelper(6500)=0
triggerall=numhelper(6950)=0
var(20) = 1
triggerall = RoundState = 2
triggerall =  PrevStateNo != [190,199]
triggerall = StateNo != [190,199] 
triggerall = StateNo != [2000,4500]
triggerall = hitdefattr != SCA, HA, HP, HT
triggerAll = StateNo != [130,152]
triggerall = stateno != 1200
triggerall = !(StateNo = [5000,5500])
triggerall = command != "SPECIAL 1"
triggerall = command != "SPECIAL 2"
triggerall = command != "holddownfwd"
trigger1 =  command = "z"
trigger1 = AILevel <=  0
trigger4 = stateno = 370 && time = 1 && ailevel > 5 && var(50)=0
trigger2 = stateno = 600 && (numexplod(12) = 0||numexplod(14)) && time >= 1 && ailevel > 5
trigger3 = stateno = 1400 && movecontact && ailevel
ignorehitpause = 1
;---------------------------------------------------------------------------


[State -1, A ]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
[State -1, A ]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 310
trigger1 = command = "b" && command = "holddown"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, B]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 370
triggerall = command = "holdfwd"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl



[State -1, B]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 610
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
[State -1, B]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 615
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
[State -1, B]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 616
triggerall = command = "c"&&command = "holddown"
Triggerall = statetype = A
trigger1 = ctrl

[State -1, A ]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 600
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl


[State -1, B]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl



[State -1, C]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 400
triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, C]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 620
triggerall = command = "x"
Triggerall = statetype = A
trigger1 = ctrl