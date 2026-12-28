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
command = x
time = 30

;-| |-------------------------------------------------------
[command]
name = "SUPER1"
command = ~D,DF,F,b
time = 30

[command]
name = "SUPER2"
command = ~D,DF,F,c
time = 30

[command]
name = "SUPER3"
command = ~D,DB,B,c
time = 30

[command]
name = "SPECIAL 4"
command = ~D,DB,B,a
time = 15

[command]
name = "SPECIAL 5"
command = ~D,DF,F,a
time = 15

[command]
name = "SPECIAL 6"
command = ~D,DB,B,b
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
; GUARDING LOGIC 
;===========================================================================
[State -1, Guard High/Mid]
type = ChangeState
value = 130
triggerall = AILevel > 0 && RoundState = 2 && ctrl
triggerall = p2movetype = A || enemy,numproj > 0
triggerall = statetype != A && enemy,statetype != C
triggerall = p2bodydist x < 120
trigger1 = random < (AILevel * 100)

[State -1, Guard Low]
type = ChangeState
value = 131
triggerall = AILevel > 0 && RoundState = 2 && ctrl
triggerall = p2movetype = A || enemy,numproj > 0
triggerall = statetype != A && enemy,statetype = C
triggerall = p2bodydist x < 120
trigger1 = random < (AILevel * 100)

[State -1, Guard Air]
type = ChangeState
value = 132
triggerall = AILevel > 0 && RoundState = 2 && ctrl
triggerall = p2movetype = A || enemy,numproj > 0
triggerall = statetype = A
triggerall = p2bodydist x < 100
trigger1 = random < (AILevel * 100)

;===========================================================================
; MOVEMENT / POWER CHARGE
;===========================================================================
[State -1, Dash Forward/Backward]
type = ChangeState
value = Cond(p2bodydist x > 100, 60, 65)
triggerall = AILevel > 0 && RoundState = 2 && ctrl
triggerall = statetype != A
triggerall = p2movetype != A
trigger1 = random < (AILevel * 10)

[State 0]
type = ChangeState
triggerall = statetype != A
triggerall = power < 3000
triggerall = (AiLevel>0)&&(RoundState=2)
triggerall = ctrl
triggerall = p2bodydist x > 100
trigger1 = Random%(ailevel *10)
value = 500

[State 0]
type = ChangeState
triggerall = time >= 12
triggerall = stateno = 500
triggerall = ailevel>0
trigger1 = (p2bodydist x < 50) || (enemy,numproj > 0)
trigger2 = power = 3000
value = 501
;===========================================================================
; HYPERS
;===========================================================================
[State -1, Level 3 Ultimate (State 3000)]
type = ChangeState
value = 3000
triggerall = AILevel > 0 && RoundState = 2
triggerall = power >= 3000 && statetype != A
triggerall = p2bodydist x <= 50
triggerall = random < (AILevel * 100)
trigger1 = ctrl 
trigger2 = stateno = [1000,1999]
trigger2 = movecontact
trigger3 = stateno = [200,499]
trigger3 = movecontact

[State -1, Level 1 Hypers (States 1600, 1700, 1800)]
type = ChangeState
value = Cond(random <= 333, 1600, Cond(random <= 666, 1700, 1800))
triggerall = AILevel > 0 && RoundState = 2
triggerall = power >= 1000 && statetype != A
triggerall = p2bodydist x <= 40
triggerall = random < (AILevel * 80)
trigger1 = ctrl
trigger2 = stateno = [200,499]
trigger2 = movecontact
;===========================================================================
; SPECIAL ATTACKS
;===========================================================================

[State -1, Special 1000]
type = ChangeState
value = 1000
triggerall = AILevel > 0 && RoundState = 2 && statetype != A
triggerall = p2bodydist x < 30             
triggerall = stateno != [1000,1999]             
trigger1 = ctrl && random < (AILevel * 5)    
trigger2 = (stateno = [200,499]) && movecontact 

[State -1, Special 1100]
type = ChangeState
value = 1100
triggerall = AILevel > 0 && RoundState = 2 && statetype != A
triggerall = p2bodydist x = [30, 60]          
triggerall = stateno != [1000,1999]
trigger1 = ctrl && random < (AILevel * 10)     
trigger2 = (stateno = [200,499]) && movecontact

