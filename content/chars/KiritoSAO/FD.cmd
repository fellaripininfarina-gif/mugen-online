[Remap]
x=x
y=y
z=z
a=a
b=b
c=c
s=s

[Command]
name="Super Jump"
command=~D,U
time=10

[command]
name="1600"
command= a+b
time=15

[command]
name="14000"
command= b+c
time=15

[command]
name="3000"
command=a+b+c
time=30

[command]
name="1000"
command=~D,DF,F,a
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

[Defaults]

[Command]
name="FF"     
command=F,F
time=10

[Command]
name="BB"     
command=B,B
time=10

[Command]
name="recovery" 
command=x+y
time=1

[Command]
name="recovery"
command=y+z
time=1

[Command]
name="recovery"
command=x+z
time=1

[Command]
name="recovery"
command=a+b
time=1

[Command]
name="recovery"
command=b+c
time=1

[Command]
name="recovery"
command=a+c
time=1

[Command]
name="back_x"
command=/$B,x
time=1

[Command]
name="back_y"
command=/$B,y
time=1

[Command]
name="back_z"
command=/$B,z
time=1

[Command]
name="down_x"
command=/$D,x
time=1

[Command]
name="down_y"
command=/$D,y
time=1

[Command]
name="down_z"
command=/$D,z
time=1

[Command]
name="fwd_x"
command=/$F,x
time=1

[Command]
name="fwd_y"
command=/$F,y
time=1

[Command]
name="fwd_z"
command=/$F,z
time=1

[Command]
name="up_x"
command=/$U,x
time=1

[Command]
name="up_y"
command=/$U,y
time=1

[Command]
name="up_z"
command=/$U,z
time=1

[Command]
name="back_a"
command=/$B,a
time=1

[Command]
name="back_b"
command=/$B,b
time=1

[Command]
name="back_c"
command=/$B,c
time=1

[Command]
name="down_a"
command=/$D,a
time=1

[Command]
name="down_b"
command=/$D,b
time=1

[Command]
name="down_c"
command=/$D,c
time=1

[Command]
name="fwd_a"
command=/$F,a
time=1

[Command]
name="fwd_b"
command=/$F,b
time=1

[Command]
name="fwd_c"
command=/$F,c
time=1

[Command]
name="up_a"
command=/$U,a
time=1

[Command]
name="up_b"
command=/$U,b
time=1

[Command]
name="up_c"
command=/$U,c
time=1

[Command]
name="a"
command=a
time=1

[Command]
name="b"
command=b
time=1

[Command]
name="c"
command=c
time=1

[Command]
name="x"
command=x
time=1

[Command]
name="y"
command=y
time=1

[Command]
name="z"
command=z
time=1

[Command]
name="s"
command=s
time=1

[Command]
name="fwd"
command=$F
time=1

[Command]
name="downfwd"
command=$DF
time=1

[Command]
name="down"
command=$D
time=1

[Command]
name="downback"
command=$DB
time=1

[Command]
name="back"
command=$B
time=1

[Command]
name="upback"
command=$UB
time=1

[Command]
name="up"
command=$U
time=1

[Command]
name="upfwd"
command=$UF
time=1

[Command]
name="hold_x"
command=/x
time=1

[Command]
name="hold_y"
command=/y
time=1

[Command]
name="hold_z"
command=/z
time=1

[Command]
name="hold_a"
command=/a
time=1

[Command]
name="hold_b"
command=/b
time=1

[Command]
name="hold_c"
command=/c
time=1

[Command]
name="hold_s"
command=/s
time=1

[Command]
name="holdfwd"
command=/$F
time=1

[Command]
name="holddownfwd"
command=/$DF
time=1

[Command]
name="holddown"
command=/$D
time=1

[Command]
name="holddownback"
command=/$DB
time=1

[Command]
name="holdback"
command=/$B
time=1

[Command]
name="holdupback"
command=/$UB
time=1

[Command]
name="holdup"
command=/$U
time=1

[Command]
name="holdupfwd"
command=/$UF
time=1

[Statedef -1]

[state 0]
type = poweradd
triggerall = roundstate = 2
trigger1 = time % 3 = 0
value = cond(enemy, stateno = 80, -15, cond(movetype = h, (2 / cond(numpartner > 0, (numpartner + 1), 1)), (3 / cond(numpartner > 0, (numpartner + 1), 1))))

[State 0]
type=ChangeState
Triggerall=StateType!=A
Triggerall=pos y =0
Triggerall=(StateNo!=60)||(StateNo!=61)||(StateNo!=62)||(StateNo!=70)||(StateNo!=800)||(StateNo!=801)||(StateNo!=802)||(StateNo!=808)
value=60
trigger1=command="FF"
trigger1=ctrl

