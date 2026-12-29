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

;-| |-------------------------------------------------------

[command]
name = "ULTI"
command = ~D,DF,F,D,DF,F,a+b
time = 30

[command]
name = "ULTIMo"
command = ~D,DF,F,D,DF,F,b+c
time = 30

[command]
name = "SUPER1"
command = ~D,DF,F,D,DF,F,a
time = 30

[command]
name = "SUPER2"
command = ~D,DF,F,D,DF,F,b
time = 30

[command]
name = "SUPER3"
command = ~D,DF,F,D,DF,F,c
time = 30

[command]
name = "SUPER4"
command = ~D,DF,F,D,DF,F,x
time = 30

;-| |-------------------------------------------------------

[command]
name = "SPECIAL x"
command = ~D,DF,F,x
time = 15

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

[State 0]
type=ChangeState
Triggerall = (StateNo!=60)||(StateNo!=65)||(StateNo!=70)
Triggerall =( AiLevel>0)&&(RoundState = 2)
Triggerall = Ctrl
Triggerall = P2BodyDist x > 100
triggerall = var(2) = 0
trigger1 = Random%(AiLevel*10)/2
value = Cond(Pos Y>=0,60,65)

[State 0]
type = ChangeState
Triggerall = (StateNo!=60)||(StateNo!=65)||(StateNo!=70)
triggerall = backedgebodydist > 50
Triggerall =( AiLevel>0)&&(RoundState = 2)
triggerall = ctrl
triggerall = p2bodydist x < 30 && p2movetype = A
triggerall = var(2) = 0
trigger1 = Random%(AiLevel*5)/2
value = Cond(Pos Y>=0,70,66)

[State 0]
type = ChangeState
triggerall = (AiLevel>0)&&(RoundState=2)
triggerall = ctrl
triggerall = (p2bodydist x < 40 && p2movetype = A) || (enemy,numproj > 0)
triggerall = enemy,statetype != C
trigger1 = Random%(ailevel *80)/4
value = Cond(statetype = A,132,130)

[State 0]
type = ChangeState
triggerall = (AiLevel>0)&&(RoundState=2)
triggerall = ctrl
triggerall = (p2bodydist x < 40 && p2movetype = A)|| (enemy,numproj > 0)
triggerall = enemy,statetype = C
trigger1 = Random%(ailevel *80)/4
value = Cond(statetype = C,131,130)

[State 0]
type = ChangeState
Triggerall = StateType!= A
Triggerall =(AiLevel>0)&&(RoundState=2)
Triggerall = Ctrl
Triggerall = P2BodyDist x < 20
trigger1 = Random%(AiLevel*40)
value = 200

[State 0]
type = ChangeState
Triggerall = StateType!= A
Triggerall =(AiLevel>0)&&(RoundState=2)
Triggerall = Ctrl
Triggerall = P2BodyDist x < 25
trigger1 = Random%(AiLevel*40)
value = 300

[State 0]
type = ChangeState
Triggerall = StateType!= A
Triggerall =(AiLevel>0)&&(RoundState=2)
Triggerall = Ctrl
Triggerall = P2BodyDist x < 20
trigger1 = Random%(AiLevel*40)
value = 230

[State 0]
type = ChangeState
Triggerall = StateType!= A
Triggerall =(AiLevel>0)&&(RoundState=2)
Triggerall = Ctrl
Triggerall = P2BodyDist x < 20
trigger1 = Random%(AiLevel*40)
value = 330

[State 0]
type = ChangeState
Triggerall = StateType!= A
Triggerall =(AiLevel>0)&&(RoundState=2)
triggerall = ctrl 
trigger1 = (p2bodydist x <= 25)&&random<=(10*(AILevel**2/64.0))
value = 400

[State 0,]
type = ChangeState
triggerall = statetype = A
triggerall = ailevel > 0 && roundstate = 2
triggerall = ctrl
triggerall = p2bodydist x < 30
trigger1 = random < (ailevel * 30)
value = 600

[State 0,]
type = ChangeState
triggerall = statetype = A
triggerall = ailevel > 0 && roundstate = 2
triggerall = ctrl
triggerall = p2bodydist x < 30
trigger1 = random < (ailevel * 30)
value = 610

[State 0,]
type = ChangeState
triggerall = statetype = A
triggerall = ailevel > 0 && roundstate = 2
triggerall = ctrl
triggerall = p2bodydist x < 30
trigger1 = random < (ailevel * 30)
value = 620

