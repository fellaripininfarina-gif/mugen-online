[command]
name = "su"
command = ~D,U
time = 15
[command]
name = "skill_1"
command = ~D, DF, F, a
time = 50
[command]
name = "skill_2"
command = ~D, DB, B, a
time = 50
[command]
name = "skill_3"
command = ~D, DF, F, b
time = 50
[command]
name = "skill_4"
command = ~D, DB, B, b
time = 50
[command]
name = "skill_5"
command = ~D, DF, F, c
time = 50
[command]
name = "skill_6"
command = ~D, DB, B, c
time = 50
[command]
name = "ultimate"
command = ~D, DF, F, D, DF, F, a+b
time = 160
[command]
name = "ff"
command = F, F
time = 50
[command]
name = "bb"
command = B, B
time = 50
[command]
name = "hold_any"
command = /a
time = 1
[command]
name = "hold_any"
command = /b
time = 1
[command]
name = "hold_any"
command = /c
time = 1
[command]
name = "hold_any"
command = /x
time = 1
[command]
name = "hold_any"
command = /y
time = 1
[command]
name = "hold_any"
command = /z
time = 1
[command]
name = "superdash"
command = /$F, s
time = 1
[command]
name = "recovery"
command = x+y
time = 1
[command]
name = "recovery"
command = y+z
time = 1
[command]
name = "recovery"
command = x+z
time = 1
[command]
name = "A+B"
command = a+b
time = 1
[command]
name = "recovery"
command = b+c
time = 1
[command]
name = "recovery"
command = a+c
time = 1
[command]
name = "back_x"
command = /$B, x
time = 1
[command]
name = "back_y"
command = /$B, y
time = 1
[command]
name = "back_z"
command = /$B, z
time = 1
[Command]
name = "btn_d"
command = d
time = 1
[command]
name = "down_x"
command = /$D, x
time = 1
[command]
name = "down_y"
command = /$D, y
time = 1
[command]
name = "down_z"
command = /$D, z
time = 1
[command]
name = "fwd_x"
command = /$F, x
time = 1
[command]
name = "fwd_y"
command = /$F, y
time = 1
[command]
name = "fwd_z"
command = /$F, z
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
[command]
name = "back_a"
command = /$B, a
time = 1
[command]
name = "back_b"
command = /$B, b
time = 1
[command]
name = "back_c"
command = /$B, c
time = 1
[command]
name = "down_a"
command = /$D, a
time = 1
[command]
name = "down_b"
command = /$D, b
time = 1
[command]
name = "down_c"
command = /$D, c
time = 1
[command]
name = "fwd_a"
command = /$F, a
time = 1
[command]
name = "fwd_b"
command = /$F, b
time = 1
[command]
name = "fwd_c"
command = /$F, c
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
name = "a"
command = a
time = 1
[command]
name = "b"
command = b
time = 1
[command]
name = "c"
command = c
time = 1
[command]
name = "x"
command = x
time = 1
[command]
name = "y"
command = y
time = 1
[command]
name = "z"
command = z
time = 1
[command]
name = "s"
command = s
time = 1
[command]
name = "fwd"
command = $F
time = 1
[command]
name = "downfwd"
command = $DF
time = 1
[command]
name = "down"
command = $D
time = 1
[command]
name = "downback"
command = $DB
time = 1
[command]
name = "back"
command = $B
time = 1
[command]
name = "upback"
command = $UB
time = 1
[command]
name = "up"
command = $U
time = 1
[command]
name = "upfwd"
command = $UF
time = 1
[command]
name = "hold_x"
command = /x
time = 1
[command]
name = "hold_y"
command = /y
time = 1
[command]
name = "hold_z"
command = /z
time = 1
[command]
name = "hold_a"
command = /a
time = 1
[command]
name = "hold_b"
command = /b
time = 1
[command]
name = "hold_c"
command = /c
time = 1
[command]
name = "hold_s"
command = /s
time = 1
[command]
name = "holdfwd"
command = /$F
time = 1
[command]
name = "holddownfwd"
command = /$DF
time = 1
[command]
name = "holddown"
command = /$D
time = 1
[command]
name = "holddownback"
command = /$DB
time = 1
[command]
name = "holdback"
command = /$B
time = 1
[command]
name = "holdupback"
command = /$UB
time = 1
[command]
name = "holdup"
command = /$U
time = 1
[command]
name = "holdupfwd"
command = /$UF
time = 1

[statedef -1]

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "ultimate"
triggerall = power >= 3000
trigger1 = ctrl
value = ifelse(var(2) = 1,3100,ifelse(var(2) = 2,3200,3000))

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 0
triggerall = command = "A+B"
triggerall = power >= 1000
trigger1 = ctrl
value = 700

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 0
triggerall = command = "skill_1"
triggerall = power >= 1000
trigger1 = ctrl
value = 1400

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 1
triggerall = command = "skill_1"
triggerall = power >= 1000
trigger1 = ctrl
value = 1700

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 2
triggerall = command = "skill_1"
triggerall = power >= 1000
trigger1 = ctrl
value = ifelse(statetype = A,12500,11800)

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 0
triggerall = command = "skill_2"
triggerall = power >= 1000
trigger1 = ctrl
value = 1100

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 1
triggerall = command = "skill_2"
triggerall = power >= 1000
trigger1 = ctrl
value = 1800

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 2
triggerall = command = "skill_2"
triggerall = power >= 1000
trigger1 = ctrl
value = ifelse(statetype = A,12400,11900)

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 0
triggerall = command = "skill_3"
triggerall = power >= 1000
trigger1 = ctrl
value = ifelse(numhelper(1550),1501,1500)

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 1
triggerall = command = "skill_3"
triggerall = power >= 1000
trigger1 = ctrl
value = 1900

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 2
triggerall = command = "skill_3"
triggerall = power >= 1000
trigger1 = ctrl
value = 12000

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 0
triggerall = command = "skill_4"
triggerall = power >= 1000
trigger1 = ctrl
value = 1300

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 1 && numhelper(2500) = 0
triggerall = command = "skill_4"
triggerall = power >= 1000
trigger1 = ctrl
value = 2500

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 2
triggerall = command = "skill_4"
triggerall = power >= 1000
trigger1 = ctrl
value = 12100

[State 0]
type = ChangeState
Triggerall = roundstate = 2 && var(2) = 0
triggerall = ailevel = 0
triggerall = command = "skill_5"
triggerall = power >= 1000
trigger1 = ctrl
value = ifelse(statetype = A,1003,1000)

[State 0]
type = ChangeState
Triggerall = roundstate = 2 && var(2) = 1
triggerall = ailevel = 0
triggerall = command = "skill_5"
triggerall = power >= 1000
trigger1 = ctrl
value = ifelse(statetype = A,2600,1600)

[State 0]
type = ChangeState
Triggerall = roundstate = 2 && var(2) = 2
triggerall = ailevel = 0
triggerall = command = "skill_5"
triggerall = power >= 1000
trigger1 = ctrl
value = 12200

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 0
triggerall = command = "skill_6"
triggerall = power >= 1000
trigger1 = ctrl
value = 1200

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 1
triggerall = command = "skill_6"
triggerall = power >= 1000
trigger1 = ctrl
value = 2600

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 2
triggerall = command = "skill_6"
triggerall = power >= 1000
trigger1 = ctrl
value = 12300

[State 0]
type = ChangeState
triggerall = var(2) = 0
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "a" && Command = "holddown"
triggerall = statetype != A
trigger1 =  ctrl
value = 370

[State 0]
type = ChangeState
triggerall = var(2) >= 1
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "a" && Command = "holddown"
triggerall = statetype != A
trigger1 =  ctrl
value = ifelse(var(2) = 1,2250,11250)

[State 0]
type = ChangeState
triggerall = var(2) = 2
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "a" && Command = "holddown"
triggerall = statetype = A
trigger1 =  ctrl
value = 11605

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 0
triggerall = command = "a"
trigger1 =  ctrl
value = ifelse(statetype = A,601,200)+var(11)

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 1
triggerall = command = "a"
trigger1 =  ctrl
value = ifelse(statetype = A,2300,2200)

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0 && var(2) = 2
triggerall = command = "a"
trigger1 =  ctrl
value = ifelse(statetype = A,600,200)+var(11)

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "b" && Command = "holddown"
triggerall = var(2) != 2
trigger1 =  ctrl
value = 380

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "b" && Command = "holddown"
triggerall = var(2) = 2 && statetype != A
trigger1 =  ctrl
value = 11350

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "b" && Command = "holddown"
triggerall = var(2) = 2 && statetype = A
trigger1 =  ctrl
value = 11615

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "b"
triggerall = var(2) != 1
trigger1 = ctrl
value = ifelse(statetype = A,610,210)+var(11)

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "b"
triggerall = var(2) = 1
trigger1 = ctrl
value = ifelse(statetype = A,2310,2210)

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "holddown" && command = "c"
triggerall = statetype != A
triggerall = var(2) != 1
trigger1 =  ctrl
value = ifelse(var(2) = 2,11450,350)

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "holddown" && command = "c"
triggerall = statetype = A && var(2) = 2 && power >= 250
trigger1 =  ctrl
value = 11625

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "c"
trigger1 =  ctrl
value = ifelse(statetype = A,ifelse(var(2) = 2,11220,620),ifelse(var(2) = 2,11220,400))

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "holddown" && command = "y"
triggerall = var(2) < 2 && power >= 1500
trigger1 =  ctrl
value = ifelse(var(2) = 0,510,501)

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "holddown" && command = "z"
triggerall = var(2) = 0 && power >= 1500
trigger1 =  ctrl
value = 501