[State 0]
type=ChangeState
triggerall=ailevel=0
Triggerall=StateType!=A
Triggerall=pos y =0
Triggerall=(StateNo!=60)||(StateNo!=61)||(StateNo!=62)||(StateNo!=70)||(StateNo!=800)||(StateNo!=801)||(StateNo!=802)||(StateNo!=808)
value=70
trigger1=command="BB"
trigger1=ctrl


[State -1,Air Dash Forward]
type=ChangeState
triggerall=stateno!=100
triggerall=stateno!=110
value=100
trigger1=Command="FF"
trigger1=statetype=A
trigger1=ctrl

[State -1,Air Dash Backwards]
type=ChangeState
triggerall=stateno!=100
triggerall=stateno!=110
value=110
trigger1=Command="BB"
trigger1=statetype=A
trigger1=ctrl

[State 0]
type=ChangeState
Triggerall = power >= 3000
Triggerall=StateType!=A
Triggerall=pos y =0
triggerall = Numhelper(4001)=0
Triggerall=Command="x"
trigger1=ctrl
Trigger2=(StateNo=200)||(StateNo=201)||(StateNo=202)||(StateNo=203)||(StateNo=300)||(StateNo=301)||(StateNo=302)||(StateNo=303)||(StateNo=602)||(StateNo=600)||(StateNo=601)||(StateNo=602)||(StateNo=606)||(StateNo=1500)||(StateNo=1401)
trigger2=animelemtime(4)>=0
value=3000

[State 0]
type=ChangeState
Triggerall = power >= 3000
Triggerall=StateType!=A
Triggerall=pos y =0
triggerall = Numhelper(4001)=1
Triggerall=Command="x"
trigger1=ctrl
Trigger2=(StateNo=200)||(StateNo=201)||(StateNo=202)||(StateNo=203)||(StateNo=300)||(StateNo=301)||(StateNo=302)||(StateNo=303)||(StateNo=602)||(StateNo=600)||(StateNo=601)||(StateNo=602)||(StateNo=400)||(StateNo=451)||(StateNo=1005)||(StateNo=2507)
trigger2=animelemtime(1)>=0
value=3000


[State 0]
type=ChangeState
triggerall = Numhelper(4001)=0
triggerall=ailevel=0
Triggerall=StateType!=A
triggerall=pos y =0
triggerall = power>500
Triggerall=Command="z"
trigger1=ctrl
value=4000

[state 0]
type=changestate
triggerall=power>=500
triggerall=command="1600"
trigger1=ctrl
Trigger2=(StateNo=200)||(StateNo=201)||(StateNo=202)||(StateNo=203)||(StateNo=300)||(StateNo=301)||(StateNo=302)||(StateNo=303)||(StateNo=602)||(StateNo=600)||(StateNo=601)||(StateNo=602)||(StateNo=606)
trigger2=animelemtime(4)>=0
value=1600

[State 0]
type=ChangeState
Triggerall=StateType!=A
triggerall=Power>=1000
triggerall=command="1500"
trigger1=ctrl
Trigger2=(StateNo=200)||(StateNo=201)||(StateNo=202)||(StateNo=203)||(StateNo=300)||(StateNo=301)||(StateNo=302)||(StateNo=303)||(StateNo=250)
trigger2=animelemtime(4)>=0
value=1500

[state 0]
type=changestate
triggerall = var(37) = 0
triggerall=power>=750
triggerall=command="14000"
trigger1=ctrl
Trigger2=(StateNo=200)||(StateNo=201)||(StateNo=202)||(StateNo=203)||(StateNo=300)||(StateNo=301)||(StateNo=302)||(StateNo=303)
trigger2=animelemtime(4)>=0
Triggerall=StateType!=A
value=1400


[State 0]
type=ChangeState
triggerall = var(22) = 0
Triggerall=StateType = A
Triggerall=Power>=1000
Triggerall=command="1300"
trigger1=ctrl
Trigger2=(StateNo=200)||(StateNo=201)||(StateNo=202)||(StateNo=203)||(StateNo=300)||(StateNo=301)||(StateNo=302)||(StateNo=303)||(StateNo=602)||(StateNo=600)||(StateNo=601)||(StateNo=602)||(StateNo=606)
value=1300

[state 0]
type=changestate
triggerall=statetype!=a
triggerall=power>=1000
triggerall=command="1100"
trigger1=ctrl
Trigger2=(StateNo=200)||(StateNo=201)||(StateNo=202)||(StateNo=203)||(StateNo=300)||(StateNo=301)||(StateNo=302)||(StateNo=303)||(StateNo=602)||(StateNo=600)||(StateNo=601)||(StateNo=602)||(StateNo=606)
trigger2=animelemtime(4)>=0
value=1100

