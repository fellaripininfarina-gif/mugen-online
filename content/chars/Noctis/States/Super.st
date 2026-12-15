; _________________________________________
;| Character by Kira5472                   |
; ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
;==============================================================================================
;========================================<SUPER MOVES>========================================
;==============================================================================================

;---------------------------------------------------------------------------
;Super Warp Strike 1
[Statedef 3000]
type=S
physics=N
movetype=A
ctrl=0
velset=0,0
sprpriority=1
poweradd=-1000
facep2=1

[State 3000, Anim]
type=changeanim
trigger1=!time
value=3000

[state 3000,Posset]
type=posset
trigger1=!time
y=0

[State 3000, Super Cancel Flag]
type = varset
trigger1 = !time
var(21) = ((prevstateno = [1000, 2999]) && var(7)) || var(20)

[State 3000, Hyper Cancel Flag]
type = varset
trigger1 = !time
var(22) = (prevstateno = [3000, 4999]) && var(8)

[State 3000, CC Reset]
type = palfx
trigger1 = !time
trigger1 = !(var(20) := 0)
time = 1

[State 3000, Corner Push]
type = varset
trigger1 = !time
fvar(5) = 0

[State 3000, Unguardable]
type = VarSet
trigger1 = !time && NumEnemy
trigger1 = (EnemyNear, StateNo != [120,155])
var(17) = 40

[State 3000, Super Cancel Flash]
type = palfx
trigger1 = var(21) || var(22)
trigger1 = !(time % 2) && time <= 12
time = 1
add = 255, 255, 255
ignorehitpause = 1

[State 3000, Super Cancel Juggle]
type = varset
trigger1 = !time
trigger1 = var(21) || var(22)
var(15) = 0
ignorehitpause = 1



[State 3000, Idle]
type = StateTypeSet
trigger1 = AnimElemTime(4) >= 0
moveType = I

[State 0, Sword]
type = Helper
trigger1 = animelem = 3
helpertype = normal
name = "Sword Super"
ID = 1066
stateno = 1066
pos = 60, -40
postype = p1
ownpal = 1

