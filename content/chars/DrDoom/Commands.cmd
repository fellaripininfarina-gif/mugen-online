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
name = "SUPER1"
command = ~D,DF,F,a+b
time = 30
[command]
name = "SUPER2"
command = ~D,DF,F,b+c
time = 30
[command]
name = "ULTIMATE"
command = ~D,DF,F,D,DF,F,a+b
time = 35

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

[Command]
name = "FF"
command = F, F
time = 10

[Command]
name = "BB"
command = B, B
time = 10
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
[Command]
name = "AI Prueba"
command = y+z
time = 1

[Command]
name = "AI desactivado"
command = b+c
time = 1
[Statedef -1]
[State -1, Ultimate]
type = ChangeState
value = 3100
triggerall = roundstate = 2 && statetype != A && power >= 3000
triggerall = numhelper(3120) = 0
trigger1 = ailevel = 0 && command = "ULTIMATE" && (ctrl || numhelper(700))

[State -1, Double Jump]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
triggerall = !ailevel
triggerall = var(15) = 0
value = 45
Triggerall = statetype = A
trigger1 = stateno != 80
trigger1 = command = "up"
trigger1 = ctrl
[State -1, Run Forward]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
triggerall = !ailevel
triggerall = var(15) = 0
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = 60
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl
[State -1, Run Back]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
triggerall = !ailevel
triggerall = var(15) = 0
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = 70
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl
[State -1, Super Jump]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl

[State -1, Air Dash Forward]
type = ChangeState
triggerall = !ailevel
triggerall = stateno != 100
triggerall = stateno != 110
value = 100
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = ctrl
[State -1, Air Dash Back]
type = ChangeState
triggerall = !ailevel
triggerall = stateno != 100
triggerall = stateno != 110
value = 110
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
[State -1, Mystical Overlord]
type = ChangeState
value = 3200
triggerall = roundstate = 2 && statetype != A && power >= 2000 && !numhelper(3215)
trigger1 = ailevel = 0 && command = "SUPER1" && (ctrl || numhelper(700))
trigger2 = ailevel = 0 && command = "SUPER1" && movecontact && (stateno = [200,210] || stateno = [300,320] || stateno = 420)
trigger3 = ailevel = 0 && command = "SUPER1" && (stateno = 400 || stateno = 410) && P2MoveType = H
trigger4 = ailevel = 0 && command = "SUPER1" && stateno = 1700 && var(28) > 0

[State -1, VarSet]
type = VarSet
trigger1 = var(30) && numenemy
trigger1 = enemy,movetype != H
v = 30
value = 0

[State -1, Sentinel Combo]
type = ChangeState
value = 1100
triggerall = roundstate = 2 && statetype != A && power >= 1000
trigger1 = ailevel = 0 && command = "SPECIAL 2" && (ctrl || numhelper(700))
trigger2 = ailevel = 0 && command = "SPECIAL 2" && movecontact && (stateno = [200,210] || stateno = [300,320] || stateno = 420)
trigger3 = ailevel = 0 && command = "SPECIAL 2" && (stateno = 400 || stateno = 410) && P2MoveType = H
trigger4 = ailevel = 0 && command = "SPECIAL 2" && stateno = 1700 && var(28) > 0
[State -1, Doom Geyser]
type = ChangeState
value = 1000
triggerall = roundstate = 2 && statetype != A && power >= 500
trigger1 = ailevel = 0 && command = "SPECIAL 1" && (ctrl || numhelper(700))
trigger2 = ailevel = 0 && command = "SPECIAL 1" && movecontact && (stateno = [200,210] || stateno = [300,320] || stateno = 420)
trigger3 = ailevel = 0 && command = "SPECIAL 1" && (stateno = 400 || stateno = 410) && P2MoveType = H
trigger4 = ailevel = 0 && command = "SPECIAL 1" && stateno = 1700 && var(28) > 0
[State -1, VarSet]
type = VarSet
trigger1 = var(34) && numenemy
trigger1 = enemy,movetype != H
v = 34
value = 0

[State -1, Doom Beam]
type = ChangeState
value = 1200
triggerall = roundstate = 2 && statetype != A && power >= 500
trigger1 = ailevel = 0 && command = "SPECIAL 3" && (ctrl || numhelper(700))
trigger2 = ailevel = 0 && command = "SPECIAL 3" && movecontact && (stateno = [200,210] || stateno = [300,320] || stateno = 420)
trigger3 = ailevel = 0 && command = "SPECIAL 3" && (stateno = 400 || stateno = 410) && P2MoveType = H
trigger4 = ailevel = 0 && command = "SPECIAL 3" && stateno = 1700 && var(28) > 0
[State -1, VarSet]
type = VarSet
trigger1 = var(38) && statetype != A
v = 38
value = 0