[State 0]
type=ChangeState
Triggerall = power >= 1000
Triggerall=Command="1000"
trigger1=ctrl
Trigger2=(StateNo=200)||(StateNo=201)||(StateNo=202)||(StateNo=203)||(StateNo=300)||(StateNo=301)||(StateNo=302)||(StateNo=303)||(StateNo=602)||(StateNo=600)||(StateNo=601)||(StateNo=602)||(StateNo=606)
trigger2=animelemtime(4)>=0
value=1000

[State 0]
type=ChangeState
Triggerall = power >= 1000
Triggerall=Command="1200"
trigger1=ctrl
Trigger2=(StateNo=200)||(StateNo=201)||(StateNo=202)||(StateNo=203)||(StateNo=300)||(StateNo=301)||(StateNo=302)||(StateNo=303)||(StateNo=602)||(StateNo=600)||(StateNo=601)||(StateNo=602)||(StateNo=606)
trigger2=animelemtime(4)>=0
value=2000


[State 0]
type=ChangeState
Triggerall = power >= 1200
Triggerall=Command="1400"
trigger1=ctrl
Trigger2=(StateNo=200)||(StateNo=201)||(StateNo=202)||(StateNo=203)||(StateNo=300)||(StateNo=301)||(StateNo=302)||(StateNo=303)||(StateNo=602)||(StateNo=600)||(StateNo=601)||(StateNo=602)||(StateNo=606)
trigger2=animelemtime(4)>=0
value=2500


[state 0]
type=changestate
Triggerall=statetype=A
triggerall=(command="holddown")&&(command="c")
trigger1=ctrl
trigger2=stateno=600&&movecontact
trigger3=stateno=601&&movecontact
trigger4=stateno=602&&movecontact
trigger5=stateno=603&&movecontact
value=607


[state 0]
type=changestate
triggerall=statetype!=a
triggerall=(command="holddown")&&(command="c")
trigger1=ctrl
Trigger2=(StateNo=200)||(StateNo=201)||(StateNo=202)||(StateNo=203)||(StateNo=300)||(StateNo=301)||(StateNo=302)||(StateNo=303)
trigger2=animelemtime(4)>=0
value=420


[State 0]
type=ChangeState
triggerall = var(23) = 0
Triggerall=Command="c"
trigger1=ctrl
Trigger2=(StateNo=200)||(StateNo=201)||(StateNo=202)||(StateNo=203)||(StateNo=300)||(StateNo=301)||(StateNo=302)||(StateNo=303)||(StateNo=602)||(StateNo=600)||(StateNo=601)||(StateNo=602)
trigger2=animelemtime(4)>=0
value=400


[State 0]
type=ChangeState
triggerall=ailevel=0
Triggerall=Command="holddown"
Triggerall=Command="c"
trigger1=ctrl
Trigger2=(StateNo=200)||(StateNo=201)||(StateNo=202)||(StateNo=203)||(StateNo=300)||(StateNo=301)||(StateNo=302)||(StateNo=303)||(StateNo=600)||(StateNo=601)||(StateNo=602)
trigger2=animelemtime(4)>=0
value=450

[state 0]
type=changestate
triggerall=statetype!=a
triggerall=(command="holddown")&&(command="a")
trigger1=ctrl
Trigger2=(StateNo=200)||(StateNo=201)||(StateNo=202)||(StateNo=203)||(StateNo=300)||(StateNo=301)||(StateNo=302)||(StateNo=303)
trigger2=animelemtime(4)>=0
value=250

[State 0]
type=ChangeState
Triggerall=StateType!=A
Triggerall=Command="a"
trigger1=ctrl
value=200

[state 0]
type=changestate
triggerall=statetype!=a
triggerall=(command="holddown")&&(command="b")
trigger1=ctrl
value=330

[State 0]
type=ChangeState
Triggerall=StateType!=A
Triggerall=Command="b"
trigger1=ctrl
value=300


[state 0]
type=changestate
triggerall = var(38) = 0
Triggerall=statetype=A
triggerall=(command="holddown")&&(command="a")
trigger1=ctrl
trigger2=stateno=600&&movecontact
trigger3=stateno=601&&movecontact
trigger4=stateno=602&&movecontact
trigger5=stateno=603&&movecontact
value=606

[State 0]
type=ChangeState
Triggerall=StateType=A
Triggerall=Command="a"
trigger1=ctrl
value=600

[State 0]
type=ChangeState
Triggerall=StateType=A
Triggerall=Command="b"
trigger1=ctrl
value=605

[state 0]
type=changestate
triggerall=statetype=a
triggerall=(command="holddown")&&(command="a")
trigger1=ctrl
Trigger2=(StateNo=600)||(StateNo=601)||(StateNo=602)
trigger2=animelemtime(4)>=0
value=610