;===========================================AI==========================================================

[State -1, AI Ultimate]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive && (enemynear(var(59)),stateno != [370,371]) && (enemynear(var(59)),stateno != [7255,7256]) && enemynear(var(59)),stateno != 1690
triggerall = !var(46) && (var(45) < 12) && statetype != A &&  power >= 3000 && enemynear(var(59)), life > 100 && enemynear(var(59)),stateno != [7005,7006]
triggerall = (ctrl || stateno = 115 || stateno = 22)&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -(5+floor((p2bodydist x / 40)))),(EnemyNear(var(59)),statetype != L))
triggerall = p2bodydist x = [-5,250+(enemynear(var(59)),vel x * 5)]
triggerall = p2bodydist y = [-40-(EnemyNear(var(59)), movetype = H)*floor((5+floor((p2bodydist x / 40)))*(EnemyNear(var(59)),Vel Y)+((5+floor((p2bodydist x / 40)))*((5+floor((p2bodydist x / 40)))+1)/2)*fvar(20)),(0-10*(EnemyNear(var(59)),statetype = A))-(EnemyNear(var(59)), movetype = H)*floor((5+floor((p2bodydist x / 40)))*(EnemyNear(var(59)),Vel Y)+((5+floor((p2bodydist x / 40)))*((5+floor((p2bodydist x / 40)))+1)/2)*fvar(20))]
trigger1 = !inguarddist
trigger1 = random < ((122+120*(enemynear(var(59)),stateno=[120,155])+66*(life<lifemax/2)+64*(!enemynear(var(59)),ctrl)+(roundno*7)+(matchno*6)+(var(45)*25)+666*(var(45)=11)+410*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+(5+floor((p2bodydist x / 40)))+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+(5+floor((p2bodydist x / 40)))+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+(5+floor((p2bodydist x / 40)))+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+(5+floor((p2bodydist x / 40)))+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+(5+floor((p2bodydist x / 40)))+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+(5+floor((p2bodydist x / 40)))+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+(5+floor((p2bodydist x / 40)))+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+(5+floor((p2bodydist x / 40)))+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+(5+floor((p2bodydist x / 40)))+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+(5+floor((p2bodydist x / 40)))+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+(5+floor((p2bodydist x / 40)))+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+(5+floor((p2bodydist x / 40)))+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+(5+floor((p2bodydist x / 40)))+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+(5+floor((p2bodydist x / 40)))+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = ifelse(var(2) = 0,3000,ifelse(var(2) = 1,3100,3200))

[State -1, AI Blue!]
type = ChangeState
triggerall = var(2) = 0 && life <= 600
Triggerall = power >= 1000 && ailevel > 0 && roundstate = 2 && numenemy && !inguarddist
triggerall = statetype != A && (ctrl || stateno = 116 || StateNo = 22)
triggerall = (p2bodydist x >= -100 || enemynear(var(59)),stateno < 5120 && enemynear(var(59)), statetype = L || (enemynear(var(59)), stateno = [7255,7256]) || (enemynear(var(59)),stateno = [370,371]) || (enemynear(var(59)), stateno = [1690,1691]) || enemynear(var(59)),stateno = [7005,7006])
trigger1 = random < ((101+777*((stateno = 116 || prevstateno = 116) && ailevel > 6 && var(29)>0 && power>=1000)+(roundno*10)+(matchno*7)+50*(ailevel > 7)+15*(teammode = simul)+99*(enemynear(var(59)), life >= life)+99*(life <= lifemax/3))*(AIlevel ** 2 / 64.0))
value = 510

[State -1, AI Mui!]
type = ChangeState
triggerall = var(2) = 1 && life <= 600 && !numhelper(2500)
Triggerall = power >= 1000 && ailevel > 0 && roundstate = 2 && numenemy && !inguarddist
triggerall = statetype != A && (ctrl || stateno = 116 || StateNo = 22)
triggerall = (p2bodydist x >= -100 || enemynear(var(59)),stateno < 5120 && enemynear(var(59)), statetype = L || (enemynear(var(59)), stateno = [7255,7256]) || (enemynear(var(59)),stateno = [370,371]) || (enemynear(var(59)), stateno = [1690,1691]) || enemynear(var(59)),stateno = [7005,7006])
trigger1 = random < ((101+777*((stateno = 116 || prevstateno = 116) && ailevel > 6 && var(29)>0 && power>=1000)+(roundno*10)+(matchno*7)+50*(ailevel > 7)+15*(teammode = simul)+99*(enemynear(var(59)), life >= life)+99*(life <= lifemax/3))*(AIlevel ** 2 / 64.0))
value = 501

[State -1, AI Kaioken!]
type = ChangeState
triggerall = var(2) = 1
Triggerall = !numhelper(2500) && power >= 1000 && ailevel > 4 && roundstate = 2 && numenemy && !inguarddist
triggerall = statetype != A && (ctrl || stateno = 116 || StateNo = 22)
triggerall = (p2bodydist x >= -100 || enemynear(var(59)),stateno < 5120 && enemynear(var(59)), statetype = L || (enemynear(var(59)), stateno = [7255,7256]) || (enemynear(var(59)),stateno = [370,371]) || (enemynear(var(59)), stateno = [1690,1691]) || enemynear(var(59)),stateno = [7005,7006])
trigger1 = random < ((101+777*((stateno = 116 || prevstateno = 116) && ailevel > 6 && var(29)>0 && power>=1000)+(roundno*10)+(matchno*7)+50*(ailevel > 7)+15*(teammode = simul)+99*(enemynear(var(59)), life >= life)+99*(life <= lifemax/3))*(AIlevel ** 2 / 64.0))
value = 2500

[State -1, AI Instant Kamehameha]
type=ChangeState
triggerall = var(2) = 1
triggerall = ailevel > 2 && roundstate = 2 && numenemy && alive && power >= 2000 && EnemyNear(var(59)),backedgebodydist > 20
triggerall = !var(46) && (var(45) < 13) && statetype != A && (enemynear(var(59)),stateno != [7005,7006]) && (enemynear(var(59)),stateno != [1690,1691]) && (enemynear(var(59)),stateno != [370,371]) && enemynear(var(59)),stateno != [7255,7256]
triggerall = (ctrl || stateno = 116 || stateno = 22) &&(enemynear(var(59)),stateno!=[5200,5210])&&(enemynear(var(59)),stateno!=[120,155])&&cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime >-2),(EnemyNear(var(59)),statetype != L))
triggerall = (p2bodydist x = [100-75*(enemynear(var(59)),backedgebodydist > 40),floor(350+(enemynear(var(59)),vel x * 3))])
triggerall = (p2bodydist y = [-39-(EnemyNear(var(59)), movetype = H)*floor(3*(EnemyNear(var(59)),Vel Y)+(3*(3+1)/2)*fvar(20)),(0-10*(EnemyNear(var(59)),statetype = A))-(EnemyNear(var(59)), movetype = H)*floor(3*(EnemyNear(var(59)),Vel Y)+(3*(3+1)/2)*fvar(20))])
trigger1 = !inguarddist
trigger1 = random < ((49-150*(power>=1500 &&life<lifemax/2)+55*(numhelper(405)>0)+23*(life<lifemax/2)+55*(!enemynear(var(59)),ctrl)+(roundno*6)+(matchno*4)+(var(45)*25)+666*(var(45)=12)+256*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+3+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+3+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+3+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+3+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+3+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+3+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+3+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+3+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+3+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+3+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+3+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+3+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+3+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+3+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value=2600

[State -1, AI Kamehameha]
type=ChangeState
triggerall = ailevel > 2 && roundstate = 2 && numenemy && alive && power >= 1500 && !inguarddist
triggerall = !var(46) && (var(45) < 14) && statetype != A && (enemynear(var(59)),stateno != [7005,7006]) && (enemynear(var(59)),stateno != 1691) && (enemynear(var(59)),stateno != [370,371]) && enemynear(var(59)),stateno != [7255,7256]
triggerall = (ctrl || stateno = 116 || stateno = 22) &&(enemynear(var(59)),stateno!=[5200,5210])&&(enemynear(var(59)),stateno!=[120,155])
triggerall = (p2bodydist x = [25+75*(enemynear(var(59)),movetype != h),floor(350+(enemynear(var(59)),vel x * 11))])
triggerall = (p2bodydist y = [-38-(EnemyNear(var(59)), movetype = H)*floor(12*(EnemyNear(var(59)),Vel Y)+(12*(12+1)/2)*fvar(20)),(0-15*(EnemyNear(var(59)),statetype = A))-(EnemyNear(var(59)), movetype = H)*floor(12*(EnemyNear(var(59)),Vel Y)+(12*(12+1)/2)*fvar(20))])
trigger1 = random < ((39-150*(power>=1000 && life<lifemax/2)+27*(numhelper(405)>0)+10*(life<lifemax/2)+22*(!enemynear(var(59)),ctrl)+(roundno*6)+(matchno*4)+(var(45)*25)+666*(var(45)=13)+222*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A))*(AIlevel ** 2 / 64.0))
value=ifelse(var(2) = 0,1000,ifelse(var(2) = 1,1600,11200))

[State -1, AI Meteor Crash Combo]
type=ChangeState
triggerall = var(2) = 1
triggerall = ailevel && cond(statetype = a,frontedgebodydist > 35,1) && (enemynear(var(59)),stateno!=[120,155]) && roundstate = 2 && numenemy && alive && (enemynear(var(59)),stateno != [370,371]) && (enemynear(var(59)),stateno != [7255,7256]) && enemynear(var(59)),stateno != [1690,1691]
triggerall = !var(46) && (var(45) < 14) && power >= 1000 && enemynear(var(59)),stateno != [7005,7006]
triggerall = (ctrl || stateno = 116 || stateno = 22 || ((stateno = 2203 || stateno = 2214 && ailevel < 7 || stateno = 615) && movehit = [1,4]))&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -(8+floor((p2bodydist x / 15)))),(EnemyNear(var(59)),statetype != L))
triggerall = ((stateno = 321 || stateno = 220 && ailevel < 7 || stateno = 615) && movehit = [1,4])||p2bodydist x = [(0+35*(EnemyNear(var(59)),statetype = a)+55*(EnemyNear(var(59)), movetype != H)),120+(enemynear(var(59)),vel x * 8)]
triggerall = p2dist y = [-33-(EnemyNear(var(59)), movetype = H)*floor((8+floor((p2bodydist x / 15)))*(EnemyNear(var(59)),Vel Y)+((8+floor((p2bodydist x / 15)))*((8+floor((p2bodydist x / 15)))+1)/2)*fvar(20)),0-(EnemyNear(var(59)), movetype = H)*floor((8+floor((p2bodydist x / 15)))*(EnemyNear(var(59)),Vel Y)+((8+floor((p2bodydist x / 15)))*((8+floor((p2bodydist x / 15)))+1)/2)*fvar(20))]
trigger1 = !inguarddist
trigger1 = random < ((5-155*(power>=1000 &&life<lifemax/2)+180*(movehit && (stateno = 2203||stateno=2214||stateno = 615))+10*(life<lifemax/2)+30*(!enemynear(var(59)),ctrl)+(roundno*6)+(matchno*4)+(var(45)*25)+666*(var(45)=13)+200*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A))*(AIlevel ** 2 / 64.0))
value = 1700