[State -1, Air Doom Beam]
type = ChangeState
value = 1240
triggerall = roundstate = 2 && statetype = A && power >= 500 && var(38) = 0
trigger1 = ailevel = 0 && command = "SPECIAL 3" && ctrl
trigger2 = ailevel = 0 && command = "SPECIAL 3" && movecontact && stateno = 600
trigger3 = ailevel = 0 && command = "SPECIAL 3" && (stateno = 605 || stateno = 610) && P2MoveType = H
[State -1, Doom Rising]
type = ChangeState
value = 1300
triggerall = roundstate = 2 && statetype != A && power >= 500
trigger1 = ailevel = 0 && command = "SPECIAL 4" && (ctrl || numhelper(700))
trigger2 = ailevel = 0 && command = "SPECIAL 4" && movecontact && (stateno = [200,210] || stateno = [300,320] || stateno = 420)
trigger3 = ailevel = 0 && command = "SPECIAL 4" && (stateno = 400 || stateno = 410) && P2MoveType = H
trigger4 = ailevel = 0 && command = "SPECIAL 4" && stateno = 1700 && var(28) > 0
[State -1, Molecular Shield]
type = ChangeState
value = 1400
triggerall = roundstate = 2 && statetype != A && power >= 1000
trigger1 = ailevel = 0 && command = "SPECIAL 5" && (ctrl || numhelper(700))
trigger2 = ailevel = 0 && command = "SPECIAL 5" && movecontact && (stateno = [200,210] || stateno = [300,320] || stateno = 420)
trigger3 = ailevel = 0 && command = "SPECIAL 5" && (stateno = 400 || stateno = 410) && P2MoveType = H
trigger4 = ailevel = 0 && command = "SPECIAL 5" && stateno = 1700 && var(28) > 0
[State -1, Doombot Rush]
type = ChangeState
value = 1500
triggerall = roundstate = 2 && statetype != A && power >= 1000 && !numhelper(1510)
trigger1 = ailevel = 0 && command = "SPECIAL 6" && (ctrl || numhelper(700))
trigger2 = ailevel = 0 && command = "SPECIAL 6" && movecontact && (stateno = [200,210] || stateno = [300,320] || stateno = 420)
trigger3 = ailevel = 0 && command = "SPECIAL 6" && (stateno = 400 || stateno = 410) && P2MoveType = H
trigger4 = ailevel = 0 && command = "SPECIAL 6" && stateno = 1700 && var(28) > 0

[State -1, Doombot Slam]
type = ChangeState 
Triggerall = ailevel = 0 && roundstate = 2
value = 1700
triggerall = power >= 500
triggerall = command = "hold_a" && command = "hold_b"
triggerall = command = "a" || command = "b"
Triggerall = statetype != A
triggerall = ailevel = 0
trigger1 = ctrl
[State -1, Crouching A]
type = ChangeState 
Triggerall = ailevel = 0 && roundstate = 2
value = 210
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
triggerall = ailevel = 0
trigger1 = ctrl
[State -1, Crouching B]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 315
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
triggerall = ailevel = 0
trigger1 = ctrl
[State -1, Forward B]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 320
triggerall = command = "holdfwd"
triggerall = command = "b"
Triggerall = statetype != A
triggerall = ailevel = 0
trigger1 = ctrl
[State -1, Crouching C]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 420
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
triggerall = ailevel = 0
trigger1 = ctrl
[State -1, Standing A]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 200
triggerall = command = "a"
triggerall = ailevel = 0
Triggerall = statetype != A
trigger1 = ctrl
[State -1, Standing B]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 300
triggerall = command = "b"
triggerall = ailevel = 0
Triggerall = statetype != A
trigger1 = ctrl
[State -1, Standing C]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
triggerall = numhelper(415) = 0
triggerall = power >= cond(var(2)=1,0,200)
value = 400
triggerall = command = "c"
triggerall = ailevel = 0
Triggerall = statetype != A
trigger1 = ctrl
[State -1, Air A]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 600
triggerall = ailevel = 0
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
[State -1, Air B]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 605
triggerall = ailevel = 0
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
[State -1, Air Down C]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 615
triggerall = ailevel = 0
triggerall = command = "c"
triggerall = command = "holddown"
triggerall = numexplod(12) = 0
Triggerall = statetype = A
trigger1 = ctrl
[State -1, Air C]
type = ChangeState
Triggerall = ailevel = 0 && roundstate = 2
value = 620
triggerall = ailevel = 0
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl


[State -1, VarSet]
type = VarSet
trigger1 = ailevel
var(9) = 0

[State -1, VarSet]
type = VarSet
triggerall = ailevel && numenemy
trigger1 = enemynear,statetype = L || enemynear,stateno = [5200,5210]
var(9) = 99

[State -1, VarSet]
type = VarSet
triggerall = ailevel && numenemy && var(9) = 0 && var(12) = 0
trigger1 = enemynear,movetype = H && enemynear,statetype = A && enemynear,vel y > 0
trigger1 = enemynear,stateno != [120,155] && P2BodyDist X < 90 && P2Dist Y > -110
var(9) = 3

[State -1, VarSet]
type = VarSet
triggerall = ailevel && numenemy && var(9) = 0
trigger1 = enemynear,statetype = A && enemynear,movetype != H && P2Dist Y < -30
trigger1 = (P2BodyDist X - 8 * fvar(14)) = [-20,70]
var(9) = 9

[State -1, VarSet]
type = VarSet
triggerall = ailevel && numenemy && var(9) != 99 && numhelper(9600) && power >= 500
triggerall = enemynear,movetype = A && P2BodyDist X < 60
trigger1 = helper(9600),var(1) = enemynear,stateno && enemynear,time + 2 < helper(9600),var(11)
trigger2 = helper(9600),var(2) = enemynear,stateno && enemynear,time + 2 < helper(9600),var(12)
trigger3 = helper(9600),var(3) = enemynear,stateno && enemynear,time + 2 < helper(9600),var(13)
trigger4 = helper(9600),var(4) = enemynear,stateno && enemynear,time + 2 < helper(9600),var(14)
trigger5 = helper(9600),var(5) = enemynear,stateno && enemynear,time + 2 < helper(9600),var(15)
trigger6 = helper(9600),var(6) = enemynear,stateno && enemynear,time + 2 < helper(9600),var(16)
var(9) = 1300

[State -1, VarSet]
type = VarSet
triggerall = ailevel && numenemy && var(9) != 99 && var(9) != 1300 && numhelper(9600)
triggerall = enemynear,movetype = A && P2BodyDist X < 34
trigger1 = helper(9600),var(1) = enemynear,stateno && enemynear,time + 4 < helper(9600),var(11)
trigger2 = helper(9600),var(2) = enemynear,stateno && enemynear,time + 4 < helper(9600),var(12)
trigger3 = helper(9600),var(3) = enemynear,stateno && enemynear,time + 4 < helper(9600),var(13)
trigger4 = helper(9600),var(4) = enemynear,stateno && enemynear,time + 4 < helper(9600),var(14)
trigger5 = helper(9600),var(5) = enemynear,stateno && enemynear,time + 4 < helper(9600),var(15)
trigger6 = helper(9600),var(6) = enemynear,stateno && enemynear,time + 4 < helper(9600),var(16)
var(9) = 200

[State -1, AI Ultimate]
type = ChangeState
value = 3100
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && power >= 3000 && numhelper(3120) = 0
triggerall = enemynear,statetype != L && enemynear,stateno != [120,155]
trigger1 = (var(14) & 32) && ctrl && enemynear,movetype = H
trigger1 = random < ((1000) * (ailevel ** 2 / 64.0))
trigger2 = (ctrl || stateno = 21) && P2BodyDist X < 120 && enemynear,movetype != H
trigger2 = random < ((6) * (ailevel ** 2 / 64.0))

[State -1, AI Mystical Overlord]
type = ChangeState
value = 3200
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && power >= 2000 && !numhelper(3215)
triggerall = enemynear,statetype != L && enemynear,stateno != [120,155]
trigger1 = (var(14) & 32) && ctrl && enemynear,movetype = H && power < 3000
trigger1 = random < ((1000) * (ailevel ** 2 / 64.0))
trigger2 = (ctrl || stateno = 21) && enemynear,movetype != H && enemynear,movetype != A
trigger2 = random < ((5) * (ailevel ** 2 / 64.0))

[State -1, AI Standing A]
type = ChangeState
value = 200
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132])
triggerall = enemynear,movetype = A && enemynear,moveguarded
triggerall = enemynear,animtime <= -6
triggerall = (P2BodyDist X - 3 * fvar(14)) = [-10,34]
triggerall = P2Dist Y + (fvar(15) * 3 + 0.5 * fvar(17) * 3 ** 2) = [-65,5]
trigger1 = random < ((850) * (ailevel ** 2 / 64.0))

