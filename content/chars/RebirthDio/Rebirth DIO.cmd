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

;-| デフォルト設定 |----------------------------------------------------------- 第２部

[Defaults]
command.time = 15  ;標準のコマンド入力受付時間。
                   ;各コマンドで省略している場合に有効。
                   ;このパラメータを消した場合、デフォルトは１フレームになる。
                   ;（　M.U.G.E.Nでの１フレーム　＝　１／６０秒　）

command.buffer.time = 1  ;標準のコマンド入力記憶時間。
                         ;入力した直後にコマンドを記憶し、
                         ;指を離してもコマンドが成功している状態を
                         ;ここで設定した時間の分維持する。
                         ;１?３０フレームまでの間で設定可能。
                         ;デフォルトは１フレーム。

;-|AI|----------------------------------------------------------

[Command]
name = "AI10"
command =  ~U,~B,D,c
time = 0

[Command]
name = "AI11"
command =  F,B,F,B
time = 50

[Command]
name = "AI12"
command =  a,a,a,a,a,a,a,a
time = 50
buffer.time = 180

[Command]
name = "AI13"
command =  b,b,b,b,b,b,b,b
time = 50
buffer.time = 180

[Command]
name = "AI14"
command =  c,c,c,c,c,c,c,c
time = 50
buffer.time = 180

;-|other|--------------------------------------------------------


[Command]
name = "Super Jump"
command = ~$D, U
time = 10

[Command]
name = "Attack mode set"
command = /$D, ~z
time = 10

[Command]
name = "ss"
command = ~s, ~s
time = 10


[Command]
name = "cc"
command = >~c
time = 1

[Command]
name = "2b"
command = b
time = 10

[Command]
name = "cy"
command = ~y
time = 1

[Command]
name = "死ねィ！ fwd"
command = ~D, DF, F, y
time = 15

[Command]
name = "死ねィ！ back"
command = ~D, DB, B, y
time = 15

[Command]
name = "1"
command = ~D, DF, F, y
time = 15

[Command]
name = "2"
command = ~D, DB, B, y
time = 15


;-| Supers |-------------------------------------------------------

[command]
name = "SUPER1"
command = ~x
time = 15

[command]
name = "SUPER2"
command = /$D, ~x
time = 15

[command]
name = "SUPER3"
command = ~D, DB, B, ~x
time = 15

;-| Specials |-------------------------------------------------------
[command]
name = "SPECIAL 1"
command = ~D, DF, F, a
time = 10
[command]
name = "SPECIAL 1"
command = D, DF, F, a
time = 5

[command]
name = "SPECIAL 2"
command = ~D, DB, B, a
time = 10
[command]
name = "SPECIAL 2"
command = D, DB, B, a
time = 5

[command]
name = "SPECIAL 3"
command = ~D, DF, F, c
time = 10
[command]
name = "SPECIAL 3"
command = D, DF, F, c
time = 5

[command]
name = "SPECIAL 4"
command = ~D, DB, B, b
time = 10
[command]
name = "SPECIAL 4"
command = D, DB, B, b
time = 10


[command]
name = "SPECIAL 5"
command = ~D, DF, F, b
time = 10
[command]
name = "SPECIAL 5"
command = D, DF, F, b
time = 10

[command]
name = "SPECIAL 6"
command = ~D, DB, B, c
time = 10
[command]
name = "SPECIAL 6"
command = D, DB, B, c
time = 5

[command]
name = "SPECIAL 7"
command = ~F, D, DF, a
time = 15

[command]
name = "SPECIAL 8"
command = ~B, D, DB, a
time = 10

[command]
name = "SPECIAL 9"
command = ~F, D, DF, b
time = 10

[command]
name = "SPECIAL 10"
command = ~B, D, DB, b
time = 10

[command]
name = "SPECIAL 11"
command = ~F, D, DF, c
time = 10

[command]
name = "SPECIAL 12"
command = ~B, D, DB, c
time = 10

[command]
name = "SPECIAL 13"
command = B, D, c
time = 15

[command]
name = "SPECIAL 14"
command = ~F, a, F, c
time = 15

[command]
name = "SPECIAL 15"
command = ~D, D, F, c
time = 15

[command]
name = "SPECIAL 16"
command = ~F, a, F, b
time = 15

[command]
name = "SPECIAL 17"
command = ~D,DB,B,~D,DB,B, ~b
time = 15

[command]
name = "SPECIAL 18"
command = ~D, D, F, a+c
time = 15

[command]
name = "SPECIAL 18"
command = ~D, D, B, a+c
time = 15

[command]
name = "SPECIAL 19"
command = B, BD, D, DF, F, a
time = 15
[command]
name = "SPECIAL 19"
command = ~B, D, DF, F, a
time = 15
[command]
name = "SPECIAL 19"
command = B, D, DF, F, a
time = 8
[command]
name = "SPECIAL 19"
command = B, BD, D, DF, F, a
time = 15

[Defaults]


;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF"     ;Required (do not remove)
command =  F, F
time = 10

[Command]
name = "BB"     ;Required (do not remove)
command =  B, B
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
name = "auigh-1"
command = y+z
time = 1

[Command]
name = "auigh"
command = a+b+c
time = 10

[Command]
name = "auigh1"
command = a+c
time = 10

[Command]
name = "auigh2"
command = s+b
time = 10
[Command]
name = "普奇"
command = s+b
time = 10

[Command]
name = "auigh3"
command = ~D,D,D,c
time = 30

[Command]
name = "auigh4"
command = s+a
time = 10
[Command]
name = "咲夜"
command = s+a
time = 10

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
name = "all recovery"
command = a+b+c
time = 1

[Command]
name = "all recovery"
command = a,b,c
time = 2

[Command]
name = "all recovery"
command = a,c,b
time = 2

[Command]
name = "all recovery"
command = b,a,c
time = 2

[Command]
name = "all recovery"
command = b,c,a
time = 2

[Command]
name = "all recovery"
command = c,a,b
time = 2

[Command]
name = "all recovery"
command = c,b,a
time = 2


[Command]
name = "l"
command = ~y
time = 8

[Command]
name = "rec"
command =/D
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
command = ~B, a
time = 4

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

[command]
name = "chekemate"
command = a+b
time = 30

[Command]
name = "5"
command =/D,a+b+c
time = 30
;-| Single Button |---------------------------------------------------------
[Command]
name = "a"
command = a
time = 1

[Command]
name = "combo,a"
command = ~a ,a
time = 20
buffer.time = 15

[Command]
name = "b"
command = b
time = 1

