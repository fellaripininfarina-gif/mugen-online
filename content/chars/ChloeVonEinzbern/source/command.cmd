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

[Command]
name = "Super Jump"
command = ~D,U
time = 10

;-| Supers |-------------------------------------------------------

[command]
name = "SUPER1"
command = x
time = 30

[command]
name = "SUPER2"
command = ~D,DF,F,D,DF,F,b+c
time = 30

;-| Specials |-------------------------------------------------------
[command]
name = "SPECIAL 1"
command = ~D,DF,F,a
time = 15

[command]
name = "SPECIAL 2"
command =~D,DB,B,a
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
command = ~D,DF,F,a+b
time = 30

[command]
name = "SPECIAL 8"
command = ~D,DB,B,a+b
time = 30

[command]
name = "SPECIAL 9"
command = ~D,DF,F,b+c
time = 30

[command]
name="SPECIAL 10"
command=~D,DB,B,b+c
time=30

[command]
name="SPECIAL 11"
command=~D,D,F,B
time=30

[command]
name = "SPECIAL 12"
command = ~F,DF,D,DB,B,c
time = 30

[command]
name = "SPECIAL 13"
command = ~D,DB,B,s
time = 30

[Defaults]

;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF"     ;Required (do not remove)
command = F, F
time = 10

[Command]
name = "BB"     ;Required (do not remove)
command = B, B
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
;-| Single Button |---------------------------------------------------------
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
name = "upback"
command = $UB
time = 1

[Command]
name = "up" ;Required (do not remove)
command = $U
time = 1

[Command]
name = "upfwd"
command = $UF
time = 1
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
;---------------------------------------------------------------------------
[Statedef -1]

[State Dash FWD]; Dash Foward
type=ChangeState
triggerall=(!ailevel)&&(var(21)<=2)
triggerall=command="FF"
value=100
trigger1=ctrl
trigger2=(stateno=500&&((anim=[500,501])&&time>0)) 
[State DASH BACK]; Dash Back
type=ChangeState
triggerall=(!ailevel)&&(var(21)<=2)
triggerall=command="BB"
value=110
trigger1=ctrl
trigger2=(stateno=500&&((anim=[500,501])&&time>0)) 

[State SUPER JUMP];Super Jump
type=ChangeState
triggerall=(!ailevel)&&(statetype!=A)
triggerall=(command="Super Jump")
value=80
trigger1=ctrl
trigger2=(stateno=500&&((anim=[500,501])&&time>0)) 

[State PowerCharge]
type=ChangeState
triggerall=(!ailevel)&&(power!=3000)
triggerall=(statetype!=A)&&(ctrl)
value=500
trigger1=(command="s")

[State Ultimate]; Alas de Grulla Triplemente Enlazadas
type=ChangeState
triggerall=(!ailevel)&&(roundstate=2)&&(alive)
triggerall=(Power>=3000)&&(StateType!=A&&Pos y>=0)
triggerall=(command="SUPER1")
trigger1=ctrl
trigger2=(numhelper(99999)>0)
value=3000

[State Special 7]; Excalibur Arrow
type=ChangeState
triggerall=(!ailevel)&&(roundstate=2)&&(alive)
Triggerall=(Power>=2000)&&(StateType!=A&&Pos y>=0)
triggerall=(command="holddown") && (command="c")
trigger1=ctrl
trigger2=(numhelper(99999)>0)
value=2100

[State Special 8]; Mega Rho Aeius
type=ChangeState
triggerall=(!ailevel)&&(roundstate=2)&&(alive)
Triggerall=(Power>=2000)&&(StateType!=A&&Pos y>=0) && (numhelper(2055)=0) &&(!numhelper(1480) && !numhelper(1481))
triggerall=(command="holddown") && (command="a")
trigger1=ctrl
trigger2=(numhelper(99999)>0)
value=2000

[State Special 9]; Excusuuuu calibaaaaaa
type=ChangeState
triggerall=(!ailevel)&&(roundstate=2)&&(alive)
Triggerall=(Power>=2500)&&(StateType!=A&&Pos y>=0)
triggerall=(command="holddown") && (command="b")
trigger1=ctrl
trigger2=(numhelper(99999)>0)
value=2500

[State Special 1 Stand/Air]; Rush Attack
type=ChangeState
triggerall=(!ailevel)&&(roundstate=2)&&(alive)
Triggerall=(Power>=1000);&&(StateType!=A)
triggerall=(command="SPECIAL 1")
trigger1=ctrl
trigger2=(numhelper(99999)>0)
value=Cond((StateType=A&&Pos y<0),1050,1000)

[State Special 2];Ruler Breaker
type=ChangeState
triggerall=(!ailevel)&&(roundstate=2)&&(alive)
Triggerall=(Power>=1000)&&(StateType!=A&&Pos y>=0)
triggerall=(command="SPECIAL 2")
trigger1=ctrl
trigger2=(numhelper(99999)>0)
value=1100