[State -1, AI Crouching A]
type = ChangeState
value = 210
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132])
triggerall = enemynear,movetype = A && enemynear,moveguarded
triggerall = enemynear,animtime <= -11
triggerall = statetype = C
triggerall = enemynear,statetype != A
triggerall = (P2BodyDist X - 8 * fvar(14)) = [-10,54]
trigger1 = random < ((850) * (ailevel ** 2 / 64.0))

[State -1, AI Standing B]
type = ChangeState
value = 300
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132])
triggerall = enemynear,movetype = A && enemynear,moveguarded
triggerall = enemynear,animtime <= -6
triggerall = (P2BodyDist X - 3 * fvar(14)) = [0,58]
triggerall = P2Dist Y + (fvar(15) * 3 + 0.5 * fvar(17) * 3 ** 2) = [-70,5]
trigger1 = random < ((700) * (ailevel ** 2 / 64.0))

[State -1, AI Forward B]
type = ChangeState
value = 320
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132])
triggerall = enemynear,movetype = A && enemynear,moveguarded
triggerall = enemynear,animtime <= -10
triggerall = (P2BodyDist X - 4 * fvar(14)) = [34,72]
triggerall = P2Dist Y + (fvar(15) * 4 + 0.5 * fvar(17) * 4 ** 2) = [-60,5]
trigger1 = random < ((500) * (ailevel ** 2 / 64.0))

[State -1, AI Doom Rising]
type = ChangeState
value = 1300
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132])
triggerall = power >= 500 && enemynear,statetype != L
triggerall = enemynear,statetype = A && enemynear,movetype = A && enemynear,vel y > -2
trigger1 = (P2BodyDist X - 7 * fvar(14)) = [-15,50]
trigger1 = P2Dist Y + (fvar(15) * 7 + 0.5 * fvar(17) * 7 ** 2) = [-110,-5]
trigger1 = random < ((550) * (ailevel ** 2 / 64.0))

[State -1, AI Doom Rising]
type = ChangeState
value = 1300
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132])
triggerall = power >= 500 && enemynear,statetype != L
triggerall = enemynear,movetype = A && !enemynear,moveguarded
trigger1 = prevstateno = 5120 && time <= 2 && P2BodyDist X < 50
trigger1 = random < ((450) * (ailevel ** 2 / 64.0))
trigger2 = stateno = [130,131] && P2BodyDist X < 40 && enemynear,animtime <= -10
trigger2 = random < ((40) * (ailevel ** 2 / 64.0))
trigger3 = enemynear,numproj > 0 && inguarddist && P2BodyDist X < 70 && enemynear,statetype != A
trigger3 = random < ((60) * (ailevel ** 2 / 64.0))

[State -1, AI Standing A]
type = ChangeState
value = 200
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132]) && !(stateno = [120,155] && (inguarddist || enemynear,numproj)) && (!enemynear,numproj || enemynear,movetype = H)
triggerall = enemynear,stateno != [120,155] && enemynear,stateno != [5200,5210] && enemynear,statetype != L && enemynear,stateno != [8630,8632]
triggerall = (P2BodyDist X - 3 * fvar(14)) = [-10,34]
triggerall = P2Dist Y + (fvar(15) * 3 + 0.5 * fvar(17) * 3 ** 2) = [-65,5]
trigger1 = !inguarddist || var(9) = 200
trigger1 = !(var(12) = 2 && (var(14) & 10) = 2)
trigger1 = !(var(12) = 2 && (var(14) & 104) = 8 && enemynear,movetype = H)
trigger1 = random < ((150 + 900 * (var(9) = 200) + 400 * (var(9) = 3)) * (ailevel ** 2 / 64.0))
trigger2 = var(12) = 2 && (var(14) & 10) = 2
trigger2 = random < ((1000) * (ailevel ** 2 / 64.0))

[State -1, AI Standing B]
type = ChangeState
value = 300
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132]) && !(stateno = [120,155] && (inguarddist || enemynear,numproj)) && (!enemynear,numproj || enemynear,movetype = H)
triggerall = enemynear,stateno != [120,155] && enemynear,stateno != [5200,5210] && enemynear,statetype != L && enemynear,stateno != [8630,8632]
triggerall = !(var(12) = 2 && (var(14) & 10) = 2)
triggerall = !(var(12) = 2 && (var(14) & 104) = 8 && enemynear,movetype = H)
triggerall = (P2BodyDist X - 3 * fvar(14)) = [0,58]
triggerall = P2Dist Y + (fvar(15) * 3 + 0.5 * fvar(17) * 3 ** 2) = [-70,5]
trigger1 = !inguarddist
trigger1 = random < ((90 + 300 * (var(9) = 3)) * (ailevel ** 2 / 64.0))