[Command]
name = "combo,b"
command = ~b ,b
time = 20
buffer.time = 15


[Command]
name = "c"
command = c
time = 1

[Command]
name = "combo,c"
command = ~c ,c
time = 30
buffer.time = 25

[Command]
name = "x"
command = x
time = 1

[Command]
name = "y"
command = y
time = 1

[Command]
name = "~y"
command = ~y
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
name = "sank back" ;Required (do not remove)
command = ~B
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
name = "sank up" ;Required (do not remove)
command = ~$U
time = 1

[Command]
name = "upfwd"
command = $UF
time = 1

[Command]
name = "air kie"
command = /$UB,c
time = 30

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

[command]
name = "kill"
command = /$D,y
time = 30
;---------------------------------------------------------------------------
[Statedef -1]

[State Back or front?]
type = Explod
trigger1 = command = "死ねィ！ back"
anim = 4330
ID = 4330
pos = 0,0
postype = p1
bindtime = -1
removetime = -1
ignorehitpause = 1
supermovetime = 2147483647
pausemovetime = 2147483647

[State ]
type = ChangeState
value = 39
triggerall = roundstate = 2
triggerall = !ailevel
triggerall = numhelper(60000)
triggerall = command = "ss"
trigger1 = ctrl || stateno = 499
trigger1 = pos y >= 0


[State ]
type = ChangeState
value = 433
triggerall = !ailevel
triggerall = command = "死ねィ！ fwd" || command = "死ねィ！ back"
trigger1 = ctrl || numhelper(700)
trigger2 = (p2dist x <= 45 && abs(p2dist y <= 30) && stateno < 900 && Time > 10)
trigger3 = stateno = 320 && Time > 10
trigger4 = enemynear,hitpausetime && stateno = [600,620]
trigger5 = enemynear,hitpausetime && stateno = [280,283]
trigger6 = stateno = 284
trigger7 = enemynear,hitpausetime && stateno = 300
trigger8 = enemynear,hitpausetime && stateno = 470
trigger9 = stateno = [1000,1900]
trigger10 = stateno = 70000

;---------------------------------------------------------------------------


[State 0, 36]
type = Helper
triggerall = command = "auigh2"
trigger1 = command = "holddown"
helpertype = normal
name = ""
ID = 33005
stateno = 33005
pos = -10,-20
postype = p1
ownpal = 1
size.xscale = 1*Helper(999999),Fvar(16)
size.yscale = 1*Helper(999999),Fvar(16)
supermovetime = 2
pausemovetime = 2


[State 0, PlaySnd]
type = PlaySnd
triggerall = ailevel = 0
triggerall = roundstate = 1
trigger1 = command = "s"
trigger2 = command = "fwd"
trigger3 = command = "back"
trigger4 = command = "down"
trigger5 = command = "up"
value = S5,2
volume = 999
ignorehitpause = 1
persistent = 0
[State 0, PalFXWiz]
type = PalFX
triggerall = ailevel = 0
triggerall = roundstate = 1
trigger1 = command = "s"
trigger2 = command = "fwd"
trigger3 = command = "back"
trigger4 = command = "down"
trigger5 = command = "up"
time = 3
add = 150,150,100
mul = 256,256,250
sinadd = 0,0,0,1
invertall = 0
color = 256
persistent = 0


[state 0]
type = angledraw
trigger1 = vel x != 0
value = - (atan(vel y / vel x) * (const(size.air.back)*1.5) / pi)
[state 0]
type = angledraw
triggerall = stateno = 5000
trigger1 = time <= 10
scale = ((const(size.xscale) * 1.03)), ((const(size.yscale) * 1.03))
[state 0]
type = angledraw
triggerall = stateno = 5000
trigger1 = time <= 10
scale = ((const(size.xscale) * 1.01)), ((const(size.yscale) * 1.01))

[State 0, NotHitBy]
type = NotHitBy
triggerall = partner, name != "Jotaro Kujo"
triggerall = partner, authorname != "Knidds"
triggerall = enemy, name != "Dio Brando"
triggerall = enemy, authorname != "Null"
triggerall = enemy, name != "Diego Brando AU"
trigger1 = numhelper(560) = 1
value = SCA
time = 1

[State 0, LifeSet];无敌
type = Null;LifeSet
triggerall = !ishelper
triggerall = root,var(18) = 1
trigger1 = 1
value = lifemax
ignorehitpause = 1
[State 0, LifeSet]
type = NULL;Lifeadd
trigger1 = root,var(18) = 1
value = lifemax
ignorehitpause = 1
[State 0, LifeSet]
type = Null;Lifeadd
trigger1 = root,var(18) = 1
triggerall = !ishelper
trigger1 = life < 10
value = lifemax
ignorehitpause = 1
;---------------

[State 0, CtrlSet]
type = CtrlSet
trigger1 = win
value = 0
ignorehitpause = 1
[State 0, CtrlSet]
type = CtrlSet
trigger1 = lose
value = 0
ignorehitpause = 1
[State 0, CtrlSet]
type = CtrlSet
trigger1 = !alive
value = 0
ignorehitpause = 1

;---

[State 0, EnvShake]
type = Null;EnvShake
trigger1 = numExplod(7400) = 1
trigger2 = numExplod(7405) = 1
time = 2
freq = 5
ampl = -8
ignorehitpause = 1




;==========================









;===============================
;-----------



[State 0, VarSet]
type = VarSet
triggerall = !fvar(9)
triggerall = TeamSide = 1
triggerall = var(38) != 1
trigger1 = life < 400
v = 38    ;fv = 10
value = 0
;ignorehitpause = 
;persistent = 
[State 0, VarSet]
type = VarSet
triggerall = !fvar(9)
triggerall = TeamSide = 1
triggerall = numexplod(77588) = 1
trigger1 = life < 400
v = 38    ;fv = 10
value = 1

[State 0, VarSet]
type = VarSet
triggerall = !fvar(9)
triggerall = TeamSide = 1
trigger1 = life >= 400
v = 38   ;fv = 10
value = 0
;ignorehitpause = 
;persistent = 

;---------------------------------------

[State 0, VarSet]
type = VarSet
triggerall = !fvar(9)
triggerall = TeamSide = 2
triggerall = var(37) != 1
trigger1 = life < 400
v = 37   ;fv = 10
value = 0
;ignorehitpause = 
;persistent = 
[State 0, VarSet]
type = VarSet
triggerall = !fvar(9)
triggerall = TeamSide = 2
triggerall = numexplod(77587) = 1
trigger1 = life < 400
v = 37    ;fv = 10
value = 1