[State 730, Snd]
type = playsnd
trigger1 = !time
value = 730,1
channel = 0
[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 3
value = S1,3
volume = 999

[State 200]
type = ChangeState
trigger1 = helper(1066),stateno = 1068
value = 3001

[State 200, End]
type = ChangeState
trigger1 = !animtime && numhelper(1066) = 0
value = 0
ctrl = 1

;-------------------------------------------------------------------------------
;Super Warp Strike 2
[Statedef 3001]
type    = A
movetype= I
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 3001
sprpriority = 2

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = S40,4
volume = 999

[State 0, VelSet]
type = posadd
trigger1 = animelem = 3
x = p2bodydist x -20;- 15
y = p2bodydist y -10;- 140

[State 0, VelMul]
type = VelMul
trigger1 = time > 0
x = 1.025
y = 1.025

[State 0, VelSet]
type = VelSet
trigger1 = helper(1066),rootdist y > 18
y = -5

[State 0, VelSet]
type = VelSet
trigger1 = helper(1066),rootdist y < 18
y = 5

[State 200, attack]
type = ChangeState
trigger1 = ailevel >= 0 && (p2bodydist x < 50)
value = 3002
ctrl = 0

[State 200, end]
type = ChangeState
trigger1 = numhelper(1066) = 0
trigger2 = !animtime
value = 3005
;-------------------------------------------------------------------------------
;Super Warp Strike Attack - Start
[Statedef 3002]
type    = A
movetype= I
physics = N
juggle  = 1
ctrl = 0
sprpriority = 2

[State 0, VelMul]
type = VelMul
trigger1 = time > 0
x = 1.025
y = 1.025

[State 0, VelSet]
type = VelSet
trigger1 = helper(1066),rootdist y > 18
y = -4

[State 0, VelSet]
type = VelSet
trigger1 = helper(1066),rootdist y < 18
y = 4

[State 200]
type = ChangeState
trigger1 = p2bodydist x < 35
trigger2 = pos y > 0
value = 3003
;-------------------------------------------------------------------------------
;Super Warp Strike Attack
[Statedef 3003]
type    = A
movetype= A
physics = A
juggle  = 1
ctrl = 0
anim = 3002
velset = 0,0
sprpriority = 2

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = 2
y = -4

[State 0, VelSet]
type = VelSet
trigger1 = movecontact = 1
x = -2
y = -6

[State 200, Swing Snd]
type=PlaySnd
trigger1=AnimElem=4
value=1,8
channel=1
[State 200, Voice]
type = PlaySnd
trigger1 = AnimElem = 1 && Random < 200
value = 0,0+random%5
channel = 0

[State 600, Helper]
type = Helper
trigger1 =animelem=4
helpertype = normal ;player
name ="slash"
ID =660
stateno =660
pos = 0,0
postype = p1
ownpal = 1
persistent=0

[State 200, 1]
type = HitDef
triggerall = var(2) = 0
triggerall = !movecontact
trigger1 = 1
attr = A, NA
animtype  = Heavy
damage    = 25
Hitflag = MAFD
getpower = 0,0
guardflag = MA
pausetime = 5,12
hitsound = S2+10*var(44), 12
guardsound = -1 + 0 * (var(32) := 0)
sparkno= -1 + 0 * (var(33) := 8020)
guard.sparkno= -1 + 0 * (var(34) := 8000)
ground.type = High
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = -4,-4
air.velocity = -4,-4
Fall = 1
air.fall = 1
fall.recover = 0
Envshake.time = 20

[State 200, End]
type = ChangeState
trigger1 = animtime = 0
value = 50
ctrl = 1

;-------------------------------------------------------------------------------
;Super Warp Strike - End
[Statedef 3005]
type    = A
movetype= I
physics = A
juggle  = 1
velset = 0,0
ctrl = 0
sprpriority = 2

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = 2
y = -6

[State 200, End]
type = ChangeState
trigger1 = time = 1
value = 50
ctrl = 1


;---------------------------------------------------------------------------
;MAX Warp Strike 1
[StateDef 3050]
type=S
movetype=A
physics=N
poweradd=-2000
ctrl=0
velset=0,0
sprpriority=1
facep2=1

[State 3050, Anim]
type=changeanim
trigger1=!time
value=3000

[state 3050,Posset]
type=posset
trigger1=!time
y=0

[State 3050, Button Detect]
type = VarSet
trigger1 = !Time
var(10) = 3

[State 3050, Super Cancel Flag]
type = VarSet
trigger1 = !Time
var(21) = ((PrevStateNo = [1000,2999]) && var(7)) || var(20)

[State 3050, Hyper Cancel Flag]
type = VarSet
trigger1 = !Time
var(22) = (PrevStateNo = [3000,4999]) && var(8)

[State 3050, Custom Combo Reset]
type = PalFX
trigger1 = !Time
trigger1 = !(var(20) := 0)
time = 1

[State 3050, Corner Push]
type = VarSet
trigger1 = Time = 3
fvar(5) = 0

[State 3050, Unguardable]
type = VarSet
trigger1 = Time = 3 && NumEnemy
trigger1 = (EnemyNear, StateNo != [120,155])
var(17) = 40

[State 3050, Super Cancel Flash]
type = PalFX
trigger1 = var(21) || var(22)
trigger1 = !(Time % 2) && Time <= 12
time = 1
add = 255,255,255
ignoreHitPause = 1

[State 3050, Super Cancel Juggle]
type = VarSet
trigger1 = !Time
trigger1 = var(21) || var(22)
var(15) = 0
ignoreHitPause = 1



[State 3000, Idle]
type = StateTypeSet
trigger1 = AnimElemTime(4) >= 0
moveType = I

[State 0, Sword]
type = Helper
trigger1 = animelem = 3
helpertype = normal
name = "Sword MAX"
ID = 1074
stateno = 1074
pos = 60, -40
postype = p1
ownpal = 1

[State 730, Snd]
type = playsnd
trigger1 = !time
value = 730,1
channel = 0
[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 3
value = S1,3
volume = 999

[State 200]
type = ChangeState
trigger1 = helper(1074),stateno = 1075
value = 3051

[State 200, End]
type = ChangeState
trigger1 = !animtime && numhelper(1074) = 0
value = 0
ctrl = 1

[State 3050, End]
type = ChangeState
trigger1 = !AnimTime
value = 0
ctrl = 1

;-------------------------------------------------------------------------------
;MAX Warp Strike 2
[Statedef 3051]
type    = A
movetype= I
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 3001
sprpriority = 2

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = S40,4
volume = 999

[State 0, VelSet]
type = posadd
trigger1 = animelem = 3
x = p2bodydist x -20;- 15
y = p2bodydist y -10;- 140

[State 0, VelMul]
type = VelMul
trigger1 = time > 0
x = 1.025
y = 1.025

[State 0, VelSet]
type = VelSet
trigger1 = helper(1074),rootdist y > 18
y = -5

[State 0, VelSet]
type = VelSet
trigger1 = helper(1074),rootdist y < 18
y = 5

[State 200, attack]
type = ChangeState
trigger1 = ailevel >= 0 && (p2bodydist x < 50)
value = 3052
ctrl = 0

[State 200, end]
type = ChangeState
trigger1 = numhelper(1074) = 0
trigger2 = !animtime
value = 3055
;-------------------------------------------------------------------------------
;MAX Warp Strike Attack - Start
[Statedef 3052]
type    = A
movetype= I
physics = N
juggle  = 1
ctrl = 0
sprpriority = 2

[State 0, VelMul]
type = VelMul
trigger1 = time > 0
x = 1.025
y = 1.025

[State 0, VelSet]
type = VelSet
trigger1 = helper(1074),rootdist y > 18
y = -4

[State 0, VelSet]
type = VelSet
trigger1 = helper(1074),rootdist y < 18
y = 4

[State 200]
type = ChangeState
trigger1 = p2bodydist x < 35
trigger2 = pos y > 0
value = 3053
;-------------------------------------------------------------------------------
;MAX Warp Strike Attack
[Statedef 3053]
type    = S
movetype= A
physics = N
juggle  = 1
ctrl = 0
anim = 3052
velset = 0,0
sprpriority = 2

[State 0, PosSet]
type = PosSet
trigger1 = !time
y = 0

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = 0
y = 0

[State 200, Swing Snd]
type=PlaySnd
trigger1=AnimElem=4
value=1,8
channel=1
[State 200, Voice]
type = PlaySnd
trigger1 = AnimElem = 1 && Random < 200
value = 0,0+random%5
channel = 0
[State 200, Voice]
type = PlaySnd
trigger1 = AnimElem = 7
value = 1200,0
channel = 0

[State 600, Helper]
type = Helper
trigger1 =animelem=4
helpertype = normal ;player
name ="slash"
ID =350
stateno =350
pos = 0,0
postype = p1
ownpal = 1
persistent=0

[State 200, 1]
type = HitDef
triggerall = !movecontact
trigger1 = 1
attr = A, NA
animtype  = Heavy
damage    = 25
Hitflag = MAFD
getpower = 0,0
guardflag = MA
pausetime = 5,50
hitsound = S2+10*var(44), 12
guardsound = s130, 2
sparkno= -1 + 0 * (var(33) := 8020)
guard.sparkno= -1 + 0 * (var(34) := 8000)
ground.type = low
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = -2
air.velocity = -2,0
Fall = 0
air.fall = 0
fall.recover = 0
Envshake.time = 20

[State 600, Helper]
type = Helper
trigger1 =animelem=8
helpertype = normal ;player
name ="MAX Warp Strike Weapon 1"
ID =3056
stateno =3056
pos = -100,-30
postype = p1
ownpal = 1
persistent=0
[State 600, Helper]
type = Helper
trigger1 =animelem=8
helpertype = normal ;player
name ="MAX Warp Strike Weapon 2"
ID =3057
stateno =3057
pos = -75,-50
postype = p1
ownpal = 1
persistent=0
[State 600, Helper]
type = Helper
trigger1 =animelem=8
helpertype = normal ;player
name ="MAX Warp Strike Weapon 3"
ID =3058
stateno =3058
pos = -100,-70
postype = p1
ownpal = 1
persistent=0
[State 600, Helper]
type = Helper
trigger1 =animelem=8
helpertype = normal ;player
name ="MAX Warp Strike Weapon 4"
ID =3059
stateno =3059
pos = -75,-90
postype = p1
ownpal = 1
persistent=0

[State 200, End]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;Super Flare Drive
[Statedef 3100]
type=S
physics=N
movetype=A
ctrl=0
velset=0,0
sprpriority=1
poweradd=-1000
facep2=1

[State 3000, Anim]
type=changeanim
trigger1=!time
value=3100

[state 3000,Posset]
type=posset
trigger1=!time
y=0

[State 3000, Super Cancel Flag]
type = varset
trigger1 = !time
var(21) = ((prevstateno = [1000, 2999]) && var(7)) || var(20)

[State 3000, Hyper Cancel Flag]
type = varset
trigger1 = !time
var(22) = (prevstateno = [3000, 4999]) && var(8)

[State 3000, CC Reset]
type = palfx
trigger1 = !time
trigger1 = !(var(20) := 0)
time = 1

[State 3000, Corner Push]
type = varset
trigger1 = !time
fvar(5) = 0

[State 3000, Unguardable]
type = VarSet
trigger1 = !time && NumEnemy
trigger1 = (EnemyNear, StateNo != [120,155])
var(17) = 40

[State 3000, Super Cancel Flash]
type = palfx
trigger1 = var(21) || var(22)
trigger1 = !(time % 2) && time <= 12
time = 1
add = 255, 255, 255
ignorehitpause = 1

[State 3000, Super Cancel Juggle]
type = varset
trigger1 = !time
trigger1 = var(21) || var(22)
var(15) = 0
ignorehitpause = 1


[State 730, Snd]
type = playsnd
trigger1 = !time
value = 730,1
channel = 0

[State 0, Sword]
type = Helper
trigger1 = animelem = 3
helpertype = normal
name = "Super Flare Drive Explosion"
ID = 3105
stateno = 3105
pos = -50, -40
postype = p2
ownpal = 1
size.xscale = .7
size.yscale = .7

[State 200, Type]
type=statetypeset
trigger1= animelemtime(14)>=0
movetype=I

[State 200, End]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;MAX Flare Drive
[Statedef 3150]
type=S
physics=N
movetype=A
ctrl=0
velset=0,0
sprpriority=1
poweradd=-2000
facep2=1

[State 3050, Anim]
type=changeanim
trigger1=!time
value=3150

[state 3050,Posset]
type=posset
trigger1=!time
y=0

[State 3050, Button Detect]
type = VarSet
trigger1 = !Time
var(10) = 3

[State 3050, Super Cancel Flag]
type = VarSet
trigger1 = !Time
var(21) = ((PrevStateNo = [1000,2999]) && var(7)) || var(20)

[State 3050, Hyper Cancel Flag]
type = VarSet
trigger1 = !Time
var(22) = (PrevStateNo = [3000,4999]) && var(8)

[State 3050, Custom Combo Reset]
type = PalFX
trigger1 = !Time
trigger1 = !(var(20) := 0)
time = 1

[State 3050, Corner Push]
type = VarSet
trigger1 = Time = 3
fvar(5) = 0

[State 3050, Unguardable]
type = VarSet
trigger1 = Time = 3 && NumEnemy
trigger1 = (EnemyNear, StateNo != [120,155])
var(17) = 40

[State 3050, Super Cancel Flash]
type = PalFX
trigger1 = var(21) || var(22)
trigger1 = !(Time % 2) && Time <= 12
time = 1
add = 255,255,255
ignoreHitPause = 1

[State 3050, Super Cancel Juggle]
type = VarSet
trigger1 = !Time
trigger1 = var(21) || var(22)
var(15) = 0
ignoreHitPause = 1


[State 730, Snd]
type = playsnd
trigger1 = !time
value = 730,1
channel = 0

[State 0, Sword]
type = Helper
trigger1 = animelem = 3
helpertype = normal
name = "Super Flare Drive Explosion"
ID = 3105
stateno = 3105
pos = -50, -40
postype = p2
ownpal = 1
size.xscale = .7
size.yscale = .7

[State 200]
type = ChangeState
trigger1 = animtime = 0
value = 3152

;---------------------------------------------------------------------------
;MAX Flare Drive Success
[Statedef 3151]
type=S
physics=N
movetype=A
ctrl=0
velset=0,0
sprpriority=1
facep2=1

[State 3050, Anim]
type=changeanim
trigger1=!time
value=3151

[State 200, End]
type = ChangeState
trigger1 = animtime = 0
value = 3152

;---------------------------------------------------------------------------
;MAX Flare Drive Attack 1
[Statedef 3152]
type = A
physics = N
moveType = A
ctrl=0
velset=0,0
sprpriority=1
facep2=1

[State 0, PosSet]
type = PosSet
trigger1 = !time
y = (enemynear,pos Y)
x = (enemynear,pos X) - (180*facing)

[State 0, VelSet]
type = VelSet
trigger1 = animelem = 2
x = 15

[State 3050, Anim]
type=changeanim
trigger1=!time
value=3152

[State 730, Snd]
type = playsnd
trigger1 = !time
value = 1400,0
channel = 0

[State 200, End]
type = ChangeState
trigger1 = p2bodydist x < 50
value = 3153

;---------------------------------------------------------------------------
;MAX Flare Drive Attack 2
[Statedef 3153]
type = A
physics = N
moveType = A
ctrl=0
velset=0,0
sprpriority=1
facep2=1

[State 3050, Anim]
type=changeanim
trigger1=!time
value=3153

[State 630, Helper]
type = Helper
trigger1 =!time
helpertype = normal ;player
name ="slash"
ID =662
stateno =662
pos = 0,0
postype = p1
ownpal = 1
persistent=0

[State 240, Swing Snd]
type=playsnd
trigger1=!time
value=1,8
channel=1

[State 650, Hit]
type=hitdef
trigger1= !time
forcenofall = !var(20)
attr = A,NA
hitflag = MAF
guardflag = HA
damage = 14, 3
getpower = 0
givepower = 2, 2
pausetime = 6, 6
guard.pausetime = 6, 6
animtype = Hard
air.animtype = Back
fall.animtype = Back
ground.type = High
air.type = Low
ground.hittime = 12 + 4*var(9)
ground.slidetime = 12 + 4*var(9)
guard.hittime = 18
air.hittime = 120
airguard.ctrltime = 16
ground.velocity = -6, 0
ground.cornerPush.velOff = 0
guard.velocity = -4
guard.cornerPush.velOff = 0
air.velocity = -6.46, 1
air.cornerPush.velOff = 0
airguard.velocity = -5, 0
airguard.cornerPush.velOff = 0
yAccel = 0.58
fall = 1
air.fall = 1
fall.recover = 0
guardsound = -1 + 0*(var(32):=0)
sparkNo=-1 + 0 * (var(33) := 8022)
guard.sparkNo=-1 + 0 * (var(34) := 8000)
sparkXY=-10 + 0 * (var(35) := 88), var(36) := -48
hitsound=S2+10*var(44), 14
palfx.time = 12*var(9)
palfx.add = 255,255,255
palfx.sinadd= -255,-255,-255,48

[State 600, Gravity]
type = Gravity
trigger1 = Time >= 10

[State 200, Type]
type=statetypeset
trigger1= animelemtime(2)>=0
movetype=I

[State 620, End]
type=changestate
trigger1= pos y>-vel y
value=52

;---------------------------------------------------------------------------
;Super Blizzard Spike
[Statedef 3200]
type=S
physics=N
movetype=A
ctrl=0
velset=0,0
sprpriority=1
poweradd=-1000
facep2=1

[State 3000, Anim]
type=changeanim
trigger1=!time
value=3200

[state 3000,Posset]
type=posset
trigger1=!time
y=0

[State 3000, Super Cancel Flag]
type = varset
trigger1 = !time
var(21) = ((prevstateno = [1000, 2999]) && var(7)) || var(20)

[State 3000, Hyper Cancel Flag]
type = varset
trigger1 = !time
var(22) = (prevstateno = [3000, 4999]) && var(8)

[State 3000, CC Reset]
type = palfx
trigger1 = !time
trigger1 = !(var(20) := 0)
time = 1

[State 3000, Corner Push]
type = varset
trigger1 = !time
fvar(5) = 0

[State 3000, Unguardable]
type = VarSet
trigger1 = !time && NumEnemy
trigger1 = (EnemyNear, StateNo != [120,155])
var(17) = 40

[State 3000, Super Cancel Flash]
type = palfx
trigger1 = var(21) || var(22)
trigger1 = !(time % 2) && time <= 12
time = 1
add = 255, 255, 255
ignorehitpause = 1

[State 730, Snd]
type = playsnd
trigger1 = !time
value = 730,1
channel = 0

[State 0, Hitbox]
type = Helper
trigger1 = animelem = 2
helpertype = normal
name = "Blizzard Hitbox"
ID = 3200
stateno = 3206
pos = 10, 0
postype = p1
ownpal = 1

[State 0, VelSet]
type = VelSet
trigger1 = animelem = 15
x = 15
[State 1200, VelMul]
type = VelMul
trigger1 = animelem = 16
x = .75

[State 410, Swing Snd]
type=Playsnd
trigger1=AnimElem=15
value=1,7
channel=1
[State 101, Snd]
type = playsnd
trigger1 = animelem = 14
value = 1400, 0
channel = 0

[State 101, Snd]
type = playsnd
trigger1 = animelem = 16
value = 101,0
channel = -1

[State 101, Dust]
type = explod
trigger1 = !time
anim = 8104
sprpriority = 3
postype = p1
pos = 0, 0
vel = 0, 0
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 650, Hit]
type=hitdef
trigger1= !time
attr = A,NA
hitflag = MAF
guardflag = HA
damage = 14, 3
getpower = 0
givepower = 2, 2
pausetime = 6, 6
guard.pausetime = 6, 6
animtype = Hard
air.animtype = Back
fall.animtype = Back
ground.type = low
air.type = Low
ground.hittime = 12 + 4*var(9)
ground.slidetime = 12 + 4*var(9)
guard.hittime = 18
air.hittime = 120
airguard.ctrltime = 16
ground.velocity = -9, 0
ground.cornerPush.velOff = 0
guard.velocity = -9
guard.cornerPush.velOff = 0
air.velocity = -9.46, -5.25
air.cornerPush.velOff = 0
airguard.velocity = -5, 0
airguard.cornerPush.velOff = 0
yAccel = 0.58
fall = 1
air.fall = 1
fall.recover = 0
guardsound = s130, 2
sparkNo=-1 + 0 * (var(33) := 8022)
guard.sparkNo=-1 + 0 * (var(34) := 8000)
sparkXY=-10 + 0 * (var(35) := 88), var(36) := -48
hitsound=S2+10*var(44), 14
palfx.time = 12*var(9)
palfx.add = 255,255,255
palfx.sinadd= -255,-255,-255,48

[State 200, Type]
type=statetypeset
trigger1= animelemtime(16)>=0
movetype=I

[State 200, End]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;MAX Blizzard Spike
[Statedef 3250]
type=S
physics=N
movetype=A
ctrl=0
velset=0,0
sprpriority=1
poweradd=-2000
facep2=1

[State 3000, Anim]
type=changeanim
trigger1=!time
value=3200

[state 3000,Posset]
type=posset
trigger1=!time
y=0

[State 3050, Button Detect]
type = VarSet
trigger1 = !Time
var(10) = 3

[State 3050, Super Cancel Flag]
type = VarSet
trigger1 = !Time
var(21) = ((PrevStateNo = [1000,2999]) && var(7)) || var(20)

[State 3050, Hyper Cancel Flag]
type = VarSet
trigger1 = !Time
var(22) = (PrevStateNo = [3000,4999]) && var(8)

[State 3050, Custom Combo Reset]
type = PalFX
trigger1 = !Time
trigger1 = !(var(20) := 0)
time = 1

[State 3050, Corner Push]
type = VarSet
trigger1 = Time = 3
fvar(5) = 0

[State 3050, Unguardable]
type = VarSet
trigger1 = Time = 3 && NumEnemy
trigger1 = (EnemyNear, StateNo != [120,155])
var(17) = 40

[State 3050, Super Cancel Flash]
type = PalFX
trigger1 = var(21) || var(22)
trigger1 = !(Time % 2) && Time <= 12
time = 1
add = 255,255,255
ignoreHitPause = 1

[State 3050, Super Cancel Juggle]
type = VarSet
trigger1 = !Time
trigger1 = var(21) || var(22)
var(15) = 0
ignoreHitPause = 1


[State 730, Snd]
type = playsnd
trigger1 = !time
value = 730,1
channel = 0

[State 0, Hitbox]
type = Helper
trigger1 = animelem = 2
helpertype = normal
name = "Blizzard Hitbox"
ID = 3200
stateno = 3206
pos = 10, 0
postype = p1
ownpal = 1

[State 0, VelSet]
type = VelSet
trigger1 = animelem = 15
x = 15
[State 1200, VelMul]
type = VelMul
trigger1 = animelem = 16
x = .75

[State 410, Swing Snd]
type=Playsnd
trigger1=AnimElem=15
value=1,7
channel=1
[State 101, Snd]
type = playsnd
trigger1 = animelem = 14
value = 1400, 0
channel = 0

[State 101, Snd]
type = playsnd
trigger1 = animelem = 16
value = 101,0
channel = -1

[State 101, Dust]
type = explod
trigger1 = !time
anim = 8104
sprpriority = 3
postype = p1
pos = 0, 0
vel = 0, 0
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 650, Hit]
type=hitdef
trigger1= !(movecontact%2)
attr = A,NA
hitflag = MAF
guardflag = HA
damage = 4, 1
getpower = 0
givepower = 2, 2
pausetime = 6, 6
guard.pausetime = 6, 6
animtype = Hard
air.animtype = Back
fall.animtype = Back
ground.type = low
air.type = Low
ground.hittime = 12 + 4*var(9)
ground.slidetime = 12 + 4*var(9)
guard.hittime = 18
air.hittime = 120
airguard.ctrltime = 16
ground.velocity = -9, 0
ground.cornerPush.velOff = 0
guard.velocity = -4
guard.cornerPush.velOff = 0
air.velocity = -9.46, -1
air.cornerPush.velOff = 0
airguard.velocity = -5, 0
airguard.cornerPush.velOff = 0
yAccel = 0.58
fall = 1
air.fall = 1
fall.recover = 0
guardsound = s130, 2
sparkNo=-1 + 0 * (var(33) := 8022)
guard.sparkNo=-1 + 0 * (var(34) := 8000)
sparkXY=-10 + 0 * (var(35) := 88), var(36) := -48
hitsound=S2+10*var(44), 14
palfx.time = 12*var(9)
palfx.add = 255,255,255
palfx.sinadd= -255,-255,-255,48