[State Special 2 - Air];Trace Sword - UP P2
type=ChangeState
triggerall=(!ailevel)&&(roundstate=2)&&(alive)
Triggerall=(Power>=1000)&&(StateType=A&&Pos y<0)
triggerall=(command="SPECIAL 2")
trigger1=ctrl
trigger2=(numhelper(99999)>0)
value=1150

[State Special 3];Thwro Kanshou And Byakuya
type=ChangeState
triggerall=(!ailevel)&&(roundstate=2)&&(alive)
Triggerall=(Power>=1000)&&(StateType!=A&&Pos y>=0)
triggerall=(command="SPECIAL 3")
trigger1=ctrl
trigger2=(numhelper(99999)>0)
value=1200

[State Special 3 - Air];Trace Sword - Diagonal
type=ChangeState
triggerall=(!ailevel)&&(roundstate=2)&&(alive)
Triggerall=(Power>=1000)&&(StateType=A&&Pos y<0)
triggerall=(command="SPECIAL 3")
trigger1=ctrl
trigger2=(numhelper(99999)>0)
value=1350

[State Special 4 Stand/Air];Trace Sword - Recto
type=ChangeState
triggerall=(!ailevel)&&(roundstate=2)&&(alive)
Triggerall=(Power>=1000);&&(StateType!=A)
triggerall=(command="SPECIAL 4")
trigger1=ctrl
trigger2=(numhelper(99999)>0)
value=1300

[State Special 6];Rho Aeius - Six Petals
type=ChangeState
triggerall=(!ailevel)&&(roundstate=2)&&(alive)
Triggerall=(Power>=750)&&(StateType!=A&&Pos y>=0) && (numhelper(1415)=0) &&(!numhelper(1480) && !numhelper(1481))
triggerall=(command="SPECIAL 6")
trigger1=ctrl
trigger2=(numhelper(99999)>0)
value=1400
[State (Rho Aeius):=Four Petals]; Rho Aeius - Four Petals
type=changestate
triggerall=(stateno!=1000)
triggerall=(stateno!=1100)
triggerall=(stateno!=1400)
triggerall=(stateno!=1420)
triggerall=(stateno!=2000)
triggerall=(stateno!=2500)
triggerall=(stateno!=3000)
triggerall=(command="hold_y")&&(power>=250)&& (numhelper(1425)=0) &&(!numhelper(1480) && !numhelper(1481))
triggerall=(movetype!=h)&&(alive)&&(roundstate=2)&&(StateType!=A&&Pos y>=0)
trigger1=((enemy,stateno=[1000,1599])&&(enemy,statetime<=200))
trigger2=(((enemy,stateno=[1600,1799])||(enemy,stateno=[1900,1999])))&&(enemy,statetime<=200)
trigger3=(((enemy,stateno=[3000,3006])||enemy,stateno=3100||enemy,stateno=3200||enemy,stateno=4000||enemy,stateno=4100||enemy,stateno=4200))&&(enemy,statetime<=600)
value=1420
persistent=0

[State Special 5];CaladoBolg
type=ChangeState
triggerall=(!ailevel)&&(roundstate=2)&&(alive)
Triggerall=(Power>=1500)&&(StateType!=A&&Pos y>=0)
triggerall=(command="SPECIAL 5")
trigger1=ctrl
trigger2=(numhelper(99999)>0)
value=1500

[State Special 5 - Air];Three Shoots
type=ChangeState
triggerall=(!ailevel)&&(roundstate=2)&&(alive)
Triggerall=(Power>=1000)&&(StateType=A&&Pos y<0)
triggerall=(command="SPECIAL 5")
trigger1=ctrl
trigger2=(numhelper(99999)>0)
value=1450

[state 0]
type=changestate
triggerall=(roundstate=2)&&(alive)&&((ctrl)||(numhelper(99999)>0))&&(power>=1250)&&(statetype=s)
trigger1=((!ailevel)&&(command="SPECIAL 10"))
trigger2=((ailevel)&&((enemynear,p2bodydist x<=110)&&(enemynear,p2bodydist y=[-30,30]))&&((enemynear,p2statetype!=L)||(enemynear,p2stateno!=5120)))
value=1700
[state 0]
type=changestate
triggerall=(roundstate=2)&&(alive)&&((ctrl)||(numhelper(99999)>0))&&(power>=1250)&&(statetype=s)
trigger1=((!ailevel)&&(command="SPECIAL 11"))
trigger2=((ailevel)&&((enemynear,p2bodydist x<=110)&&(enemynear,p2bodydist y=[-30,30]))&&((enemynear,p2statetype!=L)||(enemynear,p2stateno!=5120)))
value=1701

[state 0]
type = changestate
triggerall =(roundstate = 2) && (alive) && (ctrl) && (pos y = 0) && (time >= 5) && (numhelper(1752)=0)
trigger1 = ((!ailevel) && ((command = "z")))
trigger2 = (p2movetype = a)
trigger2 = ((ailevel) && (p2bodydist x <= 35))
value = 1750
[State Sistem Overrider]
type=hitoverride
triggerall=(roundstate=2)&&(alive)&&(power>=250)&&(!numhelper(1754)) && (movetype=h)
trigger1=((!ailevel)&&(command="z")) && (gethitvar(animtype)!=2)
trigger2=((ailevel)&&((p2bodydist x=[-35,35])&&(p2bodydist y=[0,-50])&&(p2movetype=a))&&(movetype=h))
attr=sca, na, sa, ha, np, sp, hp, st, ht
time=30
stateno=1753


