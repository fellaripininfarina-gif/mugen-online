

[Command]
name = "AI1"
command = U, D, U, D, U, D, U, D
time = 1
[Command]
name = "AI2"
command = U, D, U, D, U, D, U ,D,U
time = 1
[Command]
name = "AI3"
command = U, D, U, D, U, D, U ,D ,U ,D
time = 1
[Command]
name = "AI4"
command = U, D, U, D, U, D, U, D ,b
time = 1
[Command]
name = "AI5"
command = U, D, D, D, U, D, U, D, U
time = 1
[Command]
name = "AI6"
command = U, U, U, D, U, D, U ,D ,U ,D
time = 1
[Command]
name = "AI7"
command = U, D, U, D, U, D, U, D ,x
time = 1
[Command]
name = "AI8"
command = U, D, U, D, U, D, U ,D,U ,y
time = 1
[Command]
name = "AI9"
command = U, D, U, D, U, D, U ,D ,U ,D ,z
time = 1
[Command]
name = "AI10"
command = U, D, U, D, U, D, U, D ,U ,D ,a
time = 1
[Command]
name = "AI11"
command = U, D, U, D, U, D, U ,D,U,D,U,b
time = 1
[Command]
name = "AI12"
command = U, D, U, D, U, D, U ,D ,U ,D,c
time = 1
[Command]
name = "AI13"
command = U, D, U, D, U, D, U, D ,U ,D ,F
time = 1
[Command]
name = "AI14"
command = U, D, U, D, U, D, U ,D,U,D,U,B
time = 1
[Command]
name = "AI15"
command = U, D, U, D, U, D, U ,D ,U ,D,D,D
time = 1
[Command]
name = "AI16"
command = U, F, U, D, U, D, U ,D ,U ,D ,z
time = 1
[Command]
name = "AI17"
command = U, F, U, D, U, D, U, D ,U ,D ,a
time = 1
[Command]
name = "AI18"
command = U, F, U, D, U, D, U ,D,U,D,U,b
time = 1
[Command]
name = "AI19"
command = U, F, U, D, U, D, U ,U ,U ,D ,z
time = 1
[Command]
name = "AI20"
command = U, F, U, D, U, D, U, B ,U ,D ,a
time = 1
[Command]
name = "AI21"
command = U, F, U, D, B, D, U ,D,U,D,U,b
time = 1
[Command]
name = "AI22"
command = U, F, U, D, U, D, U ,U ,U ,D ,z,b
time = 1
[Command]
name = "AI23"
command = U, F, U, D, U, D, U, B ,U ,D ,a,c
time = 1
[Command]
name = "AI24"
command = U, F, U, D, B, D, U ,D,U,D,U,b,a
time = 1
[Command]
name = "AI25"
command = U, F, U, D, U, D, U ,U ,U ,D ,z,b,U
time = 1
[Command]
name = "AI26"
command = U, F, U, D, U, D, U, B ,U ,D ,a,c,D
time = 1
[Command]
name = "AI27"
command = U, F, U, D, B, D, U ,D,U,D,U,b,a,F
time = 1
[Command]
name = "AI28"
command = U, F, U, D, B, D, U ,D,U,D,U,b,a,a,a
time = 1
[Command]
name = "AI29"
command = U, F, U, D, U, D, U ,U ,U ,D ,z,b,U,a,b
time = 1
[Command]
name = "AI30"
command = U, F, U, D, U, D, U, B ,U ,D ,a,c,D,a,c
time = 1
[Command]
name = "AI31"
command = U, F, U, D, B, D, U ,D,U,D,U,b,a,F,a,c
time = 1

[command]
name="1000"
command=~D,DF,F,a
time=15

[command]
name="1100"
command=~D,DB,B,a
time=15

[command]
name="1200"
command=~D,DF,F,b
time=15

[command]
name="1300"
command=~D,DB,B,b
time=15

[command]
name="1400"
command=~D,DF,F,c
time=15

[command]
name="1500"
command=~D,DB,B,c
time=15

[Remap]
x = x
y = y
z = z
a = a
b = b
c = c
s = s