[State 200, Type]
type=statetypeset
trigger1= animelemtime(16)>=0
movetype=I

[State 200, End]
type = ChangeState
trigger1 = animtime = 0
value = 0
ctrl = 1
;------------------------------------------------------------------
;Warp-Drive
[Statedef 3300]
type=S
movetype=A
physics=N
anim=3300
poweradd=-3000
ctrl=0
velset=0,0
sprpriority=1
facep2=1

[State 3400, No Corner Push]
type=VarSet
trigger1=!time
fvar(5)=0
[State 3400, Unguardable]
type=VarSet
trigger1=!time && NumEnemy
trigger1=(EnemyNear, StateNo !=[120,155])
var(17)=50
[State 3400, Super Cancel Flag]
type=VarSet
trigger1=!Time
var(21)=(PrevStateNo=[1000,2999]) && var(6)
[State 3400, Hyper Cancel Flag]
type=VarSet
trigger1=!Time
var(22)=(PrevStateNo=[3000,4999]) && var(7)
[State 3400, Super Cancel Flash]
type=PalFX
trigger1=var(21) || var(22)
trigger1=!(Time % 2) && Time <=12
time=1
add=255,255,255
ignoreHitPause=1
[State 3400, Super Cancel Juggle Reset]
type=VarSet
trigger1=!Time
trigger1=var(21) || var(22)
var(15)=0
ignoreHitPause=1


