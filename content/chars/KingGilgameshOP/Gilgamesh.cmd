[remap]
x=x
y=y
z=z
a=a
b=b
c=c
s=s

[command]
name="SU"
command=~D,U
time=10

[command]
name="3000"
command=x
time=30

[command]
name="3009"
command=y
time=30

[command]
name="1000"
command=~D,DF,F,a
time=15

[command]
name="paleta1"
command=~U,U
time=15

[command]
name="paleta2"
command=~B,B
time=15

[command]
name="paleta3"
command=~D,D
time=15

[command]
name="paleta4"
command=~F,F
time=15

[command]
name="1100"
command=~D,DB,B,a
time=15

[command]
name="1200"
command=~D,DF,F,b
time=15

[command]
name="1300"
command=~D,DB,B,b
time=15

[command]
name="1400"
command=~D,DF,F,c
time=15

[command]
name="1500"
command=~D,DB,B,c
time=15

[command]
name="3500"
command = a+b+c
time=30

[defaults]

[command]
name="FF"     
command=F,F
time=10

[command]
name="BB"     
command=B,B
time=10

[command]
name="recovery" 
command=x+y
time=1

[command]
name="recovery"
command=y+z
time=1

[command]
name="recovery"
command=x+z
time=1

[command]
name="recovery"
command=a+b
time=1

[command]
name="recovery"
command=b+c
time=1

[command]
name="recovery"
command=a+c
time=1

[command]
name="back_x"
command=/$B,x
time=1

[command]
name="back_y"
command=/$B,y
time=1

[command]
name="back_z"
command=/$B,z
time=1

[command]
name="down_x"
command=/$D,x
time=1

[command]
name="down_y"
command=/$D,y
time=1

[command]
name="down_z"
command=/$D,z
time=1

[command]
name="fwd_x"
command=/$F,x
time=1

[command]
name="fwd_y"
command=/$F,y
time=1

[command]
name="fwd_z"
command=/$F,z
time=1

[command]
name="up_x"
command=/$U,x
time=1

[command]
name="up_y"
command=/$U,y
time=1

[command]
name="up_z"
command=/$U,z
time=1

[command]
name="back_a"
command=/$B,a
time=1

[command]
name="back_b"
command=/$B,b
time=1

[command]
name="back_c"
command=/$B,c
time=1

[command]
name="down_a"
command=/$D,a
time=1

[command]
name="down_b"
command=/$D,b
time=1

[command]
name="down_c"
command=/$D,c
time=1

[command]
name="fwd_a"
command=/$F,a
time=1

[command]
name="fwd_b"
command=/$F,b
time=1

[command]
name="fwd_c"
command=/$F,c
time=1

[command]
name="up_a"
command=/$U,a
time=1

[command]
name="up_b"
command=/$U,b
time=1

[command]
name="up_c"
command=/$U,c
time=1

[command]
name="a"
command=a
time=1

[command]
name="b"
command=b
time=1

[command]
name="c"
command=c
time=1

[command]
name="x"
command=x
time=1

[command]
name="y"
command=y
time=1

[command]
name="z"
command=z
time=1

[command]
name="s"
command=s
time=1

[command]
name="fwd"
command=$F
time=1

[command]
name="downfwd"
command=$DF
time=1

[command]
name="down"
command=$D
time=1

[command]
name="downback"
command=$DB
time=1

[command]
name="back"
command=$B
time=1

[command]
name="upback"
command=$UB
time=1

[command]
name="up"
command=$U
time=1

[command]
name="upfwd"
command=$UF
time=1

[command]
name="hold_x"
command=/x
time=1

[command]
name="hold_y"
command=/y
time=1

[command]
name="hold_z"
command=/z
time=1

[command]
name="hold_a"
command=/a
time=1

[command]
name="hold_b"
command=/b
time=1

[command]
name="hold_c"
command=/c
time=1

[command]
name="hold_s"
command=/s
time=1

[command]
name="holdfwd"
command=/$F
time=1

[command]
name="holddownfwd"
command=/$DF
time=1

[command]
name="holddown"
command=/$D
time=1

[command]
name="holddownback"
command=/$DB
time=1

[command]
name="holdback"
command=/$B
time=1

[command]
name="holdupback"
command=/$UB
time=1

[command]
name="holdup"
command=/$U
time=1

[command]
name="holdupfwd"
command=/$UF
time=1
;---------------------------------------------------------------------------
[Statedef -1]