;-| Default Values |-------------------------------------------------------
[Defaults]
; Default value for the "time" parameter of a Command. Minimum 1.
command.time = 15

; Default value for the "buffer.time" parameter of a Command. Minimum 1,
; maximum 30.
command.buffer.time = 1


;-| Special Motions |------------------------------------------------------
[Command]
name = "super5"
command = ~D,DF,F,D,DF,F,s
time = 28

[Command]
name = "s"
command = s
time = 28

[Command]
name = "super1"
command = ~D,DF,F,D,DF,F,x
time = 28

[Command]
name = "super2"
command = ~D,DF,F,D,DF,F,a
time = 28

[Command]
name = "super3"
command = ~D,DF,F,D,DF,F,y
time = 28

[Command]
name = "super4"
command = ~D,DF,F,D,DF,F,b
time = 28

[Command]
name = "silver_crystal"
command = ~D,DF,F,DF,D,DB,B,b
time = 35

[Command]
name = "silver_crystal"
command = ~D,F,D,B,b
time = 25

[Command]
name = "guruguru_punch_1"
command = ~D,DB,B,x
time = 20

[Command]
name = "guruguru_punch_2"
command = ~D,DB,B,y
time = 20

[Command]
name = "tiara_action_1"
command = ~D,DF,F,x
time = 20

[Command]
name = "tiara_action_2"
command = ~D,DF,F,y
time = 20

[Command]
name = "spiral_heart_1"
command = ~D,DB,B,x
time = 25

[Command]
name = "spiral_heart_2"
command = ~D,DB,B,y
time = 25

[Command]
name = "gorgeous_dimension"
command = ~D,DB,B,F,a
time = 20

[Command]
name = "gorgeous_dimension"
command = ~D,DB,B,F,b
time = 20

[Command]
name = "healing_escalation"
command = ~10$D,$U,a
time = 10

[Command]
name = "healing_escalation"
command = ~10$D,$U,b
time = 10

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
name = "recovery";Required (do not remove)
command = x+y
time = 1

[Command]
name = "nage"
command = x+y
time = 1

[Command]
name = "nage2"
command = a+b
time = 1

[Command]
name = "kaihi"
command = x+a
time = 1
;-| Dir + Button |---------------------------------------------------------
[Command]
name = "down_a"
command = /$D,a
time = 1

[Command]
name = "down_b"
command = /$D,b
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
name = "turn"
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
name = "yb"
command = y+b
time = 1

[Command]
name = "z"
command = z
time = 1

[Command]
name = "start"
command = s
time = 1

;-| Hold Dir |--------------------------------------------------------------
[Command]
name = "holdfwd";Required (do not remove)
command = /$F
time = 1

[Command]
name = "holdback";Required (do not remove)
command = /$B
time = 1

[Command]
name = "holdup" ;Required (do not remove)
command = /$U
time = 1

[Command]
name = "holddown";Required (do not remove)
command = /$D
time = 1

[Command]
name = "holdDF";Required (do not remove)
command = /$DF
time = 1

[Command]
name = "holda"
command = /$a
time = 1

[Command]
name = "holdb"
command = /$b
time = 1

[Command]
name = "holdc"
command = /$c
time = 1

[Command]
name = "holdx"
command = /$x
time = 1

[Command]
name = "holdy"
command = /$y
time = 1

[Command]
name = "holdz"
command = /$z
time = 1

[Command]
name = "hold_s"
command = /s
time = 1

[Command]
name = "up" ;Required (do not remove)
command = $U
time = 1

[Statedef -1]
;===========================AI===============================
[State -1,2]
type = Varset
triggerall = var(51) != 1
trigger1 = command = "AI1"
trigger2 = command = "AI2"
trigger3 = command = "AI3"
trigger4 = command = "AI4"
trigger5 = command = "AI5"
trigger6 = command = "AI6"
trigger7 = command = "AI7"
trigger8 = command = "AI8"
trigger9 = command = "AI9"
trigger10 = command = "AI10"
trigger11 = command = "AI11"
trigger12 = command = "AI12"
trigger13 = command = "AI13"
trigger14 = command = "AI14"
trigger15 = command = "AI15"
trigger16 = command = "AI16"
trigger17 = command = "AI17"
trigger18 = command = "AI18"
trigger19 = command = "AI19"
trigger20 = command = "AI20"
trigger21 = command = "AI21"
trigger22 = command = "AI22"
trigger23 = command = "AI23"
trigger24 = command = "AI24"
trigger25 = command = "AI25"
trigger26 = command = "AI26"
trigger27 = command = "AI27"
trigger28 = command = "AI28"
trigger29 = command = "AI29"
trigger30 = command = "AI30"
trigger31 = command = "AI31"
v = 51
value = 1