[State -1, Special 1300]
type = ChangeState
value = 1300
triggerall = AILevel > 0 && RoundState = 2 && statetype != A
triggerall = p2bodydist x = [60, 70]          
triggerall = stateno != [1000,1999]
triggerall = NumProj = 0                    
trigger1 = ctrl && random < (AILevel * 10)    
trigger2 = (stateno = [200,499]) && movecontact

[State -1, Special 1300]
type = ChangeState
value = 1200
triggerall = AILevel > 0 && RoundState = 2 && statetype != A
triggerall = p2bodydist x = [30, 60]          
triggerall = stateno != [1000,1999]
triggerall = NumProj = 0                    
trigger1 = ctrl && random < (AILevel * 5)    
trigger2 = (stateno = [200,499]) && movecontact

[State -1, Special 1300]
type = ChangeState
value = 1500
triggerall = AILevel > 0 && RoundState = 2 && statetype != A
triggerall = p2bodydist x = [30, 40]          
triggerall = stateno != [1000,1999]
triggerall = NumProj = 0                    
trigger1 = ctrl && random < (AILevel * 10)    
trigger2 = (stateno = [200,499]) && movecontact

[State -1, Special 1300]
type = ChangeState
value = 1900
triggerall = AILevel > 0 && RoundState = 2 && statetype != A
triggerall = p2bodydist x = [20, 30]          
triggerall = stateno != [1000,1999]
triggerall = NumProj = 0                    
trigger1 = ctrl && random < (AILevel * 10)    
trigger2 = (stateno = [200,499]) && movecontact
;===========================================================================
; NORMAL ATTACKS
;===========================================================================
[State -1, Light Attacks (States 200, 300)]
type = ChangeState
value = Cond(random < 500, 200, 300)
triggerall = AILevel > 0 && RoundState = 2 && ctrl
triggerall = statetype != A && p2bodydist x <= 20
trigger1 = random < (AILevel * 60)

[State -1, Medium/Heavy Attacks (States 330, 400, 415)]
type = ChangeState
value = Cond(random < 333, 330, Cond(random < 666, 400, 415))
triggerall = AILevel > 0 && RoundState = 2
triggerall = statetype != A && p2bodydist x <= 35
triggerall = random < (AILevel * 60)
trigger1 = ctrl
trigger2 = stateno = [200,300]
trigger2 = movecontact

[State -1, Aerial Attacks]
type = ChangeState
value = Cond(p2bodydist x < 30, 600, Cond(p2bodydist x < 45, 610, 620))
triggerall = AILevel > 0 && RoundState = 2 && ctrl
triggerall = statetype = A && p2bodydist x <= 60
trigger1 = random < (AILevel * 50)
;===========================================================================
;---------------------------Basicos-----------------------------------------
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
triggerall = command = "ULTI"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact 
trigger6 = stateno = 300 && movecontact
trigger7 = stateno = 310 && movecontact
trigger8 = stateno = 320 && movecontact
trigger9 = stateno = 400 
trigger10 = stateno = 410 
trigger11 = stateno = 1000
trigger12 = stateno = 1005
trigger13 = stateno = 330 && movecontact

[State -1]
type = ChangeState
Triggerall = power >= 1000
value = 1700
triggerall = statetype != A
triggerall = command = "SUPER1"
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact 
trigger6 = stateno = 300 && movecontact
trigger7 = stateno = 310 && movecontact
trigger8 = stateno = 320 && movecontact
trigger9 = stateno = 400 
trigger10 = stateno = 410 
trigger11 = stateno = 1000
trigger12 = stateno = 1005
trigger13 = stateno = 330 && movecontact

[State -1]
type = ChangeState
Triggerall = power >= 1000
value = 1800
triggerall = command = "SUPER2"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact 
trigger6 = stateno = 300 && movecontact
trigger7 = stateno = 310 && movecontact
trigger8 = stateno = 320 && movecontact
trigger9 = stateno = 400 
trigger10 = stateno = 410 
trigger11 = stateno = 1000
trigger12 = stateno = 1005
trigger13 = stateno = 330 && movecontact