[State 3400, Voice]
type=PlaySnd
trigger1 =!time
value=3400,0
channel=0
volumescale = 999

[State 3400, NotHitBy]
type=NotHitBy
trigger1=AnimElemTime(3) < 0
time=1
value=SCA

[State 3000, Idle]
type = StateTypeSet
trigger1 = AnimElemTime(4) >= 0
moveType = I

[State 0, Sword]
type = Helper
trigger1 = animelem = 3
helpertype = normal
name = "Heavy Sword"
ID = 1070
stateno = 1070
pos = 60, -40
postype = p1
ownpal = 1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = animelem = 3
value = S1,3
volume = 999

[State 200]
type = ChangeState
trigger1 = helper(1070),stateno = 1071
trigger2 = helper(1070),stateno = 1072
value = 3310

[State 200, End]
type = ChangeState
trigger1 = time > 100 && numhelper(1070) = 0
value = 3301

;----------------------------------------------------------------------
;Warp-Drive Miss
[Statedef 3301]
type = S
movetype = I
physics = N
ctrl = 0
anim = 3301
poweradd = 0
sprpriority = 1

[State 3400, End]
type = ChangeState
trigger1 = !AnimTime
value = 0
ctrl = 1

;-------------------------------------------------------------------------------
; Warp-Drive Success
[Statedef 3310]
type    = S
movetype= I
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 3310
sprpriority = 2