[State 0, VarSet]
type = VarSet
triggerall = !fvar(9)
triggerall = TeamSide = 2
trigger1 = life >= 400
v = 37    ;fv = 10
value = 0
;ignorehitpause = 
;persistent = 

;---------------------------------------

[State  Explod]
type = Explod
triggerall = !fvar(9)
triggerall = numexplod(77588) = 0
triggerall = var(38) != 1
triggerall = TeamSide = 1
trigger1 = life < 400
anim = 77588
ID = 77588
pos = 32,62
postype = left
bindtime = -1
removetime = -2
scale = .2,.2
sprpriority = -1
ontop = 0
ownpal = 1
supermovetime = 409999;60
pausemovetime = 409999;60

[State  Explod]
type = Explod
triggerall = !fvar(9)
triggerall = numexplod(77587) = 0
triggerall = var(37) != 1
triggerall = TeamSide = 2
trigger1 = life < 400
anim = 77588
ID = 77587
pos = -32,62
postype = Right
bindtime = -1
removetime = -2
scale = .2,.2
sprpriority = -1
ontop = 0
ownpal = 1
supermovetime = 409999;60
pausemovetime = 409999;60

[State 0, PlaySnd]
type = PlaySnd
triggerall = !fvar(9)
triggerall = var(37) != 1
triggerall = TeamSide = 2
trigger1 = life < 400
value = S90,49
volume = 999

[State 0, PlaySnd]
type = PlaySnd
triggerall = !fvar(9)
triggerall = var(37) != 1
triggerall = TeamSide = 2
trigger1 = life < 400
value = S90,49
volume = 999

[State 0, PlaySnd]
type = PlaySnd
triggerall = !fvar(9)
triggerall = var(37) != 1
triggerall = TeamSide = 2
trigger1 = life < 400
value = S90,49
volume = 999

[State 0, PlaySnd]
type = PlaySnd
triggerall = !fvar(9)
triggerall = var(37) != 1
triggerall = TeamSide = 2
trigger1 = life < 400
value = S90,49
volume = 999

;--

[State 0, PlaySnd]
type = PlaySnd
triggerall = !fvar(9)
triggerall = var(38) != 1
triggerall = TeamSide = 1
trigger1 = life < 400
value = S90,49
volume = 999

[State 0, PlaySnd]
type = PlaySnd
triggerall = !fvar(9)
triggerall = var(38) != 1
triggerall = TeamSide = 1
trigger1 = life < 400
value = S90,49
volume = 999


[State 0, PlaySnd]
type = PlaySnd
triggerall = !fvar(9)
triggerall = var(38) != 1
triggerall = TeamSide = 1
trigger1 = life < 400
value = S90,49
volume = 999

[State 0, PlaySnd]
type = PlaySnd
triggerall = !fvar(9)
triggerall = var(38) != 1
triggerall = TeamSide = 1
trigger1 = life < 400
value = S90,49
volume = 999


[State 0, PlaySnd]
type = PlaySnd
triggerall = !fvar(9)
triggerall = var(38) != 1
triggerall = TeamSide = 1
trigger1 = life < 400
value = S90,49
volume = 999

;---------------------------Basicos-----------------------------------------
;---------------------------------------------------------------------------

[State 0, VarSet]
type = VarSet
trigger1 = time = 0
v = 70    ;fv = 10
value = 0
ignorehitpause =  1

[State ]
type = NULL;changestate
triggerall = ailevel = 0
triggerall = var(8) = 0
triggerall = power>= 1300
triggerall = numhelper(32001) = 0
triggerall = var(30) = 2
triggerall = statetype !=A
trigger1 = ctrl
value = 32000

[State ]
type = NULL;changestate
triggerall = ailevel = 0
triggerall = var(8) = 0
triggerall = power>= 1000
triggerall = numhelper(31001) = 0
triggerall = var(30) = 2
triggerall = statetype !=A
trigger1 = ctrl
value = 31000

;---------------------------------------------------------------------------
; Chance?
[State -1, Chance?]
type = ChangeState
triggerall = !Numhelper(13902)
Triggerall = power >= 500
triggerall = command != "SPECIAL 8"
value = 1800
triggerall = enemynear,stateno != 25521
triggerall = command = "all recovery";||command = "SPECIAL 4"
triggerall = ailevel = 0
triggerall=stateno != 888928
triggerall=stateno != 50004
triggerall=stateno != 888912
triggerall=stateno != 50006
trigger1 = ctrl
trigger2 = stateno = [130,155]

;---------------------------------------------------------------------------


[state -1]
type = changestate
trigger1 = ailevel = 0
triggerall = var(8) = 0
triggerall = power>= 1500
triggerall = command = "chekemate"
triggerall = pos y = 0
trigger1 = ctrl  || Numhelper(700) || stateno = [200,400]
value = 10010


[state -1]
type = changestate
trigger1 = ailevel = 0
triggerall = var(8) = 0
triggerALL = power >= 1500
trigger1 = command = "chekemate"
triggerall = pos y < 0
triggerall = ctrl || Numhelper(700) || stateno = [200,400]
trigger1 = numhelper(560) = 0
value = 100010

[state -1]
type = changestate
trigger1 = ailevel = 0
trigger1 = power >= 1000
trigger1 = numhelper(560) = 1
triggerall = command = "kill"
triggerALL = life < 400||enemy,life<80
trigger1 = statetype != A 
trigger1 = ctrl
TRIGGERALL = !fvar(9)
triggerall = stateno != [10000,10004]
trigger2 = ailevel > 0 && cond(ailevel <= 4,RANDOM > 100,1) && power >= 1000
trigger3 = ailevel > 0 &&  stateno = [2003,2004]
trigger4 = ailevel = 0 &&  stateno = [2003,2004]
value = 10000
ignorehitpause = 1


[State -1 ]
type = NULL;changestate
triggerall = ailevel = 0
triggerall = var(8) = 0
triggerall = statetype != A 
triggerall = var(57) > var(41)||palno >= 11
;triggerall = life < 700
triggerall = power>=3000
trigger1 = ctrl
trigger1 = stateno = 0
value = ifelse(var(50) = 1,9000,8000)
ignorehitpause = 1

; One knife kill
[State -1, one knife kill]
type = Null;ChangeState
value = 18599
Triggerall = statetype != A
trigger1 = command = "holddown"
trigger1 = command = "c"
trigger1 = ailevel = 0
triggerall = ctrl