[State -1, AI Meteor Crash Combo]
type=ChangeState
triggerall = var(2) = 2
triggerall = ailevel && cond(statetype = a,frontedgebodydist > 35,1) && (enemynear(var(59)),stateno!=[120,155]) && roundstate = 2 && numenemy && alive && (enemynear(var(59)),stateno != [370,371]) && (enemynear(var(59)),stateno != [7255,7256]) && enemynear(var(59)),stateno != [1690,1691]
triggerall = !var(46) && (var(45) < 14) && power >= 1000 && enemynear(var(59)),stateno != [7005,7006]
triggerall = (ctrl || stateno = 116 || stateno = 22 || ((stateno = 2203 || stateno = 2214 && ailevel < 7 || stateno = 615) && movehit = [1,4]))&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -(8+floor((p2bodydist x / 15)))),(EnemyNear(var(59)),statetype != L))
triggerall = ((stateno = 321 || stateno = 220 && ailevel < 7 || stateno = 615) && movehit = [1,4])||p2bodydist x = [(0+35*(EnemyNear(var(59)),statetype = a)+55*(EnemyNear(var(59)), movetype != H)),120+(enemynear(var(59)),vel x * 8)]
triggerall = p2dist y = [-33-(EnemyNear(var(59)), movetype = H)*floor((8+floor((p2bodydist x / 15)))*(EnemyNear(var(59)),Vel Y)+((8+floor((p2bodydist x / 15)))*((8+floor((p2bodydist x / 15)))+1)/2)*fvar(20)),0-(EnemyNear(var(59)), movetype = H)*floor((8+floor((p2bodydist x / 15)))*(EnemyNear(var(59)),Vel Y)+((8+floor((p2bodydist x / 15)))*((8+floor((p2bodydist x / 15)))+1)/2)*fvar(20))]
trigger1 = !inguarddist
trigger1 = random < ((5-155*(power>=1000 &&life<lifemax/2)+180*(movehit && (stateno = 11204||stateno=11213||stateno = 11220))+10*(life<lifemax/2)+30*(!enemynear(var(59)),ctrl)+(roundno*6)+(matchno*4)+(var(45)*25)+666*(var(45)=13)+200*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A))*(AIlevel ** 2 / 64.0))
value = ifelse(random%100 <= 50,11800,12100)

[State -1, AI Meteor Crash Combo]
type=ChangeState
triggerall = var(2) = 2
triggerall = ailevel && cond(statetype = a,frontedgebodydist > 35,1) && (enemynear(var(59)),stateno!=[120,155]) && roundstate = 2 && numenemy && alive && (enemynear(var(59)),stateno != [370,371]) && (enemynear(var(59)),stateno != [7255,7256]) && enemynear(var(59)),stateno != [1690,1691]
triggerall = !var(46) && (var(45) < 14) && power >= 1000 && enemynear(var(59)),stateno != [7005,7006]
triggerall = (ctrl || stateno = 116 || stateno = 22 || ((stateno = 2203 || stateno = 2214 && ailevel < 7 || stateno = 615) && movehit = [1,4]))&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -(8+floor((p2bodydist x / 15)))),(EnemyNear(var(59)),statetype != L))
triggerall = ((stateno = 321 || stateno = 220 && ailevel < 7 || stateno = 615) && movehit = [1,4])||p2bodydist x = [(0+35*(EnemyNear(var(59)),statetype = a)+55*(EnemyNear(var(59)), movetype != H)),120+(enemynear(var(59)),vel x * 8)]
triggerall = p2dist y = [-33-(EnemyNear(var(59)), movetype = H)*floor((8+floor((p2bodydist x / 15)))*(EnemyNear(var(59)),Vel Y)+((8+floor((p2bodydist x / 15)))*((8+floor((p2bodydist x / 15)))+1)/2)*fvar(20)),0-(EnemyNear(var(59)), movetype = H)*floor((8+floor((p2bodydist x / 15)))*(EnemyNear(var(59)),Vel Y)+((8+floor((p2bodydist x / 15)))*((8+floor((p2bodydist x / 15)))+1)/2)*fvar(20))]
trigger1 = !inguarddist
trigger1 = random < ((5-155*(power>=1000 &&life<lifemax/2)+180*(movehit && (stateno = 11204||stateno=11213||stateno = 11220))+10*(life<lifemax/2)+30*(!enemynear(var(59)),ctrl)+(roundno*6)+(matchno*4)+(var(45)*25)+666*(var(45)=13)+200*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A))*(AIlevel ** 2 / 64.0))
value = ifelse(random%100 <= 50,12200,12300)

[State -1, AI Meteor Crash Combo]
type=ChangeState
triggerall = var(2) = 2
triggerall = ailevel && cond(statetype = a,frontedgebodydist > 35,1) && (enemynear(var(59)),stateno!=[120,155]) && roundstate = 2 && numenemy && alive && (enemynear(var(59)),stateno != [370,371]) && (enemynear(var(59)),stateno != [7255,7256]) && enemynear(var(59)),stateno != [1690,1691]
triggerall = !var(46) && (var(45) < 14) && power >= 1000 && enemynear(var(59)),stateno != [7005,7006]
triggerall = (ctrl || stateno = 116 || stateno = 22 || ((stateno = 2203 || stateno = 2214 && ailevel < 7 || stateno = 615) && movehit = [1,4]))&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -(8+floor((p2bodydist x / 15)))),(EnemyNear(var(59)),statetype != L))
triggerall = ((stateno = 321 || stateno = 220 && ailevel < 7 || stateno = 615) && movehit = [1,4])||p2bodydist x = [(0+35*(EnemyNear(var(59)),statetype = a)+55*(EnemyNear(var(59)), movetype != H)),120+(enemynear(var(59)),vel x * 8)]
triggerall = p2dist y = [-33-(EnemyNear(var(59)), movetype = H)*floor((8+floor((p2bodydist x / 15)))*(EnemyNear(var(59)),Vel Y)+((8+floor((p2bodydist x / 15)))*((8+floor((p2bodydist x / 15)))+1)/2)*fvar(20)),0-(EnemyNear(var(59)), movetype = H)*floor((8+floor((p2bodydist x / 15)))*(EnemyNear(var(59)),Vel Y)+((8+floor((p2bodydist x / 15)))*((8+floor((p2bodydist x / 15)))+1)/2)*fvar(20))]
trigger1 = !inguarddist
trigger1 = random < ((5-155*(power>=1000 &&life<lifemax/2)+180*(movehit && (stateno = 11204||stateno=11213||stateno = 11220))+10*(life<lifemax/2)+30*(!enemynear(var(59)),ctrl)+(roundno*6)+(matchno*4)+(var(45)*25)+666*(var(45)=13)+200*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A))*(AIlevel ** 2 / 64.0))
value = 12000