[state 0]
type=changestate
trigger1=(stateno!=60)||(stateno!=65)||(stateno!=66)||(stateno!=70)
trigger1=(ctrl)&&(command="FF")
value=cond(pos y>=0,60,65)

[state 0]
type=changestate
trigger1=(stateno!=60)||(stateno!=65)||(stateno!=66)||(stateno!=70)
trigger1=(ctrl)&&(command="BB")
value=cond(pos y>=0,70,66)

[state 0]
type=changestate
trigger1=(ctrl)&&(command="SU")&&(statetype=s)
value=80

[state 0]
type=poweradd
triggerall = var(31) = 0
triggerall=roundstate=2
triggerall=(teammode!=simul)&&(stateno!=191)&&(stateno!=[3000,3999])
triggerall = stateno != [18000,18999]
trigger1=1
value=cond((ailevel>0),cond((movetype=h),4,3),2)

[state 0]
type=poweradd
triggerall = var(31) > 0
triggerall=roundstate=2
trigger1=1
value = 4

[state 0]
type=helper
trigger1=(numhelper(520)=0)&&(prevstateno=500)&&(time=1)
id=520
stateno=520
pos=0,0
postype=p1
size.xscale=1
size.yscale=1
supermovetime=999
pausemovetime=999

[state 0]
type=removeexplod
trigger1=stateno!=500
id=510
[state 0]
type=removeexplod
trigger1=stateno!=500
id=511

[state 0]
type=stopsnd
trigger1=stateno!=500
channel=1
[state 0]
type=stopsnd
trigger1=stateno!=500
channel=2
[state 0]
type=stopsnd
trigger1=stateno!=500
channel=3

;===========================================================================
;SUPERS:
;===========================================================================
[State -1, Sword of Rupture, Ea]
type = ChangeState
triggerall = var(2) > 0
Triggerall = power >= 3000
value = 18000
triggerall = command = "holddown"
Triggerall = command = "3000"
Triggerall = statetype != A
trigger1 = ctrl || numhelper(700) > 0
trigger1 = var(4) = 0

[State -1, Enuma Elish]
type = ChangeState
Triggerall = power >= 2000
value = 3000
triggerall = command != "holddown"
Triggerall = command = "3000"
Triggerall = statetype != A
trigger1 = ctrl || numhelper(700) > 0
trigger1 = var(4) = 5
trigger1 = life <= lifemax/4
trigger2 = ctrl || numhelper(700) > 0
trigger2 = var(4) = 4
trigger2 = life <= lifemax/3
trigger3 = ctrl || numhelper(700) > 0
trigger3 = var(4) = 3
trigger3 = life <= lifemax/2
trigger4 = ctrl || numhelper(700) > 0
trigger4 = var(4) = 2
trigger4 = life <= lifemax/1.5
trigger5 = ctrl || numhelper(700) > 0
trigger5 = var(4) <= 1

[State -1, EA - Wind Up]
type = ChangeState
Triggerall = power >= 2000
value = 17500
triggerall = command != "holddown"
Triggerall = command = "3000"
Triggerall = statetype != A
trigger1 = ctrl || numhelper(700) > 0
trigger1 = var(4) = 5
trigger1 = life > lifemax/4
trigger2 = ctrl || numhelper(700) > 0
trigger2 = var(4) = 4
trigger2 = life > lifemax/3
trigger3 = ctrl || numhelper(700) > 0
trigger3 = var(4) = 3
trigger3 = life > lifemax/2
trigger4 = ctrl || numhelper(700) > 0
trigger4 = var(4) = 2
trigger4 = life > lifemax/1.5

; Full Scale Gate of Babylon
[State -1, Full Scale Gate of Babylon] 
type = ChangeState
triggerall = var(4) > 0
triggerall = life > lifemax/2
Triggerall = power >= 1000
value = 3009
Triggerall = command = "3009"
Triggerall = statetype !=A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

; A++ Full Scale Gate of Babylon
[State -1, Full Scale Gate of Babylon] 
type = ChangeState
triggerall = var(4) > 0
triggerall = life <= lifemax/2
Triggerall = power >= 1000
value = 15005
Triggerall = command = "3009"
Triggerall = statetype !=A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

