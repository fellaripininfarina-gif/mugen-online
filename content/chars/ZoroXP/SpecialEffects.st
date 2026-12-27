;-------------------------------------------------------------------------------
; MBAA Ex Blue
;-------------------------------------------------------------------------------
[StateDef 6010]
Physics = N
Anim    = 6600
sprpriority = 3

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
scale = 0.5,0.5

[State 0, Trans]
type = Trans
trigger1 = 1
trans = add

[State -1]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA
Time     = 1

[State -1]
Type     = PlaySnd
Trigger1 = Time = 0
Value    = s2,5

;[State -1]
;Type     = Pause
;Trigger1 = Time = 0
;Time     = 35
;MoveTime = 35
;Anim     = -1
;Darken   = 0

[State -1]
Type     = DestroySelf
Trigger1 = animtime = 0
;-------------------------------------------------------------------------------
; EX Blue Effect	No.1
;-------------------------------------------------------------------------------
[StateDef 6015]
Physics = N
Anim    = 9999

[State -1]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA
Time     = 1

[State -1]
Type     = PlaySnd
Trigger1 = Time = 0
Value    = s2,5

[State -1]
Type     = Helper
Trigger1 = Time >= 0
Trigger1 = Time <= 5
Stateno  = 16015
OwnPal   = 1
SuperMoveTime = 9999
PauseMoveTime = 9999
Persistent = 3

[State -1]
Type     = Helper
Trigger1 = Time >= 1
Trigger1 = Time <= 5
Stateno  = 16025
OwnPal   = 1
SuperMoveTime = 9999
PauseMoveTime = 9999
Persistent = 3

[State -1]
Type     = Helper
Trigger1 = Time >= 0
Trigger1 = Time <= 4
Stateno  = 26015
OwnPal   = 1
SuperMoveTime = 9999
PauseMoveTime = 9999
Persistent = 3

[State -1]
Type     = Helper
Trigger1 = Time >= 1
Trigger1 = Time <= 5
Stateno  = 26015
OwnPal   = 1
SuperMoveTime = 9999
PauseMoveTime = 9999
Persistent = 3

[State -1]
Type     = Helper
Trigger1 = Time >= 5
Trigger1 = Time <= 12
Stateno  = 36015
OwnPal   = 1
SuperMoveTime = 9999
PauseMoveTime = 9999
Persistent = 3

[State -1]
Type     = Helper
Trigger1 = Time >= 5
Trigger1 = Time <= 15
Stateno  = 46015
OwnPal   = 1
SuperMoveTime = 9999
PauseMoveTime = 9999
Persistent = 3

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 8020
ID          = 8020
OwnPal      = 1
ReMoveTime  = 31
SprPriority = 8
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = ReMoveExplod
Trigger1    = Time >= 17
Trigger1    = FVar(1) <= 0
ID          = 8020
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type     = VarSet
Trigger1 = Time <= 17
FV       = 1
Value    = 1.5
Persistent = 4

[State -1]
Type     = VarAdd
Trigger1 = 1
FV       = 1
Value    = -0.1

[State -1]
Type     = ModifyExplod
Trigger1 = 1
ID       = 8020
Scale    = FVar(1),FVar(1)

[State -1]
Type     = VarAdd
Trigger1 = Time <= 15
Trigger1 = Var(7) <= 60
V        = 7
Value    = -10

[State -1]
Type     = VarSet
Trigger1 = Time = 16
V        = 7
Value    = -155

[State -1]
Type     = BGPalFX
Trigger1 = Time <= 29
Mul      = 255+Var(7),255+Var(7),255+Var(7)
Time     = 1

[State -1]
Type     = BGPalFX
Trigger1 = Root,StateNo != [1100,1299]
Trigger1 = Time = 30
Mul      = 255,255,255
Time     = 1

[State -1]
Type     = BGPalFX
Trigger1 = Root,StateNo = [1100,1299]
Trigger1 = Time = 30
Mul      = 100,100,100
Time     = 1

[State -1]
Type     = Pause
Trigger1 = Time = 0
Time     = 25
MoveTime = 25
Anim     = -1
Darken   = 0

[State -1]
Type     = DestroySelf
Trigger1 = Time = 36

;„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª
; Flash
;„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª
[Statedef 6200]
Physics = N
Anim    = 9999

[State -1]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA
Time     = 1

[State -1]
Type        = Explod
Trigger1    = Parent,StateNo = 2170 && Time = 0
Anim        = 6209
ID          = 6209
OwnPal      = 1
Scale       = 99,99
BindTime    = -1
ReMoveTime  = 101
SprPriority = 99999

[State -1]
Type        = Explod
Trigger1    = Parent,StateNo != 2170 && Time = 0
Anim        = 6209
ID          = 6209
OwnPal      = 1
Scale       = 99,99
BindTime    = -1
ReMoveTime  = (Root,StateNo!=1110)*11+(Root,StateNo=1110)*26
SprPriority = 99999

[State -1]
Type     = VarAdd
Trigger1 = Parent,StateNo != 2170
Trigger1 = Root,StateNo != 1110
Trigger1 = Time >= 1
V        = 7
Value    = 23

[State -1]
Type     = VarAdd
Trigger1 = Parent,StateNo != 2170
Trigger1 = Root,StateNo = 1110
Trigger1 = Time >= 1
V        = 7
Value    = 10

[State -1]
Type     = VarAdd
Trigger1 = Parent,StateNo = 2170
Trigger1 = Time >= 1
FV       = 1
Value    = 2.56

[State -1]
Type     = ModifyExplod
Trigger1 = Parent,StateNo != 2170
Trigger1 = Time >= 1
Trans    = AddAlpha
Alpha    = 256-Var(7),Var(7)

[State -1]
Type     = ModifyExplod
Trigger1 = Parent,StateNo = 2170
Trigger1 = Time >= 1
Trans    = AddAlpha
Alpha    = Ceil(256-FVar(1)),Ceil(FVar(1))

[State -1]
Type     = AssertSpecial
Trigger1 = 1
Flag     = Noshadow
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type     = DestroySelf
Trigger1 = Var(7) >= 256
Trigger2 = FVar(1) >= 256
;„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª
; NoBG
;„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª„ª
[Statedef 6201]
Physics = N
Anim    = 9999

[State -1]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA
Time     = 1

[State -1]
Type     = AssertSpecial
Trigger1 = 1
Flag     = NoBG

[State -1]
Type     = DestroySelf
Trigger1 = NumHelper(2170) != 0
Trigger1 = Helper(2170),Time >= 248
Trigger2 = Root,MoveType = H && (Root,StateNo != [120,159])
Trigger3 = (Root,StateNo = [900,929]) && Root,MoveHit && Time <= 247
Trigger4 = NumHelper(2170) = 0

;===============================================================================
; HitSpark - Hands - Light
;===============================================================================
[StateDef 8000]
Physics = N
Anim    = 16000
sprpriority=6

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Sparks"
ID = 8005
stateno = 8005
pos = 0,0
postype = p1
ownpal = 1
supermove=9999
pausemove=9999

