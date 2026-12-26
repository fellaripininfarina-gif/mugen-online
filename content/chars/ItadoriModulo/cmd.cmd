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
name = "skill_7"
command = /$D, a
time = 50
[command]
name = "skill_8"
command = /$D, b
time = 50
[command]
name = "skill_9"
command = /$D, c
time = 50
[command]
name = "Shallow slash of first Emperor"
command = ~x
time = 50
[command]
name = "FF"
command = F, F
time = 10
[command]
name = "BB"
command = B, B
time = 10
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
name = "recovery"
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

[state 0, taunt]
type = changestate
triggerall = (roundstate = 2) && (ctrl) && (pos y = 0)
trigger1 = (!ailevel) && ((command = "holddown") && (command = "s"))
value = 80

[State 0]
type = ChangeState
triggerall = stateno != 70
triggerall = command = "FF"
triggerall = ailevel = 0
trigger1 = ctrl
trigger2 = stateno = [60,75]
value = ifelse(statetype = A,70,60)

[State 0]
type = ChangeState
triggerall = stateno != 75
triggerall = command = "BB"
triggerall = ailevel = 0
trigger1 = ctrl
trigger2 = stateno = [60,65]
value = ifelse(statetype = A,75,65)

[State 0]
type = ChangeState
triggerall = !numhelper(2000)
triggerall = !numhelper(2010)
triggerall = command = "s"
triggerall = ailevel = 0
trigger1 = ctrl
trigger2 = stateno = [60,65]
Triggerall = statetype != A
value = 500

[State 0]
type = ChangeState
triggerall = !numhelper(2010)
triggerall = statetype != A
triggerall = command = "skill_1"
triggerall = ailevel = 0
triggerall = power >= 1000
trigger1 = ctrl
trigger2 = stateno = [60,65]
value = ifelse(var(10)>0,1020,1000)

[State 0]
type = ChangeState
triggerall = !numhelper(2010)
triggerall = statetype != A
triggerall = command = "skill_2"
triggerall = ailevel = 0
triggerall = power >= 1000
trigger1 = ctrl
trigger2 = stateno = [60,75]
value = 1100

[State 0]
type = ChangeState
triggerall = !numhelper(2010)
triggerall = statetype != A
triggerall = command = "skill_3"
triggerall = ailevel = 0
triggerall = power >= 1000
trigger1 = ctrl
trigger2 = stateno = [60,75]
value = 1200

[State 0]
type = ChangeState
triggerall = !numhelper(2010)
triggerall = statetype != A
triggerall = command = "skill_4"
triggerall = ailevel = 0
triggerall = power >= 1000
trigger1 = ctrl
trigger2 = stateno = [60,75]
value = 1300


[State 0]
type = ChangeState
triggerall = !numhelper(2010)
triggerall = statetype != A
triggerall = command = "skill_5"
triggerall = ailevel = 0
triggerall = power >= 1000
trigger1 = ctrl
trigger2 = stateno = [60,75]
value = 3000

[State 0]
type = ChangeState
triggerall = !numhelper(2010)
triggerall = statetype != A
triggerall = command = "skill_6"
triggerall = ailevel = 0
triggerall = power >= 1500
trigger1 = ctrl
trigger2 = stateno = [60,75]
value = 1500


; Y - 1
[State -1, A]
type = ChangeState
value = 11200
triggerall = command = "y"
triggerall = !numhelper(2010)
Triggerall = statetype != A
trigger1 = ctrl

[State 0]
type = ChangeState
triggerall = !numhelper(2000)
triggerall = !numhelper(2010)
triggerall = statetype != A
triggerall = command = "Shallow slash of first Emperor"
triggerall = ailevel = 0
triggerall = power >= 2000
triggerall = helper(30990),fvar(8) = 1
trigger1 = ctrl
trigger2 = stateno = [60,75]
value = 3100

[State 0]
type = ChangeState
triggerall = !numhelper(2010)
triggerall = command = "skill_7"
triggerall = ailevel = 0
trigger1 = ctrl
value = cond(statetype = A,600,1600)

[State 0]
type = ChangeState
triggerall = !numhelper(2010)
triggerall = power >= cond(statetype = A,0,500)
triggerall = command = "skill_8"
triggerall = ailevel = 0
trigger1 = ctrl
value = cond(statetype = A,610,1700)

[State 0]
type = ChangeState
triggerall = !numhelper(2010)
triggerall = command = "skill_9"
triggerall = ailevel = 0
trigger1 = ctrl
value = cond(statetype = A,620,1800)




[State 0]
type = ChangeState
triggerall = !numhelper(2010)
triggerall = command = "a"
triggerall = ailevel = 0
trigger1 = ctrl
trigger2 = stateno = [60,65]
value = cond(statetype = A,600,200)

[State 0]
type = ChangeState
triggerall = !numhelper(2010)
triggerall = command = "b"
triggerall = ailevel = 0
trigger1 = ctrl
trigger2 = stateno = [60,65]
value = cond(statetype = A,610,300)

[State 0]
type = ChangeState
triggerall = !numhelper(2010)
triggerall = !numexplod(450)
triggerall = statetype != A
triggerall = power >= 400
triggerall = command = "c"
triggerall = ailevel = 0
trigger1 = ctrl
value = 400
[State 0]
type = ChangeState
triggerall = !numhelper(2010)
triggerall = statetype = A
triggerall = command = "c"
triggerall = ailevel = 0
trigger1 = ctrl
value = 620

[statedef 40001]
type = u
sprpriority = 3 
[state 0]
type = palfx
trigger1 = 1
time = 1
add = floor(root, fvar(35) + (floor(sin((time / 6) * (pi)) * (root, fvar(35))))), floor(root, fvar(36) + (floor(sin((time / 6) * (pi)) * (root, fvar(36))))), floor(root, fvar(37) + (floor(sin((time / 6) * (pi)) * (root, fvar(37)))))
[state 0]
type = changeanim
trigger1 = 1
value = root, anim
elem = root, animelemno(0)
ignorehitpause = 1
[state 0]
type = playerpush
trigger1 = 1
value = 0
ignorehitpause = 1
[state 0]
type = turn
trigger1 = facing != root, facing
ignorehitpause = 1
[state 0]
type = nothitby
trigger1 = 1
value = sca, na, np, nt, sa, sp, st, ha, hp, ht
time = -1
ignorehitpause = 1
[state 0]
type = angledraw
trigger1 = 1
scale = 1.0 + (time * .015), 1.0 + (time * .015)
value = 0
[state 0]
type = trans
trigger1 = 1
trans = addalpha
alpha = 120 - ((time) * 12), 150 + ((time) * 12)
[state 0]
type = assertspecial
trigger1 = 1
flag = noshadow

[state 0]
type = destroyself
trigger1 = time = 20