[State 0]
type=Helper
Triggerall=!Numhelper(950)
trigger1=(Alive)&&(Var(29)=1)
ID=950
StateNo=950
pos=0,-25
postype=p1
ownpal=1

[State 0]
type=Varadd
TriggerAll=Stateno!=910
triggerAll=GameTime%30=0
trigger1=Var(29)>0
v=29
value=-1



[State 0]
type=ChangeState
Triggerall=(StateNo!=60)||(StateNo!=61)||(StateNo!=62)||(StateNo!=70)||(StateNo!=800)||(StateNo!=801)||(StateNo!=802)||(StateNo!=808)
Triggerall=(AiLevel>0)&&(RoundState=2)
Triggerall=Ctrl
Triggerall=P2BodyDist x>100
trigger1=Random<(AiLevel*100)/2
value=Cond(Pos Y>=0,60,905)

[State 0]
type=Varadd
TriggerAll=(StateNo!=900)||(StateNo!=905)
triggerAll=GameTime%10=0
trigger1=Var(25)>0
v=25
value=-1


[State 0]
type=ChangeState
trigger1=Var(25)=0
Triggerall=(AiLevel>0)&&(RoundState=2)
Triggerall=Ctrl
Triggerall=(P2BodyDist x<60)&&(P2MoveType=A)
trigger1=Random<(AiLevel*100)/1
value=Cond(StateType=A,905,905)

[State 0]
type=ChangeState
triggerall = EnemyNear, StateType !=L
triggerall = (enemy,stateno != 5100||enemy,stateno != 5101||enemy,stateno != 5110) 
Triggerall=StateType!=A
Triggerall=pos y=0
Triggerall=(AiLevel>0)&&(RoundState=2)
Triggerall=Ctrl
Triggerall=P2BodyDist x=[-20,40]
trigger1=Random<(AiLevel*100)
value=200

[State 0]
type=ChangeState
triggerall = EnemyNear, StateType !=L
triggerall = (enemy,stateno != 5100||enemy,stateno != 5101||enemy,stateno != 5110) 
Triggerall=StateType!=A
Triggerall=pos y=0
Triggerall=(AiLevel>0)&&(RoundState=2)
Triggerall=Ctrl
Triggerall=P2BodyDist x=[-10,35]
trigger1=Random<(AiLevel*100)/1
value=300


[State 0]
type=ChangeState
triggerall = var(23) = 0
Triggerall=StateType!=A
Triggerall=pos y=0
Triggerall=(AiLevel>0)&&(RoundState=2)
Triggerall=Ctrl
triggerall= (p2bodydist x < 20) && (p2bodydist y = [0,15])
trigger1=Random<(AiLevel*50)/5
value=400

[State 0]
type=ChangeState
triggerall = enemy,statetype != L
triggerall = (enemy,stateno != 5100||enemy,stateno != 5101||enemy,stateno != 5110) 
triggerall=statetype=A
Triggerall=(AiLevel>0)&&(RoundState=2)
Triggerall=Ctrl
triggerall = p2bodydist x < 20
Triggerall=P2BodyDist x=[-20,40]
trigger1 = random%16<ailevel
value=600


[State 0]
type=ChangeState
triggerall = helper(9230),stateno=9230
Triggerall=(AiLevel>0)&&(RoundState=2)
Triggerall=Ctrl
Triggerall=(P2BodyDist x<150)&&(P2BodyDist x>60)
trigger1=Random<(AiLevel*25)/5
value=ifelse(random <= 200,2000,450)


[State 0,Grab Special]
type=ChangeState
triggerall=power>=500
triggerall = EnemyNear, StateType !=L
triggerall = (enemy,stateno != 5100||enemy,stateno != 5101||enemy,stateno != 5110) 
Triggerall=(AiLevel>0)&&(RoundState=2)
Triggerall=StateType!=A
triggerall=ctrl
Triggerall=P2BodyDist x=[-5,35]
trigger1=Random<(AiLevel*80)
value=1100


[State 0]
type=ChangeState
triggerall = var(22) = 0
triggerall = EnemyNear, StateType !=L
triggerall = (enemy,stateno != 5100||enemy,stateno != 5101||enemy,stateno != 5110) 
Triggerall=Power>=1000
Triggerall=StateType=A
Triggerall=pos y!=0
Triggerall=(AiLevel>0)&&(RoundState=2)
Triggerall=(P2BodyDist y=[-10,30])
Trigger1=ctrl
trigger1=Random<(AiLevel*50)
value=1300

[State 0]
type=ChangeState
Triggerall=power>=3000
Triggerall=StateType!=A
Triggerall=pos y=0
Triggerall=(AiLevel>0)&&(RoundState=2)
Triggerall=P2BodyDist x=[-20,45]
Trigger1=ctrl
trigger1=Random<(AiLevel*50)/3
value=3000
