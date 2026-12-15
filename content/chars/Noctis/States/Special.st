; _________________________________________
;| Character by Kira5472                   |
; ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
;==============================================================================================
;========================================<SPECIAL MOVES>========================================
;==============================================================================================

;---------------------------------------------------------------------------
;Warp Strike
[Statedef 1000]
type=S
physics=N
movetype=A
ctrl=0
velset=0,0
sprpriority=1
poweradd=72*!var(20)
facep2=1

[State 1000, Button Detect]
type = VarSet
trigger1 = !Time && !AILevel
var(10) = ifElse((command = "WarpStrike1"), 0, ifElse((command = "WarpStrike2"), 1, 2))

[State 1000, VarSet]
type = VarSet
trigger1 =AILevel&& time =0
var(10) = Ifelse(p2bodydist x=60,0,Ifelse(p2bodydist x>=140,2,1))

[State 1000, Anim]
type = ChangeAnim
Trigger1 = Time = 0
value = Ifelse(var(20),1000,1000)
ignorehitpause = 1
[State 1000, VarSet]
type = VarSet
trigger1 =var(20)
var(10) = 2
ignorehitpause = 1

[State 200, Voice]
type = PlaySnd
trigger1 = AnimElem = 1
value = 0,0+random%4
channel = 0

[State 0, Sword]
type = Helper
trigger1 = animelem = 3
helpertype = normal
name = "Sword"
ID = 1040
stateno = 1040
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
trigger1 = helper(1040),stateno = 1042
value = 1001

[State 200, End]
type = ChangeState
trigger1 = !animtime && numhelper(1040) = 0
value = 0
ctrl = 1

;-------------------------------------------------------------------------------
; Warp Strike 2
[Statedef 1001]
type    = A
movetype= I
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 1001
sprpriority = 2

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
trigger1 = helper(1040),rootdist y > 18
y = -5

[State 0, VelSet]
type = VelSet
trigger1 = helper(1040),rootdist y < 18
y = 5

[State 200, Attack]
type = ChangeState
trigger1 = ailevel >= 0 && (p2bodydist x < 50)
value = 1002
ctrl = 0

[State 200, End]
type = ChangeState
trigger1 = numhelper(1040) = 0
trigger2 = !animtime
value = 1005
;-------------------------------------------------------------------------------
; Warp Strike Attack - Start
[Statedef 1002]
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
trigger1 = helper(1040),rootdist y > 18
y = -4

[State 0, VelSet]
type = VelSet
trigger1 = helper(1040),rootdist y < 18
y = 4

[State 200]
type = ChangeState
trigger1 = p2bodydist x < 35
trigger2 = pos y > 0
value = 1003
;-------------------------------------------------------------------------------
; Warp Strike Attack
[Statedef 1003]
type    = A
movetype= A
physics = A
juggle  = 1
ctrl = 0
anim = 1003
velset = 0,0
sprpriority = 2
poweradd = 100

[State 200, Voice]
type = PlaySnd
trigger1 = AnimElem = 1 && Random < 200
value = 0,20+random%3
channel = 0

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
triggerall = !movecontact
trigger1 = 1
attr = A, NA
animtype  = Heavy
damage    = 10
Hitflag = MAFDE
guardflag = MA
pausetime = 5,12
hitsound = S2+10*var(44), 12
guardsound = s130, 2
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
; Warp Strike - End
[Statedef 1005]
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
;EX Warp Strike 1
[Statedef 1050]
type=S
physics=S
movetype=A
ctrl=0
velset=0,0
sprpriority=1
poweradd=-500
facep2=1

[State 1050, MAX Timer Drain]
type = VarAdd
trigger1 = !Time
trigger1 = var(53) > 0
var(53) = -500

[State 1050, Anim]
type=changeanim
trigger1=!time
value=1000

[State 1050,Posset]
type=posset
trigger1=!time
y=0

[State 1050, Button Detect]
type = VarSet
trigger1 = !Time
var(10) = 3

[State 1050, Custom Combo Juggle Points Reset]
type = varset
trigger1 = !time && var(20)
var(15) = 0
ignorehitpause = 1

[State 1050, CC Reset]
type = palfx
trigger1 = !time
trigger1 = var(20) := -1
time = 1

