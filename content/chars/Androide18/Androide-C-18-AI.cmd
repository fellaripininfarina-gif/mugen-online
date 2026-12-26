

































































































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

[command]
name = "Super Jump"
command = D,U
time = 20

[Command]
name = "BB"     
command = B, B
time = 10

[command]
name = "GLaciacion-suprema"
command = z
time = 30

[command]
name = "SUPER1"
command = x
time = 30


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


[Command]
name = "fwd" 
command = $F
time = 1

[Command]
name = "downfwd"
command = $DF
time = 1

[Command]
name = "down" 
command = $D
time = 1

[Command]
name = "downback"
command = $DB
time = 1

[Command]
name = "back" 
command = $B
time = 1

[Command]
name = "upback"
command = $UB
time = 1

[Command]
name = "up" 
command = $U
time = 1

[Command]
name = "upfwd"
command = $UF
time = 1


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


[Command]
name = "holdfwd" 
command = /$F
time = 1

[Command]
name = "holddownfwd"
command = /$DF
time = 1

[Command]
name = "holddown" 
command = /$D
time = 1

[Command]
name = "holddownback"
command = /$DB
time = 1

[Command]
name = "holdback" 
command = /$B
time = 1

[Command]
name = "holdupback"
command = /$UB
time = 1

[Command]
name = "holdup" 
command = /$U
time = 1

[Command]
name = "holdupfwd"
command = /$UF
time = 1











































[Statedef -1]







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


[State -1, Correr Adelante]
type = ChangeState
triggerall = AILevel <= 0
triggerall = stateno != 100
triggerall = stateno != 105
value = 100
trigger1 = command = "FF"
trigger1 = statetype != C
trigger1 = ctrl


[State -1, Correr Atras]
type = ChangeState
triggerall = AILevel <= 0
triggerall = stateno != 100
triggerall = stateno != 105
value = 105
trigger1 = command = "BB"
trigger1 = statetype != C
trigger1 = ctrl

[State -1, Super Jump]
type = ChangeState
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl


[State -1, Power Charge]
type = ChangeState
triggerall = AILevel <= 0
Triggerall = var(22)=0
Triggerall = power < 3000
value = 500
triggerall = command = "s"
Trigger1 = statetype != A
trigger1 = ctrl


[State -1, Modo-ki-infinito]
type = ChangeState
triggerall = AILevel <= 0
Triggerall = power = 3000
value = 700
triggerall = command = "s"
Trigger1 = statetype != A
trigger1 = ctrl





[State -1, Bayonetta-Armado]
type = ChangeState
triggerall = AILevel <= 0
Triggerall = var(22)=0
Triggerall = power >= 3000
value = 3000
triggerall = command = "SUPER1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2=stateno=[400,440]




[State -1, Android-C-combo]
type = ChangeState
triggerall = AILevel <= 0
Triggerall = ifelse(var(22) = 10, power =0,power >= 1000)
value = 1000
triggerall = command = "SPECIAL 1"
Triggerall = statetype = S
trigger1 = ctrl
trigger2=stateno=[200,210]
trigger3=stateno=[300,320]


[State -1, kiensan]
type = ChangeState
triggerall = AILevel <= 0
Triggerall = ifelse(var(22) = 10, power =0,power >= 1000)
value = 1100
triggerall = command = "SPECIAL 2"
Triggerall = statetype = S
trigger1 = ctrl


[State -1, C-17-asistt]
type = ChangeState
triggerall = AILevel <= 0
Triggerall = var(22)=0
Triggerall = ifelse(var(22) = 10, power =0,power >= 1000)
Triggerall = numhelper(1210)=0
value = 1200
triggerall = command = "SPECIAL 3"
Triggerall = statetype = S
trigger1 = ctrl


[State -1, Rafaga-Cruel]
type = ChangeState
triggerall = AILevel <= 0
Triggerall = ifelse(var(22) = 10, power =0,power >= 1000)
value = ifelse(pos y >= 0,1300,1301)
triggerall = command = "SPECIAL 4"
trigger1 = ctrl
trigger2=stateno=[200,230]
trigger3=stateno=[600,619]


[State -1, Beam-combo]
type = ChangeState
triggerall = AILevel <= 0
Triggerall = ifelse(var(22) = 10, power =0,power >= 1500)
value = 1400
triggerall = command = "SPECIAL 5"
Triggerall = statetype = S
trigger1 = ctrl
trigger2=stateno=[200,430]


[State -1, ligthing-ki-finish]
type = ChangeState
triggerall = AILevel <= 0
Triggerall = ifelse(var(22) = 10, power =0,power >= 1500)
value = 1500
triggerall = command = "SPECIAL 6"
Triggerall = statetype = S
trigger1 = ctrl
trigger2=stateno=[200,210]
trigger3=stateno=[300,320]



[State -1, Stand A -1]
type = ChangeState
value = 200
triggerall = AILevel <= 0
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl


[State -1, Stand A -2]
type = ChangeState
value = 300
triggerall = AILevel <= 0
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl


[State -1, C]
type = ChangeState
value = 400
Triggerall = ifelse(var(22) = 10, power =0,power >= 200)
triggerall = command = "c"
Triggerall = statetype = S
trigger1 = ctrl


[State -1, Crouching b]
type = ChangeState
value = 250
triggerall = AILevel <= 0
triggerall = command = "b"
Triggerall = ifelse(var(22) = 10, power =0,power >= 400)
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl


[State -1, Crouching c]
type = ChangeState
value = 350
triggerall = AILevel <= 0
triggerall = command = "c"
Triggerall = ifelse(var(22) = 10, power =0,power >= 500)
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
trigger2=(stateno = [200,210])&& movehit


[State -1, Crouching A]
type = ChangeState
value = 450
triggerall = AILevel <= 0
triggerall = command = "a"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl


[State -1, Super Dash]
type = ChangeState
value = 750
triggerall = AILevel <= 0
Triggerall = ifelse(var(22) = 10, power =0,power >= 200)
triggerall = command = "y"
trigger1 = ctrl


[State -1, Jump A Punch]
type = ChangeState
value = 600
triggerall = AILevel <= 0
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl



[State -1, Jump Medium Punch]
type = ChangeState
value = 610
triggerall = numhelper(1280)=0
triggerall = power >= 100
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl



[State -1, Jump Strong Punch]
type = ChangeState
value = 620
triggerall = AILevel <= 0
triggerall = command = "c"
trigger1 = statetype = A
trigger1 = ctrl


[State -1, Cura-Shen-long]
type = ChangeState
value = 730
triggerall = life <= 200
triggerall = roundno = 3
triggerall = command = "z"
triggerall = var(29)=0
trigger1 = statetype = S
trigger1 = ctrl









[State -1, 3000]
type=ChangeState
value=3000
triggerall = AILevel <= 0
Triggerall = var(22)=0
triggerall=AILevel && RoundState=2 && numenemy && StateType != A &&(stateno!=[3000,3002])&& var(20)<=0 && power >= 3000
triggerall=(p2bodydist x=[0,60]) && (p2bodydist y = [ -110, 15]) && random < (200 * (AIlevel ** 2 / 64.0))
triggerall=(enemynear,stateno!=[120,155]) && (enemynear,stateno!=[5120,5220])
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])
trigger2=var(6)|| var(7)
trigger3=(stateno=[300,320]) && movehit && random < (100 * (AIlevel ** 2 / 64.0))

[State -1, 1500]
type=ChangeState
triggerall = AILevel <= 0
Triggerall = ifelse(var(22) = 10, power =0,power >= 1500)
value=1500
triggerall=AILevel && RoundState=2 && numenemy && StateType != A
triggerall=(p2bodydist x=[0,900]) && (p2bodydist y = [ -80, 5])&& enemynear,statetype!=L && random < (150 * (AIlevel ** 2 / 64.0))
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])
trigger2=var(5)
trigger3=random < (100 * (AIlevel ** 2 / 64.0))

[State -1, 1400]
type=ChangeState
triggerall = AILevel <= 0
Triggerall = ifelse(var(22) = 10, power =0,power >= 1500)
value=1400
triggerall=AILevel && RoundState=2 && numenemy && StateType != A
triggerall=(p2bodydist x=[20,100]) && (p2bodydist y = [ -80, 20])&& enemynear,statetype!=L && random < (100 * (AIlevel ** 2 / 64.0))
triggerall=(enemynear,stateno!=[5100,5220]) && (!var(16) && var(15)<1||var(20))
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])
trigger2=var(5)
trigger3=random < (100 * (AIlevel ** 2 / 64.0))

[State -1, 1300]
type=ChangeState
triggerall = AILevel <= 0
Triggerall = ifelse(var(22) = 10, power =0,power >= 1000)
value=1300
triggerall=AILevel && RoundState=2 && numenemy
triggerall=(p2bodydist x=[0,80]) && (p2bodydist y = [ -80, 50])&& enemynear,statetype!=L && random < (150 * (AIlevel ** 2 / 64.0))
triggerall=(enemynear,stateno!=[5100,5220]) && (!var(16) && var(15)<1||var(20))
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])
trigger2=var(5)

[State -1, 1200]
type = ChangeState
triggerall = AILevel <= 0
Triggerall = var(22)=0
Triggerall = power >= 1000
value = 1200
triggerall = numhelper(1210)=0
triggerall=AILevel && RoundState=2 && numenemy && StateType != A && var(20)<=60
triggerAll = (P2BodyDist x = [40,100]) && P2StateType != L
triggerAll = (EnemyNear, const(size.head.pos.y) <= -40) || (EnemyNear, StateType = A)
trigger1 = (ctrl || StateNo = 52 || (StateNo = [100,101])) && Random < (50 * (AILevel ** 2 / 64.0))
trigger2 = var(5) && MoveContact && Random < (100 * (AILevel ** 2 / 64.0))
trigger3 = (stateno = [300, 320]) && (movehit = [1, 16]) && random < (150 * (AIlevel ** 2 / 64.0))

[State -1, 1100]
type = changestate
triggerall = AILevel <= 0
Triggerall = ifelse(var(22) = 10, power =0,power >= 1000)
value=1100
triggerall=AILevel && RoundState=2 && numenemy && StateType != A && var(20)<=60
triggerall = numenemy >= 2 || var(15) < 2
triggerall = (p2bodydist x > 40) && (p2dist y = [ -100, 30]) && (p2statetype != L) && (enemynear, vel y >= 0)
triggerall = (enemynear, const(size.head.pos.y) <= -40) || (enemynear, statetype = A)
trigger1 = (ctrl || (stateno = [100, 101]) || stateno = 52) && random < (50 * (AIlevel ** 2 / 64.0))
trigger2 = var(5) && (movecontact || var(18)) && random < (50 * (AIlevel ** 2 / 64.0))

[State -1, 1000]
type=ChangeState
triggerall = AILevel <= 0
Triggerall = ifelse(var(22) = 10, power =0,power >= 1000)
value=1000
triggerall=AILevel && numenemy && RoundState=2 && StateType != A &&var(20)<=60&& random < (60 * (AIlevel ** 2 / 64.0))
triggerall=(enemynear,statetype != L) &&(enemynear,stateno!=[5100,5220]) &&(p2bodydist x <=60) && (p2bodydist y =[-80,5])
triggerall=(enemynear, statetype != A) &&(enemynear, statetype = S)
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])|| (StateNo=[110,111])
trigger2=var(5)
trigger3=(stateno=[300,320])&&movehit&&random<200

[State -1, Standing Low Punch AI]
type = ChangeState
value = 200
triggerall = AILevel <= 0
triggerall = AILevel && numenemy && roundstate=2 &&StateType != A
triggerall = p2bodydist x <=35 &&(p2bodydist y = [-80,5])&&P2statetype != A&&P2statetype != C&&P2statetype != L&& random < (650 * (AIlevel ** 2 / 64.0))
trigger1 = ctrl
trigger2 = (stateno = [100,101]) && random < (ailevel * 100)

[State -1, Standing Medium Punch AI]
type = ChangeState
value = 300
triggerall = AILevel <= 0
triggerall = AILevel && numenemy && roundstate=2 && StateType != A && P2statetype != A && P2statetype != C
triggerall = (p2bodydist x = [0, 30]) && p2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (100 * (AIlevel ** 2 / 64.0))
trigger2 = ((stateno = [200,210]))&& movehit && var(55)
trigger2 = random < 350

[State -1, Standing Medium Kick AI]
type = ChangeState
value = 250
triggerall = AILevel <= 0
triggerall =ifelse(var(22) = 10, power =0,power >= 200)
triggerall = AILevel && numenemy && roundstate=2 && StateType != A && P2statetype != A
triggerall = (p2bodydist x = [0, 35]) && p2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (100 * (AIlevel ** 2 / 64.0))
trigger2 = ((stateno = [200,210])|| (stateno = [300,320]))&& movehit&&var(55)
trigger2 = random < 250