;for AI
[State -1]
type = ChangeState
value = 70000
Triggerall = statetype != A
triggerall = ctrl||numhelper(700)
triggerall = cond(numhelper(560),!numhelper(70001),1)
trigger1 = power > 1500
trigger1 = ailevel > 0 && p2dist x > 30 && p2dist y > 10 && random < 100 && !win

; Correr Adelante
[State -1 ]
type = ChangeState
trigger1 = !ailevel
trigger1 = numhelper(850) = 0
triggerall = stateno != 60
triggerall = stateno != 70
value = 60
trigger1 = command = "FF"
trigger1 = statetype != C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = SelfState
value = 2070
triggerall = ailevel = 0
trigger1 = Numhelper(850)
trigger1 = command = "BB"
trigger1 = ctrl || numhelper(700)
;---------------------------------------------------------------------------
; Correr Atras
[State -1 ]
type = ChangeState
;triggerall = var(5) = 0
trigger1 = numhelper(850) = 0
triggerall = stateno != 60
triggerall = stateno != 70
value = 70
trigger1 = command = "BB"
trigger1 = statetype != C
trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1 ]
type = ChangeState
triggerall = !ailevel
trigger1 = numhelper(850) = 0
triggerall = stateno != 60
triggerall = stateno != 70
value = 71
trigger1 = command = "BB"
trigger1 = statetype = C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1 ]
type = ChangeState
triggerall = !ailevel
trigger1 = numhelper(850) = 0
triggerall = stateno != 60
triggerall = stateno != 70
value = 71
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
triggerall = ailevel = 0
trigger1 = numhelper(850) = 1
type = ChangeState
value = 2060
trigger1 = command = "FF"
trigger1 = statetype != C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
triggerall = !ailevel
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
triggerall = !ailevel
value = 37
trigger1 = command = "s"
trigger1 = command = "holddown"
trigger1 = statetype != A
trigger1 = ctrl
;===========================================================================
;SUPERS:
;===========================================================================

;===========================================================================
;
[State -1, ]
type = Null;ChangeState
triggerall = !Numhelper(13902)
triggerall = !ailevel
Triggerall = power >= 3000
value = 930
triggerall = !helper(886),sysfvar(2)
triggerall = command = "SUPER3"
trigger1 = ctrl
trigger2 = numhelper(700) > 0
triggerall = enemy,alive
triggerall = stateno != 50006
triggerall = stateno != 888912
triggerall = stateno != 888928
triggerall = stateno != 50004
ignorehitpause = 1

; Road Roller!
[State -1, Road Roller!]
type = ChangeState
triggerall = ailevel = 0
triggerall = numhelper(850) = 1
Triggerall = power >= 3000
value = 1999
triggerall = command = "SUPER1" && command != "holddownback" && command != "holddownfwd" && command = "holddown"
trigger1 = ctrl
triggerall = !helper(886),sysfvar(2)
trigger2 = numhelper(700) > 0
triggerall = enemy,alive
triggerall = stateno != 50006
triggerall = stateno != 888912
triggerall = stateno != 888928
triggerall = stateno != 50004
ignorehitpause = 1

;---------------------------------------------------------------------------
; Kill Time
[State -1, Kill Time]
type = ChangeState
triggerall = !ailevel
triggerall = numhelper(560) = 0
Triggerall = power >= 3000
value = 9200
triggerall = command = "SUPER1" && command != "holddownback" && command != "holddownfwd" && command != "holddown"
Triggerall = statetype != A
triggerall = !helper(886),sysfvar(2)
trigger1 = ctrl
trigger2 = numhelper(700) > 0
ignorehitpause = 1
;===========================================================================
;SPECIALS:
;===========================================================================

;-------------------------------------------------------------------------------

;---------------------------------------------------------------------------
;super kill
[State -1]
type = ChangeState
triggerall = !ailevel
triggerall = numhelper(560) = 0
Triggerall = power >= 1500
value = 850010
triggerall = !Numhelper(850210)
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
triggerall = helper(886),sysfvar(2)
trigger1 = ctrl
trigger2 = numhelper(700) > 0
ignorehitpause = 1

; Vamp Drain
[State -1, Vamp Drain]
type = ChangeState
triggerall = !ailevel
Triggerall = power >= 1000
value = 1400
trigger1 = command = "SPECIAL 16"
trigger2 = command = "SPECIAL 16"
Trigger1 = statetype != A
Trigger2 = statetype != A
trigger1 = ailevel = 0
triggerall = !helper(886),sysfvar(2)
trigger2 = ailevel = 0
trigger1 = ctrl ||  (!helper(285),var(17)&&stateno = [200,400])
trigger2 = numhelper(700) > 0
trigger3 = ailevel > 0 && life <= 1000 && random < 500 && stateno = 1803
trigger4 = ailevel > 0 && life <= 1000 && random < 700 && numhelper(700) > 0 && stateno != 1803
;-------------------------------------------------------------------------------
;sw
[State -1,]
type = ChangeState
triggerall = !ailevel
triggerall = ailevel = 0
Triggerall = power >= 1000
value = 6300
triggerall = !helper(886),sysfvar(2)
triggerall = command = "SPECIAL 19"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;-------------------------------------------------------------------------------
; free knife
[State -1, free knife]
type = ChangeState
value = 18888
triggerall = !(helper(114514),var(1))
triggerall = numhelper(850) = 1
triggerall = power >= 1000
triggerall = command = "SPECIAL 12"
triggerall = ailevel = 0
triggerall = !helper(886),sysfvar(2)
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;-------------------------------------------------------------------------------
;New Tandem
[State -1, Tandem]
type = SelfState
triggerall = numhelper(3226) = 0 || helper(3226),stateno = 4557 || helper(3226),stateno = 4556
triggerall = numhelper(285) = 0 || helper(285),stateno = 4557 || helper(285),stateno = 4556
trigger1 = numhelper(285) = 0 && numhelper(3226) = 0
triggerall = !Numhelper(13902)
triggerall = ailevel = 0
Triggerall = power >= 1000
value = 13901
triggerall = command = "SPECIAL 4"
triggerall = pos y >= 0
trigger1 = ctrl
trigger2 = numhelper(700) > 0