[State 1050, ExFX]
type = varset
trigger1 = !time
var(25) = 44

[State 1050, ExFX]
type = explod
trigger1 = !time
anim = 8210
sprpriority = 3
postype = p1
pos = -31, -86
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1050, ExFX]
type = playsnd
trigger1 = !time
value = 0, 1000
channel = 1

[State 200, Voice]
type = PlaySnd
trigger1 = AnimElem = 1
value = 0,0+random%4
channel = 0

[State 0, Sword]
type = Helper
trigger1 = animelem = 3
helpertype = normal
name = "Sword"
ID = 1060
stateno = 1060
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
trigger1 = helper(1060),stateno = 1062
value = 1051

[State 200, End]
type = ChangeState
trigger1 = !animtime && numhelper(1060) = 0
value = 0
ctrl = 1

;-------------------------------------------------------------------------------
; EX Warp Strike 2
[Statedef 1051]
type    = A
movetype= I
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 1001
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
trigger1 = helper(1060),rootdist y > 18
y = -5

[State 0, VelSet]
type = VelSet
trigger1 = helper(1060),rootdist y < 18
y = 5

[State 200, Attack]
type = ChangeState
trigger1 = ailevel >= 0 && (p2bodydist x < 50)
value = 1052
ctrl = 0

[State 200, End]
type = ChangeState
trigger1 = numhelper(1060) = 0
trigger2 = !animtime
value = 1055
;-------------------------------------------------------------------------------
; Warp Strike Attack - Start
[Statedef 1052]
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
trigger1 = helper(1060),rootdist y > 18
y = -4

[State 0, VelSet]
type = VelSet
trigger1 = helper(1060),rootdist y < 18
y = 4

[State 200]
type = ChangeState
trigger1 = p2bodydist x < 35
trigger2 = pos y > 0
value = 1053
;-------------------------------------------------------------------------------
; Warp Strike Attack
[Statedef 1053]
type    = A
movetype= A
physics = A
juggle  = 1
ctrl = 0
anim = 1003
velset = 0,0
sprpriority = 2

[State 200, Voice]
type = PlaySnd
trigger1 = AnimElem = 1 && Random < 200
value = 0,20+random%3
channel = 0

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
triggerall = !movecontact
trigger1 = 1
attr = A, NA
animtype  = Heavy
damage    = 16
Hitflag = MAFD
guardflag = MA
pausetime = 5,12
hitsound = S2+10*var(44), 12
guardsound = s130, 2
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
; Warp Strike - End
[Statedef 1055]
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
;Thunder Strike
[Statedef 1100]
type=A
physics=N
movetype=A
ctrl=0
velset=0,0
sprpriority=1
poweradd=0
facep2=1

[State 1000, Button Detect]
type = VarSet
trigger1 = !Time && !AILevel
var(10) = ifElse((command = "WarpStrike1"), 1, ifElse((command = "WarpStrike2"), 2, 3))

[State 1000, VarSet]
type = VarSet
trigger1 =AILevel&& time =0
var(10) = Ifelse(p2bodydist x=60,0,Ifelse(p2bodydist x>=140,2,1))

[State 1000, ChangeAnim]
type = ChangeAnim
trigger1 = !Time
value = ifElse(var(20),1100,1100)
[State 1000, VarSet]
type = VarSet
trigger1 =var(20)
var(10) = 2
ignorehitpause = 1

[State 1000, PlaySnd]
type = null;PlaySnd
trigger1 = animelem = 2
value = 1000,1
channel = 0

[State 1100, VelSet]
type = VelSet
trigger1 =Animelem =1
x = 0
[State 1100, VelSet]
type = VelSet
trigger1 =Animelem =2
x = -5
y = -5
[State 1300, VelAdd]
type = VelMul
trigger1 =animelem=4
x = .4
[State 1300, VelAdd]
type=VelAdd
trigger1 =animelemtime(5)>=0
y=.55