[State -1, AI Forward B]
type = ChangeState
value = 320
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132]) && !(stateno = [120,155] && (inguarddist || enemynear,numproj)) && (!enemynear,numproj || enemynear,movetype = H)
triggerall = enemynear,stateno != [120,155] && enemynear,stateno != [5200,5210] && enemynear,statetype != L && enemynear,stateno != [8630,8632]
triggerall = !(var(12) = 2 && (var(14) & 10) = 2)
triggerall = !(var(12) = 2 && (var(14) & 104) = 8 && enemynear,movetype = H)
triggerall = (P2BodyDist X - 4 * fvar(14)) = [34,72]
triggerall = P2Dist Y + (fvar(15) * 4 + 0.5 * fvar(17) * 4 ** 2) = [-60,5]
trigger1 = !inguarddist && enemynear,movetype != H
trigger1 = random < ((50) * (ailevel ** 2 / 64.0))

[State -1, AI Crouching B]
type = ChangeState
value = 315
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132]) && !(stateno = [120,155] && (inguarddist || enemynear,numproj)) && (!enemynear,numproj || enemynear,movetype = H)
triggerall = enemynear,stateno != [120,155] && enemynear,stateno != [5200,5210] && enemynear,statetype != L && enemynear,stateno != [8630,8632]
triggerall = !(var(12) = 2 && (var(14) & 10) = 2)
triggerall = !(var(12) = 2 && (var(14) & 104) = 8 && enemynear,movetype = H)
triggerall = enemynear,statetype != A
triggerall = (P2BodyDist X - 3 * fvar(14)) = [-10,36]
trigger1 = !inguarddist
trigger1 = random < ((50 + 100 * (enemynear,statetype = C)) * (ailevel ** 2 / 64.0))

[State -1, AI Crouching A]
type = ChangeState
value = 210
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132]) && !(stateno = [120,155] && (inguarddist || enemynear,numproj)) && (!enemynear,numproj || enemynear,movetype = H)
triggerall = enemynear,stateno != [120,155] && enemynear,stateno != [5200,5210] && enemynear,statetype != L && enemynear,stateno != [8630,8632]
triggerall = !(var(12) = 2 && (var(14) & 10) = 2)
triggerall = !(var(12) = 2 && (var(14) & 104) = 8 && enemynear,movetype = H)
triggerall = (P2BodyDist X - 8 * fvar(14)) = [-10,54]
triggerall = P2Dist Y + (fvar(15) * 8 + 0.5 * fvar(17) * 8 ** 2) = [-18,5]
trigger1 = !inguarddist
trigger1 = random < ((60 + 300 * (var(9) = 3)) * (ailevel ** 2 / 64.0))

[State -1, AI Crouching A]
type = ChangeState
value = 210
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132]) && !(stateno = [120,155] && (inguarddist || enemynear,numproj)) && (!enemynear,numproj || enemynear,movetype = H)
triggerall = enemynear,stateno = 8632 && enemynear,time > 6 && enemynear,vel y > 0
triggerall = !(var(14) & 64)
trigger1 = enemynear,pos y + 8 * enemynear,vel y + 9 >= -18
trigger1 = (P2BodyDist X - 8 * fvar(14)) = [-10,54]
trigger1 = random < ((1000) * (ailevel ** 2 / 64.0))

[State -1, AI Crouching C]
type = ChangeState
value = 420
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132]) && !(stateno = [120,155] && (inguarddist || enemynear,numproj)) && (!enemynear,numproj || enemynear,movetype = H)
triggerall = enemynear,stateno = 8632 && enemynear,time > 6 && enemynear,vel y > 0
triggerall = (var(14) & 64)
trigger1 = power < 1000 || ((-enemynear,vel y + (enemynear,vel y ** 2 - 0.56 * enemynear,pos y) ** 0.5) / 0.28) <= 16
trigger1 = enemynear,pos y + 3 * enemynear,vel y + 1 >= -55
trigger1 = (P2BodyDist X - 3 * fvar(14)) = [-10,38]
trigger1 = random < ((1000) * (ailevel ** 2 / 64.0))

[State -1, AI Walk]
type = ChangeState
value = 21
triggerall = ailevel && roundstate = 2 && numenemy && alive
triggerall = statetype = S && ctrl && stateno != 21
triggerall = enemynear,stateno = 8632 && enemynear,time > 6 && enemynear,vel y > 0
trigger1 = !(var(14) & 64)
trigger1 = (P2BodyDist X - fvar(14) * ((-enemynear,vel y + (enemynear,vel y ** 2 - 0.56 * enemynear,pos y) ** 0.5) / 0.28)) > 24
trigger1 = random < ((1000) * (ailevel ** 2 / 64.0))
trigger2 = (var(14) & 64)
trigger2 = (P2BodyDist X - fvar(14) * ((-enemynear,vel y + (enemynear,vel y ** 2 - 0.56 * enemynear,pos y) ** 0.5) / 0.28)) > 40
trigger2 = random < ((1000) * (ailevel ** 2 / 64.0))