[State -1, AI COUNTER!]
type=ChangeState
triggerall = var(2) = 1
triggerall = ailevel > 3 && roundstate = 2 && numenemy && alive && power >= 1000 && statetype != A
triggerall = (EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -1),(EnemyNear(var(59)),statetype != L))
triggerall = (ctrl || stateno = 22 || stateno = 116) && EnemyNear(var(59)),movetype != H && (inguarddist)
triggerall = (!numhelper(10910) || enemynear(var(59)),name = "Johnny Joestar") && p2bodydist y = [-50,5]
trigger1 = random < ((10+266*(inguarddist)+25*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*3))*(AIlevel ** 2 / 64.0))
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
trigger16 = PlayerIdExist(helper(33333333),var(3)) && p2bodydist x > 50
trigger16 = PlayerID(helper(33333333),var(3)), pos y > -60 || PlayerID(helper(33333333),var(3)), vel y > 0.0
trigger16 = PlayerID(helper(33333333),var(3)), vel x != 0.0
trigger16 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) = [0,2]
trigger16 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 5, 0), 0)
trigger16 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger16 = random < ((400-320*(numhelper(10950)&&enemynear(var(59)),name != "Johnny Joestar")+90*(ailevel >= 7)+200*(life<=lifemax/2)+(roundno*5)+(matchno*5))*(AIlevel ** 2 / 64.0))
trigger16 = ailevel > 5 && facing != enemynear(var(59)),facing && (ctrl || stateno = 21)
value=1800

[State -1, AI COUNTER!]
type=ChangeState
triggerall = var(2) = 2
triggerall = ailevel > 3 && roundstate = 2 && numenemy && alive && power >= 1000 && statetype != A
triggerall = (EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -1),(EnemyNear(var(59)),statetype != L))
triggerall = (ctrl || stateno = 22 || stateno = 116) && EnemyNear(var(59)),movetype != H && (inguarddist)
triggerall = (!numhelper(10910) || enemynear(var(59)),name = "Johnny Joestar") && p2bodydist y = [-50,5]
trigger1 = random < ((10+266*(inguarddist)+25*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*3))*(AIlevel ** 2 / 64.0))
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
trigger16 = PlayerIdExist(helper(33333333),var(3)) && p2bodydist x > 50
trigger16 = PlayerID(helper(33333333),var(3)), pos y > -60 || PlayerID(helper(33333333),var(3)), vel y > 0.0
trigger16 = PlayerID(helper(33333333),var(3)), vel x != 0.0
trigger16 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) = [0,2]
trigger16 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 5, 0), 0)
trigger16 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger16 = random < ((400-320*(numhelper(10950)&&enemynear(var(59)),name != "Johnny Joestar")+90*(ailevel >= 7)+200*(life<=lifemax/2)+(roundno*5)+(matchno*5))*(AIlevel ** 2 / 64.0))
trigger16 = ailevel > 5 && facing != enemynear(var(59)),facing && (ctrl || stateno = 21)
value=11900

[State -1, AI COUNTER!]
type=ChangeState
triggerall = var(2) = 2
triggerall = ailevel > 3 && roundstate = 2 && numenemy && alive && statetype != A
triggerall = (EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -1),(EnemyNear(var(59)),statetype != L))
triggerall = (ctrl || stateno = 22 || stateno = 116) && EnemyNear(var(59)),movetype != H && (inguarddist)
triggerall = (!numhelper(10910) || enemynear(var(59)),name = "Johnny Joestar") && p2bodydist y = [-50,5]
trigger1 = random < ((10+266*(inguarddist)+25*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*3))*(AIlevel ** 2 / 64.0))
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
trigger16 = PlayerIdExist(helper(33333333),var(3)) && p2bodydist x > 50
trigger16 = PlayerID(helper(33333333),var(3)), pos y > -60 || PlayerID(helper(33333333),var(3)), vel y > 0.0
trigger16 = PlayerID(helper(33333333),var(3)), vel x != 0.0
trigger16 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) = [0,2]
trigger16 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 5, 0), 0)
trigger16 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger16 = random < ((400-320*(numhelper(10950)&&enemynear(var(59)),name != "Johnny Joestar")+90*(ailevel >= 7)+200*(life<=lifemax/2)+(roundno*5)+(matchno*5))*(AIlevel ** 2 / 64.0))
trigger16 = ailevel > 5 && facing != enemynear(var(59)),facing && (ctrl || stateno = 22)
value= 11460

[State -1, AI Meteor Crash Combo]
type=ChangeState
triggerall = var(2) = 1
triggerall = ailevel && cond(statetype = a,frontedgebodydist > 35,1) && (enemynear(var(59)),stateno!=[120,155]) && roundstate = 2 && numenemy && alive && (enemynear(var(59)),stateno != [370,371]) && (enemynear(var(59)),stateno != [7255,7256]) && enemynear(var(59)),stateno != [1690,1691]
triggerall = !var(46) && (var(45) < 14) && power >= 1000 && enemynear(var(59)),stateno != [7005,7006]
triggerall = (ctrl || stateno = 116 || stateno = 22 || ((stateno = 2214 || stateno = 2203 && ailevel < 7 || stateno = 615) && movehit = [1,4]))&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -(8+floor((p2bodydist x / 15)))),(EnemyNear(var(59)),statetype != L))
triggerall = ((stateno = 2203 || stateno = 2214 && ailevel < 7 || stateno = 615) && movehit = [1,4])||p2bodydist x = [(0+35*(EnemyNear(var(59)),statetype = a)+55*(EnemyNear(var(59)), movetype != H)),120+(enemynear(var(59)),vel x * 8)]
triggerall = p2dist y = [-33-(EnemyNear(var(59)), movetype = H)*floor((8+floor((p2bodydist x / 15)))*(EnemyNear(var(59)),Vel Y)+((8+floor((p2bodydist x / 15)))*((8+floor((p2bodydist x / 15)))+1)/2)*fvar(20)),0-(EnemyNear(var(59)), movetype = H)*floor((8+floor((p2bodydist x / 15)))*(EnemyNear(var(59)),Vel Y)+((8+floor((p2bodydist x / 15)))*((8+floor((p2bodydist x / 15)))+1)/2)*fvar(20))]
trigger1 = !inguarddist
trigger1 = random < ((5-155*(power>=1000 &&life<lifemax/2)+180*(movehit && (stateno = 2203||stateno=2214||stateno = 1701))+10*(life<lifemax/2)+30*(!enemynear(var(59)),ctrl)+(roundno*6)+(matchno*4)+(var(45)*25)+666*(var(45)=13)+200*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A))*(AIlevel ** 2 / 64.0))
trigger2 = random < ((5-155*(power>=1000 &&life<lifemax/2)+180*(movehit && (stateno = 2203||stateno=2214||stateno = 1701))+10*(life<lifemax/2)+30*(!enemynear(var(59)),ctrl)+(roundno*6)+(matchno*4)+(var(45)*25)+666*(var(45)=13)+200*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A))*(AIlevel ** 2 / 64.0))
trigger2 = prevstateno = 1701
value = 1900