;Scale
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = 1

;Alpha
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 6
value = 255

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Scale Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>0
fv = 5
value = 0.5

;Alpha Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>6
v = 6
value = -64

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value = var(10)
scale = fvar(5),1.0/fvar(5)

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = var(6), 256

[State 0, DestroySelf]
type = DestroySelf
trigger1 = var(6)<=0

;===============================================================================
; HitSpark - Hands - Medium
;===============================================================================
[StateDef 8001]
Physics = N
Anim    = 16000
sprpriority=6

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Sparks"
ID = 8006
stateno = 8006
pos = 0,0
postype = p1
ownpal = 1
supermove=9999
pausemove=9999

;Scale
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = 2

;Alpha
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 6
value = 255

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Scale Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>0
fv = 5
value = 0.75

;Alpha Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>6
v = 6
value = -50

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value = var(10)
scale = fvar(5),2.0/fvar(5)

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = var(6), 256

[State 0, DestroySelf]
type = DestroySelf
trigger1 = var(6)<=0
;===============================================================================
; HitSpark - Hands - Hard
;===============================================================================
[StateDef 8002]
Physics = N
Anim    = 16000
sprpriority=6

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Sparks Lv 1"
ID = 8005
stateno = 8005
pos = 0,0
postype = p1
ownpal = 1
supermove=9999
pausemove=9999

;Scale
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = 1

;Alpha
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 6
value = 255

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Part2"
ID = 8012
stateno = 8012
pos = 0,0
postype = p1
ownpal = 1
supermove=9999
pausemove=9999
size.height = var(10)

;Scale Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>0
fv = 5
value = 0.75

;Alpha Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>6
v = 6
value = -50

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value = var(10)
scale = fvar(5),1.0/fvar(5)

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = var(6), 256

[State 0, DestroySelf]
type = DestroySelf
trigger1 = var(6)<=0
;===============================================================================
; HitSpark - Hands - Hard 2
;===============================================================================
[StateDef 8012]
Physics = N
Anim    = 16000
sprpriority=6

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

;Scale
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = 1

;Alpha
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 6
value = 255

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = const(size.height)+90-20+random%40

;Scale Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>0
fv = 5
value = 0.75

;Alpha Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>6
v = 6
value = -50

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value = var(10)
scale = fvar(5),1.0/fvar(5)

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = var(6), 256

[State 0, DestroySelf]
type = DestroySelf
trigger1 = var(6)<=0
;===============================================================================
; HitSpark - Hands - SP
;===============================================================================
[StateDef 8003]
Physics = N
Anim    = 16000
sprpriority=6

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

;[State 0, Helper]
;type = Helper
;trigger1 = time = 0
;helpertype = normal
;name = "Sparks Lv3"
;ID = 8007
;stateno = 8007
;pos = 0,0
;postype = p1
;ownpal = 1
;supermove=9999
;pausemove=9999

;Scale
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = 2

;Alpha
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 6
value = 255

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

[State 0, Helper]
type = Helper
trigger1 = time = 5
helpertype = normal
name = "Sparks"
ID = 8008
stateno = 8008
pos = 0,0
postype = p1
ownpal = 1
supermove=9999
pausemove=9999
size.height=-var(10)

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Part2"
ID = 8013
stateno = 8013
pos = 0,0
postype = p1
ownpal = 1
supermove=9999
pausemove=9999
size.height = var(10)

;Scale Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>0
fv = 5
value = 1

;Alpha Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>9
v = 6
value = -50

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value = var(10)
scale = fvar(5)*1.5,2.0/fvar(5)

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = var(6), 256

[State 0, DestroySelf]
type = DestroySelf
trigger1 = var(6)<=0

;===============================================================================
; HitSpark - Hands - SP 2
;===============================================================================
[StateDef 8013]
Physics = N
Anim    = 16000
sprpriority=6

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

;Scale
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = 2

;Alpha
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 6
value = 255

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = const(size.height)+90-20+random%40

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Sparks"
ID = 8008
stateno = 8008
pos = 0,0
postype = p1
ownpal = 1
supermove=9999
pausemove=9999
size.height=-var(10)

;Scale Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>0
fv = 5
value = 1

;Alpha Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>6
v = 6
value = -50

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value = var(10)
scale = fvar(5),4.0/(fvar(5)*fvar(5))

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = var(6), 256

[State 0, DestroySelf]
type = DestroySelf
trigger1 = var(6)<=0

;===============================================================================
; HitSparks - Hands - Small
;===============================================================================
[StateDef 8005]
Physics = N
Anim    = 6120+random%2
sprpriority=5

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value = var(10)
scale=0.5,0.5

[State 0, Trans]
type = Trans
trigger1 = 1
trans = add

[State 0, DestroySelf]
type = DestroySelf
trigger1 = animtime=0

;===============================================================================
; HitSparks - Hands - Medium
;===============================================================================
[StateDef 8006]
Physics = N
Anim    = 9999
sprpriority=5

;--------------REPEAT ZONE--------------
;Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 1+random % 3

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8020
stateno = 8020
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

;Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 1+random % 3

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8020
stateno = 8020
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8020
stateno = 8020
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

;Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 1+random % 3

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8020
stateno = 8020
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8020
stateno = 8020
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

;Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 1+random % 3

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8020
stateno = 8020
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8020
stateno = 8020
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

;Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 1+random % 3

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8020
stateno = 8020
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8020
stateno = 8020
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

;Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 1+random % 3

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8020
stateno = 8020
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8020
stateno = 8020
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

;Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 1+random % 3

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8020
stateno = 8020
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8020
stateno = 8020
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

;Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 1+random % 3

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8020
stateno = 8020
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

[State 0, DestroySelf]
type = DestroySelf
trigger1 = time=1

;===============================================================================
; HitSparks - Hands - Special
;===============================================================================
[StateDef 8007]
Physics = N
Anim    = 9999
sprpriority=5

;--------------REPEAT ZONE--------------
;Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 3+random % 1

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8021
stateno = 8021
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 3+random % 1

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8021
stateno = 8021
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 3+random % 1

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8021
stateno = 8021
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 3+random % 1

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8021
stateno = 8021
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 3+random % 1

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8021
stateno = 8021
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 3+random % 1

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8021
stateno = 8021
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 3+random % 1

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8021
stateno = 8021
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 3+random % 1

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8021
stateno = 8021
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

[State 0, DestroySelf]
type = DestroySelf
trigger1 = time = 1

;===============================================================================
; HitSparks - Hands - Line
;===============================================================================
[StateDef 8008]
Physics = N
Anim    = 9999
sprpriority=5

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = const(size.height)

;Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = -2.5+random/200.0

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 16000
ID = 16000
pos = 0,0
postype = p1
bindtime = 1
vel = fvar(5)*cos(var(10)*pi/180.0),fvar(5)*sin(var(10)*pi/180.0)
removetime = -1
supermove=9999
pausemove=9999
scale = 0.25,0.25
sprpriority = 4

;Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = -2.5+random/200.0

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 16000
ID = 16000
pos = 0,0
postype = p1
bindtime = 1
vel = fvar(5)*cos(var(10)*pi/180.0),fvar(5)*sin(var(10)*pi/180.0)
removetime = -1
supermove=9999
pausemove=9999
scale = 0.25,0.25
sprpriority = 4

;Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = -2.5+random/200.0

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 16000
ID = 16000
pos = 0,0
postype = p1
bindtime = 1
vel = fvar(5)*cos(var(10)*pi/180.0),fvar(5)*sin(var(10)*pi/180.0)
removetime = -1
supermove=9999
pausemove=9999
scale = 0.25,0.25
sprpriority = 4

;Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = -2.5+random/200.0

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 16000
ID = 16000
pos = 0,0
postype = p1
bindtime = 1
vel = fvar(5)*cos(var(10)*pi/180.0),fvar(5)*sin(var(10)*pi/180.0)
removetime = -1
supermove=9999
pausemove=9999
scale = 0.25,0.25
sprpriority = 4

;Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = -2.5+random/200.0

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 16000
ID = 16000
pos = 0,0
postype = p1
bindtime = 1
vel = fvar(5)*cos(var(10)*pi/180.0),fvar(5)*sin(var(10)*pi/180.0)
removetime = -1
supermove=9999
pausemove=9999
scale = 0.25,0.25
sprpriority = 4

;Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = -2.5+random/200.0

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 16000
ID = 16000
pos = 0,0
postype = p1
bindtime = 1
vel = fvar(5)*cos(var(10)*pi/180.0),fvar(5)*sin(var(10)*pi/180.0)
removetime = -1
supermove=9999
pausemove=9999
scale = 0.25,0.25
sprpriority = 4

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time > 6
ID = 16000
scale=0.25-(time-6)*0.01,0.25-(time-6)*0.01
trans=addalpha
alpha=256-(time-6)*10,256

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = time = 25
id = 16000

[State 0, DestroySelf]
type = DestroySelf
trigger1 = time = 25

;===============================================================================
; HitSpark - Hands - Medium
;===============================================================================
[StateDef 8020]
Physics = N
Anim    = 16001
sprpriority=5

;Alpha
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = 255.0

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = floor(fvar(5)),256

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = const(size.ground.back)

;Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 15
value = const(size.height)

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value =  -var(10)-90
scale =  0.07,0.5+var(15)*0.1

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = 1.2*var(15)*cos(var(10)*(pi/180.0))
y = 1.2*var(15)*sin(var(10)*(pi/180.0))


[State 0, VarAdd]
type = VarAdd
trigger1 = time>0
fv = 5
value = -40.0/var(15)

[State 0, DestroySelf]
type = DestroySelf
trigger1 = fvar(5)<=0

;===============================================================================
; HitSpark - Hands - Hard
;===============================================================================
[StateDef 8021]
Physics = N
Anim    = 16001
sprpriority=5

;Alpha
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = 255.0

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = floor(fvar(5)),256

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = const(size.ground.back)

;Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 15
value = const(size.height)

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value =  -var(10)-90
scale =  0.03+fvar(5)/2560.0,0.8+var(15)*0.1+fvar(5)/256.0

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = 1.2*var(15)*cos(var(10)*(pi/180.0))
y = 1.2*var(15)*sin(var(10)*(pi/180.0))

[State 0, VarAdd]
type = VarAdd
trigger1 = time > 0
fv = 5
value = -40.0/var(15)

[State 0, DestroySelf]
type = DestroySelf
trigger1 = fvar(5)<=0
;===============================================================================
; HitSpark - Sword - Light
;===============================================================================
[StateDef 8100]
Physics = N
Anim    = 16005
sprpriority=6

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Sparks"
ID = 8105
stateno = 8105
pos = 0,0
postype = p1
ownpal = 1
supermove=9999
pausemove=9999

;Scale
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = 1

;Alpha
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 6
value = 255

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Scale Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>0
fv = 5
value = 0.5

;Alpha Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>6
v = 6
value = -64

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value = var(10)
scale = fvar(5),1.0/fvar(5)

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = var(6), 256

[State 0, DestroySelf]
type = DestroySelf
trigger1 = var(6)<=0

;===============================================================================
; HitSpark - Sword - Medium
;===============================================================================
[StateDef 8101]
Physics = N
Anim    = 16005
sprpriority=6

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Sparks"
ID = 8106
stateno = 8106
pos = 0,0
postype = p1
ownpal = 1
supermove=9999
pausemove=9999

;Scale
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = 2

;Alpha
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 6
value = 255

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Scale Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>0
fv = 5
value = 0.75

;Alpha Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>6
v = 6
value = -40

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value = var(10)
scale = fvar(5)*1.5,2.0/fvar(5)

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = var(6), 256

[State 0, DestroySelf]
type = DestroySelf
trigger1 = var(6)<=0
;===============================================================================
; HitSpark - Sword - Hard
;===============================================================================
[StateDef 8102]
Physics = N
Anim    = 16005
sprpriority=6

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Sparks Lv 1"
ID = 8105
stateno = 8105
pos = 0,0
postype = p1
ownpal = 1
supermove=9999
pausemove=9999

;Scale
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = 1

;Alpha
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 6
value = 255

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Part2"
ID = 8112
stateno = 8112
pos = 0,0
postype = p1
ownpal = 1
supermove=9999
pausemove=9999
size.height = var(10)

;Scale Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>0
fv = 5
value = 0.75

;Alpha Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>6
v = 6
value = -50

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value = var(10)
scale = fvar(5),1.0/fvar(5)

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = var(6), 256

[State 0, DestroySelf]
type = DestroySelf
trigger1 = var(6)<=0
;===============================================================================
; HitSpark - Sword - Hard 2
;===============================================================================
[StateDef 8112]
Physics = N
Anim    = 16005
sprpriority=6

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

;Scale
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = 1

;Alpha
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 6
value = 255

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = const(size.height)+90-20+random%40

;Scale Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>0
fv = 5
value = 0.75

;Alpha Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>6
v = 6
value = -50

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value = var(10)
scale = fvar(5),1.0/fvar(5)

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = var(6), 256

[State 0, DestroySelf]
type = DestroySelf
trigger1 = var(6)<=0
;===============================================================================
; HitSpark - Sword - SP
;===============================================================================
[StateDef 8103]
Physics = N
Anim    = 16005
sprpriority=6

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

;[State 0, Helper]
;type = Helper
;trigger1 = time = 0
;helpertype = normal
;name = "Sparks Lv3"
;ID = 8007
;stateno = 8007
;pos = 0,0
;postype = p1
;ownpal = 1
;supermove=9999
;pausemove=9999

;Scale
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = 2

;Alpha
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 6
value = 255

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

[State 0, Helper]
type = Helper
trigger1 = time = 5
helpertype = normal
name = "Sparks"
ID = 8108
stateno = 8108
pos = 0,0
postype = p1
ownpal = 1
supermove=9999
pausemove=9999
size.height=-var(10)

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Part2"
ID = 8113
stateno = 8113
pos = 0,0
postype = p1
ownpal = 1
supermove=9999
pausemove=9999
size.height = var(10)