[State -1, AI Crouching C]
type = ChangeState
value = 420
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132]) && !(stateno = [120,155] && (inguarddist || enemynear,numproj)) && (!enemynear,numproj || enemynear,movetype = H)
triggerall = enemynear,stateno != [120,155] && enemynear,stateno != [5200,5210] && enemynear,statetype != L && enemynear,stateno != [8630,8632]
triggerall = (P2BodyDist X - 3 * fvar(14)) = [-10,38]
triggerall = P2Dist Y + (fvar(15) * 3 + 0.5 * fvar(17) * 3 ** 2) = [-60,5]
trigger1 = var(9) = 9 || var(9) = 3
trigger1 = !(var(12) = 2 && (var(14) & 10) = 2)
trigger1 = random < ((150 + 300 * (var(9) = 9)) * (ailevel ** 2 / 64.0))
trigger2 = var(12) = 2 && (var(14) & 40) = 8
trigger2 = random < ((1000) * (ailevel ** 2 / 64.0))
trigger3 = !inguarddist
trigger3 = !(var(12) = 2 && (var(14) & 10) = 2)
trigger3 = random < ((25) * (ailevel ** 2 / 64.0))

[State -1, AI Walk]
type = ChangeState
value = 21
triggerall = ailevel && roundstate = 2 && numenemy && alive
triggerall = statetype = S && ctrl && stateno != 21
triggerall = enemynear,movetype = H && enemynear,statetype = A
trigger1 = var(12) = 2 && (var(14) & 10) = 2
trigger1 = P2BodyDist X > 22
trigger1 = random < ((1000) * (ailevel ** 2 / 64.0))
trigger2 = var(12) = 2 && (var(14) & 104) = 8 && enemynear,movetype = H
trigger2 = P2BodyDist X > 30
trigger2 = random < ((1000) * (ailevel ** 2 / 64.0))

[State -1, AI Standing C]
type = ChangeState
value = 400
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132]) && !(stateno = [120,155] && (inguarddist || enemynear,numproj)) && (!enemynear,numproj || enemynear,movetype = H)
triggerall = power >= cond(var(2) = 1, 0, 200) && numhelper(415) = 0
triggerall = enemynear,statetype != A && enemynear,movetype != H && enemynear,statetype != L
trigger1 = P2BodyDist X = [30,100] && !inguarddist && !enemynear,ctrl
trigger1 = random < ((25) * (ailevel ** 2 / 64.0))

[State -1, AI Air A]
type = ChangeState
value = 600
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype = A && ctrl && !(stateno = [120,155] && (inguarddist || enemynear,numproj))
triggerall = enemynear,stateno != [120,155] && enemynear,stateno != [5200,5210] && enemynear,statetype != L && enemynear,stateno != [8630,8632]
triggerall = (P2BodyDist X - 8 * fvar(14)) = [-10,70]
triggerall = P2Dist Y + (fvar(15) * 8 + 0.5 * fvar(17) * 8 ** 2) = [-60,40]
trigger1 = random < ((180 + 400 * (var(9) = 3) + 300 * (enemynear,movetype = H)) * (ailevel ** 2 / 64.0))

[State -1, AI Air B]
type = ChangeState
value = 605
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype = A && ctrl && !(stateno = [120,155] && (inguarddist || enemynear,numproj))
triggerall = enemynear,stateno != [120,155] && enemynear,stateno != [5200,5210] && enemynear,statetype != L && enemynear,stateno != [8630,8632]
triggerall = (P2BodyDist X - 8 * fvar(14)) = [0,100]
triggerall = P2Dist Y + (fvar(15) * 8 + 0.5 * fvar(17) * 8 ** 2) = [-40,35]
trigger1 = random < ((90) * (ailevel ** 2 / 64.0))

[State -1, AI Air C]
type = ChangeState
value = 620
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype = A && ctrl && !(stateno = [120,155] && (inguarddist || enemynear,numproj))
triggerall = enemynear,stateno != [120,155] && enemynear,stateno != [5200,5210] && enemynear,statetype != L && enemynear,stateno != [8630,8632]
triggerall = enemynear,statetype != A && pos y < -40
trigger1 = (P2BodyDist X - 14 * fvar(14)) = [-15,40]
trigger1 = random < ((90) * (ailevel ** 2 / 64.0))