[State -1, AI Kamehameha (AIR)]
type=ChangeState
triggerall = var(2) = 1
triggerall = ailevel && (cond((prevstateno = 606 && enemynear(var(59)),stateno >= 5100),(enemynear(var(59)),time < 5) && pos y < -70,1)) && (prevstateno != [1410,1411]) && roundstate = 2 && numenemy && !var(46) && (var(45) < 14) && pos y < -20
triggerall = power >= 1000 && statetype = A && alive && (enemynear(var(59)),stateno != [1690,1691]) && (enemynear(var(59)),stateno != [7255,7256]) && enemynear(var(59)),stateno != [370,371]
triggerall = (enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && (ctrl||(stateno = 615 && movehit=[1,4])) && enemynear(var(59)),stateno != 7005
trigger1 = cond((p2bodydist x = [40,45]),p2bodydist y <= floor(fvar(10)+7.0),(p2bodydist x/p2bodydist y = [1,2.2])) && p2bodydist x = [40,290]
trigger1 = random < ((50-190*(power>=1000 &&life<lifemax/2)+35*(prevstateno = 606)+100*(numhelper(625))+80*(sysvar(0)=0)+(roundno*3)+(matchno*4)+(var(45)*5)+100*(enemynear(var(59)),statetype != A)-188*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
value = 2600

[State -1, AI A Blue]
type = ChangeState
triggerall = var(2) = 1
triggerall = ailevel && roundstate = 2 && numenemy && alive && (enemynear(var(59)),stateno != [370,371]) && (enemynear(var(59)),stateno != [7255,7256]) && enemynear(var(59)),stateno != 1690 && enemynear(var(59)),stateno != 7005
triggerall = !var(46) && (var(45) < 15) && statetype != A
triggerall = (ctrl || stateno = 116 || stateno = 22) && (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -6),(EnemyNear(var(59)),statetype != L))
triggerall = p2bodydist x = [-5,23]
triggerall = p2bodydist y = [-33-(EnemyNear(var(59)), movetype = H)*floor(8*(EnemyNear(var(59)),Vel Y)+(8*(8+1)/2)*fvar(20)),(0+15*(var(17)>0))-(EnemyNear(var(59)), movetype = H)*floor(8*( EnemyNear(var(59)),Vel Y)+(8*(8+1)/2)*fvar(20))]
trigger1 = !inguarddist
trigger1 = random < ((200+256*(var(17)||prevstateno = 1100)+125*(EnemyNear(var(59)),stateno = 5120)+245*(prevstateno = 381)+133*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+400*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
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
value = ifelse(random%100 <= 50,2200,2250)

[State -1, AI B Blue]
type = ChangeState
triggerall = var(2) = 1
triggerall = ailevel && roundstate = 2 && numenemy && alive && (enemynear(var(59)),stateno != [370,371]) && (enemynear(var(59)),stateno != [7255,7256]) && enemynear(var(59)),stateno != 1690 && enemynear(var(59)),stateno != 7005
triggerall = !var(46) && (var(45) < 15) && statetype != A
triggerall = (ctrl || stateno = 116 || stateno = 22) && (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -3),(EnemyNear(var(59)),statetype != L))
triggerall = p2bodydist x = [-5,37]
triggerall = p2bodydist y = [-40-(EnemyNear(var(59)), movetype = H)*floor(5*(EnemyNear(var(59)),Vel Y)+(5*(5+1)/2)*fvar(20)),(0+15*(var(17)))-(EnemyNear(var(59)), movetype = H)*floor(5*( EnemyNear(var(59)),Vel Y)+(5*(5+1)/2)*fvar(20))]
trigger1 = !inguarddist
trigger1 = random < ((125+105*(prevstateno=1100)+111*(EnemyNear(var(59)),stateno = 5120)+182*(prevstateno = 381)+128*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+300*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+5+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+5+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+5+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+5+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+5+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+5+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+5+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+5+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+5+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+5+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+5+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+5+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+5+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+5+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = ifelse(random%100 <= 50,2210,2200)

[State -1, AI A mui]
type = ChangeState
triggerall = var(2) = 2
triggerall = ailevel && roundstate = 2 && numenemy && alive && (enemynear(var(59)),stateno != [370,371]) && (enemynear(var(59)),stateno != [7255,7256]) && enemynear(var(59)),stateno != 1690 && enemynear(var(59)),stateno != 7005
triggerall = !var(46) && (var(45) < 15) && statetype != A
triggerall = (ctrl || stateno = 116 || stateno = 22) && (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -6),(EnemyNear(var(59)),statetype != L))
triggerall = p2bodydist x = [-5,23]
triggerall = p2bodydist y = [-33-(EnemyNear(var(59)), movetype = H)*floor(8*(EnemyNear(var(59)),Vel Y)+(8*(8+1)/2)*fvar(20)),(0+15*(var(17)>0))-(EnemyNear(var(59)), movetype = H)*floor(8*( EnemyNear(var(59)),Vel Y)+(8*(8+1)/2)*fvar(20))]
trigger1 = !inguarddist
trigger1 = random < ((200+256*(var(17)||prevstateno = 1100)+125*(EnemyNear(var(59)),stateno = 5120)+245*(prevstateno = 381)+133*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+400*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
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
value = ifelse(random%100 <= 50,11200,11250)

[State -1, AI B mui]
type = ChangeState
triggerall = var(2) = 2
triggerall = ailevel && roundstate = 2 && numenemy && alive && (enemynear(var(59)),stateno != [370,371]) && (enemynear(var(59)),stateno != [7255,7256]) && enemynear(var(59)),stateno != 1690 && enemynear(var(59)),stateno != 7005
triggerall = !var(46) && (var(45) < 15) && statetype != A
triggerall = (ctrl || stateno = 116 || stateno = 22) && (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -3),(EnemyNear(var(59)),statetype != L))
triggerall = p2bodydist x = [-5,37]
triggerall = p2bodydist y = [-40-(EnemyNear(var(59)), movetype = H)*floor(5*(EnemyNear(var(59)),Vel Y)+(5*(5+1)/2)*fvar(20)),(0+15*(var(17)))-(EnemyNear(var(59)), movetype = H)*floor(5*( EnemyNear(var(59)),Vel Y)+(5*(5+1)/2)*fvar(20))]
trigger1 = !inguarddist
trigger1 = random < ((125+105*(prevstateno=1100)+111*(EnemyNear(var(59)),stateno = 5120)+182*(prevstateno = 381)+128*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+300*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+5+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+5+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+5+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+5+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+5+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+5+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+5+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+5+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+5+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+5+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+5+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+5+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+5+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+5+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = ifelse(random%100 <= 50,11210,11350)

[State -1, AI A Air]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && !var(46) && (var(45) < 15) && pos y < -15 && enemynear(var(59)),stateno != [7005,7006]
triggerall = statetype = A && (enemynear(var(59)),statetype !=L) && alive && (enemynear(var(59)),stateno != [370,371]) &&  (enemynear(var(59)),stateno != [7255,7256]) && enemynear(var(59)),stateno != [1690,1691]
triggerall = (enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && (ctrl || (stateno = 100) && time > 2+2*(prevstateno = 340&& frontedgebodydist > 40))
trigger1 = p2bodydist x = [-5,28+(vel x+enemynear(var(59)),vel x)*4]
trigger1 = p2bodydist y = [(-32-floor(4*(enemynear(var(59)),Vel Y)+(4*(4+1)/2)*fvar(20)))+vel y,(39-23*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))-floor(4*(enemynear(var(59)),Vel Y)+(4*(4+1)/2)*fvar(20))]
trigger1 = random < ((340+250*(prevstateno = 340||prevstateno = 381)+58*(sysvar(0)!=0)+(roundno*5)+(matchno*4)+(var(45)*25)+99*(enemynear(var(59)),statetype = A)+199*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
value = ifelse(var(2) = 1,2300,600+var(11))

[State -1, AI B Air]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && !var(46) && (var(45) < 15) && pos y < -15
triggerall = statetype = A && (enemynear(var(59)),statetype !=L) && alive && (enemynear(var(59)),stateno != [370,371]) &&  (enemynear(var(59)),stateno != [7255,7256]) && enemynear(var(59)),stateno != [1690,1691]
triggerall = (enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && (ctrl || (stateno = 100) && time > 2+2*(prevstateno = 340 && frontedgebodydist > 40)) && enemynear(var(59)),stateno != [7005,7006]
trigger1 = p2bodydist x = [-5,29+(vel x+enemynear(var(59)),vel x)*7]
trigger1 = p2bodydist y = [(-33-floor(7*(enemynear(var(59)),Vel Y)+(7*(7+1)/2)*fvar(20)))+vel y,(39-23*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))-floor(7*(enemynear(var(59)),Vel Y)+(7*(7+1)/2)*fvar(20))]
trigger1 = random < ((256+220*(prevstateno = 381)+64*(sysvar(0)!=0)+(roundno*5)+(matchno*4)+(var(45)*25)+99*(enemynear(var(59)),statetype = A)+199*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
value =  ifelse(var(2) = 1,2310,610+var(11))

[State -1, AI C Air]
type = ChangeState
triggerall = ailevel && prevstateno != 620 && roundstate = 2 && numenemy && !var(46) && (var(45) < 15) && pos y < -20
triggerall = power >= 200 && statetype = A && alive && (enemynear(var(59)),stateno != [1690,1691]) && (enemynear(var(59)),stateno != [7255,7256]) && enemynear(var(59)),stateno != [370,371]
triggerall = (enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && (ctrl) && enemynear(var(59)),stateno != [7005,7006]
trigger1 = cond((p2dist y = [67,90]),(p2bodydist x = [57,100]),cond((p2dist y = [91,98]),(p2bodydist x = [62,115]),(p2dist y < 67 && p2dist y > 30 && p2bodydist x = [22,35])))
trigger1 = random < ((125+80*(sysvar(0)!=0)+(roundno*4)+(matchno*4)+(var(45)*5)+75*(enemynear(var(59)),statetype != A)-156*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
value = ifelse(var(2) = 2,11220,620)

[State -1, AI Dash Forward]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive && (ctrl || stateno = 116 || StateNo = 22) && (enemynear(var(59)),stateno != [370,371]) && frontedgebodydist > 50 && statetype != A && enemynear(var(59)),statetype != L 
trigger1 = p2bodydist x >= 120 && (!inguarddist && enemynear(var(59)),movetype != A) && enemynear(var(59)),stateno != 7005
trigger1 = random < ((64+188*(var(17)!=0 ||enemynear(var(59)),stateno = [1690,1691])-555*(AIlevel > 7 && !inguarddist && cond(ailevel>7,life<lifemax*0.75,life < lifemax/2) && var(29)>0 && !numhelper(980) && power >= 1500 && (p2bodydist x >= 85 || enemynear(var(59)), statetype = L || (enemynear(var(59)), stateno = [1690,1691]) || (enemynear(var(59)), stateno = [7255,7256])))+(roundno*4)+(matchno*2)+9*(p2bodydist x > 250)+7*(life<lifemax/2)+466*((enemynear(var(59)), statetype = A && !var(46) && (var(45) < 15) && p2bodydist x >= 40 && enemynear(var(59)),movetype = H)))*(AIlevel ** 2 / 64.0))
trigger2 = p2bodydist x < 200 && statetype != A && enemynear(var(59)),movetype = A && (enemynear(var(59)), pos y < -60)
trigger2 = random < ((350+(roundno*4)+(matchno*2)+50*(life<lifemax/2)+50*(life<lifemax/3))*(AIlevel ** 2 / 64.0)) && facing != enemynear(var(59)),facing && (prevstateno != [60,70])
value = 100

[State -1, AI Shunkan Ido/Wild Sense]
type=ChangeState
triggerall = var(2) != 2
triggerall = (prevstateno != [380,382])&& EnemyNear(var(59)),backedgebodydist > 11 && statetype != A && (enemynear(var(59)),stateno != [370,371]) && ailevel > 2 && power >= 500 && (enemynear(var(59)),stateno != 7005) && roundstate = 2 && numenemy && alive && (enemynear(var(59)),stateno != [7255,7256]) && (enemynear(var(59)),stateno != [1690,1691]) && !(p2bodydist x < 200 && statetype != A && enemynear(var(59)),movetype = A && (enemynear(var(59)), pos y < -60))
trigger1 = (enemynear(var(59)),stateno != [5200,5210]) && !var(46) && (var(45) < 15) && (enemynear(var(59)),statetype !=L) && enemynear(var(59)),ctrl = 0
trigger1 = (ctrl || stateno = 116 || stateno = 22) && (((facing != enemynear(var(59)),facing && p2bodydist x >= 120)||enemynear(var(59)),hitdefattr = SCA,SA,HA,ST,HT) || (p2dist x < 0 && facing = enemynear(var(59)),facing) || enemynear(var(59)),movetype = H && (p2bodydist x > 120|| p2dist y <-60))
trigger1 = random < ((45-150*(power>=1500 && !numhelper(980)&&life<lifemax/2)+311*((inguarddist||p2movetype =A) && p2bodydist x > 120)+462*(p2dist x < 0 && facing = enemynear(var(59)),facing)+50*(enemynear(var(59)),statetype = A && p2dist y < -70)+35*(p2bodydist x > 250)+40*(enemynear(var(59)),movetype = H && p2bodydist x > 135)+52*(!enemynear(var(59)),ctrl)+(roundno*3)+(matchno*3))*(AIlevel ** 2 / 64.0))
trigger2 = PlayerIdExist(helper(33333333),var(3)) && p2bodydist x > 40
trigger2 = PlayerID(helper(33333333),var(3)), pos y > -60 || PlayerID(helper(33333333),var(3)), vel y > 0.0
trigger2 = PlayerID(helper(33333333),var(3)), vel x != 0.0
trigger2 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) >= 10
trigger2 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 2, 0), 0)
trigger2 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger2 = random < ((310+64*(ailevel >= 7)+64*(life<=lifemax/2)+(roundno*5)+(matchno*5))*(AIlevel ** 2 / 64.0))
trigger2 = ailevel > 4 && facing != enemynear(var(59)),facing && (ctrl || stateno = 21)
trigger3 = (ctrl || stateno = 116 || stateno = 21) && helper(161616),var(1) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time < helper(161616),var(8)
trigger3 = random < ((350+(p2bodydist x /2)+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = (ctrl || stateno = 116 || stateno = 22) && helper(161616),var(2) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time < helper(161616),var(9)
trigger4 = random < ((350+(p2bodydist x /2)+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = (ctrl || stateno = 116 || stateno = 22) && helper(161616),var(3) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time < helper(161616),var(10)
trigger5 = random < ((350+(p2bodydist x /2)+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = (ctrl || stateno = 116 || stateno = 22) && helper(161616),var(4) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time < helper(161616),var(11)
trigger6 = random < ((350+(p2bodydist x /2)+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = (ctrl || stateno = 116 || stateno = 22) && helper(161616),var(5) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time < helper(161616),var(12)
trigger7 = random < ((350+(p2bodydist x /2)+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = (ctrl || stateno = 116 || stateno = 22) && helper(161616),var(6) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time < helper(161616),var(13)
trigger8 = random < ((350+(p2bodydist x /2)+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = (ctrl || stateno = 116 || stateno = 22) && helper(161616),var(7) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time < helper(161616),var(14)
trigger9 = random < ((350+(p2bodydist x /2)+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = (ctrl || stateno = 116 || stateno = 22) && helper(161616),var(15) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time < helper(161616),var(22)
trigger10 = random < ((300+(p2bodydist x /2)+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = (ctrl || stateno = 116 || stateno = 22) && helper(161616),var(16) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time < helper(161616),var(23)
trigger11 = random < ((300+(p2bodydist x /2)+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = (ctrl || stateno = 116 || stateno = 22) && helper(161616),var(17) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time < helper(161616),var(24)
trigger12 = random < ((350+(p2bodydist x /2)+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = (ctrl || stateno = 116 || stateno = 22) && helper(161616),var(18) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time < helper(161616),var(25)
trigger13 = random < ((360+(p2bodydist x /2)+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = (ctrl || stateno = 116 || stateno = 22) && helper(161616),var(19) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time < helper(161616),var(26)
trigger14 = random < ((370+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3)+(p2bodydist x /2))*(AIlevel ** 2 / 64.0))
trigger15 = (ctrl || stateno = 116 || stateno = 22) && helper(161616),var(20) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time < helper(161616),var(27)
trigger15 = random < ((340+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3)+(p2bodydist x /2))*(AIlevel ** 2 / 64.0))
trigger16 = (ctrl || stateno = 116 || stateno = 22) && helper(161616),var(21) = enemynear(var(59)),stateno
trigger16 = enemynear(var(59)),time < helper(161616),var(28)
trigger16 = random < ((321+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3)+(p2bodydist x /2))*(AIlevel ** 2 / 64.0))
value=380

[State -1, AI Walk]
type = ChangeState
triggerall = AIlevel && alive && (!inguarddist)
triggerall = NumEnemy && Anim != 5 && StateType != A
triggerall = Roundstate = 2
triggerall = StateNo != 40
trigger1 = Ctrl || StateNo = 20
trigger1 = P2Bodydist x > 23 
trigger1 = Random < ((64+900*(StateNo = 20 || StateNo = 40 || var(17))+200*((enemynear(var(59)), statetype = A && !var(46) && (var(45) < 15) && enemynear(var(59)),movetype = H))) * (AIlevel ** 2 / 64.0))
trigger1 = var(14) := -1
trigger2 = Ctrl && StateType != A
trigger2 = P2Bodydist x < 100 && P2StateType != A && P2StateNo = 5120 && random < 50
trigger2 = var(14) := -3
trigger3 = StateNo = 20
value = 22

[State -1, AI KI BLASTO]
type = ChangeState
triggerall = ailevel && var(17)=0 && prevstateno != 381 && (enemynear(var(59)),stateno != [7005,7006]) && roundstate = 2 && (enemynear(var(59)),stateno != [370,371]) && numenemy && alive && power >= 200 && !numhelper(405) && (enemynear(var(59)),stateno != [1690,1691]) && enemynear(var(59)),stateno != [7255,7256]
triggerall = !var(46) && (var(45) < 15) && statetype != A && enemynear(var(59)),stateno != 7005
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -(7+floor((p2bodydist x / 10)))),(EnemyNear(var(59)),statetype != L))
triggerall = (ctrl || stateno = 116 || stateno = 22 || stateno = 100 && time > 2 && random < 185) && (enemynear(var(59)), const(size.height) > 30 || enemynear(var(59)), pos y < -25)
triggerall = p2bodydist x = [30+(EnemyNear(var(59)),vel x * 7)+90*(EnemyNear(var(59)), movetype != H || EnemyNear(var(59)), ctrl || inguarddist),379+(EnemyNear(var(59)),vel x * 7)]
triggerall = p2bodydist y = [-45-(EnemyNear(var(59)), movetype = H)*floor((7+floor((p2bodydist x / 10)))*(EnemyNear(var(59)),Vel Y)+((7+floor((p2bodydist x / 10)))*((7+floor((p2bodydist x / 10)))+1)/2)*fvar(20)),0-(EnemyNear(var(59)), movetype = H)*floor((7+floor((p2bodydist x / 10)))*( EnemyNear(var(59)),Vel Y)+((7+floor((p2bodydist x / 10)))*((7+floor((p2bodydist x / 10)))+1)/2)*fvar(20))]
trigger1 = !inguarddist
trigger1 = random < ((10-150*(power>=1500 && !numhelper(980)&&life<lifemax/2)+35*(EnemyNear(var(59)),life < 100)+25*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+200*(p2bodydist x > 150&&enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+(7+floor((p2bodydist x / 10)))+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+(7+floor((p2bodydist x / 10)))+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+(7+floor((p2bodydist x / 10)))+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+(7+floor((p2bodydist x / 10)))+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+(7+floor((p2bodydist x / 10)))+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+(7+floor((p2bodydist x / 10)))+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+(7+floor((p2bodydist x / 10)))+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+(7+floor((p2bodydist x / 10)))+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+(7+floor((p2bodydist x / 10)))+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+(7+floor((p2bodydist x / 10)))+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+(7+floor((p2bodydist x / 10)))+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+(7+floor((p2bodydist x / 10)))+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+(7+floor((p2bodydist x / 10)))+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+(7+floor((p2bodydist x / 10)))+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = PlayerIdExist(helper(33333333),var(3)) && (ctrl || stateno = 501 || stateno = 21) && p2bodydist x > 90
trigger16 = PlayerID(helper(33333333),var(3)), pos y > -60
trigger16 = PlayerID(helper(33333333),var(3)), vel x != 0.0
trigger16 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 3, 0), 0)
trigger16 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger16 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) >= 7
trigger16 = random < ((325+65*(life<=lifemax/2)+(roundno*5)+(matchno*5))*(AILevel ** 2 / 64.0))
value = ifelse(var(2) = 2,11220,400)

[State -1, AI Power Charge]
type = ChangeState
triggerall = (!inguarddist && enemynear(var(59)),movetype != A) && statetype !=A
triggerall = power < const(data.power) && ailevel && roundstate = 2 && numenemy && alive
trigger1 = ctrl || StateNo = 22
trigger1 = p2bodydist x >= 100+(enemynear(var(59)), vel x * 15) || enemynear(var(59)),stateno = 1690 || enemynear(var(59)),stateno = 7005
trigger1 = random < ((cond(Power<(PowerMax/3.0),15,10)+55*(power<1500 && !numhelper(980)&&life<lifemax/2)+15*(p2bodydist x > 200)+(roundno*2)+(matchno*1)+150*(enemynear(var(59)),movetype = I && enemynear(var(59)), vel x = 0.0)) *(AIlevel ** 2 / 64.0))
value = 115

[statedef 30990]
type = u
anim = 6

;var(1) => class
;var(2) => aura type
;var(3) => transform state (if it exists)
;var(4) => detransform state (if it exists)
;var(5) => unique sound change (charge, dash clash, awakening, taunt voice outside of statedef 80) 
;var(6) => flash step toggle (1 - on, 2 - invisible for custom -1 fx, otherwise delete)
;var(7) => palette limit set (if character has more than 1 palette)
[state 0]
type = null
trigger1 = var(1) := 2
trigger1 = var(2) := 30501
trigger1 = var(3) := 0 || 1
trigger1 = var(4) := 0 || 1
trigger1 = var(5) := 0 || 1
;trigger1 = var(6) := 0 || 1
trigger1 = var(7) := 1

[state 0]
type = bindtoroot
trigger1 = 1
pos = 0, 6
ignorehitpause = 1

[state 0]
type = helper
triggerall = cond(root, stateno = 99614, !numhelper(30502), !numhelper(var(2)))
triggerall = root, stateno = 115 || root, stateno = 99614
trigger1 = root, time >= 10
stateno = 30500
id = cond(root, stateno = 99614, 30502, var(2))
postype = p1
ownpal = 1
facing = 1
size.height = 0
size.mid.pos = (const(size.mid.pos.x) + 0), 0
size.head.pos = 0, (root, var(53))
supermovetime = 999
pausemovetime = 999
size.xscale = .9
size.yscale = .8

[state < fullbar pushback]
type = helper
triggerall = roundstate = 2
triggerall = !numhelper(30105)
trigger1 = fvar(7) >= 1
stateno = 99005
id = 30105
pos = 0, -25
postype = p1
ownpal = 1
size.xscale = .1
size.yscale = .1
supermovetime = 999
pausemovetime = 999

[state 0]
type = remappal
trigger1 = 1
source = 3, 0
dest = 3, (root, var(53))

[state 0] ; Used for combo cancelling into jump and/or specials & supers
type = helper
triggerall = !numhelper(99999)
trigger1 = (root, stateno = [200, 499]) || (root, stateno = [2200, 2499])
trigger2 = (root, stateno = [600, 699]) || (root, stateno = [2600, 2699])
stateno = 99999
id = 99999
ignorehitpause = 1
supermovetime = 999
pausemovetime = 999

;=====================================================================================
; combo system
;=================================
; a
[state 0]
type = null
trigger1 = fvar(10) = 0 && var(10) := 200
trigger2 = fvar(10) = 1 && var(10) := 210
trigger3 = fvar(10) = 2 && var(10) := 220
trigger4 = fvar(10) = 3 && var(10) := 230
ignorehitpause = 1
; down + a
[state 0]
type = null
trigger1 = fvar(15) = 0 && var(15) := 250
ignorehitpause = 1

;=================================
; b
[state 0]
type = null
trigger1 = fvar(11) = 0 && var(11) := 300
trigger2 = fvar(11) = 1 && var(11) := 310
trigger3 = fvar(11) = 2 && var(11) := 320
ignorehitpause = 1
; down + b
[state 0]
type = null
trigger1 = fvar(16) = 0 && var(16) := 350
ignorehitpause = 1

;=================================
; c
[state 0]
type = null
trigger1 = fvar(12) = 0 && var(12) := 400
ignorehitpause = 1
; down + c
[state 0]
type = null
trigger1 = fvar(17) = 0 && var(17) := 400
ignorehitpause = 1

;=================================
; a (air)
[state 0]
type = null
trigger1 = fvar(20) = 0 && var(20) := 600
ignorehitpause = 1
; down + a (air)
[state 0]
type = null
trigger1 = fvar(25) = 0 && var(25) := 605
ignorehitpause = 1

;=================================
; b (air)
[state 0]
type = null
trigger1 = fvar(21) = 0 && var(21) := 610
ignorehitpause = 1
; down + b (air)
[state 0]
type = null
trigger1 = fvar(26) = 0 && var(26) := 615
ignorehitpause = 1

;=================================
; c (air)
[state 0]
type = null
trigger1 = fvar(22) = 0 && var(22) := 620
ignorehitpause = 1
; down + c (air)
[state 0]
type = null
trigger1 = fvar(27) = 0 && var(27) := 625
ignorehitpause = 1
;=====================================================================================

; direction combo
;[state 0]
;type = explod
;triggerall = root, time = 1
;trigger1 = root, stateno = 201
;trigger2 = root, stateno = 615
;trigger3 = root, stateno = 460
;anim = 6
;id = 30990
;removetime = 50
;[state 0]
;type = null
;triggerall = !numexplod(30990) && (root, pos y = 0)
;triggerall = root, command != "holdback" && root, command = "holdfwd"
;trigger1 = fvar(10) = 0 && var(10) := 201
;trigger1 = fvar(11) = 0 && var(11) := 615
;trigger1 = fvar(12) = 0 && var(12) := 460
;ignorehitpause = 0

;=====================================================================================
[state 0]
type = varadd
triggerall = roundstate = 2
triggerall = (root, numhelper(80015) = 0) && (enemy, numhelper(80015) = 0)
triggerall = fvar(7) <= 1.01 && fvar(8) = 0
trigger1 = fvar(7) <= .5 && fvar(8) = 0
fvar(7) = .00008
ignorehitpause = 1
[state 0]
type = varadd
triggerall = (root, numhelper(80015) = 0) && (enemy, numhelper(80015) = 0)
triggerall = fvar(7) <= 1.01 && fvar(8) = 0
triggerall = enemynear, statetype != l
triggerall = root, stateno != [1000, 4999]
trigger1 = p2movetype = h && enemy, time <= 2
fvar(7) = .002
ignorehitpause = 1
[state 0]
type = varadd
triggerall = (root, numhelper(80015) = 0) && (enemy, numhelper(80015) = 0)
triggerall = fvar(7) <= 1.01 && fvar(8) = 0
triggerall = enemy, stateno != [2000, 4999]
trigger1 = root, movetype = h && root, time = 1
fvar(7) = .0035
ignorehitpause = 1
[state 0]
type = varadd
triggerall = (root, numhelper(80015) = 0) && (enemy, numhelper(80015) = 0)
triggerall = enemy, stateno != 99615
triggerall = fvar(7) <= 1.01 && fvar(8) = 0
trigger1 = (root, stateno = 115) && (root, time >= 15)
fvar(7) = .0028
ignorehitpause = 1
[state 0]
type = varadd
triggerall = (root, numhelper(80015) = 0) && (enemy, numhelper(80015) = 0)
triggerall = enemy, stateno != 99615
triggerall = fvar(7) <= 1.01 && fvar(8) = 1
trigger1 = time % 5 = 0
fvar(7) = -.0014
ignorehitpause = 1

[state 0]
type = varadd
triggerall = fvar(8) = 1
trigger1 = (root, stateno = 99685) || (root, numhelper(98510) = 1) || (root, stateno = 5350)
fvar(7) = -0.07
ignorehitpause = 1

[state 0]
type = null
trigger1 = !time
trigger1 = fvar(7) := 0 || fvar(8) := 0
trigger2 = fvar(7) > 1
trigger2 = fvar(8) := 1
trigger3 = fvar(7) < 0.01
trigger3 = fvar(8) := 0

[state 0]
type = explod
triggerall = !((root, stateno = [4000, 4999]) || (enemy, stateno = [4000, 4999]) )
trigger1 = fvar(8) = 1 && numexplod(30324) = 0
anim = 30324
id = 30324
pos = 0, 0
postype = p1
facing = 1
bindtime = -1
removetime = -1
sprpriority = 10
scale = const(size.xscale) * 1.75, const(size.yscale) * .5
angle = 0
remappal = 3, (root, var(53))
removeongethit = 1
ignorehitpause = 1
supermovetime = 999
pausemovetime = 999
[state 0]
type = removeexplod
trigger1 = fvar(8) = 0
id = 30324

[state 0]
type = explod
trigger1 = !numexplod(30902)
anim = 30902
id = 30902
pos = -12, -20
postype = p1
facing = 1
bindtime = -1
removetime = -1
angle = 0
pausemovetime = 9999
supermovetime = 9999
remappal = 3, (root, var(53))
trans = add
scale = const(size.xscale), const(size.yscale)
sprpriority = 9
ignorehitpause = 1
[state 0]
type = modifyexplod
trigger1 = numexplod(30902)
id = 30902
pos = -12, 0
postype = p1
removetime = -1
angle = 0
pausemovetime = 9999
supermovetime = 9999
trans = add
scale = const(size.xscale) * fvar(7), const(size.yscale)
sprpriority = 9
ignorehitpause = 1
[state 0]
type = explod
trigger1 = numexplod(30900) = 0
anim = 30900
id = 30900
pos = -12, 0
postype = p1
facing = 1
bindtime = -1
removetime = -1
angle = 0
pausemovetime = 9999
supermovetime = 9999
scale = const(size.xscale), const(size.yscale)
sprpriority = 8
ignorehitpause = 1

[state 0]
type = explod
trigger1 = !numexplod(30520)
anim = 30520
id = 30520
pos = -12, 1
postype = p1
facing = 1
bindtime = -1
removetime = -1
angle = 0
pausemovetime = 9999
supermovetime = 9999
remappal = 3, (root, var(53))
trans = add
scale = const(size.xscale) * 0.1, const(size.yscale) * 0.1
sprpriority = 9
ignorehitpause = 1
[state 0]
type = explod
trigger1 = !numexplod(30521)
anim = 30520
id = 30521
pos = -12, 1
postype = p1
facing = 1
bindtime = -1
removetime = -1
angle = 0
pausemovetime = 9999
supermovetime = 9999
remappal = 3, (root, var(53))
trans = sub
ownpal = 1
remappal = 3, 0
scale = const(size.xscale) * 0.1, const(size.yscale) * 0.1
sprpriority = 8
ignorehitpause = 1
[state 0]
type = modifyexplod
trigger1 = numexplod(30520)
id = 30520
pos = -12 + (screenwidth / 25) * (fvar(7) * 1.65), 1
postype = p1
removetime = -1
angle = 0
pausemovetime = 9999
supermovetime = 9999
trans = add
scale = const(size.xscale) * 0.1, const(size.yscale) * 0.1
sprpriority = 9
ignorehitpause = 1
[state 0]
type = modifyexplod
trigger1 = numexplod(30520)
id = 30521
pos = -12 + (screenwidth / 25) * (fvar(7) * 1.65), 1
postype = p1
removetime = -1
angle = 0
pausemovetime = 9999
supermovetime = 9999
trans = add
scale = const(size.xscale) * 0.1, const(size.yscale) * 0.1
sprpriority = 9
ignorehitpause = 1

[state 0]
type = removeexplod
trigger1 = (roundstate != 2) || (root, life = 0) || (root, stateno = [5080, 5120]) || ((root, stateno = 60) && (fvar(8) = 0)) || !(root, pos y = [-60, 15])
trigger2 = (((root, numhelper(30500) = 0) && (root, numhelper(30501) = 0)) && (fvar(8) = 0))
trigger3 = root, movetype = h && ((root, stateno != [150, 155]) && (root, stateno != [5000, 5210]))
trigger4 = fvar(8) != 1 &&((root, stateno != 115) && ((root, numhelper(30500) <= 5) || (root, numhelper(30501) <= 5)))
id = 30324
ignorehitpause = 1
[state 0]
type = removeexplod
trigger1 = (roundstate != 2) || (root, life = 0) || (root, stateno = [5080, 5120]) || ((root, stateno = 60) && (fvar(8) = 0)) || !(root, pos y = [-60, 15])
trigger2 = (((root, numhelper(30500) = 0) && (root, numhelper(30501) = 0)) && (fvar(8) = 0))
trigger3 = root, movetype = h && ((root, stateno != [150, 155]) && (root, stateno != [5000, 5210]))
trigger4 = fvar(8) != 1 &&((root, stateno != 115) && ((root, numhelper(30500) <= 5) || (root, numhelper(30501) <= 5)))
id = 30900
ignorehitpause = 1
[state 0]
type = removeexplod
trigger1 = (roundstate != 2) || (root, life = 0) || (root, stateno = [5080, 5120]) || ((root, stateno = 60) && (fvar(8) = 0)) || !(root, pos y = [-60, 15])
trigger2 = (((root, numhelper(30500) = 0) && (root, numhelper(30501) = 0)) && (fvar(8) = 0))
trigger3 = root, movetype = h && ((root, stateno != [150, 155]) && (root, stateno != [5000, 5210]))
trigger4 = fvar(8) != 1 &&((root, stateno != 115) && ((root, numhelper(30500) <= 5) || (root, numhelper(30501) <= 5)))
id = 30902
ignorehitpause = 1
[state 0]
type = removeexplod
trigger1 = (roundstate != 2) || (root, life = 0) || (root, stateno = [5080, 5120]) || ((root, stateno = 60) && (fvar(8) = 0)) || !(root, pos y = [-60, 15])
trigger2 = (((root, numhelper(30500) = 0) && (root, numhelper(30501) = 0)))
trigger3 = root, movetype = h && ((root, stateno != [150, 155]) && (root, stateno != [5000, 5210]))
trigger4 = fvar(8) != 1 &&((root, stateno != 115) && ((root, numhelper(30500) <= 5) || (root, numhelper(30501) <= 5)))
id = 30520
ignorehitpause = 1
[state 0]
type = removeexplod
trigger1 = (roundstate != 2) || (root, life = 0) || (root, stateno = [5080, 5120]) || ((root, stateno = 60) && (fvar(8) = 0)) || !(root, pos y = [-60, 15])
trigger2 = (((root, numhelper(30500) = 0) && (root, numhelper(30501) = 0)))
trigger3 = root, movetype = h && ((root, stateno != [150, 155]) && (root, stateno != [5000, 5210]))
trigger4 = fvar(8) != 1 &&((root, stateno != 115) && ((root, numhelper(30500) <= 5) || (root, numhelper(30501) <= 5)))
id = 30521
ignorehitpause = 1

[state 0]
type = null
triggerall = (root, stateno = 0) || (root, stateno = 11) || (root, stateno = 50) || (root, stateno = 60)
trigger1 = (fvar(10) := 0 || 1) && (fvar(11) := 0 || 1) && (fvar(12) := 0 || 1)
trigger1 = (fvar(15) := 0 || 1) && (fvar(16) := 0 || 1) && (fvar(17) := 0 || 1)
[state 0]
type = null
triggerall = (root, stateno = 0) || (root, stateno = 11) || (root, stateno = 45) || (root, stateno = 60)
trigger1 = (fvar(20) := 0 || 1) && (fvar(21) := 0 || 1) && (fvar(22) := 0 || 1)
trigger1 = (fvar(25) := 0 || 1) && (fvar(26) := 0 || 1) && (fvar(27) := 0 || 1)
[state 0]
type = null
triggerall = root, time = 1
trigger1 = root, stateno = var(10)
trigger1 = fvar(10) := (fvar(10) + 1)
trigger2 = root, stateno = var(11)
trigger2 = fvar(11) := (fvar(11) + 1)
trigger3 = root, stateno = var(12)
trigger3 = fvar(12) := (fvar(12) + 1)
trigger4 = root, stateno = var(15)
trigger4 = fvar(15) := (fvar(15) + 1)
trigger5 = root, stateno = var(16)
trigger5 = fvar(16) := (fvar(16) + 1)
trigger6 = root, stateno = var(17)
trigger6 = fvar(17) := (fvar(17) + 1)
trigger7 = root, stateno = var(20)
trigger7 = fvar(20) := (fvar(20) + 1)
trigger8 = root, stateno = var(21)
trigger8 = fvar(21) := (fvar(21) + 1)
trigger9 = root, stateno = var(22)
trigger9 = fvar(22) := (fvar(22) + 1)
trigger10 = root, stateno = var(25)
trigger10 = fvar(25) := (fvar(25) + 1)
trigger11 = root, stateno = var(26)
trigger11 = fvar(26) := (fvar(26) + 1)
trigger12 = root, stateno = var(27)
trigger12 = fvar(27) := (fvar(27) + 1)
ignorehitpause = 1

[state 0]
type = destroyself
trigger1 = (roundstate >= 3) || (root, life = 0)
removeexplods = 1