;Scale Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>0
fv = 5
value = 1

;Alpha Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>9
v = 6
value = -50

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value = var(10)
scale = fvar(5)*1.5,2.0/fvar(5)

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = var(6), 256

[State 0, DestroySelf]
type = DestroySelf
trigger1 = var(6)<=0

;===============================================================================
; HitSpark - Sword - SP 2
;===============================================================================
[StateDef 8113]
Physics = N
Anim    = 16005
sprpriority=6

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

;Scale
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = 2

;Alpha
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 6
value = 255

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = const(size.height)+90-20+random%40

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Sparks"
ID = 8108
stateno = 8108
pos = 0,0
postype = p1
ownpal = 1
supermove=9999
pausemove=9999
size.height=-var(10)

;Scale Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>0
fv = 5
value = 1

;Alpha Add
[State 0, VarAdd]
type = VarAdd
trigger1 = time>6
v = 6
value = -50

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value = var(10)
scale = fvar(5),4.0/(fvar(5)*fvar(5))

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = var(6), 256

[State 0, DestroySelf]
type = DestroySelf
trigger1 = var(6)<=0

;===============================================================================
; HitSparks - Sword - Small
;===============================================================================
[StateDef 8105]
Physics = N
Anim    = 6120+random%2
sprpriority=5

[State 0, PalFX]
type = PalFX
trigger1 = 1
time = 2
add = 0,0,256
mul = 256,256,256

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value = var(10)
scale=0.5,0.5

[State 0, Trans]
type = Trans
trigger1 = 1
trans = add

[State 0, DestroySelf]
type = DestroySelf
trigger1 = animtime=0

;===============================================================================
; HitSparks - Sword - Medium
;===============================================================================
[StateDef 8106]
Physics = N
Anim    = 9999
sprpriority=5

;--------------REPEAT ZONE--------------
;Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 1+random % 3

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8120
stateno = 8120
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

;Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 1+random % 3

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8120
stateno = 8120
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8120
stateno = 8120
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

;Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 1+random % 3

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8120
stateno = 8120
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8120
stateno = 8120
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

;Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 1+random % 3

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8120
stateno = 8120
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8120
stateno = 8120
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

;Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 1+random % 3

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8120
stateno = 8120
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8120
stateno = 8120
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

;Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 1+random % 3

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8120
stateno = 8120
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8120
stateno = 8120
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

;Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 1+random % 3

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8120
stateno = 8120
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8120
stateno = 8120
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

;Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 1+random % 3

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8120
stateno = 8120
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

[State 0, DestroySelf]
type = DestroySelf
trigger1 = time=1

;===============================================================================
; HitSparks - Sword - Special
;===============================================================================
[StateDef 8107]
Physics = N
Anim    = 9999
sprpriority=5

;--------------REPEAT ZONE--------------
;Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 3+random % 1

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8121
stateno = 8121
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 3+random % 1

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8121
stateno = 8121
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 3+random % 1

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8121
stateno = 8121
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 3+random % 1

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8121
stateno = 8121
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 3+random % 1

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8121
stateno = 8121
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 3+random % 1

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8121
stateno = 8121
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 3+random % 1

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8121
stateno = 8121
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

Temp Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = random % 360

;Temp Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 11
value = 3+random % 1

[State 0, Helper]
type = Helper
trigger1 = time = 0
helpertype = normal
name = "Spark"
ID = 8121
stateno = 8121
pos = 0,0
postype = p1
supermove=9999
pausemove=9999
size.ground.back=var(10)
size.height=var(11)

[State 0, DestroySelf]
type = DestroySelf
trigger1 = time = 1

;===============================================================================
; HitSparks - Sword - Line
;===============================================================================
[StateDef 8108]
Physics = N
Anim    = 9999
sprpriority=5

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = const(size.height)

;Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = -2.5+random/200.0

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 16005
ID = 16005
pos = 0,0
postype = p1
bindtime = 1
vel = fvar(5)*cos(var(10)*pi/180.0),fvar(5)*sin(var(10)*pi/180.0)
removetime = -1
supermove=9999
pausemove=9999
scale = 0.25,0.25
sprpriority = 4

;Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = -2.5+random/200.0

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 16005
ID = 16005
pos = 0,0
postype = p1
bindtime = 1
vel = fvar(5)*cos(var(10)*pi/180.0),fvar(5)*sin(var(10)*pi/180.0)
removetime = -1
supermove=9999
pausemove=9999
scale = 0.25,0.25
sprpriority = 4

;Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = -2.5+random/200.0

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 16005
ID = 16005
pos = 0,0
postype = p1
bindtime = 1
vel = fvar(5)*cos(var(10)*pi/180.0),fvar(5)*sin(var(10)*pi/180.0)
removetime = -1
supermove=9999
pausemove=9999
scale = 0.25,0.25
sprpriority = 4

;Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = -2.5+random/200.0

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 16005
ID = 16005
pos = 0,0
postype = p1
bindtime = 1
vel = fvar(5)*cos(var(10)*pi/180.0),fvar(5)*sin(var(10)*pi/180.0)
removetime = -1
supermove=9999
pausemove=9999
scale = 0.25,0.25
sprpriority = 4

;Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = -2.5+random/200.0

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 16005
ID = 16005
pos = 0,0
postype = p1
bindtime = 1
vel = fvar(5)*cos(var(10)*pi/180.0),fvar(5)*sin(var(10)*pi/180.0)
removetime = -1
supermove=9999
pausemove=9999
scale = 0.25,0.25
sprpriority = 4

;Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = -2.5+random/200.0

[State 0, Explod]
type = Explod
trigger1 = time = 0
anim = 16005
ID = 16005
pos = 0,0
postype = p1
bindtime = 1
vel = fvar(5)*cos(var(10)*pi/180.0),fvar(5)*sin(var(10)*pi/180.0)
removetime = -1
supermove=9999
pausemove=9999
scale = 0.25,0.25
sprpriority = 4

[State 0, ModifyExplod]
type = ModifyExplod
trigger1 = time > 6
ID = 16005
scale=0.25-(time-6)*0.01,0.25-(time-6)*0.01
trans=addalpha
alpha=256-(time-6)*10,256

[State 0, RemoveExplod]
type = RemoveExplod
trigger1 = time = 25
id = 16005

[State 0, DestroySelf]
type = DestroySelf
trigger1 = time = 25

;===============================================================================
; HitSpark - Sword - Medium
;===============================================================================
[StateDef 8120]
Physics = N
Anim    = 16006
sprpriority=5

;Alpha
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = 255.0

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = floor(fvar(5)),256

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = const(size.ground.back)

;Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 15
value = const(size.height)

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value =  -var(10)-90
scale =  0.07,0.5+var(15)*0.1

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = 1.2*var(15)*cos(var(10)*(pi/180.0))
y = 1.2*var(15)*sin(var(10)*(pi/180.0))


[State 0, VarAdd]
type = VarAdd
trigger1 = time>0
fv = 5
value = -40.0/var(15)

[State 0, DestroySelf]
type = DestroySelf
trigger1 = fvar(5)<=0

;===============================================================================
; HitSpark - Sword - Hard
;===============================================================================
[StateDef 8121]
Physics = N
Anim    = 16006
sprpriority=5

;Alpha
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
fv = 5
value = 255.0

[State 0, Trans]
type = Trans
trigger1 = 1
trans = addalpha
alpha = floor(fvar(5)),256

;Angle
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = const(size.ground.back)

;Speed
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 15
value = const(size.height)

[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
value =  -var(10)-90
scale =  0.03+fvar(5)/2560.0,0.8+var(15)*0.1+fvar(5)/256.0

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = 1.2*var(15)*cos(var(10)*(pi/180.0))
y = 1.2*var(15)*sin(var(10)*(pi/180.0))

[State 0, VarAdd]
type = VarAdd
trigger1 = time > 0
fv = 5
value = -40.0/var(15)

[State 0, DestroySelf]
type = DestroySelf
trigger1 = fvar(5)<=0

;===============================================================================
; Mugshot	MBAA-Type
;===============================================================================
[StateDef 10000]
Physics = N
Anim    = 9999

[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 10
value = const(size.height)

;[State -1]
;Type     = Pause
;Trigger1 = Time = 0
;Time     = 35
;MoveTime = 35
;SuperMoveTime = 9999
;PauseMoveTime = 9999

;[State -1]
;Type     = Pause
;Trigger1 = 1
;MoveTime = 1


[State -1]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA
Time     = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

;================================================
;Background
;================================================
[state 6000, BG]
type = BGpalfx
trigger1 = time = 0
add=0,0,0
sinadd = -256,-256,-256, 60
time = 15
invertall = 0
persistent = 0
ignorehitpause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[state 6000, BG]
type = BGpalfx
trigger1 = time = 15
add=-256,-256,-256
time = 35
invertall = 0
persistent = 0
ignorehitpause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[state 6000, BG]
type = BGpalfx
trigger1 = time = 50
add=-256,-256,-256
sinadd = 256,256,256, 60
time = 15
invertall = 0
persistent = 0
ignorehitpause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

;[State 0, ModifyExplod]
;type = ModifyExplod
;trigger1 = time>= 50
;ID = 6610
;supermove=9999
;pausemove=9999
;trans=add


[State -1]
Type        = Explod
Trigger1    = Time = 0
trigger1    = var(10)!=10015
Anim        = 6610
ID          = 6610
PosType     = back
Pos         = 0,230
bindtime=-1
vel = 0,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -10
OnTop = 0
ReMoveTime  = -2
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = add

;================================================
;Portraits
;================================================

;Fast
[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = var(10)+4
ID          = var(10)+4
PosType     = back
Pos         = -333,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -3
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = var(10)+3
ID          = var(10)+3
PosType     = back
Pos         = -333,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -2
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = sub

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = var(10)
ID          = var(10)
PosType     = back
Pos         = -333,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -1
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = var(10)+1
ID          = var(10)+1
PosType     = back
Pos         = -333,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = var(10)+2
ID          = var(10)+2
PosType     = back
Pos         = -333,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

;Slow Down
[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = var(10)+4
ID          = var(10)+4
PosType     = back
Pos         = -33,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -3
OnTop = 0
ReMoveTime  = 33
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = add

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = var(10)+3
ID          = var(10)+3
PosType     = back
Pos         = -33,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -2
OnTop = 0
ReMoveTime  = 33
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = sub

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = var(10)
ID          = var(10)
PosType     = back
Pos         = -33,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -1
OnTop = 0
ReMoveTime  = 33
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = var(10)+1
ID          = var(10)+1
PosType     = back
Pos         = -33,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 33
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = var(10)+2
ID          = var(10)+2
PosType     = back
Pos         = -33,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 33
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

;Disappear

[State -1]
Type        = Explod
Trigger1    = Time = 48
Anim        = var(10)+103
ID          = var(10)+103
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -2
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = Explod
Trigger1    = Time = 48
Anim        = var(10)
ID          = var(10)
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -1
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = Explod
Trigger1    = Time = 48
Anim        = var(10)+1
ID          = var(10)+1
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 48
Anim        = var(10)+2
ID          = var(10)+2
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State 6000, Scale]
type = VarAdd
trigger1 = Time >= 48
fv = 1
value = 0.025
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Alpha]
type = VarAdd
trigger1 = Time >= 48
v = 16
value = 17
ignorehitpause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 48
id = var(10)
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),Var(16)
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 48
id = var(10)+1
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),256
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 48
id = var(10)+2
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),256
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 48
id = var(10)+103
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),256
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1, AssertSpacial]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
Flag2 = Invisible
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1, DestroySelf]
Type = DestroySelf
Trigger1 = Time = 80
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

;===============================================================================
; Mugshot	Arc-Type.1
;===============================================================================
[StateDef 10010]
Physics = N
Anim    = 9999

[State -1]
Type     = Pause
Trigger1 = Time = 0
Time     = 50
MoveTime = 50
Darken   = 0

[State -1]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA
Time     = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

;Fast
[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10014
ID          = 10014
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -3
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10013
ID          = 10013
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -2
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = sub

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10010
ID          = 10010
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -1
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10011
ID          = 10011
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10012
ID          = 10012
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

;Slow Down
[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10014
ID          = 10014
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -3
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = add

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10013
ID          = 10013
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -2
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = sub

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10010
ID          = 10010
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -1
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10011
ID          = 10011
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10012
ID          = 10012
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

;Disappear
[State -1]
Type        = Explod
Trigger1    = Time = 38
Anim        = 10010
ID          = 10010
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -1
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = Explod
Trigger1    = Time = 38
Anim        = 10011
ID          = 10011
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 38
Anim        = 10012
ID          = 10012
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State 6000, Scale]
type = VarAdd
trigger1 = Time >= 38
fv = 1
value = 0.025
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Alpha]
type = VarAdd
trigger1 = Time >= 38
v = 16
value = 17
ignorehitpause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 38
id = 10010
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),Var(16)
supermove=9999
pausemove=9999
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 38
id = 10011
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),256
supermove=9999
pausemove=9999
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 38
id = 10012
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),256
supermove=9999
pausemove=9999
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1, AssertSpacial]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
Flag2 = Invisible
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1, DestroySelf]
Type = DestroySelf
Trigger1 = Time = 60
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999
;===============================================================================
; Mugshot	Arc-Type.1 - Addition
;===============================================================================
[StateDef 10011]
Physics = N
Anim    = 9999

[State -1]
Type     = Pause
Trigger1 = Time = 0
Time     = 50
MoveTime = 50
Darken   = 0

[State -1]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA
Time     = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