[State -1, Standing High Kick AI]
type = ChangeState
value = 350
triggerall = AILevel <= 0
triggerall =ifelse(var(22) = 10, power =0,power >= 500)
triggerall = AILevel && numenemy && roundstate=2 && StateType != A
triggerall = (p2bodydist x = [0, 40]) && (p2bodydist y = [ -60, 50]) && p2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (100 * (AIlevel ** 2 / 64.0))
trigger2 = ((stateno = [300,320])|| (stateno = [200,210]))&& movehit && stateno != 400 && var(55)
trigger2 = random < 380

[State -1, Crouching Low Punch]
type = ChangeState
value = 400
triggerall = AILevel && numenemy && roundstate=2 && StateType != A
triggerall = (p2bodydist x = [50, 200]) && (p2bodydist y = [-50,25]) && P2statetype != A && P2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (ailevel * 100)/8
trigger2 = stateno = [100,101]

[State -1, Jumping Low Punch]
type = ChangeState
value = 600
triggerall = AILevel <= 0
triggerall = AILevel && numenemy&&roundstate=2&&statetype = A && (p2bodydist x = [0,60]) && (p2bodydist y = [ -50, 50]) && p2statetype != L
trigger1 = ctrl && random < (500 * (AIlevel ** 2 / 64.0))

[State -1, Jumping Medium Punch]
type = ChangeState
value = 610
triggerall = numhelper(1280)=0
triggerall = AILevel && numenemy&&roundstate=2&&statetype = A && (p2bodydist x = [0, 70]) && (p2bodydist y = [ -50, 50]) && p2statetype != L
trigger1 = ctrl && random < (ifelse((vel x > 0 && p2statetype = A), 250, 125) * (AIlevel ** 2 / 64.0))
trigger2 = (stateno = [600,602])&& movehit && var(55)=2 && random < 250

[State -1, Jumping High Punch]
type = ChangeState
value = 620
triggerall = AILevel <= 0
triggerall = AILevel && numenemy&&roundstate=2&&statetype = A && (p2bodydist x = [0, 100]) && (p2bodydist y = [ -80, 50]) && p2statetype != L
trigger1 = ctrl && random < (150 * (AIlevel ** 2 / 64.0)) && !(enemynear, hitfall)
trigger2 = (stateno = [600,601])&& movehit && var(55)=2 && random < 700

[State -1, run]
type = changestate
value = 100
triggerall = AILevel <= 0
trigger1 = AIlevel && numenemy
trigger1 = statetype = S && roundstate = 2 && ctrl && random < (300 * (AIlevel ** 2 / 64.0))
trigger1 = (stateno != [100, 105]) && enemynear, movetype != A && p2bodydist x > 120
;-------------------------------------------------------------------------------------------
[State -1, Jump]
type = changestate
value = 40
triggerall = AIlevel && numenemy&&random < (50 * (AIlevel ** 2 / 64.0))
triggerall = roundstate = 2 && statetype != A
triggerall = enemynear, movetype = A && p2bodydist x < 160 && enemynear, hitdefattr = SC, AT
trigger1=ctrl
;-------------------------------------------------------------------------------
[State -1, powercharge]
type = changestate
value = 700
trigger1 = AIlevel && numenemy && random < (ailevel * 100)/4
trigger1 = roundstate = 2 && statetype != A && ctrl
trigger1 = power =3000
;-------------------------------------------------------------------------------------------------------
;-------------------------------------------------------------------------------
[State -1, powercharge]
type = changestate
value = 500
trigger1 = AIlevel && numenemy
trigger1 = roundstate = 2 && statetype != A && ctrl
trigger1 = power < const(data.power) && power < powermax && !var(20)
trigger1 = random < (50 * (AIlevel ** 2 / 64.0)) && !inguarddist && p2movetype != A && p2dist x >= 100
;-------------------------------------------------------------------------------------------------------
[State -1, airrecover]
type=changestate
value=ifelse((pos y>=-20),5200,5210)
triggerall= AILevel && numenemy
triggerall= roundstate=2 && stateno=5050
trigger1= vel y>-1 && alive && canrecover && random < (350 * (AIlevel ** 2 / 64.0))