[State -1, AI Doom Geyser]
type = ChangeState
value = 1000
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132]) && !(stateno = [120,155] && (inguarddist || enemynear,numproj)) && (!enemynear,numproj || enemynear,movetype = H)
triggerall = enemynear,stateno != [120,155] && enemynear,stateno != [5200,5210] && enemynear,statetype != L && enemynear,stateno != [8630,8632]
triggerall = power >= 500 && enemynear,statetype != A
trigger1 = (P2BodyDist X - 8 * fvar(14)) = [10,72]
trigger1 = !inguarddist
trigger1 = random < ((30) * (ailevel ** 2 / 64.0))

[State -1, AI Sentinel Combo]
type = ChangeState
value = 1100
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132]) && !(stateno = [120,155] && (inguarddist || enemynear,numproj)) && (!enemynear,numproj || enemynear,movetype = H)
triggerall = enemynear,stateno != [120,155] && enemynear,stateno != [5200,5210] && enemynear,statetype != L && enemynear,stateno != [8630,8632]
triggerall = power >= 1000 && enemynear,statetype != A
trigger1 = P2BodyDist X = [0,70] && !inguarddist
trigger1 = random < ((15) * (ailevel ** 2 / 64.0))

[State -1, AI Doom Beam]
type = ChangeState
value = 1200
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && power >= 500
trigger1 = (ctrl || stateno = 21) && P2BodyDist X = [150,320] && (!enemynear,numproj || enemynear,movetype = H)
trigger1 = enemynear,statetype != A && enemynear,movetype != A && enemynear,statetype != L
trigger1 = random < ((30) * (ailevel ** 2 / 64.0))
trigger2 = stateno = 1700 && var(28) > 0 && var(12) = 1 && !(var(14) & 1) && !hitpausetime
trigger2 = random < ((1000) * (ailevel ** 2 / 64.0))
trigger3 = stateno = 306 && movecontact && var(12) = 1 && !(var(14) & 1) && !hitpausetime && (P2BodyDist X + cond(enemynear,StageBackEdgeDist < 52, enemynear,StageBackEdgeDist, 52) > 103)
trigger3 = random < ((1000) * (ailevel ** 2 / 64.0))
trigger4 = ctrl && prevstateno = [150,153] && P2BodyDist X = [150,320] && !inguarddist && (!enemynear,numproj || enemynear,movetype = H)
trigger4 = enemynear,movetype != H && enemynear,statetype != L
trigger4 = random < ((250) * (ailevel ** 2 / 64.0))

[State -1, AI Air Doom Beam]
type = ChangeState
value = 1240
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype = A && power >= 500 && var(38) = 0
trigger1 = ctrl && P2BodyDist X = [60,260] && enemynear,statetype = A && enemynear,movetype != H
trigger1 = random < ((15) * (ailevel ** 2 / 64.0))
trigger2 = stateno = 610 && var(24) = 1 && var(12) && !(var(14) & 1) && enemynear,movetype = H
trigger2 = random < ((1000) * (ailevel ** 2 / 64.0))

[State -1, AI Doom Rising]
type = ChangeState
value = 1300
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132])
triggerall = (!enemynear,numproj || enemynear,movetype = H)
triggerall = power >= 500 && enemynear,statetype != L
trigger1 = var(9) = 1300
trigger1 = random < ((900) * (ailevel ** 2 / 64.0))
trigger2 = var(9) = 9 && enemynear,movetype != H
trigger2 = (P2BodyDist X - 7 * fvar(14)) = [-15,55]
trigger2 = P2Dist Y + (fvar(15) * 7 + 0.5 * fvar(17) * 7 ** 2) = [-95,-10]
trigger2 = random < ((350) * (ailevel ** 2 / 64.0))

[State -1, AI Molecular Shield]
type = ChangeState
value = 1400
triggerall = ailevel && roundstate = 2 && numenemy && alive
triggerall = statetype != A && power >= 1000
trigger1 = stateno = 305 && movehit && var(12) = 2 && !(var(14) & 2) && P2BodyDist X <= 62 && !hitpausetime
trigger1 = random < ((1000) * (ailevel ** 2 / 64.0))
trigger2 = stateno = 300 && movehit && var(12) = 2 && (var(14) & 10) = 2 && !hitpausetime
trigger2 = random < ((1000) * (ailevel ** 2 / 64.0))
trigger3 = ctrl && (var(14) & 64) && !(var(14) & 16) && enemynear,stateno = 8632 && enemynear,time > 6
trigger3 = (P2BodyDist X - 16 * fvar(14)) < 60 && ((-enemynear,vel y + (enemynear,vel y ** 2 - 0.56 * enemynear,pos y) ** 0.5) / 0.28) > 16
trigger3 = random < ((1000) * (ailevel ** 2 / 64.0))