[State -1, For AI]
type = ChangeState
triggerall = !Numhelper(13902)
triggerall = numhelper(560) = 0
Triggerall = power >= 1000
triggerall = enemy,pos y <= 25
triggerall = enemynear,movetype = H
value = 990
triggerall = !helper(886),sysfvar(2)
trigger1 = ailevel > 0 && random < (ailevel*100)/5 && (enemy,movetype!=H||cond(numpartner,partner,movetype=H,enemynear,movetype!=H)) && p2dist x >= 70 && (enemy,stateno != 80002&&enemy,stateno != 25521&&enemy,stateno != 888911&&enemy,stateno != 50002&&enemy,stateno != 2147483641&&enemy,stateno != 25520)
triggerall = ctrl || Numhelper(700) || (!helper(285),var(17)&&stateno = [200,400])
;---------------------------------------------------------------------------
; The World: Toki wo tomare!
[State -1, The World: Toki wo tomare!]
type = ChangeState
triggerall = numhelper(56209) = 0
;triggerall = numhelper(850) = 0
triggerall = numhelper(565) = 0
triggerall = numhelper(560) = 0
triggerall = numhelper(570) = 0
;triggerall = stateno != 1100 || stateno != 1105
Triggerall = power >= 1000
trigger1 = ailevel = 0
value = 1100
triggerall = !Numhelper(66686)&&!Numhelper(66687)&&!Numhelper(66688)&&!Numhelper(66689)
triggerall = command = "z"
triggerall = command != "Attack mode set"
triggerall = command != "holddown"
;Triggerall = statetype != A
trigger1 = ctrl || (fvar(21)&&stateno!=1100&&enemy,vel x < 5&&enemy,Anim = [2000,3500])
ignorehitpause = 1
;---------------------------------------------------------------------------
; The World: Toki wo tomare! React
[State -1, The World: Toki wo tomare!]
type = ChangeState
triggerall = numhelper(56209) = 0
;triggerall = numhelper(850) = 0
triggerall = numhelper(565) = 1
triggerall = numhelper(560) = 0
Triggerall = power >= 1000
trigger1 = ailevel = 0
value = 1105
;Triggerall = statetype != A
triggerall = !(stateno = 1100 || stateno = 1105)
triggerall = movetype != H
trigger1 = command = "z"
triggerall = command != "Attack mode set"
triggerall = command != "holddown"
ignorehitpause = 1

[state -1, The World rebirth: block]
type = selfstate
triggerall = helper(886),sysfvar(2)
triggerall = command = "a"
triggerall = command = "holdfwd"
triggerall = Numhelper(66686)||Numhelper(66687)||Numhelper(66688)||Numhelper(66689)
triggerall = ailevel = 0
triggerall = power > 500
trigger1 = ctrl || numhelper(700)
trigger1 = stateno != 1751
value = 1751
ignorehitpause = 1
[state -1, The World rebirth: block]
type = selfstate
triggerall = helper(886),sysfvar(2)
triggerall = command != "SPECIAL 10"
triggerall = command = "SPECIAL 2"
triggerall = command != "holdfwd"
triggerall = !Numhelper(66689)
triggerall = ailevel = 0
triggerall = !numhelper(560)
triggerall = numhelper(56209) = 0
triggerall = power >= 1000
trigger1 = ctrl || numhelper(700)
value = 1750
ignorehitpause = 1

;---------------------------------------------------------------------------
;poem curses
[State -1, poem curses]
type = ChangeState
triggerall = !Numhelper(13902)
triggerall = numhelper(560) = 0
Triggerall = power >= 2000
value = 990
triggerall = command = "SPECIAL 9"
trigger1 = ailevel = 0
triggerall = !helper(886),sysfvar(2)
triggerall = enemynear,movetype = H || Numtarget || enemynear,hitfall = 1
triggerall = enemynear,statetype != L
trigger1 = ctrl || Numhelper(700) || (!helper(285),var(17)&&stateno = [200,400])
trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
;behind you!
[State -1, behind you!]
type = ChangeState
triggerall = !Numhelper(13902)
triggerall = !Numhelper(285)
Triggerall = power >= 150
value = 14000
triggerall = command = "SPECIAL 5"
trigger1 = ailevel = 0
triggerall = !helper(886),sysfvar(2)
trigger1 = ctrl || Numhelper(700) || (!helper(285),var(17)&&stateno = [200,400])
trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
;Fire of Doom
[State -1, Fire of Doom]
type = ChangeState
triggerall = cond(numhelper(560),!numhelper(70001),1)
Triggerall = power >= 1500
value = 70000
triggerall = command = "SPECIAL 7"
Triggerall = statetype != A
triggerall = !helper(886),sysfvar(2)
trigger1 = ctrl || Numhelper(700) || (!helper(285),var(17)&&stateno = [200,400])
trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
;Curse of Blood
[State -1, Curse of Blood]
type = ChangeState
triggerall = !helper(886),sysfvar(2)
triggerall = pos y >= 0
Triggerall = power >= 1000
value = 980
triggerall = enemynear,stateno != 25521
triggerall = command = "SPECIAL 2"
triggerall = ailevel = 0
trigger1 = ctrl || Numhelper(700) || (!helper(285),var(17)&&stateno = [200,400])
trigger2 = stateno = [130,155]
trigger3 = numhelper(700) > 0
trigger4 = stateno = 284
trigger5 = stateno = 220
trigger6 = (stateno = 320&&pos y>=0)

;---------------------------------------------------------------------------
;White Lighting
[State -1, White Lighting]
type = ChangeState
triggerall = helper(886),sysfvar(2)
Triggerall = power >= 1000
value = 15022
triggerall = enemynear,stateno != 25521
triggerall = command = "SPECIAL 1"
triggerall = ailevel = 0
trigger1 = ctrl || Numhelper(700) || (stateno = [200,400])
trigger2 = stateno = [130,155]
trigger3 = numhelper(700) > 0
trigger4 = stateno = 284
trigger5 = stateno = 220
trigger6 = (stateno = 320&&pos y>=0)

;---------------------------------------------------------------------------
; Muda! Muda! Muda!... Mudaaaah!!!
[State -1, Muda! Muda! Muda!... Mudaaaah!!!]
type = ChangeState
triggerall = !Numhelper(13902)
triggerall = !ailevel
triggerall = numhelper(850) = 0
Triggerall = power >= 1000
value = 1200
triggerall = !helper(886),sysfvar(2)
triggerall = command = "SPECIAL 3"
;Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;----------------------------------------------------------------------------
; Muda! Muda! Muda!... Mudaaaah!!!
[State -1, Muda! Muda! Muda!... Mudaaaah!!!]
type = ChangeState
triggerall = !Numhelper(13902)
triggerall = ailevel = 0
triggerall = numhelper(850) = 1
Triggerall = power >= 2000
value = 1201
triggerall = !helper(886),sysfvar(2)
triggerall = command = "SPECIAL 3"
;Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; knife barrage
[State -1, knife barrage]
type = ChangeState
triggerall = !(helper(114514),var(1))
triggerall = !ailevel
triggerall = numhelper(850) = 0
triggerall = !helper(886),sysfvar(2)
triggerall = cond(helper(114514),fvar(0)>20,cond(helper(114514),fvar(0)>35,power>=1500,power>=1000),power>=500)
value = 1300
Triggerall = statetype != A
triggerall = command = "SPECIAL 6" && command != "SPECIAL 12"
trigger1 = ctrl || Numhelper(700) || (!helper(285),var(17)&&stateno = [200,400])
trigger2 = numhelper(700) > 0