; EX Full Scale Gate of Babylon
[State -1, Full Scale Gate of Babylon] 
type = ChangeState
triggerall = var(4) <= 0
Triggerall = power >= 500
value = 15010
Triggerall = command = "3009"
Triggerall = statetype !=A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===========================================================================
;SPECIALS:
;---------------------------------------------------------------------------
; Special 1
[State -1, Special 1]
type = ChangeState
triggerall = numhelper(1001)=0
Triggerall = power >= 1000
value = 1000
triggerall = command = "1000"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Counter
[State -1, Counter]
type = ChangeState
triggerall = numhelper(1150) = 0
Triggerall = power >= 1000
value = 1100
triggerall = command = "1100"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; EA Counter
[State -1, EA Counter]
type = ChangeState
triggerall = numhelper(1150) = 0
Triggerall = power >= 1000
value = 15014
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Enkidu
[State -1, Enkidu Chains]
type = ChangeState
Triggerall = power >= 1000
value = 1200
triggerall = command = "1200"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Summon Golden Armor
[State -1, Summon Golden Armor]
type = ChangeState
triggerall = var(2) = 0
triggerall = numhelper(15001) = 0
triggerall = numhelper(15002) = 0
Triggerall = power >= 1000
value = 17000
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; GoB Shield
[State -1, GoB Shield]
type = ChangeState
triggerall = var(2) > 0
triggerall = numhelper(15001) = 0
triggerall = numhelper(15002) = 0
Triggerall = power >= 1000
value = 15000
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Holy Grail Drink
[State -1, Holy Grail Drink]
type = ChangeState
triggerall = var(7) < 2
Triggerall = power >= 1500
value = 27100
triggerall = command = "holddown"
triggerall = command = "z"
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Power Add Drink
[State -1, Power Add Drink]
type = ChangeState
triggerall = var(6) > 0
triggerall = var(8) < 3
Triggerall = power >= 0 && power < 1500
value = 27103
triggerall = command = "s"
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Special 4
[State -1, Skylight: Fanged Light]
type = ChangeState
Triggerall = power >= 1000
value = 1300
triggerall = command = "1300"
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Gate Of Babylon
[State -1, Gates of Babylon]
type = ChangeState
triggerall = numhelper(1410)=0
Triggerall = power >= 1000
value = 1400
triggerall = command = "1400"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Floating Gate Of Babylon
[State -1, Floating Gates of Babylon]
type = ChangeState
triggerall = numhelper(1410)=0
Triggerall = power >= 1000
value = 27106
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Full-Screen Chains of Heaven
[State -1, Full-Screen Chains of Heaven]
type = ChangeState
triggerall = enemy,stateno != 3202
Triggerall = power >= 1500
value = 3200
triggerall = command = "1500"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
; A
[State -1, A]
type = ChangeState
value = 200
triggerall = var(6) = 0
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B
[State -1, B]
type = ChangeState
value = 300
triggerall = var(6) = 0
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
value = 400
triggerall = var(6) = 0
triggerall = numhelper(401) = 0
triggerall = command != "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = ChangeState
value = 600
triggerall = var(6) = 0
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B Aire
[State -1, B Aire]
type = ChangeState
value = 610
triggerall = var(6) = 0
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
value = 620
triggerall = var(6) = 0
triggerall = command != "holddown"
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
triggerall = var(6) = 0
Triggerall = power < Powermax
value = 500
triggerall = command = "s"
Trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
[State 0, Gate of Babylon Mode]
type = VarSet
triggerall = var(6) = 0
var(6) = 1
trigger1 = RoundState = 2
trigger1 = command = "holddown"
trigger1 = command = "c"
trigger1 = AILevel <= 0
trigger2 = RoundState = 2
trigger2 = var(31) <= 0
trigger2 = AIlevel > 0
trigger2 = random < (ailevel * 100)/2
trigger2 = p2bodydist x != [-30,40]
trigger3 = var(31) > 0
trigger3 = AIlevel > 0
ignorehitpause = 1
;---------------------------------------------------------------------------
[State 0, Hand-To-Hand/Normal Mode]
type = VarSet
triggerall = var(6) > 0
var(6) = 0
trigger1 = RoundState = 2
trigger1 = command = "holddown"
trigger1 = command = "b"
trigger1 = command = "c"
trigger1 = AILevel <= 0
trigger2 = RoundState = 2
trigger2 = var(31) <= 0
trigger2 = AIlevel > 0
trigger2 = random < (ailevel * 100)/2
trigger2 = p2bodydist x = [-30,40]
ignorehitpause = 1
;--------------------------------------------------------------------------
[state -1]
type=RemapPal
trigger1=command="up"&&roundstate=[0,1]
source=1,1
dest=1,3
[State 0]
type=Explod
trigger1=!numexplod(9006)
trigger1=command="up"&&roundstate=[0,1]
anim=9006
ID=9006
pos=-10,0
scale=1,1
postype=P1
bindtime=999
sprpriority=-5
persistent=0
[state -1]
type=RemapPal
trigger1=command="paleta1"&&roundstate=[0,1]
source=1,1
dest=1,5
[State 0]
type=Explod
trigger1=!numexplod(9003)
trigger1=command="paleta1"&&roundstate=[0,1]
anim=9003
ID=9003
pos=-10,0
scale=1,1
postype=P1
bindtime=999
sprpriority=-5
persistent=0
[State 0]
type=RemoveExplod
trigger1=numexplod(9003)
id=9006
[state -1]
type=RemapPal
trigger1=command="fwd"&&roundstate=[0,1]
source=1,1
dest=1,1
[State 0]
type=RemoveExplod
trigger1=numexplod(9001)
id=9005
[state -1]
type=RemapPal
trigger1=command="paleta4"&&roundstate=[0,1]
source=1,1
dest=1,8
[State 0]
type=Explod
trigger1=!numexplod(9000)
trigger1=command="paleta4"&&roundstate=[0,1]
anim=9000
ID=9000
pos=-10,0
scale=1,1
postype=P1
bindtime=999
sprpriority=-5
persistent=0
[state -1]
type=RemapPal
trigger1=command="down"&&roundstate=[0,1]
source=1,1
dest=1,2
[State 0]
type=Explod
trigger1=!numexplod(9005)
trigger1=command="down"&&roundstate=[0,1]
anim=9005
ID=9005
pos=-10,0
scale=1,1
postype=P1
bindtime=999
sprpriority=-5
persistent=0
[State 0]
type=RemoveExplod
trigger1=numexplod(9001)
id=9005
[state -1]
type=RemapPal
trigger1=command="paleta3"&&roundstate=[0,1]
source=1,1
dest=1,7
[State 0]
type=Explod
trigger1=!numexplod(9001)
trigger1=command="paleta3"&&roundstate=[0,1]
anim=9001
ID=9001
pos=-10,0
postype=P1
bindtime=999
sprpriority=-5
persistent=0
[state 0]
type=helper
trigger1=roundstate=[0,1]
trigger1=command="back"||command="up"||command="down"||command="fwd"&&roundstate=[0,1]
stateno=199
id=199
postype=p1
[state 0]
type=playsnd
trigger1=roundstate=[0,1]
trigger1=command="back"||command="up"||command="down"||command="fwd"&&roundstate=[0,1]
value=0,0
volumescale=999
[state -1]
type=RemapPal
trigger1=command="back"&&roundstate=[0,1]
source=1,1
dest=1,4
[State 0]
type=Explod
trigger1=!numexplod(9004)
trigger1=command="back"&&roundstate=[0,1]
anim=9004
ID=9004
pos=-10,0
postype=P1
bindtime=999
sprpriority=-5
persistent=0
[State 0]
type=RemoveExplod
trigger1=numexplod(9002)
id=9004
[state -1]
type=RemapPal
trigger1=command="paleta2"&&roundstate=[0,1]
source=1,1
dest=1,6
[State 0]
type=Explod
trigger1=!numexplod(9002)
trigger1=command="paleta2"&&roundstate=[0,1]
anim=9002
ID=9002
pos=-10,0
postype=P1
bindtime=999
sprpriority=-5
persistent=0
[statedef 199]
type=a
physics=n
ctrl=0
sprpriority=5
[state 0]
type=changeanim
trigger1=1
value=root,anim
elem=root,animelemno(0)
ignorehitpause=1
[state 0]
type=bindtoroot
trigger1=1
time=-1
ignorehitpause=1
[state 0]
type=playerpush
trigger1=1
value=1
ignorehitpause=1
[state 0]
type=turn
trigger1=facing!=root,facing
ignorehitpause=1
[state 0]
type=nothitby
trigger1=1
value=sca,na,sa,ha,np,sp,hp,nt,st,ht
time=-1
ignorehitpause=1
[state 0]
type=angledraw
trigger1=1
scale=1+(time/45.000),1+(time/45.000)
[state 0]
type=trans
trigger1=1
trans=addalpha
alpha=150-(time*10),256
[state 0]
type=assertspecial
trigger1=1
flag=noshadow
[state 0]
type=destroyself
trigger1=time=20