[State -1]
type = ChangeState
Triggerall = power >= 1000
value = 1600
triggerall = command = "SUPER3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact 
trigger6 = stateno = 300 && movecontact
trigger7 = stateno = 310 && movecontact
trigger8 = stateno = 320 && movecontact
trigger9 = stateno = 400 
trigger10 = stateno = 410 
trigger11 = stateno = 1000
trigger12 = stateno = 1005
trigger13 = stateno = 330 && movecontact
;===========================================================================
;SPECIALS:
;===========================================================================
[State 0]
type = ChangeState
value = 1100
triggerall = command = "holddown"
triggerall = command = "b"
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact 
trigger6 = stateno = 300 && movecontact
trigger7 = stateno = 310 && movecontact
trigger8 = stateno = 320 && movecontact
trigger9 = stateno = 400 && movecontact
trigger10 = stateno = 410 && movecontact
trigger11 = stateno = 330 && movecontact
;---------------------------------------------------------------------------
[State -1,]
type = ChangeState
value = 1000
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact 
trigger6 = stateno = 300 && movecontact
trigger7 = stateno = 310 && movecontact
trigger8 = stateno = 320 && movecontact
trigger9 = stateno = 400 
trigger10 = stateno = 410 
trigger11 = stateno = 1005
trigger12 = stateno = 330 && movecontact
trigger13 = stateno = 1302 && time > 25
trigger14 = stateno = 1500 && movecontact
trigger15 =  roundstate = 2 && ailevel > 0 && random < (ailevel * 10)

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
value = 1200
triggerall = statetype != A
triggerall = command = "holddown"
triggerall = command = "c"
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact 
trigger6 = stateno = 300 && movecontact
trigger7 = stateno = 310 && movecontact
trigger8 = stateno = 320 && movecontact
trigger9 = stateno = 400 
trigger10 = stateno = 410 
trigger11 = stateno = 1000
trigger12 = stateno = 1005
trigger13 = stateno = 330 && movecontact
trigger14 = stateno = 1500 && movecontact
;---------------------------------------------------------------------------
[State 0]
type = ChangeState
Triggerall = statetype != A
value = 1300
triggerall = command = "SPECIAL 4"
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact 
trigger6 = stateno = 300 && movecontact
trigger7 = stateno = 310 && movecontact
trigger8 = stateno = 320 && movecontact
trigger9 = stateno = 400 
trigger10 = stateno = 410 
trigger11 = stateno = 1000
trigger12 = stateno = 1005
trigger13 = stateno = 330 && movecontact
trigger14 = stateno = 1500 && movecontact
;---------------------------------------------------------------------------
[State -1,]
type = ChangeState
value = Cond(numhelper(1505)=1,1510,1500)
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact 
trigger6 = stateno = 300 && movecontact
trigger7 = stateno = 310 && movecontact
trigger8 = stateno = 320 && movecontact
trigger9 = stateno = 400 
trigger10 = stateno = 410 
trigger11 = stateno = 1000
trigger12 = stateno = 1005
trigger13 = stateno = 330 && movecontact
;---------------------------------------------------------------------------
[State -1,]
type = ChangeState
value = 1900
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact 
trigger6 = stateno = 300 && movecontact
trigger7 = stateno = 310 && movecontact
trigger8 = stateno = 320 && movecontact
trigger9 = stateno = 400 
trigger10 = stateno = 401 
trigger11 = stateno = 1000
trigger12 = stateno = 1005
trigger13 = stateno = 330 && movecontact
trigger14 = stateno = 1500 && movecontact
;===========================================================================
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; B
[State -1, A]
type = ChangeState
value = 330
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 300 && movecontact
trigger6 = stateno = 310 && movecontact
trigger7 = stateno = 320 && movecontact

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
triggerall = command != "holdfwd"
triggerall = command != "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, C]
type = ChangeState
value = 410
triggerall = numhelper(411) < 2
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 300 && movecontact
trigger6 = stateno = 310 && movecontact
trigger7 = stateno = 320 && movecontact
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
Triggerall = power < 3000
value = 500
triggerall = command = "s"
triggerall = statetype != C
Trigger1 = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
value = 415
triggerall = command = "holdfwd"
triggerall = command = "c"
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
triggerall = command != "holddown"
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl