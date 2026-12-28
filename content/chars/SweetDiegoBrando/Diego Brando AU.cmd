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
command = ~y
time = 30
[command]
name = "SUPER1-Alter"
command = ~D,DF,F,D,DF,F,a
time = 30
;-| Specials |-------------------------------------------------------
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
;===========================================================================
;---------------------------Basicos-----------------------------------------
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = !ailevel
triggerall = var(5) = 0
triggerall = stateno != 100
triggerall = stateno != 100
triggerall = stateno != 70
value = 100
trigger1 = command = "FF"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = !ailevel
triggerall = var(20) <= 1
triggerall = var(5) = 0
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = cond(pos y >-1,110,105)
trigger1 = command = "BB"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Jump
[State -1, A]
type = ChangeState
triggerall = !ailevel
triggerall = power >=3000
triggerall = var(50)=0
value =3000
triggerall = command = "SUPER1"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, Super Jump]
type = ChangeState
triggerall = !ailevel
triggerall = var(20) <= 1
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl
; A
[State -1, A]
type = ChangeState
triggerall = !ailevel
triggerall = cond(numhelper(1020)>0,numhelper(1060)=0&&numhelper(1040)=0,1)
triggerall = power >=cond(numhelper(1020)>0,0,1000)
triggerall = cond(facing = 1,cond(numhelper(1020)>0, fvar(38)> pos x,1),cond(numhelper(1020)>0, fvar(38)< pos x,1))
value =cond(numhelper(1020)>0, 1001,1000)
triggerall = command ="SPECIAL 3"
triggerall = statetype !=A
trigger1 = ctrl
; A
[State -1, A]
type = ChangeState
triggerall = !ailevel
triggerall = power >=1000
value =1100
triggerall = command ="SPECIAL 2"
trigger1 = ctrl
trigger2 = stateno =200 && movecontact
trigger3 = stateno =201 &&movecontact
trigger4 = stateno =202 && movecontact
; A
[State -1, A]
type = ChangeState
triggerall = !ailevel
triggerall = power >=1000
triggerall = var(50)=0
value =1200;cond(var(50)>0,1201,1200)
triggerall = command ="SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
[State -1, A]
type = ChangeState
triggerall = !ailevel
triggerall = power >=1000
triggerall = var(50)=0
value =1300
triggerall = command ="SPECIAL 4"
trigger1 = ctrl
[State -1, A]
type = ChangeState
triggerall = !ailevel
triggerall = power >=2000
triggerall = var(50)=0
value =1400
triggerall = command ="SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno =200 && movecontact
trigger3 = stateno =201 &&movecontact
trigger4 = stateno =202 && movecontact
; A
[State -1, A]
type = ChangeState
triggerall = !ailevel
triggerall = power >=1000
value =1500
triggerall = command ="SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl

;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
; A
[State -1, A]
type = ChangeState
triggerall = !ailevel
triggerall = cond(command="holddown",numhelper(235)<6,1)
triggerall = cond(command="holddown",fvar(20) <1,1)
value = cond(command="holddown",230,200)
triggerall = command = "a" || (command = "a"&&command = "holddown")
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B
[State -1, B]
type = ChangeState
triggerall = !ailevel
triggerall = fvar(20) <1
value = cond(command="holddown",330,300)
triggerall = command = "b" || (command = "b"&&command = "holddown")
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
triggerall = !ailevel
triggerall = cond(command="holddown",numhelper(435)=0,fvar(20) <1)
Triggerall = power >= 500
value = cond(command="holddown",430,400)
triggerall = command = "c" || (command = "c"&&command = "holddown")
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
triggerall = !ailevel
triggerall = cond(command="holddown",numhelper(235)<9   ,var(50)=0)
triggerall = fvar(20) <1 && cond(command="holddown",numhelper(341)=0,1)
Triggerall = cond(command="holddown",power>=0,power<3000)
Triggerall = statetype != A
value = cond(command="holddown",560,500)
triggerall = command = "s" || (command = "s"&&command = "holddown")
trigger1 = ctrl
;---------------------------------------------------------------------------
; el dash
[State -1, Power Charge]
type = ChangeState
triggerall = !ailevel
Triggerall = power >=500;&&var(20)<2
value = 710
triggerall = command = "z"
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = ChangeState
triggerall = !ailevel
triggerall = var(2)<=1
value = cond(command="holddown",602,600)
triggerall = command = "a" || (command = "a"&&command = "holddown")
Triggerall = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; B Aire
[State -1, B Aire]
type = ChangeState
triggerall = !ailevel
triggerall = fvar(20) <1
triggerall = var(2)<=1
value = cond(command="holddown",605,605)
triggerall = command = "b" || (command = "b"&&command = "holddown")
Triggerall = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
triggerall = !ailevel
triggerall = fvar(20) <1
Triggerall = power >= 500
triggerall = var(2)<=1
value = 610
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;AI;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;#

;Acceleration FVAR(21) AIR p2bodydist y = [-37-floor(7*(enemynear(var(59)),Vel Y)+(7*(7+1)/2)*fvar(21)),38-floor(7*(enemynear(var(59)),Vel Y)+(7*(7+1)/2)*fvar(21))]
;                      GROUND p2bodydist y = [-33-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor(9*(EnemyNear(var(59)),Vel Y)+(9*(9+1)/2)*fvar(21)),0-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor(9*( EnemyNear(var(59)),Vel Y)+(9*(9+1)/2)*fvar(21))]

[State -1, AI A]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive
triggerall = !var(46) && (var(45) < 15) && statetype != A && cond(numhelper(235) && var(50), helper(235),stateno != 265 ,1)
triggerall = (var(50)||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -6),(EnemyNear(var(59)),statetype != L))
triggerall = (ctrl || stateno = 21 || stateno = 501 || stateno = 100 && time > 10)
triggerall = p2bodydist x = [-5,38];(30+((floor((EnemyNear(var(59)),vel x)*(9)))))]
triggerall = p2bodydist y = [-47-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor(6*(EnemyNear(var(59)),Vel Y)+(6*(6+1)/2)*fvar(21)),0-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor(6*( EnemyNear(var(59)),Vel Y)+(6*(6+1)/2)*fvar(21))]
trigger1 = !inguarddist|| var(50)
trigger1 = random < ((168-900*(numhelper(1040) && numhelper(1020))+125*(var(50)>0)+128*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+400*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(var(50)||EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+6+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+6+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+6+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+6+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+6+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+6+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+6+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+6+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+6+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+6+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+6+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+6+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+6+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+6+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = 200

[State -1, AI B]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive
triggerall = !var(46) && (var(45) < 15) && statetype != A && cond(numhelper(235) && var(50), helper(235),stateno != 265 ,1)
triggerall = (var(50)||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -7),(EnemyNear(var(59)),statetype != L))
triggerall = (ctrl || stateno = 21 || stateno = 100 && time > 10 && !var(50))
triggerall = p2bodydist x = [-5+5*(EnemyNear(var(59)),statetype = A),59-15*(var(50)>0)];(30+((floor((EnemyNear(var(59)),vel x)*(9)))))]
triggerall = p2bodydist y = [-52-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor(8*(EnemyNear(var(59)),Vel Y)+(8*(8+1)/2)*fvar(21)),0-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor(8*( EnemyNear(var(59)),Vel Y)+(8*(8+1)/2)*fvar(21))]
trigger1 = !inguarddist|| var(50)
trigger1 = random < ((128-900*(numhelper(1040) && numhelper(1020))+164*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+400*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(var(50)||EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+8+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+8+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+8+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+8+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+8+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+8+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+8+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+8+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+8+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+8+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+8+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+8+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+8+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+8+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = 300

[State -1, AI C]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive && power >= 500 && !numhelper(305)
triggerall = !var(46) && (var(45) < 15) && statetype != A && frontedgebodydist > 40 && (EnemyNear(var(59)),Vel x >=0.0 || EnemyNear(var(59)),backedgebodydist < 11)
triggerall = (var(50)||EnemyNear(var(59)),stateno!=[120,155]) && ((!numhelper(235)||var(50)>0) || EnemyNear(var(59)),backedgebodydist < 11)
triggerall = (ctrl || stateno = 21 || stateno = 100 && time > 16 && !var(50))
triggerall = p2bodydist x = [-5+20.5*(EnemyNear(var(59)),statetype = A),115-15*(var(50)>0)]
triggerall = p2bodydist y = [-57-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor(7*(EnemyNear(var(59)),Vel Y)+(7*(7+1)/2)*fvar(21)),0-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor(7*(EnemyNear(var(59)),Vel Y)+(7*(7+1)/2)*fvar(21))]
trigger1 = !inguarddist || var(50)
trigger1 = random < ((90+499*(numhelper(1040) && numhelper(1020))+135*(var(50)>100)+125*(cond(numhelper(235) && var(50)>50, helper(235),stateno = 265 ,0))+300*(EnemyNear(var(59)),statetype = L)+128*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+400*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(var(50)||EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+7+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+7+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+7+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+7+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+7+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+7+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+7+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+7+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+7+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+7+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+7+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+7+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+7+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+7+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = 400

[State -1, AI Down-B]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive && !numhelper(305)
triggerall = !var(46) && (var(45) < 15) && statetype != A && cond(var(50),p2bodydist y < -40,1) && cond(numhelper(235) && var(50), helper(235),stateno != 265 ,1)
triggerall = (var(50)||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -14),(EnemyNear(var(59)),statetype != L))
trigger1 = (ctrl || stateno = 21 || stateno = 501)
trigger1 = p2bodydist x = [-5+5*(EnemyNear(var(59)),statetype = A),59-15*(var(50)>0)]
trigger1 = p2bodydist y = [-65-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor(15*(EnemyNear(var(59)),Vel Y)+(15*(15+1)/2)*fvar(21)),0-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor(15*(EnemyNear(var(59)),Vel Y)+(15*(15+1)/2)*fvar(21))]
trigger1 = !inguarddist || var(50)
trigger1 = random < ((90+128*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+400*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(var(50)||EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
value = 330

[State -1, AI A Air]
type = ChangeState
triggerall = fvar(20) <1
triggerall = var(2)<=1
triggerall = ailevel && roundstate = 2 && numenemy && !var(46) && (var(45) < 15) && pos y < -10 && (!inguarddist || var(50)) && cond(numhelper(235) && var(50), helper(235),stateno != 265 ,1)
triggerall = statetype = A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1) && (enemynear(var(59)),statetype !=L) && alive
triggerall = (var(50)||enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && ctrl
trigger1 = p2bodydist x = [-6+(vel x * 8.0),29+(vel x * 8.0)]
trigger1 = p2bodydist y = [(-54-floor(8*(enemynear(var(59)),Vel Y)+(8*(8+1)/2)*fvar(21)))+vel y * 8.0,(30-floor(8*(enemynear(var(59)),Vel Y)+(8*(8+1)/2)*fvar(21)))+vel y * 8.0]
trigger1 = random < ((315+50*(sysvar(0)!=0)+(roundno*3)+(matchno*3)+(var(45)*3)+110*(enemynear(var(59)),statetype = A)+135*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
value = 600

[State -1, AI B Air]
type = ChangeState
triggerall = fvar(20) <1
triggerall = var(2)<=1
triggerall = ailevel && roundstate = 2 && numenemy && !var(46) && (var(45) < 15) && pos y < -5 && (!inguarddist || var(50)) && cond(numhelper(235) && var(50), helper(235),stateno != 265 ,1)
triggerall = statetype = A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1) && (enemynear(var(59)),statetype !=L) && alive
triggerall = (var(50)||enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && ctrl
triggerall = p2bodydist x = [5,46]
triggerall = p2bodydist y = [-40-floor(8*(enemynear(var(59)),Vel Y)+(8*(8+1)/2)*fvar(21)),45-floor(8*(enemynear(var(59)),Vel Y)+(8*(8+1)/2)*fvar(21))]
trigger1 = random < ((299+50*(sysvar(0)=0)+(roundno*3)+(matchno*3)+(var(45)*3)+110*(enemynear(var(59)),statetype = A)+135*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
value = 605

[State -1, AI Down-B Air]
type = ChangeState
triggerall = var(2)<=1
triggerall = ailevel && roundstate = 2 && numenemy && !var(46) && (var(45) < 15) && pos y < -5 && (!inguarddist || var(50))
triggerall = statetype = A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1) && (enemynear(var(59)),statetype !=L) && alive
triggerall = (var(50)||enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && ctrl
trigger1 = cond((p2dist y = [67,90]),(p2bodydist x = [102,136]),cond((p2dist y = [91,98]),(p2bodydist x = [136,159]),(p2dist y < 67 && p2dist y > 23 && p2bodydist x = [68,85])))
trigger1 = random < ((288+99*(var(50)>0)+64*(sysvar(0)=0)+(roundno*3)+(matchno*4)+(var(45)*4)+115*(enemynear(var(59)),statetype != A)-156*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
value = 602

[State -1, AI C Air]
type = ChangeState
triggerall = fvar(20) <1 && power >= 500
triggerall = var(2)<=1
triggerall = ailevel > 2 && roundstate = 2 && numenemy && !var(46) && (var(45) < 15) && pos y < -5
triggerall = statetype = A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1) && (enemynear(var(59)),statetype !=L) && alive
triggerall = (var(50)||enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && ctrl
triggerall = p2bodydist x = [-3,65]
triggerall = p2bodydist y = [-50-floor(4*(enemynear(var(59)),Vel Y)+(4*(4+1)/2)*fvar(21)),54-floor(4*(enemynear(var(59)),Vel Y)+(4*(4+1)/2)*fvar(21))]
trigger1 = random < ((155+(roundno*3)+(matchno*4)+(var(45)*3)+55*(enemynear(var(59)),statetype = A)+135*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger1 = !inguarddist|| var(50)
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+4+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+4+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+4+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+4+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+4+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+4+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+4+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+4+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+4+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+4+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+4+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+4+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+4+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+4+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = 610

[State -1, AI SHIRUBA BARETTO!]
type = ChangeState
triggerall = ailevel > 3 && roundstate = 2 && numenemy && alive && power >= 3000 && EnemyNear(var(59)),life > 150 && !var(50)
triggerall = !var(46) && (var(45) < 12) && statetype != A  && !inguarddist
triggerall = (enemynear(var(59)),stateno!=[5200,5210])&&(enemynear(var(59)),stateno!=[120,155])&&cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime >-(12+floor((p2bodydist x / 8)))),(EnemyNear(var(59)),statetype != L))
triggerall = p2bodydist x = [-5,150+200*(enemynear(var(59)),movetype = H)]
triggerall = p2bodydist y = [-55-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor((12+floor((p2bodydist x / 8)))*(EnemyNear(var(59)),Vel Y)+((12+floor((p2bodydist x / 8)))*((12+floor((p2bodydist x / 8)))+1)/2)*fvar(21)),0-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor((12+floor((p2bodydist x / 8)))*( EnemyNear(var(59)),Vel Y)+((12+floor((p2bodydist x / 8)))*((12+floor((p2bodydist x / 8)))+1)/2)*fvar(21))]
trigger1 = (ctrl || stateno = 21 || stateno = 501)
trigger1 = random < ((85+77*(enemynear(var(59)),statetype = L)+55*(life<lifemax/2)+64*(!enemynear(var(59)),ctrl)+(roundno*6)+(matchno*4)+(var(45)*15)+666*(var(45)=11)+333*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A))*(AIlevel ** 2 / 64.0))
value = 3000

[State -1, AI ZA WARUDO! HANAMERO! TOKI WO TOMERENDA-A-A-A!]
type = ChangeState
triggerall = (enemynear(var(59)),stateno != [5200,5210]) && (enemynear(var(59)),stateno != [5100,5150]) &&  cond((enemynear(var(59)),stateno = 5120 && !var(50)),(enemynear(var(59)),animtime > -9),(enemynear(var(59)),statetype != L))
triggerall = !var(50) && power >= 1000 ;&& statetype != A
triggerall = ailevel > 3 && roundstate = 2 && numenemy && !var(46) && (var(45) < 11)
triggerall = (ctrl || stateno = 501 || stateno = 21 || stateno = 100 && time > 10) && !numhelper(305)
triggerall = p2bodydist x = [(cond(enemynear(var(59)), movetype = H,-5,20)+cond((var(50)),0,((floor((!var(50)*enemynear(var(59)),vel x)*(9)))))),325+((floor((!var(50)*enemynear(var(59)),vel x)*(9))))]
triggerall = enemynear(var(59)),pos y = [-47-(!var(50) && enemynear(var(59)), movetype = H)*floor(9*(enemynear(var(59)),Vel Y)+(9*(9+1)/2)*fvar(20)),cond((enemynear(var(59)),statetype =A && enemynear(var(59)), movetype = H),-25,0)-(!var(50) && enemynear(var(59)), movetype = H)*floor(9*(enemynear(var(59)),Vel Y)+(9*(9+1)/2)*fvar(20))]
trigger1 = random < ((125+(roundno*5)+(matchno*3)+50*(statetype != A)+(120/var(45))-50*(power = [1000,1499])+64*(enemynear(var(59)), movetype = I)+99*(power = [2000,2999])+199*(power >= powermax)+75*(life<lifemax/2)+500*((enemynear(var(59)),statetype = A && enemynear(var(59)), movetype = H)))*(AIlevel ** 2 / 64.0))
trigger1 = !inguarddist
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+9+1 < helper(161616),var(8)
trigger2 = random < ((510+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+9+1 < helper(161616),var(9)
trigger3 = random < ((520+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+9+1 < helper(161616),var(10)
trigger4 = random < ((530+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+9+1 < helper(161616),var(11)
trigger5 = random < ((550+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+9+1 < helper(161616),var(12)
trigger6 = random < ((540+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+9+1 < helper(161616),var(13)
trigger7 = random < ((570+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+9+1 < helper(161616),var(14)
trigger8 = random < ((580+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+9+1 < helper(161616),var(22)
trigger9 = random < ((506+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+9+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+9+1 < helper(161616),var(24)
trigger11 = random < ((504+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+9+1 < helper(161616),var(25)
trigger12 = random < ((590+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+9+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+9+1 < helper(161616),var(27)
trigger14 = random < ((502+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+9+1 < helper(161616),var(28)
trigger15 = random < ((501+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = 1300

[State -1, AI YOU ARE IN MY RANGE!]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive && power >= 2000 && statetype != A && frontedgebodydist > 100
triggerall = (EnemyNear(var(59)),stateno != [5200,5210]) && cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -1),(EnemyNear(var(59)),statetype != L))
triggerall = (ctrl || stateno = 21 || stateno = 501)
triggerall = inguarddist || p2bodydist x = [-40,40]
triggerall = p2bodydist y = [-40-(!var(50) && enemynear(var(59)), movetype = H)*floor(1*(enemynear(var(59)),Vel Y)+(1*(1+1)/2)*fvar(20)),cond((enemynear(var(59)),statetype =A && enemynear(var(59)), movetype = H),-25,0)-(!var(50) && enemynear(var(59)), movetype = H)*floor(1*(enemynear(var(59)),Vel Y)+(1*(1+1)/2)*fvar(20))]
triggerall = !var(50)
trigger1 = random < ((5+(var(45)*15)+100*(p2bodydist x = [-50,50])+295*(inguarddist)+64*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = 1400

[State -1, AI YOU ARE IN MY RANGE!(COUNTER PROJ)]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive && power >= 2000 && statetype != A && enemynear(var(59)),backedgebodydist > 10
triggerall = (EnemyNear(var(59)),stateno != [5200,5210]) && (EnemyNear(var(59)),statetype != L)
triggerall = (ctrl || stateno = 21 || stateno = 501)
triggerall = !var(50) && (inguarddist)
triggerall = p2bodydist y = [-40-(!var(50) && enemynear(var(59)), movetype = H)*floor(1*(enemynear(var(59)),Vel Y)+(1*(1+1)/2)*fvar(20)),cond((enemynear(var(59)),statetype =A && enemynear(var(59)), movetype = H),-25,0)-(!var(50) && enemynear(var(59)), movetype = H)*floor(1*(enemynear(var(59)),Vel Y)+(1*(1+1)/2)*fvar(20))]
trigger1 = PlayerIdExist(helper(33333333),var(3))
trigger1 = PlayerID(helper(33333333),var(3)), pos y > -60 || PlayerID(helper(33333333),var(3)), vel y > 0.0
trigger1 = PlayerID(helper(33333333),var(3)), vel x != 0.0
trigger1 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) = [0,20]
trigger1 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 2, 0), 0)
trigger1 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger1 = random < ((469+77*(ailevel >= 7)+160*(life<=lifemax/2)+(roundno*5)+(matchno*5))*(AIlevel ** 2 / 64.0))
trigger1 = ailevel > 4 && facing != enemynear(var(59)),facing && (ctrl || stateno = 21)
value = 1400

[State -1, AI KA KATTA!]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive && power >= 1000 && statetype != A
triggerall = (EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -1),(EnemyNear(var(59)),statetype != L))
triggerall = (ctrl || stateno = 21 || stateno = 501) && EnemyNear(var(59)),movetype != H && (inguarddist)
triggerall = !var(50) && p2bodydist y = [-80,5]
trigger1 = random < ((2+298*(inguarddist)+5*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = PlayerIdExist(helper(33333333),var(3)) && p2bodydist x > 40
trigger16 = PlayerID(helper(33333333),var(3)), pos y > -60 || PlayerID(helper(33333333),var(3)), vel y > 0.0
trigger16 = PlayerID(helper(33333333),var(3)), vel x != 0.0
trigger16 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) = [0,2]
trigger16 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 3, 0), 0)
trigger16 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger16 = random < ((464+64*(ailevel >= 7)+160*(life<=lifemax/2)+(roundno*5)+(matchno*5))*(AIlevel ** 2 / 64.0))
trigger16 = ailevel > 4 && facing != enemynear(var(59)),facing && (ctrl || stateno = 21)
value = 1200

[State -1, AI BURN!]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive && power >= cond(numhelper(1020),0,1000) && cond(numhelper(1020),!numhelper(1060)&&!numhelper(1040),1) && enemynear(var(59)), life > 100
triggerall = !var(46) && (var(45) < 14) && statetype != A && cond(facing = 1,cond(numhelper(1020), fvar(38)> pos x,1),cond(numhelper(1020), fvar(38)< pos x,1))
triggerall = (var(50)||EnemyNear(var(59)),stateno!=[120,155])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -cond(numhelper(1020),5,(24+floor((p2bodydist x / 8))))),(EnemyNear(var(59)),statetype != L || p2bodydist x= [125,225]))
triggerall = (ctrl || stateno = 21) && !numhelper(305) && cond(var(50),!numhelper(235)&&!numhelper(435),1)
triggerall = cond(numhelper(1020),((helper(1020),pos x-EnemyNear(var(59)),pos x)*facing = [-35,250])||var(50) && (helper(1020),stateno !=1025),(p2bodydist x = [95-60*(EnemyNear(var(59)), movetype = H && EnemyNear(var(59)),statetype !=L),(250-45*(var(50)>0))+((floor((!var(50)*enemynear(var(59)),vel x)*(24))))]))
triggerall = cond(!numhelper(1020),(p2bodydist y = [-65-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor((24+floor((p2bodydist x / 8)))*(EnemyNear(var(59)),Vel Y)+((24+floor((p2bodydist x / 8)))*((24+floor((p2bodydist x / 8)))+1)/2)*fvar(21)),0-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor((24+floor((p2bodydist x / 8)))*( EnemyNear(var(59)),Vel Y)+((24+floor((p2bodydist x / 8)))*((24+floor((p2bodydist x / 8)))+1)/2)*fvar(21))]),(p2dist y = [-35-5*(var(50)>0),0]))
trigger1 = !inguarddist || var(50)
trigger1 = random < ((55+125*(enemynear(var(59)), backedgebodydist < 11)+666*(cond(numhelper(1020),((helper(1020),pos x-EnemyNear(var(59)),pos x)*facing = [-35,250])||var(50),0))+(var(45)*12)+180*(var(50)>0)+55*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+99*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(var(50)||EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
value = 1000+1*(numhelper(1020))

[State -1, AI MUDA DA MUDA-A-A!]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive && power >= 1000 && !numhelper(305)
triggerall = !var(46) && (var(45) < 14) && statetype != A && frontedgebodydist > 40 && (EnemyNear(var(59)),Vel x >=0.0 || EnemyNear(var(59)),backedgebodydist < 11)
triggerall = (ctrl || stateno = 21) && cond(var(50)>0,(var(50)<50),1) && (!numhelper(235) || EnemyNear(var(59)),backedgebodydist < 11)
triggerall = p2bodydist x = [-2,115]
triggerall = p2bodydist y = [-85-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor(4*(EnemyNear(var(59)),Vel Y)+(4*(4+1)/2)*fvar(21)),0-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor(4*(EnemyNear(var(59)),Vel Y)+(4*(4+1)/2)*fvar(21))]
trigger1 = !inguarddist|| var(50)
trigger1 = random < ((55+(var(45)*12)+55*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+400*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(var(50)||EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+4+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+4+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+4+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+4+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+4+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+4+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+4+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+4+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+4+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+4+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+4+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+4+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+4+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+4+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = 1500

[State -1, AI NAIFU DA!]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive && power >= 1000
triggerall = !var(46) && (var(45) < 14) && statetype != A
triggerall = (var(50)||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -(20+floor((p2bodydist x / 12)))),(EnemyNear(var(59)),statetype != L))
triggerall = (ctrl || stateno = 21 || stateno = 501) && cond(var(50),!numhelper(1020)&&!numhelper(1040),1)
triggerall = p2bodydist x = [90-60*(EnemyNear(var(59)), movetype = H),300+((floor((!var(50)*enemynear(var(59)),vel x)*(20))))]
triggerall = p2bodydist y = [-50-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor((20+floor((p2bodydist x / 12)))*(EnemyNear(var(59)),Vel Y)+((20+floor((p2bodydist x / 12)))*((20+floor((p2bodydist x / 12)))+1)/2)*fvar(21)),(0-20*(EnemyNear(var(59)),statetype = A&&EnemyNear(var(59)), movetype = H))-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor((20+floor((p2bodydist x / 12)))*( EnemyNear(var(59)),Vel Y)+((20+floor((p2bodydist x / 12)))*((20+floor((p2bodydist x / 12)))+1)/2)*fvar(21))]
trigger1 = !inguarddist|| var(50)
trigger1 = random < ((20+(var(45)*12)+210*(var(50)>0)+40*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+300*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(var(50)||EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
value = 1100

[State -1, AI NAIFU DA! (AIR)]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive && power >= 1000
triggerall = !var(46) && (var(45) < 14) && statetype = A
triggerall = (var(50)||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&&(EnemyNear(var(59)),statetype != L)
triggerall = (ctrl || stateno = 21 || stateno = 501) && cond(var(50),!numhelper(1020)&&!numhelper(1040),1)
trigger1 = cond((p2dist y = [67,90]),(p2bodydist x = [102,136]),cond((p2dist y = [91,98]),(p2bodydist x = [136,159]),(p2dist y < 67 && p2dist y > 23 && p2bodydist x = [68,85])))
trigger1 = !inguarddist|| var(50)
trigger1 = random < ((90+(var(45)*12)+150*(enemynear(var(59)),statetype != A)+180*(var(50)>0)+90*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)-310*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(var(50)||EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
value = 1100

[State -1, AI Down-C]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive && power>=500
triggerall = !var(46) && (var(45) < 15) && statetype != A && cond(var(50),!numhelper(1020)&&!numhelper(1040),!numhelper(435))
triggerall = (var(50)||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -(28+floor((p2bodydist x / 25)))),(EnemyNear(var(59)),statetype != L))
triggerall = (ctrl || stateno = 21 || stateno = 501 || stateno = 230 && time>14 && (random < 0+224*(ailevel < 6 || p2bodydist x > 200 && p2movetype = H)))
triggerall = p2bodydist x = [60-25*(EnemyNear(var(59)), movetype = H),300+((floor((!var(50)*enemynear(var(59)),vel x)*(28))))]
triggerall = p2bodydist y = [-50-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor((28+floor((p2bodydist x / 25)))*(EnemyNear(var(59)),Vel Y)+((28+floor((p2bodydist x / 25)))*((28+floor((p2bodydist x / 25)))+1)/2)*fvar(21)),(0-20*(EnemyNear(var(59)),statetype = A&&EnemyNear(var(59)), movetype = H))-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor((28+floor((p2bodydist x / 25)))*( EnemyNear(var(59)),Vel Y)+((28+floor((p2bodydist x / 25)))*((28+floor((p2bodydist x / 25)))+1)/2)*fvar(21))]
triggerall = enemynear(var(59)), const(size.height) >= 45 || enemynear(var(59)), pos y < -5
trigger1 = !inguarddist|| var(50)
trigger1 = random < ((40+195*(var(50)>0)+40*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+400*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(var(50)||EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+(28+floor((p2bodydist x / 25)))+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+(28+floor((p2bodydist x / 25)))+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+(28+floor((p2bodydist x / 25)))+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+(28+floor((p2bodydist x / 25)))+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+(28+floor((p2bodydist x / 25)))+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+(28+floor((p2bodydist x / 25)))+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+(28+floor((p2bodydist x / 25)))+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+(28+floor((p2bodydist x / 25)))+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+(28+floor((p2bodydist x / 25)))+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+(28+floor((p2bodydist x / 25)))+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+(28+floor((p2bodydist x / 25)))+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+(28+floor((p2bodydist x / 25)))+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+(28+floor((p2bodydist x / 25)))+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+(28+floor((p2bodydist x / 25)))+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = 430

[State -1, AI MUDA-A!]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive && power >= 500 && !numhelper(305)
triggerall = !var(50) && (EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -8),(EnemyNear(var(59)),statetype != L))
triggerall = (ctrl || stateno = 21) && (p2bodydist x = [-249,249]) && (p2dist y = [-239,239])
triggerall = (var(50)||EnemyNear(var(59)),stateno!=[120,155])&& !var(46) && var(45) < 15 && EnemyNear(var(59)), vel y = [-7.7,7.7]
trigger1 = prevstateno != 52 && prevstateno != 710
trigger1 = random < ((20-50*(EnemyNear(var(59)),movetype = I)+100*(inguarddist && statetype !=A)+(var(45)*2)+(p2bodydist x/9)+(roundno*4)+(matchno*3))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+8 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+8 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+8 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+8 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+8 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+8 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+8 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+8 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+8 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+8 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+8 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+8 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+8 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+8 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = PlayerIdExist(helper(33333333),var(3)) && p2bodydist x > 40
trigger16 = PlayerID(helper(33333333),var(3)), pos y > -60 || PlayerID(helper(33333333),var(3)), vel y > 0.0
trigger16 = PlayerID(helper(33333333),var(3)), vel x != 0.0
trigger16 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) = [8,14]
trigger16 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 4, 0), 0)
trigger16 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger16 = random < ((472+64*(ailevel >= 7 && enemynear(var(59)),ctrl = 0)+160*(life<=lifemax/2)+(roundno*5)+(matchno*5))*(AIlevel ** 2 / 64.0))
trigger16 = ailevel > 4 && facing != enemynear(var(59)),facing && (ctrl || stateno = 21)
value = 710

[State -1, AI Walk]
type = ChangeState
triggerall = AIlevel
triggerall = NumEnemy && Anim!=5 && StateType != A
triggerall = Roundstate = 2
triggerall = StateNo != 40
trigger1 = Ctrl || StateNo = 20
trigger1 = P2Bodydist x > 38
trigger1 = Random < ((120+100*(var(50)>0)+900*(StateNo = 20 || StateNo = 40)+330*((enemynear(var(59)), statetype = A && !var(46) && (var(45) < 15) && enemynear(var(59)),movetype = H))) * (AIlevel ** 2 / 64.0))
trigger1 = var(14) := -1
trigger2 = Ctrl && StateType != A
trigger2 = P2Bodydist x < 100 && P2StateType != A && P2StateNo = 5120
trigger2 = var(14) := -3
trigger3 = StateNo = 20
value = 21

[State -1, AI Dash Forward]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive && (stateno != [100,110]) && (ctrl || stateno = 501 || StateNo = 21) && frontedgebodydist > 80 && statetype != A && enemynear(var(59)),statetype != L 
trigger1 = (p2bodydist x >= 140-52*(var(50)>0||(enemynear(var(59)),movetype = H && (enemynear(var(59)),stateno != [5200,5210]) && enemynear(var(59)),stateno != [120,155]))) && (var(50)||!inguarddist && enemynear(var(59)),movetype != A)
trigger1 = random < ((50+223*(prevstateno = [1401,1402])+550*(var(50)>0)+(roundno*4)+(matchno*2)+15*(p2bodydist x > 250)+7*(life<lifemax/2)+300*((enemynear(var(59)), statetype = A && !var(46) && (var(45) < 15) && p2bodydist x >= 95 && enemynear(var(59)),movetype = H)))*(AIlevel ** 2 / 64.0))
trigger2 = (p2bodydist x = [60,200]) && statetype != A && enemynear(var(59)),movetype = A && (enemynear(var(59)),statetype = A || enemynear(var(59)), pos y < -50) && !var(50) && enemynear(var(59)), movetype != H && !var(50)
trigger2 = random < ((331+(roundno*4)+(matchno*2)+55*(life<lifemax/2)+55*(life<lifemax/3))*(AIlevel ** 2 / 64.0)) && facing != enemynear(var(59)),facing && (prevstateno != [100,110])
value = 100

[State -1, AI Guard]
type = ChangeState
triggerall = !(enemynear(var(59)),hitdefattr = SCA,AT,ST,NT) && inguarddist && !var(50)
triggerall = ailevel > 1 && roundstate = 2 && numenemy && alive
triggerall = (ctrl || StateNo = 21 || stateno = 501 || (Anim = 5120 && AnimTime >= -1)) && (stateno != [120, 155])
trigger1 = ((cond(((enemynear(var(59)),stateno = [200,999]) && enemynear(var(59)),movetype = A), 456, cond((enemynear(var(59)),stateno=[1000,3000]), 767, 902))+(roundno*4)+(matchno*2)+50*(life<lifemax<2)+60*(life<lifemax/3)+64*(life<lifemax/4)-265*(ailevel < 5)+55*(ailevel>6)+666*(prevstateno = [5120,5299])) * (AIlevel ** 2 / 64.0))
trigger1 = enemynear(var(59)), movetype != I  && enemynear(var(59)), movetype != H
trigger1 = !(p2bodydist x < 200 && statetype != A && enemynear(var(59)),movetype = A && (enemynear(var(59)),statetype = A || enemynear(var(59)), pos y < -50))
value = 120

[State -1, AI Dash Back]
type = ChangeState
triggerall = ailevel && statetype !=A && roundstate = 2 && numenemy && alive && (ctrl || StateNo = 21) && !(p2bodydist x < 200 && statetype != A && enemynear(var(59)),movetype = A && (enemynear(var(59)),statetype = A || enemynear(var(59)), pos y < -50))
trigger1 = enemynear(var(59)),movetype = A && !var(50) && backedgebodydist > 85 && p2bodydist x = [22,100]
trigger1 = random < ((77+(roundno*4)+(matchno*2)+357*(enemynear(var(59)),movetype = A && !var(50))+500*(!var(50)&&enemynear(var(59)),hitdefattr = SCA,AT))*(AIlevel ** 2 / 64.0))
trigger2 = (enemynear(var(59)), backedgebodydist < 10 || frontedgebodydist < 30) && p2bodydist x < 100 && enemynear(var(59)),statetype = L && enemynear(var(59)), time < 5 && enemynear(var(59)), stateno = [5110,5120]
trigger2 = random < ((50+50*(power < powermax/3)+(roundno*2)+(matchno*2)+55*(enemynear(var(59)),life < life))*(AIlevel ** 2 / 64.0))
value = 110

[State -1, AI Air Dash Forward]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive && (ctrl) && frontedgebodydist > 70 && statetype = A && enemynear(var(59)), backedgebodydist > 20
trigger1 = ((p2bodydist x = [140,199])||(!enemynear(var(59)),ctrl && enemynear(var(59)),statetype !=A && (p2bodydist x = [60,99]) && p2dist y = [65,100])) && (!inguarddist && enemynear(var(59)),movetype != A || var(50)|| p2dist y > 64) && enemynear(var(59)),statetype != L
trigger1 = random < ((64+350*(!enemynear(var(59)),ctrl && enemynear(var(59)),statetype !=A && (p2bodydist x = [60,99]) && p2dist y = [65,100])+(roundno*4)+(matchno*2)+195*((enemynear(var(59)), statetype = A && (p2dist y = [-80,50]) && !var(46) && (var(45) < 15) && enemynear(var(59)),movetype = H)))*(AIlevel ** 2 / 64.0))
value = 100

[State -1, AI Air Dash Back]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive && (ctrl) && statetype = A && backedgebodydist > 99&& !var(50)
trigger1 = (p2bodydist x = [25,100]) && (p2dist y = [-59,60])&& (((inguarddist || enemynear(var(59)),movetype = A) && p2dist y = [-50,50]) || enemynear(var(59)),statetype != L)
trigger1 = random < ((83+(roundno*4)+(matchno*2)+325*(!var(50)&&inguarddist))*(AIlevel ** 2 / 64.0))
value = 105

[State -1, AI Power Charge]
type = ChangeState
triggerall = (!inguarddist && enemynear(var(59)),movetype != A) && !var(50)
triggerall = power < const(data.power) && ailevel && roundstate = 2 && numenemy && alive && statetype !=A
trigger1 = ctrl || StateNo = 21
trigger1 = p2bodydist x >= 100
trigger1 = random < ((cond(Power<(PowerMax/3.0),55,45)+(roundno*4)+(matchno*3)+200*(enemynear(var(59)),movetype = I && enemynear(var(59)), vel x = 0.0)+64*((enemynear(var(59)),stateno = [5100,5110]) && p2bodydist x > 100)) *(AIlevel ** 2 / 64.0))
value = 500

[State -1, AI Jump]
type = ChangeState
triggerall = AILevel && numenemy && alive && roundstate = 2 
triggerall = !(StateNo = 40 || StateNo = 45) && (enemynear(var(59)), statetype != L)
triggerall = !(StateNo = 52 || PrevStateNo = 52)
triggerall = statetype != A && (ctrl || StateNo = 21||time > 2 && stateno = 100)
trigger1 = enemynear(var(59)),statetype = A && (p2bodydist x = [85,160]) && (enemynear(var(59)),vel y = 0.0 || p2dist y = [-130,-80])
trigger1 = random < ((2+52*(ailevel < 6))*(AIlevel ** 2 / 64.0))
trigger2 = var(50)>0
trigger2 = enemynear(var(59)),statetype = A
trigger2 = random < ((433)*(AILevel ** 2 / 64.0))
trigger2 = (p2bodydist x = [-25,60]) &&  enemynear(var(59)), pos y < -40
value = 40

[State -1, AI Super Jump]
type = ChangeState
triggerall = AILevel && numenemy && alive && roundstate = 2 
triggerall = !(StateNo = 40 || StateNo = 45) && (enemynear(var(59)), statetype != L)
triggerall = !(StateNo = 52 || PrevStateNo = 52)
triggerall = statetype != A && (ctrl || StateNo = 21) && p2bodydist x > 30
trigger1 = enemynear(var(59)),statetype = A && (p2bodydist x = [85,200]) && (enemynear(var(59)),vel y = 0.0 || p2dist y = [-200,0-90*(!inguarddist)])
trigger1 = random < (((10+random%30)+25*(ailevel < 6))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+6 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+6 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+6 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+6 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+6 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+6 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+6 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+6 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+6 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+6 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+6 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+6 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+6 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = 80

[State -1, AI Down-A]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive && numhelper(235) < 6
triggerall = !var(46) && (var(45) < 15) && statetype != A
triggerall = (var(50)||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -(20+floor((p2bodydist x / 12)))),(EnemyNear(var(59)),statetype != L))
triggerall = (ctrl || stateno = 21 || stateno = 501) && cond(var(50),!numhelper(1020)&&!numhelper(1040),1)
triggerall = p2bodydist x = [60-33*(EnemyNear(var(59)), movetype = H),300+((floor((!var(50)*enemynear(var(59)),vel x)*(20))))]
triggerall = p2bodydist y = [-50-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor((20+floor((p2bodydist x / 12)))*(EnemyNear(var(59)),Vel Y)+((20+floor((p2bodydist x / 12)))*((20+floor((p2bodydist x / 12)))+1)/2)*fvar(21)),(0-18*(EnemyNear(var(59)), statetype = A))-(!var(50)&&EnemyNear(var(59)), movetype = H)*floor((20+floor((p2bodydist x / 12)))*( EnemyNear(var(59)),Vel Y)+((20+floor((p2bodydist x / 12)))*((20+floor((p2bodydist x / 12)))+1)/2)*fvar(21))]
trigger1 = !inguarddist|| var(50)
trigger1 = random < ((32+222*(var(50)>0)+105*(var(50)>0 && numhelper(235) = 3)+75*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+400*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(var(50)||EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+(20+floor((p2bodydist x / 12)))+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+(20+floor((p2bodydist x / 12)))+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+(20+floor((p2bodydist x / 12)))+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+(20+floor((p2bodydist x / 12)))+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+(20+floor((p2bodydist x / 12)))+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+(20+floor((p2bodydist x / 12)))+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+(20+floor((p2bodydist x / 12)))+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+(20+floor((p2bodydist x / 12)))+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+(20+floor((p2bodydist x / 12)))+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+(20+floor((p2bodydist x / 12)))+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+(20+floor((p2bodydist x / 12)))+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+(20+floor((p2bodydist x / 12)))+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+(20+floor((p2bodydist x / 12)))+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+(20+floor((p2bodydist x / 12)))+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = PlayerIdExist(helper(33333333),var(3)) && (ctrl || stateno = 21) && p2bodydist x > 90
trigger16 = PlayerID(helper(33333333),var(3)), pos y > -60 && !var(50)
trigger16 = PlayerID(helper(33333333),var(3)), vel x != 0.0
trigger16 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 1, 0), 0)
trigger16 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger16 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) >= 20
trigger16 = random < ((250+65*(life<=lifemax/2)+(roundno*5)+(matchno*5))*(AILevel ** 2 / 64.0)) && !var(50)
value = 230

[State -1, AI POSE ON HIM!]
type = ChangeState
triggerall = fvar(20) <1 && alive && !inguarddist && random < 200+325*(enemynear(var(59)),life < 100 && roundstate = 2) && frontedgebodydist > 89
triggerall = ailevel > 3 && (roundstate = 2||win) && (enemynear(var(59)),teammode = single || win)
Triggerall = statetype != A && prevstateno != 560 && numhelper(235)<9 && !numhelper(341)
trigger1 = ctrl || stateno = 21
trigger1 = enemynear(var(59)),life < 100||var(45)>=15 && p2dist x > 150||(p2bodydist x >= (100)+(enemynear(var(59)), vel x * 12)||win) && ((enemynear(var(59)),stateno = 5101 && enemynear(var(59)),time < 4||enemynear(var(59)),stateno = 5150 && time < 5||enemynear(var(59)),statetype = L&&enemynear(var(59)), stateno < 5120 && enemynear(var(59)), time < 4))
trigger1 = random < ((155+99*(enemynear(var(59)),statetype = L)+205*(enemynear(var(59)),life < 100 && roundstate = 2)+75*(roundstate > 2)+77*(win)+177*(Life>enemynear(var(59)),life))*(AILevel ** 2 / 64.0))
value = 560