[State A+B]; Counter Nine a Live
type=ChangeState
triggerall=(Power>=250)&&(!ailevel) && (statetype!=A)
triggerall=(command="a")&&(command="b")
trigger1=ctrl
trigger2=(stateno=100&&(anim=100&&time>2))  
value=260
ignorehitpause=0
[State B+C]; Mana Transfender
type=ChangeState
triggerall=(Power>=250)&&(!ailevel) && (statetype!=A)
triggerall=(command="b")&&(command="c")
trigger1=ctrl
trigger2=(stateno=100&&(anim=100&&time>2))  
value=360
ignorehitpause=0

[State Down A]
type=ChangeState
triggerall=(Power>=250)&&(command="holddown") && (command="s") && (!ailevel) && (statetype!=A)
trigger1=ctrl
trigger2=(movecontact)&&(stateno=200)&&(anim=200&&animelemtime(4)>0) || (movecontact)&&(stateno=201)&&(anim=201&&animelemtime(3)>0) || (stateno=202)&&(anim=202&&animelemtime(11)>0)
trigger3=(movecontact)&&(stateno=300)&&(anim=300&&animelemtime(5)>0) || (movecontact)&&(stateno=301)&&(anim=301&&animelemtime(4)>3) || (movecontact)&&(stateno=302)&&(anim=302&&animelemtime(15)>2)
trigger4=(stateno=[400,430]) || (stateno = 450)
value=240
ignorehitpause=1

[State Down A Aire]
type=ChangeState
triggerall=(command="holddown") && (command="s") &&  (!ailevel) && (statetype=A)
trigger1=ctrl
trigger2=(stateno=100&&(anim=105&&time>10))
trigger3=(stateno=110&&(anim=110&&time>10)) || (stateno=110&&(anim=115&&time>10)) 
value=602

[State Down B Aire]
type=ChangeState
triggerall=(command="holddown") && (command="b") && (!ailevel) && (statetype=A)
trigger1=ctrl
trigger2=(stateno=100&&(anim=105&&time>10))
trigger3=(stateno=110&&(anim=110&&time>10)) || (stateno=110&&(anim=115&&time>10)) 
value=612

[State Combo A]
type=ChangeState
triggerall=(command="a") && (!ailevel) && (statetype=A)
trigger1=ctrl
trigger2=(stateno=100&&(anim=105&&time>10))
trigger3=(stateno=110&&(anim=110&&time>10)) || (stateno=110&&(anim=115&&time>10)) 
value=600
ignorehitpause=1

[State Combo B]
type=ChangeState
triggerall=(command="b") && (!ailevel) && (statetype=A)
trigger1=ctrl
trigger2=(stateno=100&&(anim=105&&time>10))
trigger3=(stateno=110&&(anim=110&&time>10)) || (stateno=110&&(anim=115&&time>10)) 
value=610
ignorehitpause=1

[State Combo A]
type=ChangeState
triggerall=(command="a") && (!ailevel) && (statetype!=A)
trigger1=ctrl
trigger2=(stateno=100&&(anim=100&&time>2)) 
value=200
ignorehitpause=1

[State Combo B]
type=ChangeState
triggerall=(command="b") && (!ailevel) && (statetype!=A)
trigger1=ctrl
trigger2=(stateno=100&&(anim=100&&time>2)) 
value=300
ignorehitpause=1


[State Combo B]
type=ChangeState
triggerall=(Power>=250)&&(command="y") && (!ailevel)
trigger1=ctrl
trigger2=(stateno=100&&(anim=100&&time>2)) 
value=1600
ignorehitpause=1

[State 0, ChangeState]
type = ChangeState
triggerall =(!ailevel) && power>=250
triggerall=(command="c") && (statetype!=A)
trigger1 = ctrl
trigger2 = movecontact
trigger2 = stateno=200&&(anim=200) ||  stateno=201&&(anim=201) || stateno=300&&(anim=300) ||  stateno=301&&(anim=301) ||  stateno=302&&(anim=302) || stateno=430&&(anim=430&&animelemtime(12)>=0&& (prevstateno!=[400,430]))
trigger3 =(stateno=100&&(anim=100&&time>2))
value = 400
ignorehitpause=0

[State 0, ChangeState]
type = ChangeState
triggerall =(!ailevel) && statetype=A && power>=250
triggerall = command="c"
trigger1 =ctrl
trigger2 = movecontact
trigger2 =stateno=600&&(anim=600)  ||stateno=605&&(anim=605)  
trigger3=(stateno=100&&(anim=105&&time>10))
trigger4=(stateno=110&&(anim=110&&time>10)) || (stateno=110&&(anim=115&&time>10)) 
value = 620
ignorehitpause=0