[State -1, AI Doombot Rush]
type = ChangeState
value = 1500
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype != A && (ctrl || stateno = 21 || stateno = [120,132]) && !(stateno = [120,155] && (inguarddist || enemynear,numproj)) && (!enemynear,numproj || enemynear,movetype = H)
triggerall = enemynear,stateno != [120,155] && enemynear,stateno != [5200,5210] && enemynear,statetype != L && enemynear,stateno != [8630,8632]
triggerall = power >= 1000 && !numhelper(1510)
trigger1 = P2BodyDist X = [150,300] && enemynear,statetype != A && enemynear,movetype != A
trigger1 = random < ((15) * (ailevel ** 2 / 64.0))
trigger2 = P2BodyDist X = [40,150) && !enemynear,ctrl && enemynear,movetype = I && enemynear,statetype != A
trigger2 = random < ((60) * (ailevel ** 2 / 64.0))

[State -1, AI Guard]
type = ChangeState
value = 120
triggerall = ailevel && roundstate = 2 && numenemy && alive && inguarddist
triggerall = var(9) != 200 && var(9) != 1300
triggerall = !(enemynear,hitdefattr = SCA,AT)
triggerall = (ctrl || stateno = 21) && stateno != [120,155]
trigger1 = random < ((750 + 150 * (enemynear,stateno >= 1000) + 200 * (prevstateno = [5100,5120]) + 100 * (life < lifemax / 2) - 250 * (ailevel < 5)) * (ailevel ** 2 / 64.0))

[State -1, AI Recover near ground]
type = ChangeState
value = 5200
triggerall = ailevel && alive && stateno = 5050 && canrecover
triggerall = vel y > 0 && pos y >= const(movement.air.gethit.groundrecover.ground.threshold)
trigger1 = random < ((300) * (ailevel ** 2 / 64.0))

[State -1, AI Recover in mid air]
type = ChangeState
value = 5210
triggerall = ailevel && alive && stateno = 5050 && canrecover
triggerall = pos y < const(movement.air.gethit.groundrecover.ground.threshold)
triggerall = vel y > const(movement.air.gethit.airrecover.threshold)
trigger1 = random < ((60 + 20 * gethitvar(hitcount)) * (ailevel ** 2 / 64.0))

[State -1, AI Run Forward]
type = ChangeState
value = 60
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype = S && (ctrl || stateno = 21) && stateno != [60,61]
triggerall = enemynear,movetype != A && FrontEdgeBodyDist > 80
triggerall = enemynear,stateno != [8630,8632] && (!enemynear,numproj || enemynear,movetype = H)
trigger1 = P2BodyDist X > 150
trigger1 = random < ((40) * (ailevel ** 2 / 64.0))

[State -1, AI Run Back]
type = ChangeState
value = 70
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(9) != 99
triggerall = statetype = S && ctrl && stateno != [120,155] && BackEdgeBodyDist > 90
triggerall = enemynear,movetype = I && enemynear,statetype = S
trigger1 = !inguarddist && P2BodyDist X < 30
trigger1 = random < ((15) * (ailevel ** 2 / 64.0))

[State -1, AI Jump]
type = ChangeState
value = 40
triggerall = ailevel && roundstate = 2 && numenemy && alive
triggerall = statetype != A && ctrl
trigger1 = prevstateno = 1402 && (var(14) & 16) && enemynear,movetype = H
trigger1 = random < ((1000) * (ailevel ** 2 / 64.0))
trigger1 = (var(9) := 42) > 0
trigger2 = enemynear,numproj > 0 && !inguarddist && P2BodyDist X = [90,240] && enemynear,statetype != A
trigger2 = random < ((60) * (ailevel ** 2 / 64.0))
trigger2 = (var(9) := 42) > 0
trigger3 = P2BodyDist X = [60,140] && enemynear,statetype != A && enemynear,movetype != H && var(9) != 99
trigger3 = random < ((10) * (ailevel ** 2 / 64.0))
trigger3 = (var(9) := 42) > 0

[State -1, AI Walk]
type = ChangeState
value = 21
triggerall = ailevel && roundstate = 2 && numenemy && alive
triggerall = statetype = S && ctrl && stateno != 21 && stateno != 20
triggerall = enemynear,movetype != A
triggerall = enemynear,stateno != [8630,8632]
trigger1 = P2BodyDist X = [28,220]
trigger1 = random < ((100 + 600 * (var(12) > 0) + 300 * (var(9) = 3)) * (ailevel ** 2 / 64.0))