[state -1, AI]
type = ChangeState
value = Ifelse(EnemyNear,StateType = C,131,130)
triggerall = Var(51) = 1
triggerall = Random <= ifelse (StateType = A, ceil((p2life)-1), ceil(((power)/5)-1)) && Ctrl
trigger1 = StateType != A && (Enemy, HitDefAttr = SCA, AA, SA ,HA ,AP, SP, HP)
trigger1 = MoveType = I && ((EnemyNear, MoveType = A  && P2BodyDist X <= 50) || (Enemy, NumProj >= 1)) && Ctrl

[State -2, ] ;Recover near ground
type = ChangeState
triggerall = var(51) =  1
triggerall = Stateno = 5050
triggerall = Vel Y > 0 && Pos Y >= -20
triggerall = alive && CanRecover
trigger1 = Random <= 222
value = 5200 ;HITFALL_RECOVER

[State -2, ]; Recover in mid air
type = ChangeState
triggerall = var(51) =  1
triggerall = Stateno = 5050
triggerall = Vel Y > -1
triggerall = alive && CanRecover
trigger1 = Random <= 222
value = 5210 ;HITFALL_AIRRECOVER



[State -1 , AI]
type = ChangeState
triggerall = var(51) = 1
triggerall = StateType != A
triggerall = p2movetype = H
triggerall = p2stateno = 2061
triggerall = !NumHelper(3404)
triggerall = !NumHelper(3405)
triggerall = !NumHelper(3406)
triggerall = !NumHelper(3407)
triggerall = !NumHelper(3408)
triggerall = !NumHelper(3409)
triggerall = p2life < 500
triggerall = power >= 1500
triggerall = P2Life > 0
triggerall = ctrl = 1
triggerall = stateno != 191
trigger1 = p2bodydist X < 50
value = 3300


[State -1 , AI]
type = ChangeState
triggerall = var(51) = 1
triggerall = StateType != A
triggerall = p2movetype = H
triggerall = p2stateno = 2061
triggerall = !numhelper(3202)
triggerall = !numprojID(1100)
triggerall = power >= 1500
triggerall = P2Life > 0
triggerall = ctrl = 1
triggerall = stateno != 191
trigger1 = p2bodydist X > 50
value = 3400


[State -1 , AI]
type = ChangeState
triggerall = var(51) = 1
triggerall = StateType != A
triggerall = p2movetype = H
triggerall = p2stateno = 2061
triggerall = !NumHelper(3303)
triggerall = !NumExplod(3302)
triggerall = p2life < 300
triggerall = power >= 1500
triggerall = P2Life > 0
triggerall = ctrl = 1
triggerall = stateno != 191
trigger1 = p2bodydist X > 0
value = 3200


[State -1 , AI]
type = ChangeState
triggerall = var(51) = 1
triggerall = StateType != A
triggerall = p2movetype = H
triggerall = p2stateno = 2061
triggerall = !numhelper(3202)
triggerall = !numprojID(1100)
triggerall = power >= 1500
triggerall = P2Life > 0
triggerall = ctrl = 1
triggerall = stateno != 191
trigger1 = p2bodydist X > 50
value = 3400


[State -1 , AI]
type = ChangeState
triggerall = var(51) = 1
triggerall = StateType != A
triggerall = life > 500
triggerall = power >= 3000
triggerall = P2Life > 0
triggerall = ctrl = 1
triggerall = stateno != 191
trigger1 = p2bodydist X > 0
value = 3000