[State 1000]
type = Helper
trigger1 = time = 10
name = "Thunder"
id = 1100
pos = 100, 0
postype = p1
stateno = 1110
helpertype = normal
sprpriority = 5
ownpal = 1
persistent = 0
size.xscale = 1
size.yscale = 1
[State 1000]
type = Helper
trigger1 = time = 15
name = "Thunder"
id = 1100
pos = 200, 0
postype = p1
stateno = 1110
helpertype = normal
sprpriority = 5
ownpal = 1
persistent = 0
size.xscale = 1
size.yscale = 1
[State 1000]
type = Helper
trigger1 = time = 20
name = "Thunder"
id = 1100
pos = 300, 0
postype = p1
stateno = 1110
helpertype = normal
sprpriority = 5
ownpal = 1
persistent = 0
size.xscale = 1
size.yscale = 1

[State 1100 shake]
type = envshake
triggerall = time = 10 || time = 15 || time = 20
trigger1 = (time%15)
time = 26
freq = 800
ampl = 15

[State 1000, Idle]
type = StateTypeSet
trigger1 = AnimElemTime(7) >= 0
moveType = I

[State 1210, Change]
type=ChangeState
trigger1=Pos y>-Vel y
value=52

;---------------------------------------------------------------------------
;EX Thunder Strike
[Statedef 1150]
type=A
physics=N
movetype=A
ctrl=0
velset=0,0
sprpriority=1
poweradd=-500
facep2=1

[State 1050, MAX Timer Drain]
type = VarAdd
trigger1 = !Time
trigger1 = var(53) > 0
var(53) = -500

[State 1050, Anim]
type=changeanim
trigger1=!time
value=1100

[State 1050, Button Detect]
type = VarSet
trigger1 = !Time
var(10) = 3

[State 1050, Custom Combo Juggle Points Reset]
type = varset
trigger1 = !time && var(20)
var(15) = 0
ignorehitpause = 1

[State 1050, CC Reset]
type = palfx
trigger1 = !time
trigger1 = var(20) := -1
time = 1

[State 1050, ExFX]
type = varset
trigger1 = !time
var(25) = 44

[State 1050, ExFX]
type = explod
trigger1 = !time
anim = 8210
sprpriority = 3
postype = p1
pos = -31, -86
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1050, ExFX]
type = playsnd
trigger1 = !time
value = 0, 1000
channel = 1

[State 1100, VelSet]
type = VelSet
trigger1 =Animelem =1
x = 0
[State 1100, VelSet]
type = VelSet
trigger1 =Animelem =2
x = -5
y = -5
[State 1300, VelAdd]
type = VelMul
trigger1 =animelem=4
x = .4
[State 1300, VelAdd]
type=VelAdd
trigger1 =animelemtime(5)>=0
y=.55

[State 1000]
type = Helper
trigger1 = time = 10
name = "EX Thunder"
id = 1100
pos = 100, 0
postype = p1
stateno = 1160
helpertype = normal
sprpriority = 5
ownpal = 1
persistent = 0
size.xscale = 1
size.yscale = 1
[State 1000]
type = Helper
trigger1 = time = 15
name = "EX Thunder"
id = 1100
pos = 200, 0
postype = p1
stateno = 1160
helpertype = normal
sprpriority = 5
ownpal = 1
persistent = 0
size.xscale = 1
size.yscale = 1
[State 1000]
type = Helper
trigger1 = time = 20
name = "EX Thunder"
id = 1100
pos = 300, 0
postype = p1
stateno = 1160
helpertype = normal
sprpriority = 5
ownpal = 1
persistent = 0
size.xscale = 1
size.yscale = 1

[State 1100 shake]
type = envshake
triggerall = time = 10 || time = 15 || time = 20
trigger1 = (time%15)
time = 26
freq = 800
ampl = 15

[State 1000, Idle]
type = StateTypeSet
trigger1 = AnimElemTime(7) >= 0
moveType = I

[State 1210, Change]
type=ChangeState
trigger1=Pos y>-Vel y
value=52

;---------------------------------------------------------------------------
;Flare Drive
[Statedef 1200]
type=S
physics=N
movetype=A
ctrl=0
velset=0,0
sprpriority=1
poweradd=72*!var(20)
facep2=1

[state 1000,Posset]
type=posset
trigger1=!time
y=0

[State 1000, Button Detect]
type = VarSet
trigger1 = !Time && !AILevel
var(10) = ifElse((command = "FlareDrive1"), 0, ifElse((command = "FlareDrive2"), 1, 2))

[State 1000, VarSet]
type = VarSet
trigger1 =AILevel&& time =0
var(10) = Ifelse(p2bodydist x=60,0,Ifelse(p2bodydist x>=140,2,1))

[State 1000, Anim]
type = ChangeAnim
Trigger1 = Time = 0
value = Ifelse(var(20),1200,1200)
ignorehitpause = 1
[State 1000, VarSet]
type = VarSet
trigger1 =var(20)
var(10) = 2
ignorehitpause = 1

[State 210, Swing Snd]
type=Playsnd
trigger1=AnimElem=2
value=1,8
channel=1

[State 1000, VelSet]
type = VelSet
trigger1 =animelem=2
x = 5
[State 1000, Velmul]
type = Velmul
trigger1 =animelem=3, >=0
x = .9

[State 220, Helper]
type = Helper
trigger1 =animelem=2
helpertype = normal ;player
name ="slash"
ID =320
stateno =320
pos = 0,0
postype = p1
ownpal = 1
persistent=0

[State 1000, Hit]
type=HitDef
trigger1=animelem=2
attr=S, SA
damage=22+1*var(10), 1
priority=4, hit
animtype=Hard
getpower=18* !var(20), 9 * !var(20)
givepower=9, 9
guardflag=MA
hitflag=MAF
hitsound = S2,15
guardsound=S130,2
pauseTime=0,0
guard.pauseTime=2,4
sparkNo=-1 + 0 * (var(33) :=8023)
guard.sparkNo=-1 + 0 * (var(34) :=8001)
sparkXY=-10 + 0 * (var(35) :=88), var(36) :=-55
air.animtype=Back
fall.animtype=Back
ground.type=Low
air.type=Low
ground.slidetime=2
ground.hittime =16
guard.hittime=16
ground.velocity= -2, -13
air.velocity=-2, -13
guard.velocity=-1
airguard.velocity =-1, -2
airguard.ctrlTime=12
ground.cornerPush.velOff=0
guard.cornerPush.velOff=0
air.cornerPush.velOff=0
yaccel=Ifelse(var(20),.35,.5)
fall = 1
air.fall=1
fall.recover=0
palFX.time=12 * var(9)
palFX.add=255,255,255
palFX.sinAdd=-255,-255,-255,48
envshake.time=14
envshake.ampl=4
envShake.freq=120

[State 1200, Second Attack]
type = ChangeState
triggerall = movehit
trigger1 = animelemtime(3)>=0
trigger2 = p2bodydist x<=50
value = 1210
ignoreHitPause=0

[State 1200, StateTypeSet: Idle]
type=StateTypeSet
trigger1=AnimElemTime(3) = 0
moveType=I

[State 1200, End]
type = ChangeState
trigger1 = !AnimTime
value = 0
ctrl = 1
;-------------------------------------------------------
;Flare Drive 2
[Statedef 1210]
type=S
physics=N
movetype=A
ctrl=0
velset=0,0
sprpriority=1
poweradd=72*!var(20)
facep2=1

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = !time
value = 1210

[State 730, Snd]
type = playsnd
trigger1 = animelem = 4
value = 1200,0
channel = 0

[State 0, Fire]
type = Helper
trigger1 = animelem = 5
helpertype = normal
name = "Fire"
ID = 1220
stateno = 1220
pos = 10, -73
postype = p1
ownpal = 1
size.xscale = .7
size.yscale = .7

[State 1200, StateTypeSet: Idle]
type=StateTypeSet
trigger1=AnimElemTime(16) = 0
moveType=I

[State 1200, End]
type = ChangeState
trigger1 = !AnimTime
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;EX Flare Drive
[Statedef 1250]
type=S
physics=N
movetype=A
ctrl=0
velset=0,0
sprpriority=1
poweradd=-500
facep2=1

[State 1050, MAX Timer Drain]
type = VarAdd
trigger1 = !Time
trigger1 = var(53) > 0
var(53) = -500

[State 1050, Anim]
type=changeanim
trigger1=!time
value=1200

[State 1050,Posset]
type=posset
trigger1=!time
y=0

[State 1050, Button Detect]
type = VarSet
trigger1 = !Time
var(10) = 3

[State 1050, Custom Combo Juggle Points Reset]
type = varset
trigger1 = !time && var(20)
var(15) = 0
ignorehitpause = 1

[State 1050, CC Reset]
type = palfx
trigger1 = !time
trigger1 = var(20) := -1
time = 1

[State 1050, ExFX]
type = varset
trigger1 = !time
var(25) = 44

[State 1050, ExFX]
type = explod
trigger1 = !time
anim = 8210
sprpriority = 3
postype = p1
pos = -31, -86
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1050, ExFX]
type = playsnd
trigger1 = !time
value = 0, 1000
channel = 1

[State 210, Swing Snd]
type=Playsnd
trigger1=AnimElem=2
value=1,8
channel=1

[State 1000, VelSet]
type = VelSet
trigger1 =animelem=2
x = 5
[State 1000, Velmul]
type = Velmul
trigger1 =animelem=3, >=0
x = .9

[State 220, Helper]
type = Helper
trigger1 =animelem=2
helpertype = normal ;player
name ="slash"
ID =320
stateno =320
pos = 0,0
postype = p1
ownpal = 1
persistent=0

[State 1000, Hit]
type=HitDef
trigger1=animelem=2
attr=S, SA
damage=43+1*var(10), 1
priority=4, hit
animtype=Hard
getpower=18* !var(20), 9 * !var(20)
givepower=9, 9
guardflag=MA
hitflag=MAF
hitsound = S2,15
guardsound=S130,0
pauseTime=0,0
guard.pauseTime=2,4
sparkNo=-1 + 0 * (var(33) :=8023)
guard.sparkNo=-1 + 0 * (var(34) :=8001)
sparkXY=-10 + 0 * (var(35) :=88), var(36) :=-55
air.animtype=Back
fall.animtype=Back
ground.type=Low
air.type=Low
ground.slidetime=2
ground.hittime =16
guard.hittime=16
ground.velocity= -2, -13
air.velocity=-2, -13
guard.velocity=-1
airguard.velocity =-1, -2
airguard.ctrlTime=12
ground.cornerPush.velOff=0
guard.cornerPush.velOff=0
air.cornerPush.velOff=0
yaccel=Ifelse(var(20),.35,.5)
fall = 1
air.fall=1
fall.recover=0
palFX.time=12 * var(9)
palFX.add=255,255,255
palFX.sinAdd=-255,-255,-255,48
envshake.time=14
envshake.ampl=4
envShake.freq=120

[State 1200, Second Attack]
type = ChangeState
triggerall = movehit
trigger1 = animelemtime(3)>=0
trigger2 = p2bodydist x<=50
value = 1260
ignoreHitPause=0

[State 1200, StateTypeSet: Idle]
type=StateTypeSet
trigger1=AnimElemTime(3) = 0
moveType=I

[State 1200, End]
type = ChangeState
trigger1 = !AnimTime
value = 0
ctrl = 1

;-------------------------------------------------------
;EX Flare Drive 2
[Statedef 1260]
type=S
physics=N
movetype=A
ctrl=0
velset=0,0
sprpriority=1
poweradd=72*!var(20)
facep2=1

[State 0, ChangeAnim]
type = ChangeAnim
trigger1 = !time
value = 1210

[State 730, Snd]
type = playsnd
trigger1 = animelem = 4
value = 1200,0
channel = 0

[State 0, Fire]
type = Helper
trigger1 = animelem = 5
helpertype = normal
name = "EX Fire"
ID = 1222
stateno = 1222
pos = 10, -73
postype = p1
ownpal = 1
size.xscale = .7
size.yscale = .7

[State 1200, StateTypeSet: Idle]
type=StateTypeSet
trigger1=AnimElemTime(16) = 0
moveType=I

[State 1200, End]
type = ChangeState
trigger1 = !AnimTime
value = 0
ctrl = 1
;---------------------------------------------------------------------------
;Blizzard Spike
[Statedef 1300]
type=S
physics=N
movetype=A
ctrl=0
velset=0,0
sprpriority=1
poweradd=-250
facep2=1

[state 1000,Posset]
type=posset
trigger1=!time
y=0

[State 1000, Button Detect]
type = VarSet
trigger1 = !Time && !AILevel
var(10) = ifElse((command = "BlizzardSpike1"), 0, ifElse((command = "BlizzardSpike2"), 1, 2))

[State 1000, VarSet]
type = VarSet
trigger1 =AILevel&& time =0
var(10) = Ifelse(p2bodydist x=60,0,Ifelse(p2bodydist x>=140,2,1))

[State 1000, Anim]
type = ChangeAnim
Trigger1 = Time = 0
value = Ifelse(var(20),1300,1300)
ignorehitpause = 1
[State 1000, VarSet]
type = VarSet
trigger1 =var(20)
var(10) = 2
ignorehitpause = 1

[State 0, Hitbox]
type = Helper
trigger1 = animelem = 3
helpertype = normal
name = "Blizzard Hitbox"
ID = 1300
stateno = 1306
pos = 10, 0
postype = p1
ownpal = 1

[State 1200, StateTypeSet: Idle]
type=StateTypeSet
trigger1=AnimElemTime(14) = 0
moveType=I

[State 1200, End]
type = ChangeState
trigger1 = !AnimTime
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;EX Blizzard Spike
[Statedef 1350]
type=S
physics=N
movetype=A
ctrl=0
velset=0,0
sprpriority=1
poweradd=-500
facep2=1

[State 1050, MAX Timer Drain]
type = VarAdd
trigger1 = !Time
trigger1 = var(53) > 0
var(53) = -500

[State 1050, Anim]
type=changeanim
trigger1=!time
value=1300

[State 1050,Posset]
type=posset
trigger1=!time
y=0

[State 1050, Button Detect]
type = VarSet
trigger1 = !Time
var(10) = 3

[State 1050, Custom Combo Juggle Points Reset]
type = varset
trigger1 = !time && var(20)
var(15) = 0
ignorehitpause = 1

[State 1050, CC Reset]
type = palfx
trigger1 = !time
trigger1 = var(20) := -1
time = 1

[State 1050, ExFX]
type = varset
trigger1 = !time
var(25) = 44

[State 1050, ExFX]
type = explod
trigger1 = !time
anim = 8210
sprpriority = 3
postype = p1
pos = -31, -86
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1050, ExFX]
type = playsnd
trigger1 = !time
value = 0, 1000
channel = 1

[State 0, Hitbox]
type = Helper
trigger1 = animelem = 3
helpertype = normal
name = "EX Blizzard Hitbox"
ID = 1350
stateno = 1316
pos = 10, 0
postype = p1
ownpal = 1

[State 1200, StateTypeSet: Idle]
type=StateTypeSet
trigger1=AnimElemTime(14) = 0
moveType=I

[State 1200, End]
type = ChangeState
trigger1 = !AnimTime
value = 0
ctrl = 1
;---------------------------------------------------------------------------
;Royal Slash
[Statedef 1400]
type=S
physics=N
movetype=A
ctrl=0
velset=0,0
sprpriority=1
facep2=1

[state 1000,Posset]
type=posset
trigger1=!time
y=0

[State 1000, Button Detect]
type = VarSet
trigger1 = !Time && !AILevel
var(10) = ifElse(command="RoyalSlash1", 0, ifElse(command="RoyalSlash2", 1, 2))

[State 1000, Button Detect (AI)]
type = VarSet
trigger1 = !Time && AILevel
var(10) = ifElse((P2MoveType = H || Random < 500), 2, ifElse(Random < 500, 1, 0))

[State 1000, ChangeAnim]
type = ChangeAnim
trigger1 = !Time
value = Ifelse(var(20),1400,1400)
[State 1000, VarSet]
type = VarSet
trigger1 =var(20)
var(10) = 2
ignorehitpause = 1

[State 730, Snd]
type = playsnd
trigger1 = !time
value = 1400,0
channel = 0
[State 210, Swing Snd]
type=Playsnd
trigger1=AnimElem=3
value=1,8
channel=1

[State 220, Helper]
type = Helper
trigger1 =animelem=3
helpertype = normal ;player
name ="slash"
ID =320
stateno =320
pos = 0,0
postype = p1
ownpal = 1
persistent=0