;Fast
[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10019
ID          = 10019
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -7
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10018
ID          = 10018
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -6
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = sub

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10015
ID          = 10015
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -5
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10016
ID          = 10016
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -4
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10017
ID          = 10017
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -4
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

;Slow Down
[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10019
ID          = 10019
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -7
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10018
ID          = 10018
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -6
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = sub

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10015
ID          = 10015
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -5
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10016
ID          = 10016
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -4
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10017
ID          = 10017
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -4
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

;Disappear
[State -1]
Type        = Explod
Trigger1    = Time = 38
Anim        = 10118
ID          = 10118
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -4
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 38
Anim        = 10015
ID          = 10015
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -5
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = Explod
Trigger1    = Time = 38
Anim        = 10016
ID          = 10016
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -4
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 38
Anim        = 10017
ID          = 10017
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -4
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State 6000, Scale]
type = VarAdd
trigger1 = Time >= 38
fv = 1
value = 0.025
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Alpha]
type = VarAdd
trigger1 = Time >= 38
v = 16
value = 17
ignorehitpause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 38
id = 10015
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),Var(16)
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 38
id = 10016
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),256
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 38
id = 10017
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),256
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 38
id = 10118
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),256
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1, AssertSpacial]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
Flag2 = Invisible
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1, DestroySelf]
Type = DestroySelf
Trigger1 = Time = 60
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999
;===============================================================================
; Mugshot	Arc-Type.2
;===============================================================================
[StateDef 10012]
Physics = N
Anim    = 9999

[State -1]
Type     = Pause
Trigger1 = Time = 0
Time     = 50
MoveTime = 50
Darken   = 0

[State -1]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA
Time     = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

;Fast
[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10024
ID          = 10024
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -3
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10023
ID          = 10023
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -2
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = sub

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10020
ID          = 10020
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -1
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10021
ID          = 10021
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10022
ID          = 10022
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

;Slow Down
[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10024
ID          = 10024
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -3
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = add

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10023
ID          = 10023
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -2
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = sub

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10020
ID          = 10020
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -1
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10021
ID          = 10021
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10022
ID          = 10022
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

;Disappear

[State -1]
Type        = Explod
Trigger1    = Time = 38
Anim        = 10123
ID          = 10123
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -2
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = Explod
Trigger1    = Time = 38
Anim        = 10020
ID          = 10020
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -1
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = Explod
Trigger1    = Time = 38
Anim        = 10021
ID          = 10021
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 38
Anim        = 10022
ID          = 10022
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State 6000, Scale]
type = VarAdd
trigger1 = Time >= 38
fv = 1
value = 0.025
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Alpha]
type = VarAdd
trigger1 = Time >= 38
v = 16
value = 17
ignorehitpause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 38
id = 10020
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),Var(16)
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 38
id = 10021
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),256
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 38
id = 10022
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),256
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 38
id = 10123
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),256
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1, AssertSpacial]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
Flag2 = Invisible
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1, DestroySelf]
Type = DestroySelf
Trigger1 = Time = 60
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999
;===============================================================================
; Mugshot	Arc-Type.3
;===============================================================================
[StateDef 10013]
Physics = N
Anim    = 9999

[State -1]
Type     = Pause
Trigger1 = Time = 0
Time     = 50
MoveTime = 50
Darken   = 0

[State -1]
Type     = NotHitBy
Trigger1 = 1
Value    = SCA
Time     = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

;Fast
[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10029
ID          = 10029
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -3
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10028
ID          = 10028
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -2
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = sub

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10025
ID          = 10025
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -1
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10026
ID          = 10026
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 0
Anim        = 10027
ID          = 10027
PosType     = back
Pos         = -323,240
vel = 20,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 15
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

;Slow Down
[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10029
ID          = 10029
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -3
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = add

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10028
ID          = 10028
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -2
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = sub

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10025
ID          = 10025
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -1
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10026
ID          = 10026
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 15
Anim        = 10027
ID          = 10027
PosType     = back
Pos         = -23,240
vel = 1,0
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 23
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

;Disappear

[State -1]
Type        = Explod
Trigger1    = Time = 38
Anim        = 10128
ID          = 10128
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -2
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = Explod
Trigger1    = Time = 38
Anim        = 10025
ID          = 10025
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = -1
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type        = Explod
Trigger1    = Time = 38
Anim        = 10026
ID          = 10026
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State -1]
Type        = Explod
Trigger1    = Time = 38
Anim        = 10027
ID          = 10027
PosType     = back
Pos         = 0,240
OwnPal      = 1
Scale       = 0.5,0.5
SprPriority = 0
OnTop = 0
ReMoveTime  = 38
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999
trans = Add

[State 6000, Scale]
type = VarAdd
trigger1 = Time >= 38
fv = 1
value = 0.025
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Alpha]
type = VarAdd
trigger1 = Time >= 38
v = 16
value = 17
ignorehitpause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 38
id = 10025
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),Var(16)
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 38
id = 10026
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),256
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 38
id = 10027
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),256
SuperMoveTime = 9999
PauseMoveTime = 9999

[State 6000, Effect scale]
type = ModifyExplod
trigger1 = Time >= 38
id = 10128
Pos         = 0,240
scale = 0.5+FVar(1),0.5+FVar(1)
trans = AddAlpha
;alpha = 256-Var(16),Var(16)
alpha = 256-Var(16),256
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1, AssertSpacial]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
Flag2 = Invisible
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1, DestroySelf]
Type = DestroySelf
Trigger1 = Time = 60
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999
;---------------------------------------------------------------------------
; PREFECT
[Statedef 30000]
Type = A
Physics = N
Velset = 0,0
SprPriority = 0
Anim = 0

[State -1]
Type = PlaySnd
Trigger1 = Time = 1
Value = s30000, 0

[State -1]
Type = NotHitBy
Trigger1 = 1
Value = SAC, NT, ST, HT ,NA, SA, HA ,NP, SP, HP
Time = 1
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type = VarAdd
Trigger1 = Time = [2,31]
FV = 1
Value = 0.005

[State -1]
Type = VarAdd
Trigger1 = Time = [3,42]
V = 1
Value = 5

[State -1]
Type = VarAdd
Trigger1 = Time = [71,80]
FV = 2
Value = 0.04

[State -1]
Type = Explod
Trigger1 = Time = 1
Trigger1 = NumExplod(30000) = 0
Anim = 30000
PosType = Left
Pos = 160, 120
BindTime = -1
RemoveTime = 80
SprPriority = 6
Scale = 0.65,0.65
Ownpal = 0
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 99999
PauseMoveTime = 99999
ID = 30000
trans=sub

[State -1]
Type = Explod
Trigger1 = Time = 1
Trigger1 = NumExplod(30005) = 0
Anim = 30005
PosType = Left
Pos = 160, 120
BindTime = -1
RemoveTime = 80
SprPriority = 6
Scale = 0.65,0.65
Ownpal = 1
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 99999
PauseMoveTime = 99999
ID = 30005
trans=add

[State -1]
Type = Explod
Trigger1 = Time = 1
Trigger1 = NumExplod(30010) = 0
Anim = 30010
PosType = Left
Pos = 160, 120
BindTime = -1
RemoveTime = 80
SprPriority = 6
Scale = 0.64,0.64
Ownpal = 1
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 99999
PauseMoveTime = 99999
ID = 30010

[State -1]
Type = ModifyExplod
Trigger1 = Time = [2,31]
ID = 30000
Scale = 0.65-FVar(1),0.65-FVar(1)

