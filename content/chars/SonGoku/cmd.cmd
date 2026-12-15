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

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "ultimate"
triggerall = power >= 3000 && helper(30990),fvar(8) > 0
trigger1 = ctrl
value = 3000

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "skill_1"
triggerall = power >= 1000
trigger1 = ctrl
value = 1400

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "skill_2"
triggerall = power >= 1000
trigger1 = ctrl
value = 1100

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "skill_3"
triggerall = power >= 1000
trigger1 = ctrl
value = ifelse(numhelper(1550),1501,1500)

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "skill_4"
triggerall = power >= 1000
trigger1 = ctrl
value = 1300

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "skill_5"
triggerall = power >= 1000
trigger1 = ctrl
value = ifelse(statetype = A,1003,1000)

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "skill_6"
triggerall = power >= 1000
trigger1 = ctrl
value = 1200

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "a"
trigger1 =  ctrl
value = ifelse(statetype = A,600,200)

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "b" && Command = "holddown"
trigger1 =  ctrl
value = 380

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "b"
trigger1 =  ctrl
value = ifelse(statetype = A,610,210)

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "holddown" && command = "c"
trigger1 =  ctrl
value = 220

[State 0]
type = ChangeState
Triggerall = roundstate = 2
triggerall = ailevel = 0
triggerall = command = "c"
trigger1 =  ctrl
value = ifelse(statetype = A,620,400)

[statedef 30990]
type = u
anim = 6

;var(1) => class
;var(2) => aura type
;var(3) => transform (if exist)
;var(4) => destransform (if exist)
[state 0]
type = null
trigger1 = var(1) := 1
trigger1 = var(2) := 30502
trigger1 = var(3) := 0

[state 0]
type = bindtoroot
trigger1 = 1
pos = 0, 6
ignorehitpause = 1

[state 0]
type = helper
triggerall = !numhelper(var(2))
triggerall = root,stateno = 115
trigger1 = root, time >= 10
stateno = 30500
id = var(2)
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

[state 0]
type = helper
triggerall = !numhelper(30501)
triggerall = root, stateno = 99614
trigger1 = root, time >= 10
stateno = 30500
id = 30501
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

[state > full bar fx]
type = helper
triggerall = roundstate = 2
triggerall = !numhelper(99100)
trigger1 = fvar(8) = 1
stateno = 99100
id = 99100
pos = 0, 0
postype = p1
facing = 1
ownpal = 1
size.xscale = root, const(size.xscale)
size.yscale = root, const(size.yscale)
supermovetime = 999
pausemovetime = 999

[state 0]
type = remappal
trigger1 = 1
source = 3, 0
dest = 3, (root, var(53))

[state 0]
type = helper
triggerall = !numhelper(99999)
trigger1 = (root, stateno = [200, 499]) || (root, stateno = [2200, 2499])
trigger2 = (root, stateno = [600, 699]) || (root, stateno = [2600, 2699])
stateno = 99999
id = 99999
ignorehitpause = 1
supermovetime = 999
pausemovetime = 999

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
triggerall = !((root, stateno = [4000, 4999])  || (enemy, stateno = [4000, 4999]) )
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