;---------------------------------------------------------------------------


;---------------------------------------------------------------------------
; knife barrage - A
[State -1, knife barrage]
type = ChangeState
triggerall = Numhelper(560)
triggerall = !(helper(114514),var(1))
triggerall = ailevel = 0
triggerall = numhelper(850) = 0
triggerall = cond(helper(114514),fvar(0)>20,cond(helper(114514),fvar(0)>35,power>=1500,power>=1000),power>=500)
value = 1310
Triggerall = statetype = A
triggerall = command = "SPECIAL 13"
triggerall = !helper(886),sysfvar(2)
trigger1 = ctrl || Numhelper(700) ||  (!helper(285),var(17)&&stateno = [200,400])
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; killer Knife!!
[State -1, killer Knife!!]
type = ChangeState
triggerall = !(helper(114514),var(1))
triggerall = numhelper(850) = 1
triggerall = numhelper(560) = 0
triggerall = power >= 1000
value = 999
triggerall = command = "SPECIAL 6" && command != "SPECIAL 12"
;Triggerall = statetype != A
triggerall = !helper(886),sysfvar(2)
triggerall = ailevel = 0
trigger1 = ctrl || Numhelper(700) ||  (!helper(285),var(17)&&stateno = [200,400])
trigger2 = numhelper(700) > 0
[State -1, killer Knife]
type = ChangeState
triggerall = !(helper(114514),var(1))
triggerall = numhelper(850) = 1
triggerall = numhelper(560) = 1
triggerall = power >= 1000
value = 1302
triggerall = command = "SPECIAL 6" && command != "SPECIAL 12"
;Triggerall = statetype != A
triggerall = !helper(886),sysfvar(2)
triggerall = ailevel = 0
trigger1 = ctrl || Numhelper(700) ||  (!helper(285),var(17)&&stateno = [200,400])
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; over knife
[State -1, over knife]
type = ChangeState
value = 18999
triggerall = !(helper(114514),var(1))
triggerall = numhelper(850) = 0
triggerall = power >= 1000
Triggerall = statetype != A
trigger1 = command = "SPECIAL 12"
triggerall = !helper(886),sysfvar(2)
trigger1 = ailevel = 0
trigger1 = ctrl || numhelper(700)
trigger3 = ailevel > 0  && stateno != 18999 && pos y = 0 && p2dist y > 10 &&  p2dist x > 40 && random < 600 && !win
trigger4 = ailevel > 0  && stateno != 18999 && p2dist y > 10 &&  p2dist x > 60 && numhelper(560) = 1 && numhelper(58)= 1 && helper(58),var(80)*10 > random*(ailevel*.1)

;---------------------------------------------------------------------------
; get down!
[State -1, get down!]
type = changestate
value = 60204
triggerall = !Numhelper(13902)
trigger1 = command = "a" && command = "holddown"
Triggerall = statetype = A
triggerall = power >= 200
trigger1 = ailevel = 0
trigger2 = ailevel > 0 && p2dist x < 50 && numhelper(560) = 0 && p2dist y < 50 && ctrl && random < 25
trigger1 = ctrl

; knife barrage - A
[State -1, knife barrage]
type = ChangeState
triggerall = !ailevel
triggerall = !(helper(114514),var(1))
triggerall = cond(helper(114514),fvar(0)>20,cond(helper(114514),fvar(0)>35,power>=1500,power>=1000),power>=500)
value = 13110
Triggerall = statetype = A
trigger1 = command = "SPECIAL 6"  && command != "SPECIAL 12"
trigger1 = ctrl || Numhelper(700) ||  (!helper(285),var(17)&&stateno = [200,400])
trigger3 = ailevel > 0 && p2dist x >= 35 && p2dist x <= 65 && stateno != 300001  && p2dist y < 60 && ctrl && RANDOM < 500
trigger3 = numhelper(700) > 0 && command = "SPECIAL 6"  && command != "SPECIAL 12"
Triggerall = statetype = A
trigger2 = ailevel > 0
trigger2 = numhelper(700) > 0 && random > 600

;get stop time
[State -1, get stop time]
type = changestate
value = 100098
triggerall = fvar(22) >= 46
triggerall = numhelper(560) = 0
trigger1 = command = "y" && command = "holddown"
Triggerall = statetype != A
triggerall = power >= 500
trigger2 = !var(18)
triggerall = numhelper(1000980) = 0
trigger2 = ailevel > 0 && p2dist x < 45 && stateno != 100098 && pos y = 0 && numhelper(560) = 0 && p2dist y > 10 && !win
triggerall = ctrl

;Internal Broken
[State -1, Internal Broken ]
type = changestate
value = 80000
triggerall = helper(886),sysfvar(2)
triggerall = command = "SPECIAL 6"
triggerall = power >= 1000
triggerall = statetype != A
triggerall = !numhelper(560)
trigger1 = ctrl || Numhelper(700) ||  (!helper(285),var(17)&&stateno = [200,400])
trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
; Gravitational collapse
[State -1, Gravitational collapse]
type = Null;ChangeState
Triggerall = power >= 1000
value = 970
triggerall = command = "SPECIAL 9"
trigger1 = ctrl || Numhelper(700) ||  (!helper(285),var(17)&&stateno = [200,400])
trigger2 = numhelper(700) > 0
ignorehitpause = 1