[State -1]
Type = ModifyExplod
Trigger1 = Time = [71,80]
ID = 30000
Scale = 0.5+FVar(2)*2,0.5-FVar(2)

[State -1]
Type = ModifyExplod
Trigger1 = Time = [2,31]
ID = 30005
Scale = 0.65-FVar(1),0.65-FVar(1)

[State -1]
Type = ModifyExplod
Trigger1 = Time = [71,80]
ID = 30005
Scale = 0.5+FVar(2)*2,0.5-FVar(2)

[State -1]
Type = ModifyExplod
Trigger1 = Time = [2,31]
ID = 30010
Scale = 0.64-FVar(1)*1.1,0.64-FVar(1)*1.1

[State -1]
Type = ModifyExplod
Trigger1 = Time = [71,80]
ID = 30010
Scale = 0.48+FVar(2)*2,0.48-FVar(2)

[State -1]
Type = VarAdd
Trigger1 = Time = [2,4]
FV = 3
Value = 0.8

[State -1]
Type = VarAdd
Trigger1 = Time = [2,11]
FV = 4
Value = 0.145

[State -1]
Type = AssertSpecial
Trigger1 = 1
Flag = Invisible
Flag2 = Noshadow
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type = DestroySelf
Trigger1 = RoundState = 4
Trigger1 = Time >= 80
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999
;---------------------------------------------------------------------------
; Arc Drive Finish
[Statedef 30001]
Type = A
Physics = N
Velset = 0,0
SprPriority = 0
Anim = 0

[State -1]
Type = PlaySnd
Trigger1 = Time = 1
Value = s30001, 0

[State -1]
Type = NotHitBy
Trigger1 = 1
Value = SAC, NT, ST, HT ,NA, SA, HA ,NP, SP, HP
Time = 1
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type = VarAdd
Trigger1 = Time = [2,31]
FV = 1
Value = 0.005

[State -1]
Type = VarAdd
Trigger1 = Time = [3,42]
V = 1
Value = 5

[State -1]
Type = VarAdd
Trigger1 = Time = [71,80]
FV = 2
Value = 0.04

[State -1]
Type = Explod
Trigger1 = Time = 1
Trigger1 = NumExplod(30001) = 0
Anim = 30001
PosType = Left
Pos = 160, 120
BindTime = -1
RemoveTime = 80
SprPriority = 16
Scale = 0.65,0.65
Ownpal = 0
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 99999
PauseMoveTime = 99999
ID = 30001
trans=sub

[State -1]
Type = Explod
Trigger1 = Time = 1
Trigger1 = NumExplod(30006) = 0
Anim = 30006
PosType = Left
Pos = 160, 120
BindTime = -1
RemoveTime = 80
SprPriority = 16
Scale = 0.65,0.65
Ownpal = 1
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 99999
PauseMoveTime = 99999
ID = 30006
trans=add

[State -1]
Type = Explod
Trigger1 = Time = 1
Trigger1 = NumExplod(30011) = 0
Anim = 30011
PosType = Left
Pos = 160, 120
BindTime = -1
RemoveTime = 80
SprPriority = 16
Scale = 0.64,0.64
Ownpal = 1
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 99999
PauseMoveTime = 99999
ID = 30011

[State -1]
Type = ModifyExplod
Trigger1 = Time = [2,31]
ID = 30001
Scale = 0.65-FVar(1),0.65-FVar(1)

[State -1]
Type = ModifyExplod
Trigger1 = Time = [71,80]
ID = 30001
Scale = 0.5+FVar(2)*2,0.5-FVar(2)

[State -1]
Type = ModifyExplod
Trigger1 = Time = [2,31]
ID = 30006
Scale = 0.65-FVar(1),0.65-FVar(1)

[State -1]
Type = ModifyExplod
Trigger1 = Time = [71,80]
ID = 30006
Scale = 0.5+FVar(2)*2,0.5-FVar(2)

[State -1]
Type = ModifyExplod
Trigger1 = Time = [2,31]
ID = 30011
Scale = 0.64-FVar(1)*1.1,0.64-FVar(1)*1.1

[State -1]
Type = ModifyExplod
Trigger1 = Time = [71,80]
ID = 30011
Scale = 0.48+FVar(2)*2,0.48-FVar(2)

[State -1]
Type = VarAdd
Trigger1 = Time = [2,4]
FV = 3
Value = 0.8

[State -1]
Type = VarAdd
Trigger1 = Time = [2,11]
FV = 4
Value = 0.145

[State -1]
Type = Explod
Trigger1 = Parent,Var(26) = [2,3]
Trigger1 = Time = 1
Anim = 30050
RemoveTime = 3
PosType = Left
Pos = 160, 120
Scale = 3,2
Ownpal = 1
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 99999
PauseMoveTime = 99999
OnTop = 1
ID = 30050

[State -1]
Type = Explod
Trigger1 = Parent,Var(26) != [2,3]
Trigger1 = Time = 1
Anim = 30060
PosType = Left
Pos = 160, 120
Scale = 1,1
Ownpal = 1
BindTime = -1
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 99999
PauseMoveTime = 99999
OnTop = 1
ID = 30060

[State -1]
Type = Helper
Trigger1 = Parent,Var(26) = [2,3]
Trigger1 = Time = 1
StateNo = 30050
ID = 30050
PosType = Left
Pos = 160, 120
Ownpal = 1
Keyctrl = 0
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type = Helper
Trigger1 = Parent,Var(26) = [2,3]
Trigger1 = Time = 1
StateNo = 30050
ID = 30051
Ownpal = 1
Keyctrl = 0
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type = ModifyExplod
Trigger1 = Time = [2,4]
ID = 30050
Scale = 3.0-FVar(3),2.0-FVar(4)

[State -1]
Type = AssertSpecial
Trigger1 = 1
Flag = Invisible
Flag2 = Noshadow
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type = DestroySelf
Trigger1 = RoundState = 4
Trigger1 = Time >= 80
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

;---------------------------------------------------------------------------
; Last Arc Finish
[Statedef 30002]
Type = A
Physics = N
Velset = 0,0
SprPriority = 0
Anim = 0

[State -1]
Type = PlaySnd
Trigger1 = Time = 1
Value = s30002, 0

[State -1]
Type = NotHitBy
Trigger1 = 1
Value = SAC, NT, ST, HT ,NA, SA, HA ,NP, SP, HP
Time = 1
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type = VarAdd
Trigger1 = Time = [2,31]
FV = 1
Value = 0.005

[State -1]
Type = VarAdd
Trigger1 = Time = [3,42]
V = 1
Value = 5

[State -1]
Type = VarAdd
Trigger1 = Time = [71,80]
FV = 2
Value = 0.04

[State -1]
Type = Explod
Trigger1 = Time = 1
Trigger1 = NumExplod(30002) = 0
Anim = 30002
PosType = Left
Pos = 160, 120
BindTime = -1
RemoveTime = 80
SprPriority = 6
Scale = 0.65,0.65
Ownpal = 0
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 99999
PauseMoveTime = 99999
ID = 30002
trans=sub