[State 1000, Hit]
type=HitDef
trigger1=animelem=3
attr=S, SA
damage=56+1*var(10), 1
priority=4, hit
animtype=Hard
getpower=18* !var(20), 9 * !var(20)
givepower=9, 9
guardflag=MA
hitflag=MAF
hitsound = S2,15
guardsound = s130, 2
pauseTime=8,8
guard.pauseTime=2,4
sparkNo=-1 + 0 * (var(33) :=8023)
guard.sparkNo=-1 + 0 * (var(34) :=8001)
sparkXY=-10 + 0 * (var(35) :=88), var(36) :=-55
air.animtype=Back
fall.animtype=Back
ground.type=Low
air.type=Low
ground.slidetime=2
ground.hittime =16
guard.hittime=16
ground.velocity= -3, -13
air.velocity=-3, -13
guard.velocity=-1
airguard.velocity =-1, -2
airguard.ctrlTime=12
ground.cornerPush.velOff=0
guard.cornerPush.velOff=0
air.cornerPush.velOff=0
yaccel=Ifelse(var(20),.35,.5)
fall = 1
air.fall=1
fall.recover=0
palFX.time=12 * var(9)
palFX.add=255,255,255
palFX.sinAdd=-255,-255,-255,48
envshake.time=14
envshake.ampl=4
envShake.freq=120

[State 1000, Idle]
type = StateTypeSet
trigger1 = AnimElemTime(4) >= 0
moveType = I

[State 1000, ChangeState]
type = ChangeState
trigger1 = !animtime
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;EX Royal Slash
[Statedef 1450]
type=S
physics=N
movetype=A
ctrl=0
velset=0,0
sprpriority=1
poweradd=-500
facep2=1

[State 1050, MAX Timer Drain]
type = VarAdd
trigger1 = !Time
trigger1 = var(53) > 0
var(53) = -500

[State 1050, Anim]
type=changeanim
trigger1=!time
value=1400

[State 1050,Posset]
type=posset
trigger1=!time
y=0

[State 1050, Button Detect]
type = VarSet
trigger1 = !Time
var(10) = 3

[State 1050, Custom Combo Juggle Points Reset]
type = varset
trigger1 = !time && var(20)
var(15) = 0
ignorehitpause = 1

[State 1050, CC Reset]
type = palfx
trigger1 = !time
trigger1 = var(20) := -1
time = 1

[State 1050, ExFX]
type = varset
trigger1 = !time
var(25) = 44

[State 1050, ExFX]
type = explod
trigger1 = !time
anim = 8210
sprpriority = 3
postype = p1
pos = -31, -86
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1050, ExFX]
type = playsnd
trigger1 = !time
value = 0, 1000
channel = 1

[State 730, Snd]
type = playsnd
trigger1 = !time
value = 1400,0
channel = 0
[State 210, Swing Snd]
type=Playsnd
trigger1=AnimElem=3
value=1,8
channel=1

[State 220, Helper]
type = Helper
trigger1 =animelem=3
helpertype = normal ;player
name ="slash"
ID =320
stateno =320
pos = 0,0
postype = p1
ownpal = 1
persistent=0

[State 1000, Hit]
type=HitDef
trigger1=animelem=3
attr=S, SA
damage=125+1*var(10), 1
priority=4, hit
animtype=Hard
getpower=18* !var(20), 9 * !var(20)
givepower=9, 9
guardflag=MA
hitflag=MAF
hitsound = S2,15
guardsound = s130, 2
pauseTime=8,8
guard.pauseTime=2,4
sparkNo=-1 + 0 * (var(33) :=8023)
guard.sparkNo=-1 + 0 * (var(34) :=8001)
sparkXY=-10 + 0 * (var(35) :=88), var(36) :=-55
air.animtype=Back
fall.animtype=Back
ground.type=Low
air.type=Low
ground.slidetime=2
ground.hittime =16
guard.hittime=16
ground.velocity= -3, -13
air.velocity=-3, -13
guard.velocity=-1
airguard.velocity =-1, -2
airguard.ctrlTime=12
ground.cornerPush.velOff=0
guard.cornerPush.velOff=0
air.cornerPush.velOff=0
yaccel=Ifelse(var(20),.35,.5)
fall = 1
air.fall=1
fall.recover=0
palFX.time=12 * var(9)
palFX.add=255,255,255
palFX.sinAdd=-255,-255,-255,48
envshake.time=14
envshake.ampl=4
envShake.freq=120

[State 1000, Idle]
type = StateTypeSet
trigger1 = AnimElemTime(4) >= 0
moveType = I

[State 1000, ChangeState]
type = ChangeState
trigger1 = !animtime
value = 0
ctrl = 1