;---------------------------------------------------------------------------
; laser bean 2
[State -1, laser bean 2]
type = ChangeState
triggerall = ailevel = 0
Triggerall = cond(numhelper(850) = 1,power >=1000,power >= 500)
value = 1900
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
triggerall = !helper(886),sysfvar(2)
trigger1 = ctrl || Numhelper(700) ||  (!helper(285),var(17)&&stateno = [200,400])
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
;===========================================================================
;--------------------------------Ataques Normales---------------------------
; Down + A
;---------------------------------------------------------------------------
[State -1, Down + A]
type = ChangeState
value = 250
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
triggerall = ailevel = 0
trigger1 = ctrl
;---------------------------------------------------------------------------
; A
[State -1, A]
type = ChangeState
triggerall = ailevel = 0
triggerall = numhelper(215) = 0
triggerall = numhelper(216) = 0
triggerall = numhelper(217) = 0
value = cond(helper(886),sysfvar(2),66660,200)
Triggerall = statetype != A || helper(886),sysfvar(2)
triggerall = command != "back_a"
triggerall = command = "a"
trigger1 = ctrl || (numhelper(700)) || stateno = 95
trigger1 = stateno != [200,275]
trigger1 = stateno != [66660,66662]
;---------------------------------------------------------------------------
; Back  + A
[State -1, Back  + A]
type = ChangeState
triggerall = numhelper(215) = 0
triggerall = numhelper(216) = 0
triggerall = numhelper(217) = 0
value = 997
triggerall = command = "back_a"
triggerall = !AiLevel
Triggerall = pos y >= -40
trigger1 = ctrl || numhelper(700) || stateno = [280,282]

;---------------------------------------------------------------------------
; Down + B
[State -1, Down + B ]
type = ChangeState
value = 750
triggerall = command != "SPECIAL 4"
triggerall = command = "holddown"
triggerall = command = "b"
triggerall = command != "SPECIAL 9"
Triggerall = pos y < 0
triggerall = ailevel = 0
Triggerall = power>=150
trigger1 = ctrl

;---------------------------------------------------------------------------
; Down + C
[State -1, Down + C ]
type = ChangeState
value = 350
triggerall = command = "holddown"
triggerall = command = "c"
triggerall = command != "SPECIAL 9"
Triggerall = pos y < 0
triggerall = ailevel = 0
triggerall = stateno != 350
trigger1 = ctrl || Numhelper(700) || stateno = [60,70]
trigger2 = stateno = [2060,2070]
trigger3 = stateno = [430,435]
;---------------------------------------------------------------------------
; B
[State -1, B]
type = ChangeState
triggerall = !Numhelper(13902)
triggerall = !Numhelper(13902)
triggerall = ailevel = 0
triggerall = numhelper(215) = 0
triggerall = numhelper(216) = 0
triggerall = numhelper(217) = 0
value = cond(numhelper(560) = 1,310,300)
triggerall = p2stateno != 2520
triggerall = p2stateno != 2519
triggerall = command != "SPECIAL 9"
triggerall = CoMmaNd = "b" && CoMMaNd ="holdback"
tRiGgErAlL = staTeNo != [280,283]
tRiGgErAlL = staTeNo != 2820
Triggerall = statetype != A
trigger1 = ctrl || Numhelper(700)

[State -1, Air Volley]
type = ChangeState
triggerall = command != "SPECIAL 4"
triggerall = !Numhelper(13902)
triggerall = ailevel = 0
value = 470
triggerall = CoMmaNd = "b" && CoMMaNd = "holdback"
Triggerall = pos y < 0
trigger1 = ctrl || Numhelper(700)
trigger2 = Time > 10 && stateno = 610
trigger3 = Time > 10 && stateno = [6981,6983]
trigger4 = Time > 7  && stateno = 283
trigger6 = Time > 2  && stateno = 210
trigger5 = Time > 1  && stateno = 284


;---------------------------------------------------------------------------
; Down + C
[State -1, Down + C ]
type = ChangeState
value = 18599
triggerall = !helper(886),sysfvar(2)
triggerall = ailevel = 0
triggerall = pos y >= 0
triggerall = command = "holddown"
triggerall = command = "c"
trigger1 = ctrl

;---------------------------------------------------------------------------
; F
[State -1 F]
type = ChangeState
triggerall = !helper(886),sysfvar(2)
triggerall = !Numhelper(13902)
triggerall = command = "b"  && command != "holddown"
value = 280
triggerall = command != "SPECIAL 9"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; F
[State -1 F]
type = ChangeState
triggerall = helper(886),sysfvar(2)
triggerall = !Numhelper(13902)
triggerall = command = "b"  && command != "holddown"
value = 66670
triggerall = command != "SPECIAL 9"
triggerall = stateno != [66670,66673]
trigger1 = ctrl || numhelper(700)
;---------------------------------------------------------------------------
; C
[State -1, B2]
type = ChangeState
triggerall = !helper(886),sysfvar(2)
triggerall = !Numhelper(13902)
triggerall = ailevel = 0
triggerall = numhelper(3226) = 0
triggerall = Power >= 250
value = 319
triggerall = command = "c" && command != "holddown" && command != "SPECIAL 8" && command != "SPECIAL 12"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C - stand mode
[State -1, B2]
type = ChangeState
triggerall = helper(886),sysfvar(2)
triggerall = ailevel = 0
triggerall = Power >= 250
triggerall = stateno != 66680
triggerall = stateno != 66685
value = 66680
triggerall = command = "c" && command != "SPECIAL 8" && command != "SPECIAL 12" && command != "holddown"
trigger1 = ctrl || numhelper(700)
;---------------------------------------------------------------------------
;Down C - stand mode
[State -1, B2]
type = ChangeState
triggerall = helper(886),sysfvar(2)
triggerall = !Numhelper(13902)
triggerall = ailevel = 0
triggerall = Power >= 500
triggerall = stateno != 66680
triggerall = stateno != 66685
value = 66685
triggerall = command = "c" && command != "SPECIAL 8" && command != "SPECIAL 12" && command = "holddown"
trigger1 = ctrl || numhelper(700)
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
triggerall = !Numhelper(13902)
triggerall = ailevel = 0
Triggerall = stateno != 499
triggerall = numhelper(560) = 0
Triggerall = power < powermax;3000
value = 499
triggerall = command = "hold_s" && command != "holddownback" && command != "holddownfwd"
triggerall = pos y >= 0
trigger1 = ctrl
;---------------------------------------------------------------------------
; Awakening
[State -1, Awakening]
type = ChangeState
triggerall = ailevel = 0
triggerall = numhelper(850) = 0
triggerall = numhelper(560) = 0
triggerall = numhelper(3000) = 0
Triggerall = power >= 4000
value = 900
;triggerall = statetype != A
triggerall = ctrl
;trigger1 = command = "holddown"
;trigger1 = command = "c"
trigger1 = command = "SUPER2"
;---------------------------------------------------------------------------
; A Aire - 2
[State -1, A Aire]
type = ChangeState
triggerall = ailevel = 0
triggerall = numhelper(3000) = 0
triggerall = numhelper(215) = 0
triggerall = numhelper(216) = 0
triggerall = numhelper(217) = 0
triggerall = !helper(886),sysfvar(2)
value = 6201
triggerall = command = "a" && command = "holdfwd"
Triggerall = statetype = A
trigger1 = ctrl || Numhelper(700)
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = ChangeState
triggerall = ailevel = 0
triggerall = numhelper(3000) = 0
triggerall = numhelper(215) = 0
triggerall = numhelper(216) = 0
triggerall = numhelper(217) = 0
value = cond(helper(886),sysfvar(2),66660,610)
triggerall = stateno != [66660,66662]
triggerall = command = "a" && command != "holddown"
Triggerall = statetype = A
trigger1 = ctrl || Numhelper(700)
;---------------------------------------------------------------------------
; B Aire
[State -1, B Aire]
type = ChangeState
triggerall = command != "SPECIAL 4"
triggerall = !Numhelper(13902)
triggerall = !helper(886),sysfvar(2)
triggerall = ailevel = 0
triggerall = numhelper(3000) = 0
triggerall = numhelper(215) = 0
triggerall = numhelper(216) = 0
triggerall = numhelper(217) = 0
value = 600
triggerall = command = "b" && command != "c"
Triggerall = statetype = A
triggerall = numhelper(605) = 0
trigger1 = ctrl || Numhelper(700)
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = Null
value = 382
triggerall = command = "c" && command != "holddown" && command != "b" && command != "SPECIAL 10" && command != "SPECIAL 8" && command = "holdback" && command != "air kie" && command != "SPECIAL 13"
Triggerall = statetype = A
triggerall = numhelper(605) = 0
triggerall = ailevel = 0
trigger1 = ctrl               
;----------------------------------------------------------------------------
; C Aire 2
[State -1, C Aire]
type = SelfState
value = 320
triggerall = !Numhelper(13902)
triggerall = command = "c" && command != "holddown" && command != "b" && command != "SPECIAL 10" && command != "SPECIAL 8" && command != "holdback" && command != "SPECIAL 13"  && command != "SPECIAL 6"
Triggerall = statetype = A && pos y < -20
triggerall = numhelper(605) = 0
triggerall = ailevel = 0
trigger1 = ctrl || Numhelper(700)   