[State -1]
Type = Explod
Trigger1 = Time = 1
Trigger1 = NumExplod(30007) = 0
Anim = 30007
PosType = Left
Pos = 160, 120
BindTime = -1
RemoveTime = 80
SprPriority = 6
Scale = 0.65,0.65
Ownpal = 1
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 99999
PauseMoveTime = 99999
ID = 30007
trans=add

[State -1]
Type = Explod
Trigger1 = Time = 1
Trigger1 = NumExplod(30012) = 0
Anim = 30012
PosType = Left
Pos = 160, 120
BindTime = -1
RemoveTime = 80
SprPriority = 6
Scale = 0.64,0.64
Ownpal = 1
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 99999
PauseMoveTime = 99999
ID = 30012

[State -1]
Type = ModifyExplod
Trigger1 = Time = [2,31]
ID = 30002
Scale = 0.65-FVar(1),0.65-FVar(1)

[State -1]
Type = ModifyExplod
Trigger1 = Time = [71,80]
ID = 30002
Scale = 0.5+FVar(2)*2,0.5-FVar(2)

[State -1]
Type = ModifyExplod
Trigger1 = Time = [2,31]
ID = 30007
Scale = 0.65-FVar(1),0.65-FVar(1)

[State -1]
Type = ModifyExplod
Trigger1 = Time = [71,80]
ID = 30007
Scale = 0.5+FVar(2)*2,0.5-FVar(2)

[State -1]
Type = ModifyExplod
Trigger1 = Time = [2,31]
ID = 30012
Scale = 0.64-FVar(1)*1.1,0.64-FVar(1)*1.1

[State -1]
Type = ModifyExplod
Trigger1 = Time = [71,80]
ID = 30012
Scale = 0.48+FVar(2)*2,0.48-FVar(2)

[State -1]
Type = VarAdd
Trigger1 = Time = [2,4]
FV = 3
Value = 0.8

[State -1]
Type = VarAdd
Trigger1 = Time = [2,11]
FV = 4
Value = 0.145

[State -1]
Type = Explod
Trigger1 = Parent,Var(26) = [2,3]
Trigger1 = Time = 1
Anim = 30050
RemoveTime = 3
PosType = Left
Pos = 160, 120
Scale = 3,2
Ownpal = 1
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 99999
PauseMoveTime = 99999
OnTop = 1
ID = 30050

[State -1]
Type = Explod
Trigger1 = Parent,Var(26) != [2,3]
Trigger1 = Time = 1
Anim = 30060
PosType = Left
Pos = 160, 120
Scale = 1,1
Ownpal = 1
BindTime = -1
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 99999
PauseMoveTime = 99999
OnTop = 1
ID = 30060

[State -1]
Type = Helper
Trigger1 = Parent,Var(26) = [2,3]
Trigger1 = Time = 1
StateNo = 30050
ID = 30050
PosType = Left
Pos = 160, 120
Ownpal = 1
Keyctrl = 0
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type = Helper
Trigger1 = Parent,Var(26) = [2,3]
Trigger1 = Time = 1
StateNo = 30050
ID = 30051
Ownpal = 1
Keyctrl = 0
SprPriority = 5
IgnoreHitPause = 1
Persistent = 0
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type = ModifyExplod
Trigger1 = Time = [2,4]
ID = 30050
Scale = 3.0-FVar(3),2.0-FVar(4)

[State -1]
Type = AssertSpecial
Trigger1 = 1
Flag = Invisible
Flag2 = Noshadow
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type = DestroySelf
Trigger1 = RoundState = 4
Trigger1 = Time >= 80
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

;---------------------------------------------------------------------------
; Aaaah! I'm on fire! Ahhhhh!
[Statedef 18000]
Type = A
Physics = N
SprPriority = -1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = root,var(15)=80
value = S1,9

[State 0, PosSet]
type = PosSet
trigger1 = 1
x = PlayerId(const(size.height)),pos x
y = PlayerId(const(size.height)),pos y

[State -1]
Type = NotHitBy
Trigger1 = 1
Value = SAC, NT, ST, HT ,NA, SA, HA ,NP, SP, HP
Time = 1

[State -1]
Type = VarRandom
Trigger1 = 1
V = 7
Range = 0,1
IgnoreHitPause = 1
Persistent = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type = Explod
;Trigger1 = Time = [1,90]
Trigger1 = root,var(15)-2>0
Anim = 18000+Var(7)
ID = 8000
Ownpal = 1
BindTime = 4
PosType = P1
Pos = 0,cond(P2StateType != L,Const(Size.Mid.Pos.Y)+10,-10)
Random = 20,0
Vel = 0,-2.5
SprPriority = -2
IgnoreHitPause = 1
Persistent = 3
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type = Explod
Trigger1 = root,var(15)>0
Anim = 18005
ID = 8005
Ownpal = 1
BindTime = 1
PosType = P1
Pos = 0,cond(P2StateType != L,Const(Size.Mid.Pos.Y)+20,-10)
Scale = 0.5,0.5
Facing = cond(Var(7)=0,1,-1)
SprPriority = 5
IgnoreHitPause = 1
Persistent = 23
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
Flag2 = Invisible
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999


;---------------------------------------------------------------------------
; Aaaah! I'm on fire! Ahhhhh!, Second Edition ^_^
[Statedef 18001]
Type = A
Physics = N
SprPriority = -1

[State 0, PlaySnd]
type = PlaySnd
trigger1 = root,var(16)=80
value = S1,9

[State 0, PosSet]
type = PosSet
trigger1 = 1
x = PlayerId(const(size.height)),pos x
y = PlayerId(const(size.height)),pos y

[State -1]
Type = NotHitBy
Trigger1 = 1
Value = SAC, NT, ST, HT ,NA, SA, HA ,NP, SP, HP
Time = 1

[State -1]
Type = VarRandom
Trigger1 = 1
V = 7
Range = 0,1
IgnoreHitPause = 1
Persistent = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type = Explod
;Trigger1 = Time = [1,90]
Trigger1 = root,var(16)-2>0
Anim = 18000+Var(7)
ID = 8001
Ownpal = 1
BindTime = 4
PosType = P1
Pos = 0,cond(P2StateType != L,Const(Size.Mid.Pos.Y)+10,-10)
Random = 20,0
Vel = 0,-2.5
SprPriority = -2
IgnoreHitPause = 1
Persistent = 3
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type = Explod
Trigger1 = root,var(16)>0
Anim = 18005
ID = 8006
Ownpal = 1
BindTime = 1
PosType = P1
Pos = 0,cond(P2StateType != L,Const(Size.Mid.Pos.Y)+20,-10)
Scale = 0.5,0.5
Facing = cond(Var(7)=0,1,-1)
SprPriority = 5
IgnoreHitPause = 1
Persistent = 23
SuperMoveTime = 9999
PauseMoveTime = 9999

[State -1]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
Flag2 = Invisible
IgnoreHitPause = 1
SuperMoveTime = 9999
PauseMoveTime = 9999