[State -1 , AI]
type = ChangeState
triggerall = var(51) = 1
triggerall = StateType != A
triggerall = p2movetype != H
triggerall = !NumHelper(3404)
triggerall = !NumHelper(3405)
triggerall = !NumHelper(3406)
triggerall = !NumHelper(3407)
triggerall = !NumHelper(3408)
triggerall = !NumHelper(3409)
triggerall = p2life - life > 500
triggerall = random <= 333
triggerall = power >= 1500
triggerall = P2Life > 0
triggerall = ctrl = 1
triggerall = stateno != 191
trigger1 = p2bodydist X > 0
value = 3300


[State -1 , AI]
type = ChangeState
triggerall = var(51) = 1
triggerall = StateType != A
triggerall = p2movetype != H
triggerall = !NumHelper(3303)
triggerall = !NumExplod(3302)
triggerall = life > 350
triggerall = p2life < 300
triggerall = random <= 333
triggerall = power >= 1500
triggerall = P2Life > 0
triggerall = ctrl = 1
triggerall = stateno != 191
trigger1 = p2bodydist X > 200
trigger1 = random = [350,500]
trigger1 = Enemy,vel x = 0
value = 3200


[State -1 , AI]
type = ChangeState
triggerall = var(51) = 1
triggerall = StateType != A
triggerall = p2movetype != A
triggerall = p2movetype != H
triggerall = !numhelper(3202)
triggerall = !numprojID(1100)
triggerall = life > 550
triggerall = random <= 333
triggerall = power >= 1500
triggerall = P2Life > 0
triggerall = ctrl = 1
triggerall = stateno != 191
trigger1 = p2bodydist X > 180
trigger1 = random = [550,700]
value = 3400


[State -1 , AI]
type = ChangeState
triggerall = var(51) = 1
triggerall = StateType != A
triggerall = p2movetype != A
triggerall = p2movetype != H
triggerall = life > 750
triggerall = random <= 333
triggerall = power >= 1500
triggerall = P2Life > 0
triggerall = ctrl = 1
triggerall = stateno != 191
trigger1 = p2bodydist X > 200
trigger1 = random = [750,950]
value = 3100

;-------------------------------------------------------------------------------
[State -1, 1100]
type = changestate
Triggerall = power >= 1000
value=1100
triggerall=AILevel && RoundState=2 && numenemy && StateType != A && var(20)<=60
triggerall = numenemy >= 2 || var(15) < 2
triggerall = (p2bodydist x = [0, 100]) && (p2dist y = [ -100, 0]) && (p2statetype != L) && (enemynear, vel y >= 0)
triggerall = (enemynear, const(size.head.pos.y) <= -40) || (enemynear, statetype = A)
trigger1 = (ctrl || (stateno = [100, 101]) || stateno = 52) && random < (50 * (AIlevel ** 2 / 64.0))
trigger2 = var(5) && (movecontact || var(18)) && random < (50 * (AIlevel ** 2 / 64.0))
trigger3=(stateno=[200,230]) && movehit && random < (550 * (AIlevel ** 2 / 64.0))

;--------------------------------------------------------------------------------------------
[State -1, 1000]
type=ChangeState
Triggerall = power >= 1000
value=1000
triggerall=AILevel && numenemy && RoundState=2 && StateType != A &&var(20)<=60&& random < (60 * (AIlevel ** 2 / 64.0))
triggerall=(enemynear,statetype != L) &&(enemynear,stateno!=[5100,5220]) &&(p2bodydist x <=60) && (p2bodydist y =[-80,5])
triggerall=(enemynear, statetype != A) &&(enemynear, statetype = S)
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])|| (StateNo=[110,111])
trigger2=var(5)
trigger3=(stateno=[300,349])&&movehit&&random<200