;---------------------------------------------------------------------------
;teleporting blow
[State -1, teleporting blow]
type = ChangeState
value = 800
triggerall = !Numhelper(13902)
Triggerall = statetype != A && pos y >= 0
triggerall = power >= 100
trigger1 = command = "holddown"
trigger1 = command = "b"
triggerall = command != "SPECIAL 9"
trigger1 = ailevel = 0
triggerall = ctrl || numhelper(700) > 0
trigger2 = ailevel > 0 && p2dist x > 30 && p2dist y > 10 && random < 200 && !win

;---------------------------------------------------------------------------
[State -1, AI Dio teleport]
type = ChangeState
triggerall = numhelper(560) = 0
triggerall = stateno != [1901,1906]
triggerall = ailevel > 0
triggerall = random < 100+(fvar(21)*ailevel*100)
value = 19022
Trigger1 = power >= 100
trigger1 = stateno = [5080,5210]
triggerall = roundstate = 2
trigger2 = ailevel >= 2 && stateno = [5030,5071]

[state ]
type = Changestate
trigger1 = ctrl || numhelper(700) > 0
trigger1 = ailevel > 0
trigger1 = command = "AI11"
value = 997
ignorehitpause = 1

;---------------------------------------------------------------------------
[State -1, TargetState]
type = TargetState
triggerall = numtarget
triggerall = root,fvar(44) = 1
triggerall = !fvar(9)
triggerall = random < 400 
trigger1 = command = "y"
value = 100012
ID = -1
ignorehitpause = 1

;---------------------------------------------------------------------------
[state ]
type       = Selfstate
triggerall = power != 0
triggerall = !ailevel
triggerall = command = "z"
trigger1   = command = "holddown"
trigger1   = !helper(886),sysfvar(2)
value      = 95
trigger1   = ctrl || numhelper(700)
trigger1   = statetype != A
ignorehitpause = 1
;---------------------------------------------------------------------------
[State -1, 手动脱离状态号]
type = Null;selfstate
triggerall = STateNO = [5000,5210]
triggerall = alive = 1
triggerall = fvar(21) >= 1
triggerall = random < (ailevel*50)
triggerall = var(18) = 0
trigger2 = ailevel > 0
trigger1 = command = "l"
value = cond(fvar(33),8,19022)
ignorehitpause = 1

;---------------------------------------------------------------------------

;---------------------------------------------------------------------------
[State -1, ChangeState]
type = Null;ChangeState
trigger1 = command = "a" && command = "b" && command = "c"
value = 31001
ignorehitpause =  1

;---------------------------------------------------------------------------
[State -1, ChangeState]
type = Null;SelfState
triggerall = enemynear,name = "I-orin"
trigger1 = !gametime
value = 889860
ignorehitpause =  1

;---------------------------------------------------------------------------
[State -1, 大闺女]
type = Helper
triggerall = !ishelper
triggerall = roundstate = 2
triggerall = numhelper(60000) = 0
triggerall = helper(886),var(40) = 2
triggerall = helper(886),var(49) = 0
trigger1 = !ailevel
trigger1 = command = "咲夜"
trigger2 = ailevel && ctrl
helpertype = player
name = ""
ID = 60000
stateno = 59998
scale = 1,1
pos = -50,-120
postype = p1
ownpal = 1
pausemovetime = cond((helper(886),var(41)),999999999999,0)
supermovetime = cond((helper(886),var(41)),999999999999,0)
ignorehitpause  = 1

;---------------------------------------------------------------------------
[State -1, 普奇]
type = Helper
triggerall = !ishelper
triggerall = roundstate = 2
triggerall = helper(886),var(40) = 1
triggerall = numhelper(32003) = 0
triggerall = cond(ailevel > 0,fvar(26) != 2,1)
trigger2 = ailevel > 0 && random < (100*ailevel) && vel x = 0 && !time
trigger3 = var(33) && ailevel && !time
trigger4 = ailevel > 0 && random < (50*ailevel*var(3)) && helper(886),var(3) && !time
trigger1 = command = "auigh2"
helpertype = player
name = ""
ID = 32003
stateno = 32003
scale = 2.5,2.5
pos = 20,0
postype = p1
ownpal = 1
pausemovetime = cond((helper(886),var(41)),999999999999,0)
supermovetime = cond((helper(886),var(41)),999999999999,0)
ignorehitpause  = 1
;---------------------------------------------------------------------------