[State 0, PlaySnd]
type = PlaySnd
trigger1 = time = 0
value = S40,4
volume = 999

[State 0, VelSet]
type = posadd
trigger1 = animelem = 3
x = p2bodydist x -20;- 15

[State 0, VelMul]
type = VelMul
trigger1 = time > 0
x = 1.025

[State 200, attack]
type = ChangeState
trigger1 = ailevel >= 0 && (p2bodydist x < 50)
value = 3311
ctrl = 0

[State 200, end]
type = null;ChangeState
trigger1 = numhelper(1070) = 0
trigger2 = !animtime
value = 3312

;-------------------------------------------------------------------------------
; Warp-Drive Attack
[Statedef 3311]
type    = S
movetype= A
physics = N
juggle  = 1
ctrl = 0
anim = 3311
velset = 0,0
sprpriority = 2
poweradd = 100

[State 0, PlaySnd]
type = PlaySnd
triggerall = var(2) = 0
trigger1 = time = 0
value = S0,13
volume = 999
[State 0, PlaySnd]
type = PlaySnd
triggerall = var(2) = 0
trigger1 = time = 0
value = S0,13
volume = 999

[State 0, PlaySnd]
type = PlaySnd
triggerall = var(2) = 1
trigger1 = time = 0
value = S0,28
volume = 999
[State 0, PlaySnd]
type = PlaySnd
triggerall = var(2) = 1
trigger1 = time = 0
value = S0,28
volume = 999

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = 2

[State 0, VelSet]
type = VelSet
trigger1 = movecontact = 1
x = 0

[State 200, Swing Snd]
type=PlaySnd
trigger1=AnimElem=3
value=1,8
channel=1
[State 200, Voice]
type = PlaySnd
trigger1 = AnimElem = 1 && Random < 200
value = 0,0+random%5
channel = 0

[State 600, Helper]
type = Helper
trigger1 =animelem=3
helpertype = normal ;player
name ="slash"
ID =660
stateno =660
pos = 0,0
postype = p1
ownpal = 1
persistent=0

[State 200, 1]
type = HitDef
triggerall = var(2) = 0
triggerall = !movecontact
trigger1 = 1
attr = A, HA
animtype  = Heavy
damage    = 80
Hitflag = MAFD
getpower = 0,0
guardflag = MA
pausetime = 50,50
hitsound = S2+10*var(44), 12
guardsound = s130, 2
sparkno= -1 + 0 * (var(33) := 8020)
guard.sparkno= -1 + 0 * (var(34) := 8000)
ground.type = High
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = -15,-6
air.velocity = -15,-4
Fall = 1
air.fall = 1
fall.recover = 0
Envshake.time = 35
envshake.ampl = Ifelse(random<=500,-6,6)

[State 200, End]
type = ChangeState
trigger1 = animtime = 0
value = 3312

;-------------------------------------------------------------------------------
; Warp-Drive End
[Statedef 3312]
type    = S
movetype= I
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
sprpriority = 2

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = !time
value = 3312

[State 200, End]
type = ChangeState
trigger1 = !animtime
value = 0
ctrl = 1
;------------------------------------------------------------------
;The Royal Arms
[Statedef 3400]
type=S
movetype=A
physics=N
anim=3400
poweradd=-3000
ctrl=0
velset=0,0
sprpriority=1
facep2=1

[State 3400, No Corner Push]
type=VarSet
trigger1=!time
fvar(5)=0
[State 3400, Unguardable]
type=VarSet
trigger1=!time && NumEnemy
trigger1=(EnemyNear, StateNo !=[120,155])
var(17)=50
[State 3400, Super Cancel Flag]
type=VarSet
trigger1=!Time
var(21)=(PrevStateNo=[1000,2999]) && var(6)
[State 3400, Hyper Cancel Flag]
type=VarSet
trigger1=!Time
var(22)=(PrevStateNo=[3000,4999]) && var(7)
[State 3400, Super Cancel Flash]
type=PalFX
trigger1=var(21) || var(22)
trigger1=!(Time % 2) && Time <=12
time=1
add=255,255,255
ignoreHitPause=1
[State 3400, Super Cancel Juggle Reset]
type=VarSet
trigger1=!Time
trigger1=var(21) || var(22)
var(15)=0
ignoreHitPause=1

[State 3400, Voice]
type=PlaySnd
trigger1 =!time
value=3400,0
channel=0
volumescale = 999

[State 3400, NotHitBy]
type=NotHitBy
trigger1=AnimElemTime(18) < 0
time=1
value=SCA

[State 3400, VelSet]
type = VelSet
trigger1 =Animelem =18
x = 12

[State 3400, Dust Helper]
type = Helper
trigger1 = Animelem =18
helperType = Normal
stateNo = 8103
ID = 8100
name = "Dash Dust"
posType = P1
pauseMoveTime = 255
superMoveTime = 255
ownPal = 1
[State 3400, Starting Dash snd]
type = PlaySnd
trigger1 = Animelem =18
value = 100, 2
channel = 5

[State 3400, No Spark]
type = VarSet
trigger1 =1
var(33)=0
ignorehitpause =1

[State 0, Explod]
type = Explod
trigger1 = animelem = 3
anim = 3402
ID = 3400
pos = 70,-30
postype = p1  ;p2,front,back,left,right
facing = 1
vfacing = 1
bindtime = 1
removetime = 42
pausemovetime = 42
supermovetime = 42
scale = 1.5,1.5
sprpriority = 2

[State 3400, Hit]
type=HitDef
trigger1 = !time
id=3400
attr=S, HA
damage=0, 12
priority=4, hit
animtype=Hard
kill=0
guard.kill=0
numhits=0
getpower=0,0
givepower=20,20
guardflag=MA
hitflag=MAF
hitsound=S2,11
guardsound=S130,0
pausetime=1,1
guard.pausetime=12,12
sparkNo=-1
guard.sparkNo=-1 + 0 * (var(34) :=8001)
sparkXY=-10 + 0 * (var(35) :=49), var(36) :=-48
air.animtype=Back
fall.animtype=Back
ground.type=Low
air.type=Low
ground.slidetime=12
ground.hittime =12
guard.hittime=12
ground.velocity=0
air.velocity=0
guard.velocity=-8
airguard.velocity=-8, -2
airguard.ctrlTime=10
ground.cornerPush.velOff=0
guard.cornerPush.velOff=0
air.cornerPush.velOff=0
yaccel=.5
air.fall=1
fall.recover=0
forcestand=1
palFX.time=12 * var(9)
palFX.add=255,255,255
palFX.sinAdd=-255,-255,-255,48
;envshake.time=8
;envshake.ampl=4
;envShake.freq=120

[State 3400, p2state]
type=null;targetstate
trigger1= movehit && numtarget(3400)
trigger1= target(3400),Movetype=H
ID=3400
value=3425
ignorehitpause=1
[State 3400, p1state]
type=changestate
trigger1= movehit && numtarget(3400)
trigger1= target(3400),Movetype=H
value=3410
ignorehitpause=1

[State 3400, End]
type=ChangeState
trigger1=Time>=87|moveguarded
value=3401
;----------------------------------------------------------------------
;The Royal Arms Miss
[Statedef 3401]
type = S
movetype = I
physics = N
ctrl = 0
anim = 3401
poweradd = 0
sprpriority = 1

[State 3400, VelMul]
type = VelMul
trigger1 =1
x = .75

[State 3400, Skid Snd]
type = PlaySnd
trigger1 = AnimElem = 1
value = 101,0
[State 3400, Skid Dust]
type = Explod
trigger1 = AnimElem = 1
anim = 8104
sprPriority=3
posType = P1
pos = -10,3
vel = 0,0
scale = 0.5,0.5
pauseMovetime = -1
superMoveTime = -1
ownpal = 1

[State 3400, End]
type = ChangeState
trigger1 = !AnimTime
value = 0
ctrl = 1

;----------------------------------------------------------------------
;The Royal Arms - Success Attack 1
[Statedef 3410]
type = S
movetype = A
physics = N
ctrl = 0
velset = 0,0
anim = 3410
poweradd = 0
sprpriority = 2

[State 3410, AssertSpecial]
type = AssertSpecial
trigger1 =1
flag = noautoturn

[State 3410, ScreenBound]
type = ScreenBound
trigger1 =1
value = 1
movecamera = 0,1
ignorehitpause =1

[State 3410, PosSet]
type = PosSet
trigger1 = !time
y=0
x=-50*facing

[State 3410, TargetFacing]
type = TargetFacing
triggerall = NumTarget
trigger1=!time
value =-1
ID = 3400
ignorehitpause =1
[State 3410, TargetState]
type = TargetState
triggerall = NumTarget
trigger1=!time
ID=3400
value = 3426
[State 3410, TargetState]
type = TargetState
triggerall = NumTarget
trigger1=animelemtime(4)=0
trigger2=animelemtime(8)=0
trigger3=animelemtime(9)=0
ID=3400
value = 3425
[State 3410, TargetState]
type = TargetState
triggerall = NumTarget
trigger1=animelemtime(10)=0
trigger2=animelemtime(11)=0
trigger3=animelemtime(12)=0
value = 3426

[State 3410, Trans]
type = Trans
trigger1 =time<=12
trans = AddAlpha
alpha = 0+(36*time),256-(36*time)
ignorehitpause =1

[State 200, Voice]
type = PlaySnd
trigger1 = AnimElem = 4
value = 0,0
channel = -1

[State 3410, SND]
type = playsnd
trigger1=animelemtime(4)=0
trigger2=animelemtime(8)=0
trigger3=animelemtime(9)=0
trigger4=animelemtime(10)=0
trigger5=animelemtime(11)=0
trigger6=animelemtime(12)=0
value = 1,2
channel=1

[State 3410, Hit snd]
type=PlaySnd
triggerall = NumTarget
trigger1=animelemtime(4)=0
trigger2=animelemtime(8)=0
trigger3=animelemtime(9)=0
trigger4=animelemtime(10)=0
trigger5=animelemtime(11)=0
trigger6=animelemtime(12)=0
value=2,15
channel=12
[State 3410, EnvShake]
type = EnvShake
triggerall = NumTarget
trigger1=animelemtime(4)=0
trigger2=animelemtime(8)=0
trigger3=animelemtime(9)=0
trigger4=animelemtime(10)=0
trigger5=animelemtime(11)=0
trigger6=animelemtime(12)=0
time = 12
freq = 60
ampl = Ifelse(random<500,5,-5)

[State 3410, HitSpark]
type=Helper
triggerall = NumTarget
trigger1=animelemtime(4)=0
trigger2=animelemtime(8)=0
trigger3=animelemtime(9)=0
trigger4=animelemtime(10)=0
trigger5=animelemtime(11)=0
trigger6=animelemtime(12)=0
helperType=Normal
stateNo=8015
ID=8000
name="Spark"
posType=P2
pos = ceil(-10*const(size.xscale)),-60
facing=-1
ownPal=1
size.xScale=1
size.yScale=1
pauseMoveTime=65535
superMoveTime=65535

[State 3410, Sword 1]
type=Helper
trigger1=animelemtime (7) = 0
helperType=Normal
stateNo=3430
ID=3430
name="Sword 1"
posType=P2
pos = 90,-140
facing=-1
ownPal=1
size.xScale=1.5
size.yScale=1.5
pauseMoveTime=65535
superMoveTime=65535

[State 3410, Sword 2]
type=Helper
trigger1=animelemtime(8)=0
helperType=Normal
stateNo=3431
ID=3431
name="Sword 2"
posType=P2
pos = -90,-140
facing=-1
ownPal=1
size.xScale=1.5
size.yScale=1.5
pauseMoveTime=65535
superMoveTime=65535

[State 3410, Lance]
type=Helper
trigger1=animelemtime(9)=0
helperType=Normal
stateNo=3432
ID=3432
name="Lance"
posType=P2
pos = 120,-30
facing=-1
ownPal=1
size.xScale=1.5
size.yScale=1.5
pauseMoveTime=65535
superMoveTime=65535

[State 3410, Sword 3]
type=Helper
trigger1=animelemtime(10)=0
helperType=Normal
stateNo=3433
ID=3433
name="Sword 3"
posType=P2
pos = -90,40
facing=-1
ownPal=1
size.xScale=1.5
size.yScale=1.5
pauseMoveTime=65535
superMoveTime=65535

[State 3410, Sword 4]
type=Helper
trigger1=animelemtime(11)=0
helperType=Normal
stateNo=3434
ID=3434
name="Sword 4"
posType=P2
pos = 0,50
facing=-1
ownPal=1
size.xScale=1.5
size.yScale=1.5
pauseMoveTime=65535
superMoveTime=65535

[State 3410, HitAdd]
type = HitAdd
triggerall = NumTarget
trigger1=animelemtime(4)=0
trigger2=animelemtime(8)=0
trigger3=animelemtime(9)=0
trigger4=animelemtime(10)=0
trigger5=animelemtime(11)=0
trigger6=animelemtime(12)=0
value = 1

[State 3410, TargetLifeAdd]
type = TargetLifeAdd
trigger1 =Numtarget
trigger1=animelemtime(4)=0
trigger2=animelemtime(8)=0
trigger3=animelemtime(9)=0
trigger4=animelemtime(10)=0
trigger5=animelemtime(11)=0
trigger6=animelemtime(12)=0
value =floor(-20*fvar(10))
kill = 0

[State 3410, VelSet]
type = VelSet
trigger1 =animelemtime (6)=0
x = 50

[State 3410, VelMul]
type = VelMul
trigger1 =1
x = .75

[State 3410, End]
type = ChangeState
trigger1 = !AnimTime
value = 3411

;----------------------------------------------------------------------
;The Royal Arms - Attack 2
[Statedef 3411]
type = S
movetype = A
physics = N
ctrl = 0
velset = 0,0
anim = 3411
poweradd = 0
sprpriority = 2

[State 3410, AssertSpecial]
type = AssertSpecial
trigger1 =1
flag = noautoturn

[State 3410, ScreenBound]
type = ScreenBound
trigger1 =1
value = 1
movecamera = 0,1
ignorehitpause =1

[State 3410, PosSet]
type = PosSet
trigger1 = !time
x=75*facing

[State 200, Voice]
type = PlaySnd
trigger1 = AnimElem = 2
value = 0,10
channel = -1