;-------------------------------------------------------------------------------
[State -1, Standing Low Punch AI]
type = ChangeState
value = 200
triggerall = AILevel && numenemy&&roundstate=2&&StateType != A
triggerall = p2bodydist x <=35&&(p2bodydist y = [-80,5])&&P2statetype != A&&P2statetype != C&&P2statetype != L&& random < (650 * (AIlevel ** 2 / 64.0))
trigger1 = ctrl
trigger2 = (stateno = [100,101]) && random < 100
;---------------------------------------------------------------------------
[State -1, Standing Medium Punch AI]
type = ChangeState
value = 300
triggerall = AILevel && numenemy && roundstate=2 && StateType != A && P2statetype != A && P2statetype != C
triggerall = (p2bodydist x = [0, 30]) && p2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (150 * (AIlevel ** 2 / 64.0))
trigger2 = ((stateno = [200,249]))&& movehit&&var(55)
trigger2 = random < 350
;------------------------------------------------------------------------------
[State -1, Standing Medium Kick AI]
type = ChangeState
value = 250
triggerall = AILevel && numenemy && roundstate=2 && StateType != A && P2statetype != A
triggerall = (p2bodydist x = [0, 35]) && p2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (100 * (AIlevel ** 2 / 64.0))
trigger2 = ((stateno = [200,230])|| (stateno = [300,340]))&& movehit&&var(55)
trigger2 = random < 350
;-------------------------------------------------------------------------------
[State -1, Standing High Kick AI]
type = ChangeState
value = 350
triggerall = AILevel && numenemy && roundstate=2 && StateType != A
triggerall = (p2bodydist x = [0, 40]) && (p2bodydist y = [ -60, 50]) && p2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (100 * (AIlevel ** 2 / 64.0))
trigger2 = ((stateno = [300,349])|| (stateno = [200,250]))&& movehit && stateno != 400 && var(55)
trigger2 = random < 800
;------------------------------------------------------------------------------
[State -1, Crouching Low Punch]
type = ChangeState
value = 400
triggerall = AILevel && numenemy && roundstate=2 && StateType != A
triggerall = (p2bodydist x = [0, 120]) &&(p2bodydist y = [-50,25]) && P2statetype != A && P2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (100 * (AIlevel ** 2 / 64.0))
trigger2 = stateno = [100,101]
;-------------------------------------------------------------------------------
[State -1, Jumping Low Punch]
type = ChangeState
value = 600
triggerall = AILevel && numenemy&&roundstate=2&&statetype = A && (p2bodydist x = [0,60]) && (p2bodydist y = [ -50, 50]) && p2statetype != L
trigger1 = ctrl && random < (500 * (AIlevel ** 2 / 64.0))
;---------------------------------------------------------------------------
[State -1, Jumping Medium Punch]
type = ChangeState
value = 610
triggerall = AILevel && numenemy&&roundstate=2&&statetype = A && (p2bodydist x = [0, 70]) && (p2bodydist y = [ -50, 50]) && p2statetype != L
trigger1 = ctrl && random < (ifelse((vel x > 0 && p2statetype = A), 250, 125) * (AIlevel ** 2 / 64.0))
trigger2 = (stateno = [600,609])&& movehit && var(55)=2 && random < 750
trigger3 = (stateno = [630,639])&& movehit && var(55)=2 && random < 250
;---------------------------------------------------------------------------
[State -1, Jumping High Punch]
type = ChangeState
value = 620
triggerall = AILevel && numenemy&&roundstate=2&&statetype = A && (p2bodydist x = [0, 100]) && (p2bodydist y = [ -80, 50]) && p2statetype != L
trigger1 = ctrl && random < (150 * (AIlevel ** 2 / 64.0)) && !(enemynear, hitfall)
trigger2 = (stateno = [610,619])&& movehit && var(55)=2 && random < 700
;---------------------------------------------------------------------------------

;---------------------------------------------------------------------------------
[State -1, run]
type = changestate
value = 100
trigger1 = AIlevel && numenemy
trigger1 = statetype = S && roundstate = 2 && ctrl && random < (300 * (AIlevel ** 2 / 64.0))
trigger1 = (stateno != [100, 105]) && enemynear, movetype != A && p2bodydist x > 120

;-------------------------------------------------------------------------------
[State -1, powercharge]
type = changestate
value = 500
trigger1 = AIlevel && numenemy
trigger1 = roundstate = 2 && statetype != A && ctrl
trigger1 = power < const(data.power) && power < powermax && !var(20)
trigger1 = random < (50 * (AIlevel ** 2 / 64.0)) && !inguarddist && p2movetype != A && p2dist x >= 100
;-------------------------------------------------------------------------------------------------------