[State 0]
type = ChangeState
triggerall = StateType != A
Triggerall =(AiLevel>0)&&(RoundState=2)
triggerall = P2BodyDist X >= 100
trigger1 = Ctrl
trigger1 = p2bodydist x = Random = [100,300]
trigger2 = numhelper(700) > 0
trigger1 = Random%(AiLevel*40)
value = 700

[State 0]
type = ChangeState
Triggerall = StateType!= A
Triggerall =(AiLevel>0)&&(RoundState=2)
triggerall = ctrl 
triggerall = p2bodydist x >= 100
trigger1 = Random%(AiLevel*50)/2
value = 1000

[State 0]
type = ChangeState
triggerall = StateType!= A
triggerall =(AiLevel>0)&&(RoundState=2)
triggerall = ctrl || numhelper(700) > 0
triggerall = p2bodydist x >= 50
trigger1 = p2bodydist x < 50
trigger1 = Random%(AiLevel*10)/2
trigger1 = p2movetype = A
trigger2 = p2bodydist x < 50
trigger1 = Random%(AiLevel*40)/4
trigger3 = p2movetype = A
value = 1100

[State 0]
type = ChangeState
triggerall = StateType!= A
triggerall =(AiLevel>0)&&(RoundState=2)
triggerall = ctrl
triggerall = p2bodydist x < 30
trigger1 = Random%(AiLevel*50)/2
value = 1200

[State 0]
type = ChangeState
triggerall = StateType!= A
triggerall =(AiLevel>0)&&(RoundState=2)
triggerall = ctrl
triggerall = P2BodyDist x < 27
trigger1 = p2stateno = [120,140]
trigger1 = Random%(AiLevel*50)/2
value = 1300

[State 0]
type = ChangeState
triggerall = StateType!= A
triggerall =(AiLevel>0)&&(RoundState=2)
triggerall = ctrl
triggerall = p2bodydist x = [40,100]
trigger1 = Random%(AiLevel*50)/2
value = 1500

[State 0]
type = ChangeState
triggerall = StateType!= A
triggerall =(AiLevel>0)&&(RoundState=2)
triggerall = ctrl
triggerall = p2bodydist x = [60,120]
trigger1 = Random%(AiLevel*30)/2
value = 1600

[State 0]
type = ChangeState
triggerall = power >= 1000
Triggerall = StateType!= A
Triggerall =(AiLevel>0)&&(RoundState=2)
triggerall = ctrl 
trigger1 = (p2bodydist x = [0,30])&&random<=(300*(AILevel**3/64.0))
value = 1700

[State 0]
type = ChangeState
triggerall = power >= 1000
Triggerall = StateType!= A
Triggerall =(AiLevel>0)&&(RoundState=2)
triggerall = ctrl 
trigger1 = (p2bodydist x = [0,30])&&random<=(300*(AILevel**3/64.0))
value = 1800

[State 0]
type = ChangeState
triggerall = power >= 1000
Triggerall = StateType!= A
Triggerall =(AiLevel>0)&&(RoundState=2)
triggerall = ctrl 
trigger1 = (p2bodydist x <= 25)&&random<=(300*(AILevel**3/64.0))
value = 1900

[State 0]
type = ChangeState
triggerall = power >= 3000
Triggerall = StateType!= A
Triggerall =(AiLevel>0)&&(RoundState=2)
triggerall = ctrl 
trigger1 = (p2bodydist x <= 35)&&random<=(300*(AILevel**3/64.0))
value = 3000
;===========================================================================
;-----------------------------Basic-----------------------------------------
;---------------------------------------------------------------------------
[State 0, Fwd]
type = ChangeState
triggerall = var(2) = 0
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = Cond(pos y >= 0,60,65)
trigger1 = command = "FF"
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Back]
type = ChangeState
triggerall = var(2) = 0
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = Cond(pos y >= 0,70,66)
trigger1 = command = "BB"
trigger1 = ctrl
;---------------------------------------------------------------------------

[State -1, Air Jump]
type = ChangeState
triggerall = var(2) = 0
value = 90
triggerall = stateno != 80
Triggerall = !AIlevel  && statetype = A
trigger1 = command = "up"
trigger1 = ctrl
;===========================================================================
;SUPERS:
;===========================================================================
[State -1]
type = ChangeState
Triggerall = power >= 3000
value = 3000
triggerall = command = "holddown" && command = "x"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact 
trigger6 = anim = 311 && time > 10
trigger7 = anim = 301 && time > 11
trigger8 = anim = 321 && time > 7
trigger9 = stateno = 1300 
trigger10 = stateno = 410 
trigger11 = stateno = 1000 && movecontact
trigger12 = stateno = 1001 && movecontact
trigger13 = stateno = 1100 && movecontact

[State -1]
type = ChangeState
triggerall = numhelper(1706) = 0
Triggerall = power >= 1000
Triggerall = statetype != A
value = 1700
triggerall = command = "holddown" && command = "y"
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact 
trigger6 = anim = 311 && time > 10
trigger7 = anim = 301 && time > 11
trigger8 = anim = 321 && time > 7
trigger9 = stateno = 1300 
trigger10 = stateno = 410 
trigger11 = stateno = 1000 && movecontact
trigger12 = stateno = 1001 && movecontact
trigger13 = stateno = 1100 && movecontact

[State -1]
type = ChangeState
Triggerall = power >= 1000
value = 1800
triggerall = command = "holddown" && command = "z"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact 
trigger6 = anim = 311 && time > 10
trigger7 = anim = 301 && time > 11
trigger8 = anim = 321 && time > 7
trigger9 = stateno = 1300 
trigger10 = stateno = 410 
trigger11 = stateno = 1000 && movecontact
trigger12 = stateno = 1001 && movecontact
trigger13 = stateno = 1100 && movecontact

[State -1]
type = ChangeState
Triggerall = power >= 1000
value = 1900
triggerall = command = "holddown" && command = "s"
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact 
trigger6 = anim = 311 && time > 10
trigger7 = anim = 301 && time > 11
trigger8 = anim = 321 && time > 7
trigger9 = stateno = 1300 
trigger10 = stateno = 410 
trigger11 = stateno = 1000 && movecontact
trigger12 = stateno = 1001 && movecontact
trigger13 = stateno = 1100 && movecontact
trigger14 = stateno = 600 && movecontact
trigger15 = stateno = 610 && movecontact
;===========================================================================
;SPECIALS:
;===========================================================================
[State 0]
type = ChangeState
value = 1000
triggerall = numhelper(1005) = 0
triggerall = numhelper(1006) = 0
Triggerall = statetype != A
triggerall = command = "SPECIAL 1"
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact 
trigger6 = anim = 311 && time > 10
trigger7 = anim = 301 && time > 11
trigger8 = anim = 321
trigger9 = stateno = 69
trigger10 = stateno = 410 && movecontact
trigger11 = stateno = 1100 && movecontact
trigger12 = stateno = 1300
;---------------------------------------------------------------------------
[State -1,]
type = ChangeState
value = 1100
triggerall = var(30) <= 20
triggerall = power >= 500
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact 
trigger6 = anim = 311 && time > 10
trigger7 = anim = 301 && time > 11
trigger8 = anim = 321
trigger9 = stateno = 1300 
trigger10 = stateno = 1000 && movecontact 
trigger11 = stateno = 1001 && movecontact

[State 0]
type = ChangeState
value = 1110
triggerall = command != "holdback"
triggerall = command != "holdfwd"
triggerall = command = "z"
Triggerall = statetype != A
trigger1 = movetype != H
trigger1 = ctrl

[State 0]
type = ChangeState
value = 1111
triggerall = command != "holdback"
triggerall = command = "holdfwd"
triggerall = command = "z"
Triggerall = statetype != A
trigger1 = movetype != H
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1,]
type = ChangeState
value = Cond(pos y < 0,1201,1200)
triggerall = numhelper(1205) = 0
triggerall = command = "SPECIAL 3"
trigger1 = ctrl
trigger2 = anim = 311 && time > 10
trigger3 = anim = 301 && time > 11
trigger4 = anim = 321 
trigger5 = stateno = 230 && movecontact 
trigger6 = stateno = 200 && movecontact
trigger7 = stateno = 210 && movecontact
trigger8 = stateno = 320 && movecontact
trigger9 = stateno = 68 
trigger10 = stateno = 1300 
trigger11 = stateno = 1000 && movecontact
trigger12 = stateno = 1001 && movecontact
trigger13 = stateno = 1100 && movecontact
trigger14 = stateno = 600 && movecontact
trigger15 = stateno = 610 && movecontact
;---------------------------------------------------------------------------
[State 0]
type = ChangeState
Triggerall = statetype != A
value = 1300
triggerall = numhelper(430) = 0
triggerall = numhelper(1305) = 0
triggerall = command = "SPECIAL 4"
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact 
trigger6 = anim = 311 && time > 10
trigger7 = anim = 301 && time > 11
trigger8 = anim = 321 
trigger9 = stateno = 69 
trigger10 = stateno = 410 
trigger11 = stateno = 1000 && movecontact
trigger12 = stateno = 1001 && movecontact
trigger13 = stateno = 1100 && movecontact
;---------------------------------------------------------------------------
[State -1,]
type = ChangeState
value = 1500
triggerall = numexplod(9999) = 0
triggerall = power >= 500
triggerall = command = "SPECIAL 5"
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact 
trigger6 = anim = 311 && time > 10
trigger7 = anim = 301 && time > 11
trigger8 = anim = 321 
trigger9 = stateno = 69 
trigger10 = stateno = 410 
trigger11 = stateno = 1001 && movecontact
trigger12 = stateno = 1000 && movecontact
trigger13 = stateno = 1100 && movecontact
trigger14 = stateno = 1300 
trigger15 = stateno = 600 && movecontact
trigger16 = stateno = 610 && movecontact
;---------------------------------------------------------------------------
[State -1,]
type = ChangeState
value = 1600
triggerall = command = "SPECIAL 6"
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 320 && movecontact 
trigger6 = anim = 311 && time > 10
trigger7 = anim = 301 && time > 11
trigger8 = anim = 321
trigger9 = stateno = 69 
trigger10 = stateno = 1300 
trigger11 = stateno = 1000 && movecontact
trigger12 = stateno = 1001 && movecontact
trigger13 = stateno = 1100 && movecontact
trigger14 = stateno = 1200 && movecontact
;===========================================================================
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------

; A
[State -1, A]
type = ChangeState
value = 200
triggerall = command != "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, A]
type = ChangeState
value = 230
triggerall = numhelper(235) = 0
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = anim = 311 && time > 10
trigger3 = anim = 301 && time > 11
trigger4 = anim = 321 && time > 7
trigger5 = stateno = 200 && movecontact
trigger6 = stateno = 210 && movecontact
;---------------------------------------------------------------------------
; B
[State -1, B]
type = ChangeState
value = 300
triggerall = command != "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
value = 330
triggerall = p2stateno != 3800
triggerall = command = "holddown"
triggerall = command = "b"
Trigger1 = statetype != A
trigger1 = ctrl
trigger2 = anim = 311 && time > 10
trigger3 = anim = 301 && time > 11
trigger4 = anim = 321 && time > 7
trigger5 = stateno = 200 && movecontact
trigger6 = stateno = 210 && movecontact

[State -1,]
type = ChangeState
value = 416
triggerall = numhelper(417) = 0
triggerall = command = "holddown"
triggerall = command = "c"
Trigger1 = statetype != A
trigger1 = ctrl
trigger2 = anim = 311 && time > 10
trigger3 = anim = 301 && time > 11
trigger4 = anim = 321 && time > 7
trigger5 = stateno = 200 && movecontact
trigger6 = stateno = 210 && movecontact
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
triggerall = numhelper(426) = 0
triggerall = numhelper(430) = 0
triggerall = command != "holddown"
value = 400
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, X]
type = ChangeState
triggerall = numexplod(9995) = 0
value = Cond(numhelper(705)=1,701,700)
triggerall = power > 0
triggerall = command = "x"
Triggerall = statetype != A
Triggerall = statetype != C
trigger1 = ctrl

[State -1, Power Charge]
type = ChangeState
triggerall = numhelper(705) = 0
Triggerall = power < 3000
value = 500
triggerall = command != "holddown"
triggerall = command = "s"
triggerall = statetype != C
Trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------

[State -1,]
type = ChangeState
value = 805
triggerall = command = "y"
Trigger1 = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
value = 900
triggerall = command = "holddown"
triggerall = command = "s"
triggerall = stateno != 900
Trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1,]
type = ChangeState
value = 600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1,]
type = ChangeState
value = 610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1,]
type = ChangeState
value = 620
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl

[State -1, ChangeState]
type = ChangeState
value = 902
triggerAll = var(15) > 0
triggerAll = numhelper(6969) = 0
triggerAll = (RoundState = [2,3]) && StateType != A
trigger1 = ctrl