[State 3410, TargetFacing]
type = TargetFacing
triggerall = NumTarget
trigger1=!time
value =-1
ID = 3400
ignorehitpause =1
[State 3410, TargetState]
type = TargetState
triggerall = NumTarget
trigger1=animelemtime(2)=0
trigger2=animelemtime(3)=0
ID=3400
value = 3425
[State 3410, TargetState]
type = TargetState
triggerall = NumTarget
trigger1=animelemtime(4)=0
trigger2=animelemtime(7)=0
ID=3400
value = 3426

[State 3410, Trans]
type = Trans
trigger1 =time<=12
trans = AddAlpha
alpha = 0+(36*time),256-(36*time)
ignorehitpause =1

[State 3410, SND]
type = playsnd
trigger1=animelemtime(2)=0
trigger2=animelemtime(3)=0
trigger3=animelemtime(4)=0
trigger4=animelemtime(7)=0
value = 1,2
channel=1

[State 3410, Hit snd]
type=PlaySnd
triggerall = NumTarget
trigger1=animelemtime(2)=0
trigger2=animelemtime(3)=0
trigger3=animelemtime(4)=0
trigger4=animelemtime(7)=0
value=2,15
channel=12
[State 3410, EnvShake]
type = EnvShake
triggerall = NumTarget
trigger1=animelemtime(2)=0
trigger2=animelemtime(3)=0
trigger3=animelemtime(4)=0
trigger4=animelemtime(7)=0
time = 12
freq = 60
ampl = Ifelse(random<500,5,-5)

[State 3410, HitSpark]
type=Helper
triggerall = NumTarget
trigger1=animelemtime(2)=0
trigger2=animelemtime(3)=0
trigger3=animelemtime(4)=0
trigger4=animelemtime(7)=0
helperType=Normal
stateNo=8015
ID=8000
name="Spark"
posType=P2
pos = ceil(-10*const(size.xscale)),-60
facing=-1
ownPal=1
size.xScale=1
size.yScale=1
pauseMoveTime=65535
superMoveTime=65535

[State 3410, Sword 2]
type=Helper
trigger1=animelemtime(2)=0
helperType=Normal
stateNo=3431
ID=3431
name="Sword 2"
posType=P2
pos = -90,-140
facing=-1
ownPal=1
size.xScale=1.5
size.yScale=1.5
pauseMoveTime=65535
superMoveTime=65535

[State 3410, Lance]
type=Helper
trigger1=animelemtime(3)=0
helperType=Normal
stateNo=3432
ID=3432
name="Lance"
posType=P2
pos = 120,-30
facing=-1
ownPal=1
size.xScale=1.5
size.yScale=1.5
pauseMoveTime=65535
superMoveTime=65535

[State 3410, HitAdd]
type = HitAdd
triggerall = NumTarget
trigger1=animelemtime(2)=0
trigger2=animelemtime(3)=0
trigger3=animelemtime(4)=0
trigger4=animelemtime(7)=0
value = 1

[State 3410, TargetLifeAdd]
type = TargetLifeAdd
trigger1 =Numtarget
trigger1=animelemtime(2)=0
trigger2=animelemtime(3)=0
trigger3=animelemtime(4)=0
trigger4=animelemtime(7)=0
value =floor(-20*fvar(10))
kill = 0

[State 3410, Turn]
type = Turn
trigger1 =!time
[State 3410, VelSet]
type = VelSet
trigger1 =animelem = 2
x = 1

[State 3410, VelMul]
type = VelMul
trigger1 =1
x = .75
y = .45

[State 3410, End]
type = ChangeState
trigger1 = !AnimTime
value = 3412

;----------------------------------------------------------------------
;The Royal Arms - Attack 3
[Statedef 3412]
type = A
movetype = A
physics = N
ctrl = 0
velset = 0,0
anim = 3412
poweradd = 0
sprpriority = 2

[State 3410, AssertSpecial]
type = AssertSpecial
trigger1 =1
flag = noautoturn

[State 3410, ScreenBound]
type = ScreenBound
trigger1 =1
value = 1
movecamera = 0,1
ignorehitpause =1

[State 3410, PosSet]
type = PosSet
trigger1 = !time
x=-95*facing

[State 3410, TargetState]
type = TargetState
triggerall = NumTarget
trigger1=animelemtime(4)=0
ID=3400
value = 3429

[State 3410, Trans]
type = Trans
trigger1 =time<=12
trans = AddAlpha
alpha = 0+(36*time),256-(36*time)
ignorehitpause =1

[State 3410, HitSpark]
type=Helper
triggerall = NumTarget
trigger1=animelemtime(4)=0
helperType=Normal
stateNo=8015
ID=8000
name="Spark"
posType=P2
pos = ceil(-10*const(size.xscale)),-60
facing=-1
ownPal=1
size.xScale=1
size.yScale=1
pauseMoveTime=65535
superMoveTime=65535

[State 3410, SND]
type = playsnd
trigger1=animelemtime(4)=0
value = 1,2
channel=1
[State 200, Voice]
type = PlaySnd
trigger1 = AnimElem = 4
value = 0,0
channel = -1

[State 3410, Hit snd]
type=PlaySnd
triggerall = NumTarget
trigger1=animelemtime(4)=0
value=2,15
channel=12
[State 3410, EnvShake]
type = EnvShake
triggerall = NumTarget
trigger1=animelemtime(4)=0
time = 12
freq = 60
ampl = Ifelse(random<500,5,-5)

[State 3410, HitAdd]
type = HitAdd
triggerall = NumTarget
trigger1=animelemtime(4)=0
value = 1

[State 3410, TargetLifeAdd]
type = TargetLifeAdd
trigger1 =Numtarget
trigger1=animelemtime(4)=0
value =floor(-20*fvar(10))
kill = 0

[State 3410, VelSet]
type = VelSet
trigger1 =animelem = 4
x = 75

[State 3410, VelMul]
type = VelMul
trigger1 =1
x = .75
y = .45

[State 3410, End]
type = ChangeState
trigger1 = !AnimTime
value = 3413

;----------------------------------------------------------------------
;The Royal Arms - Attack 4
[Statedef 3413]
type = A
movetype = A
physics = N
ctrl = 0
velset = 0,0
anim = 3413
poweradd = 0
sprpriority = 2

[State 3410, AssertSpecial]
type = AssertSpecial
trigger1 =1
flag = noautoturn

[State 3410, ScreenBound]
type = ScreenBound
trigger1 =1
value = 1
movecamera = 0,1
ignorehitpause =1

[State 3410, PosSet]
type = PosSet
trigger1 = !time
x=75*facing

[State 3410, TargetState]
type = TargetState
triggerall = NumTarget
trigger1=animelemtime(4)=0
ID=3400
value = 3440
[State 3410, TargetState]
type = TargetState
triggerall = NumTarget
trigger1=animelemtime(8)=0
trigger2=animelemtime(9)=0
ID = 3400
value = 3441
[State 3410, TargetState]
type = TargetState
triggerall = NumTarget
trigger1=animelemtime(10)=0
ID = 3400
value = 3427

[State 3410, Trans]
type = Trans
trigger1 =time<=12
trans = AddAlpha
alpha = 0+(36*time),256-(36*time)
ignorehitpause =1

[State 200, Voice]
type = PlaySnd
trigger1 = AnimElem = 2
value = 0,20
channel = -1

[State 3410, SND]
type = playsnd
trigger1=animelemtime(4)=0
trigger2=animelemtime(8)=0
trigger3=animelemtime(9)=0
trigger4=animelemtime(10)=0
value = 1,2
channel=1

[State 3410, HitSpark]
type=Helper
triggerall = NumTarget
trigger1=animelemtime(4)=0
trigger2=animelemtime(8)=0
trigger3=animelemtime(9)=0
trigger4=animelemtime(10)=0
helperType=Normal
stateNo=8015
ID=8000
name="Spark"
posType=P2
pos = ceil(-10*const(size.xscale)),-60
facing=-1
ownPal=1
size.xScale=1
size.yScale=1
pauseMoveTime=65535
superMoveTime=65535

[State 3410, Sword 2]
type=Helper
trigger1=animelemtime(8)=0
helperType=Normal
stateNo=3431
ID=3431
name="Sword 2"
posType=P2
pos = -90,-140
facing=-1
ownPal=1
size.xScale=1.5
size.yScale=1.5
pauseMoveTime=65535
superMoveTime=65535

[State 3410, Lance]
type=Helper
trigger1=animelemtime(9)=0
helperType=Normal
stateNo=3432
ID=3432
name="Lance"
posType=P2
pos = 120,-30
facing=-1
ownPal=1
size.xScale=1.5
size.yScale=1.5
pauseMoveTime=65535
superMoveTime=65535

[State 3410, Sword 3]
type=Helper
trigger1=animelemtime(10)=0
helperType=Normal
stateNo=3433
ID=3433
name="Sword 3"
posType=P2
pos = -90,40
facing=-1
ownPal=1
size.xScale=1.5
size.yScale=1.5
pauseMoveTime=65535
superMoveTime=65535

[State 3410, Hit snd]
type=PlaySnd
triggerall = NumTarget
trigger1=animelemtime(4)=0
trigger2=animelemtime(8)=0
trigger3=animelemtime(9)=0
trigger4=animelemtime(10)=0
value=2,15
channel=12
[State 3410, EnvShake]
type = EnvShake
triggerall = NumTarget
trigger1=animelemtime(4)=0
trigger2=animelemtime(8)=0
trigger3=animelemtime(9)=0
trigger4=animelemtime(10)=0
time = 12
freq = 60
ampl = Ifelse(random<500,5,-5)

[State 3410, HitAdd]
type = HitAdd
triggerall = NumTarget
trigger1=animelemtime(4)=0
trigger2=animelemtime(8)=0
trigger3=animelemtime(9)=0
trigger4=animelemtime(10)=0
value = 1

[State 3410, TargetLifeAdd]
type = TargetLifeAdd
trigger1 =Numtarget
trigger1=animelemtime(4)=0
trigger2=animelemtime(8)=0
trigger3=animelemtime(9)=0
trigger4=animelemtime(10)=0
value =floor(-20*fvar(10))
kill = 0

[State 3410, Turn]
type = Turn
trigger1 =!time
[State 3410, VelSet]
type = VelSet
trigger1 =animelemtime (4) = 0
x = 60
y = -50

[State 3410, VelMul]
type = VelMul
trigger1 =1
x = .75
y = .45

[State 3410, End]
type = ChangeState
trigger1 = !AnimTime
value = 3414
;----------------------------------------------------------------------
;The Royal Arms - Attack 5
[Statedef 3414]
type = A
movetype = A
physics = N
ctrl = 0
velset = 0,0
anim = 3414
poweradd = 0
sprpriority = 2

[State 3410, AssertSpecial]
type = AssertSpecial
trigger1 =1
flag = noautoturn

[State 3410, ScreenBound]
type = ScreenBound
trigger1 =animelemtime(4)<0
value = 1
movecamera = 0,1
ignorehitpause =1

[State 3410, PosSet]
type = PosSet
trigger1 = !time
y=-35
x=60*facing

[State 3410, TargetFacing]
type = TargetFacing
triggerall = NumTarget
trigger1=animelem=4
value =-1
ID = 3400
ignorehitpause =1
[State 3410, TargetState]
type = TargetState
triggerall = NumTarget
trigger1=animelemtime(4)=0
ID=3400
value = 3428

[State 3410, Trans]
type = Trans
trigger1 =time<=12
trans = AddAlpha
alpha = 0+(36*time),256-(36*time)
ignorehitpause =1

[State 3300, Charge Snd]
type = PlaySnd
trigger1 = Animelem =1
value = 3301,0
channel=6

[State 3400, Voice]
type=PlaySnd
trigger1 =Animelem =3
value=3400,1
channel=0
[State 3400, Voice]
type=PlaySnd
trigger1 =Animelem =4
value=3400,2
channel=0

[State 3410, Hit snd]
type=PlaySnd
triggerall = NumTarget
trigger1=animelemtime(4)=0
value=2+10*var(44),14
channel=12
[State 3410, EnvShake]
type = EnvShake
triggerall = NumTarget
trigger1=animelemtime(4)=0
time = 12
freq = 60
ampl = Ifelse(random<500,5,-5)

[State 3410, HitSpark]
type=Helper
triggerall = NumTarget
trigger1=animelemtime(4)=0
helperType=Normal
stateNo=8015
ID=8000
name="Spark"
posType=P2
pos = ceil(-10*const(size.xscale)),-60
facing=-1
ownPal=1
size.xScale=1
size.yScale=1
pauseMoveTime=65535
superMoveTime=65535

[State 3410, Helper]
type = Helper
trigger1 =animelem=4
helpertype = normal ;player
name ="slash"
ID =3445
stateno =3445
pos = 0,0
postype = p1
ownpal = 1
persistent=0
[State 3410, Helper]
type = Helper
trigger1 =animelem=4
helpertype = normal ;player
name ="slash"
ID =3446
stateno =3446
pos = 0,0
postype = p1
ownpal = 1
persistent=0

[State 3410, HitAdd]
type = HitAdd
triggerall = NumTarget
trigger1=animelemtime(4)=0
value = 1

[State 3410, TargetLifeAdd]
type = TargetLifeAdd
trigger1 =Numtarget
trigger1=animelemtime(4)=0
value =floor(-70*fvar(10))
kill = 1

[State 3410, Turn]
type = Turn
trigger1 =!time
[State 3410, VelSet]
type = VelSet
trigger1 =!time
x = 0
y = -6

[State 3410, VelAdd]
type = VelAdd
trigger1 = animelemtime(4)<0
y = .15

[State 3410, VelSet]
type = VelSet
trigger1 =animelem=4
y = 0
[State 3410, PosSet]
type = PosSet
trigger1 = animelem=4
y = 0
ignorehitpause =1
[State 3410, Landing Sound]
type = PlaySnd
trigger1 = animelem=4
value = 52,0
[State 3410, Landing Dust Explod]
type = Explod
trigger1 = animelem=4
anim = 8102
sprPriority = -3
posType = P1
scale = 0.5,0.5
pauseMoveTime = -1
superMoveTime = -1
ownPal = 1

[State 3410, SND]
type = playsnd
trigger1 =animelem=4
value = 1,9
channel=1

[State 1000, StateTypeSet: Idle]
type=StateTypeSet
trigger1=AnimElemTime(4) =0
statetype=S

[State 3400, Voice]
type=PlaySnd
trigger1 =Animelem =6
value=3400,3
channel=0

[State 3410, End]
type = ChangeState
trigger1 = !AnimTime
value = 0
ctrl = 1