[State -1, 5]
type = varset
trigger1 = RoundState != 2
trigger2 = !Alive
var(51) = 0

[State -1, SetAI]
type = VarSet
triggerall = Alive && RoundState = 2
triggerall = IsHomeTeam
trigger1 = TeamSide = 2
trigger2 = MatchNo > 1
var(51) = 1
;=====================================AI OVER======================================

[State -1, Thundercats-!OHHHHHH!]
type = ChangeState
value = 3000
triggerall = var(51) != 1
triggerall = command = "super5"
triggerall = power >= 3000
trigger1 = statetype = S
trigger1 = ctrl

[State -1, Thunder-kamehameha]
type = ChangeState
value = 3100
triggerall = var(51) != 1
triggerall = command = "1400"
triggerall = power >= 1500
trigger1 = statetype = S
trigger1 = ctrl

[State -1, Tunder-tank]
type = ChangeState
value = 3400
triggerall = var(51) != 1
triggerall = !numhelper(3202)
triggerall = !numprojID(1100)
triggerall = command = "1500"
triggerall = power >= 1500
trigger1 = statetype = S
trigger1 = ctrl

[State -1, Ver mas alla de lo evidente]
type = ChangeState
value = 3200
triggerall = var(51) != 1
triggerall = !NumHelper(3303)
triggerall = !NumExplod(3302)
triggerall = command = "1300"
triggerall = power >= 1500
trigger1 = statetype = S
trigger1 = ctrl

[State -1, Lion huracan]
type = ChangeState
value = 3300
triggerall = var(51) != 1
triggerall = command = "1200"
triggerall = power >= 1500
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = movecontact && stateno = [200,320]

[State -1, Lanzar roca]
type = ChangeState
value = 1100
triggerall = var(51) != 1
Triggerall = power >= 500
triggerall = command = "1100"
trigger1 = statetype = S
trigger1 = ctrl

[State -1, Quitate de mi camino]
type = ChangeState
value = 1000
triggerall = var(51) != 1
Triggerall = power >= 1000
triggerall = command = "1000"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = movecontact && stateno = [200,320]


;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = stateno != 100
triggerall = stateno != 107
triggerall = stateno != 102
value = ifelse(pos y >= 0,100,102)
trigger1 = command = "FF"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = stateno != 105
triggerall = stateno != 102
triggerall = stateno != 107
value = ifelse(pos y >= 0,105,107)
trigger1 = command = "BB"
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
[State -1, Abajo-A]
type = ChangeState
value = 250
triggerall = command = "holddown" && command = "a" && command != "holdup"
triggerall = Statetype != A
trigger1 = Statetype = C
trigger1 = ctrl
trigger2 = stateno = 101
trigger3 = movecontact && stateno = [200,220]

[State -1, Abajo-b]
type = ChangeState
value = 340
triggerall = command = "holddown" && command = "b" && command != "holdup"
triggerall = Statetype != A
trigger1 = Statetype = C
trigger1 = ctrl
trigger2 = stateno = 101

[State -1, Abajo-c]
type = ChangeState
value = 350
triggerall = command = "holddown" && command = "c" && command != "holdup"
triggerall = Statetype != A
trigger1 = Statetype = C
trigger1 = ctrl
trigger2 = stateno = 101

;立ち弱キック
[State -1, Stand Light Kick]
type = ChangeState
value = 300
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl

;立ち弱キック
[State -1, Stand Light Kick]
type = ChangeState
value = 400
triggerall = command = "c"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl

;立ち弱キック
[State -1, Stand Light Kick]
type = ChangeState
value = 200
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;


[State -1, Jump Light Punch]
type = ChangeState
value = 600
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl

[State -1, Jump Strong Punch]
type = ChangeState
value = 610
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl


[State -1, Jump Light Punch]
type = ChangeState
value = 620
triggerall = command = "c"
trigger1 = statetype = A
trigger1 = ctrl


[State -1, setting];kao;アクション顔画像
type = varset
trigger1 = 1
v = 46
value = 1

[State -1, setting];ero;脱衣KO ON(1)/OFF(0)
type = varset
trigger1 = 1
v = 39
value = 0
