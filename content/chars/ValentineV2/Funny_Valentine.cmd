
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
Command=~D,U
time=10

[Command]
name="ULTIMATE"
Command=~D,DF,F,D,DF,F,a+b
time=30

[Command]
name="SUPER1"
Command=~D,DF,F,a+b
time=30

[Command]
name="SPECIAL 1"
Command=~D,DF,F,a
time=15

[Command]
name="SPECIAL 2"
Command=~D,DB,B,a
time=15

[Command]
name="SPECIAL 3"
Command=~D,DF,F,b
time=15

[Command]
name="SPECIAL 4"
Command=~D,DB,B,b
time=15

[Command]
name="SPECIAL 5"
Command=~D,DF,F,c
time=15

[Command]
name="SPECIAL 6"
Command=~D,DB,B,c
time=15

[Command]
name="SPECIAL 7"
Command=~B,DB,D,DF,F,a
time=30

[Command]
name="SPECIAL 8"
Command=~F,DF,D,DB,B,a
time=30

[Command]
name="SPECIAL 9"
Command=~B,DB,D,DF,F,b
time=30

[Command]
name="SPECIAL 10"
Command=~F,DF,D,DB,B,b
time=30

[Command]
name="SPECIAL 11"
Command=~B,DB,D,DF,F,c
time=30

[Command]
name="SPECIAL 12"
Command=~F,DF,D,DB,B,c
time=30

[Defaults]

[Command]
name="FF"
Command=F,F
time=10

[Command]
name="BB"
Command=B,B
time=10

[Command]
name="recovery"
Command=x+y
time=1

[Command]
name="recovery"
Command=y+z
time=1

[Command]
name="recovery"
Command=x+z
time=1

[Command]
name="recovery"
Command=a+b
time=1

[Command]
name="recovery"
Command=b+c
time=1

[Command]
name="recovery"
Command=a+c
time=1

[Command]
name="back_x"
Command=/$B,x
time=1

[Command]
name="back_y"
Command=/$B,y
time=1

[Command]
name="back_z"
Command=/$B,z
time=1

[Command]
name="down_x"
Command=/$D,x
time=1

[Command]
name="down_y"
Command=/$D,y
time=1

[Command]
name="down_z"
Command=/$D,z
time=1

[Command]
name="fwd_x"
Command=/$F,x
time=1

[Command]
name="fwd_y"
Command=/$F,y
time=1

[Command]
name="fwd_z"
Command=/$F,z
time=1

[Command]
name="up_x"
Command=/$U,x
time=1

[Command]
name="up_y"
Command=/$U,y
time=1

[Command]
name="up_z"
Command=/$U,z
time=1

[Command]
name="back_a"
Command=/$B,a
time=1

[Command]
name="back_b"
Command=/$B,b
time=1

[Command]
name="back_c"
Command=/$B,c
time=1

[Command]
name="down_a"
Command=/$D,a
time=1

[Command]
name="down_b"
Command=/$D,b
time=1

[Command]
name="down_c"
Command=/$D,c
time=1

[Command]
name="fwd_a"
Command=/$F,a
time=1

[Command]
name="fwd_b"
Command=/$F,b
time=1

[Command]
name="fwd_c"
Command=/$F,c
time=1

[Command]
name="up_a"
Command=/$U,a
time=1

[Command]
name="up_b"
Command=/$U,b
time=1

[Command]
name="up_c"
Command=/$U,c
time=1

[Command]
name="a"
Command=a
time=1

[Command]
name="b"
Command=b
time=1

[Command]
name="c"
Command=c
time=1

[Command]
name="x"
Command=x
time=1

[Command]
name="y"
Command=y
time=1

[Command]
name="z"
Command=z
time=1

[Command]
name="s"
Command=s
time=1

[Command]
name="fwd"
Command=$F
time=1

[Command]
name="downfwd"
Command=$DF
time=1

[Command]
name="down"
Command=$D
time=1

[Command]
name="downback"
Command=$DB
time=1

[Command]
name="back"
Command=$B
time=1

[Command]
name="upback"
Command=$UB
time=1

[Command]
name="up"
Command=$U
time=1

[Command]
name="upfwd"
Command=$UF
time=1

[Command]
name="hold_x"
Command=/x
time=1

[Command]
name="hold_y"
Command=/y
time=1

[Command]
name="hold_z"
Command=/z
time=1

[Command]
name="hold_a"
Command=/a
time=1

[Command]
name="hold_b"
Command=/b
time=1

[Command]
name="hold_c"
Command=/c
time=1

[Command]
name="hold_s"
Command=/s
time=1

[Command]
name="holdfwd"
Command=/$F
time=1

[Command]
name="holddownfwd"
Command=/$DF
time=1

[Command]
name="holddown"
Command=/$D
time=1

[Command]
name="holddownback"
Command=/$DB
time=1

[Command]
name="holdback"
Command=/$B
time=1

[Command]
name="holdupback"
Command=/$UB
time=1

[Command]
name="holdup"
Command=/$U
time=1

[Command]
name="holdupfwd"
Command=/$UF
time=1

[Statedef -1]

[State -1,Air Dash Forward]
type=ChangeState
Triggerall=!ailevel
triggerall= POS Y >=0
triggerall=!var(2)
triggerall=stateno!=100
triggerall=stateno!=110
value=100
trigger1=Command="FF"
trigger1=ctrl

[State -1,Air Dash Backwards]
type=ChangeState
Triggerall=!ailevel
triggerall=!var(2)
triggerall=stateno!=100
triggerall=stateno!=110
value=110
trigger1=Command="BB"
trigger1=ctrl

[State -1,Air Dash Backwards]
type=ChangeState
triggerall= POS Y <0
triggerall=!var(2)
triggerall=stateno!=100
triggerall=stateno!=110
Triggerall=!ailevel
value=110
trigger1=Command="FF"
trigger1=ctrl

[State -1,Super Jump]
type=ChangeState
value=80
Triggerall=!ailevel
trigger1=Command="Super Jump"
trigger1=statetype=S
trigger1=ctrl

[State -1,GOLD EXPERIENCE REQUIEM]
type=ChangeState
Triggerall=power>=3000
value=3000
Triggerall=!ailevel
Triggerall=Command="ULTIMATE"
Triggerall=statetype!=A
trigger1=ctrl

[State -1,GOLD EXPERIENCE REQUIEM]
type=ChangeState
Triggerall=power>=3000
value=3000
Triggerall=Command="x"
Triggerall=statetype!=A
Triggerall=!ailevel
trigger1=ctrl

[State -1,Crimson Smash]
type=ChangeState
triggerall=cond(numhelper(340),cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=345,1),1),1)
triggerall=cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=161,1),1)
Triggerall=power>=1000
value=1000
triggerall=Command="SPECIAL 1"
Triggerall=statetype!=A
Triggerall=!ailevel
trigger1=ctrl && numhelper(340)=0 && numhelper(341)=0
trigger2=stateno=200&&movecontact
trigger3=stateno=210&&movecontact
trigger4=stateno=220&&movecontact
trigger5=stateno=300&&helper(340),movecontact && cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=345,1),1) && cond(numhelper(340),helper(340),stateno!=375,1)
trigger6=stateno=400&&helper(340),movecontact && cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=345,1),1)

[State -1,King Crimson]
type=ChangeState
triggerall=numhelper(1180)<2
triggerall=cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=345,1),1)
triggerall=cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=161,1),1)
Triggerall=power>=1000
Triggerall=!ailevel
value=1100
triggerall=Command="SPECIAL 2"
Triggerall=statetype!=A
trigger1=ctrl

[State -1,Gold Experience]
type=ChangeState
triggerall=cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=345,1),1)
triggerall=cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=161,1),1)
Triggerall=power>=1000
Triggerall=!ailevel
value=1200
triggerall=Command="SPECIAL 3"
Triggerall=statetype!=A
trigger1=ctrl && numhelper(340)=0 && numhelper(341)=0
trigger2=stateno=200&&movecontact
trigger3=stateno=210&&movecontact
trigger4=stateno=220&&movecontact
trigger5=stateno=400&&helper(340),movecontact && cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=345,1),1)
trigger6=stateno=300&&helper(340),movecontact && cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=345,1),1) && cond(numhelper(340),helper(340),stateno!=375,1)

[State -1,Healing]
type=ChangeState
Triggerall=power>=1000
value=1300
Triggerall=!ailevel
triggerall=Command="SPECIAL 4"
Triggerall=statetype!=A
trigger1=ctrl
trigger2=stateno=200&&movecontact
trigger3=stateno=210&&movecontact
trigger4=stateno=220&&movecontact
trigger5=stateno=400&&helper(340),movecontact && cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=345,1),1)
trigger6=stateno=300&&helper(340),movecontact && cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=345,1),1) && cond(numhelper(340),helper(340),stateno!=375,1)

[State -1,MUDA MUDA MUDA!]
type=ChangeState
triggerall=cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=345,1),1)
triggerall=cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=161,1),1)
Triggerall=power>=1500
Triggerall=!ailevel
value=1400
triggerall=Command="SPECIAL 5"
Triggerall=statetype!=A
trigger1=ctrl && numhelper(340)=0 && numhelper(341)=0
trigger2=stateno=200&&movecontact
trigger3=stateno=210&&movecontact
trigger4=stateno=220&&movecontact
trigger5=stateno=300&&helper(340),movecontact && cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=345,1),1) && cond(numhelper(340),helper(340),stateno!=375,1)
trigger6=stateno=400&&helper(340),movecontact && cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=345,1),1)

[State -1,True Path]
type=ChangeState
Triggerall=!ailevel
Triggerall=power>=2000
value=1500
triggerall=Command="SPECIAL 6"
Triggerall=statetype!=A
trigger1=ctrl && numhelper(340)=0

[State -1,Down+A]
type=ChangeState
value=240
Triggerall=!ailevel
Triggerall=power>=200
triggerall=Command="holddown"
triggerall=Command="z"
Triggerall=statetype!=A
trigger1=ctrl

[State -1,Down+B]
type=ChangeState
value=380
Triggerall=power>=200 && !ailevel
triggerall=numhelper(387)=0
triggerall=Command="z"
trigger1=ctrl

[State -1,A]
type=ChangeState
value=230
triggerall=Command="holddown"
triggerall=Command="a"
Triggerall=statetype!=A && !ailevel
trigger1=ctrl

[State -1,A]
type=ChangeState
value=200
Triggerall=!ailevel
triggerall=Command="a"
Triggerall=statetype!=A && !ailevel
trigger1=ctrl

[State -1,B]
type=ChangeState
Triggerall=!ailevel
triggerall=numhelper(341)=0
triggerall=numhelper(340)=0
triggerall=cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=345,1),1)
triggerall=cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=161,1),1)
value=301
triggerall=Command="holddown"
triggerall=Command="b"
Triggerall=statetype!=A
trigger1=ctrl

[State -1,B]
type=ChangeState
Triggerall=!ailevel
triggerall=numhelper(341)=0
triggerall=numhelper(340)=0
triggerall=cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=345,1),1)
triggerall=cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=161,1),1)
value=300
triggerall=Command="b"
Triggerall=statetype!=A
trigger1=ctrl

[State -1,Down+C]
type=ChangeState
Triggerall=!ailevel
triggerall=cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=345,1),1)
triggerall=cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=161,1),1)
value=410
triggerall=Command="holddown"
triggerall=Command="c"
Triggerall=statetype!=A
trigger1=ctrl

[State -1,C]
type=ChangeState
Triggerall=!ailevel
triggerall=numhelper(341)=0
triggerall=numhelper(340)=0
triggerall=cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=345,1),1)
triggerall=cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=161,1),1)
Triggerall=power>=300
value=400
triggerall=Command="c"
Triggerall=statetype!=A
trigger1=ctrl

[State -1,Power Charge]
type=ChangeState
triggerall=numhelper(341)=0
triggerall=numhelper(10950)=0
triggerall=numhelper(10960)=0
triggerall=!var(20)
triggerall=!var(41) && !ailevel
triggerall=life<lifemax/2
Triggerall=power>=3000
value=10800
triggerall=Command="s"
Trigger1=statetype!=A
trigger1=ctrl

[State -1,Power Charge]
type=ChangeState
Triggerall=!ailevel
triggerall=numhelper(341)=0
triggerall=numhelper(10950)=0
triggerall=numhelper(10960)=0
triggerall=!var(20)
triggerall=var(41)=1
triggerall=life<lifemax/2
Triggerall=power>=3000
value=10801
triggerall=Command="s"
Trigger1=statetype!=A
trigger1=ctrl

[State -1,Power Charge]
type=ChangeState
Triggerall=!ailevel
triggerall=numhelper(341)=0
triggerall=numhelper(10950)=0
triggerall=numhelper(10960)=0
triggerall=!var(20)
triggerall=var(41)=2
triggerall=life<lifemax/2
Triggerall=power>=3000
value=10802
triggerall=Command="s"
Trigger1=statetype!=A
trigger1=ctrl

[State -1, Power Charge]
type = ChangeState
Triggerall=!ailevel
triggerall=numhelper(341)=0
triggerall=numhelper(340)=0
triggerall = cond(command="holddown",numhelper(235)<9   ,var(50)=0)
triggerall = cond(command="holddown",numhelper(341)=0,1)
Triggerall = cond(command="holddown",power>=0,power<3000)
Triggerall = statetype != A
value = cond(command="holddown",550,500)
triggerall = command = "s" || (command = "s"&&command = "holddown")
trigger1 = ctrl

[State -1,A Aire]
type=ChangeState
value=600
Triggerall=!ailevel
triggerall=Command="a"
Triggerall=statetype=A
trigger1=ctrl

[State -1,B Aire]
type=ChangeState
Triggerall=!ailevel
triggerall=numhelper(341)=0
triggerall=numhelper(340)=0
triggerall=cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=345,1),1)
triggerall=cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=161,1),1)
value=610
triggerall=Command="b"
Triggerall=statetype=A
trigger1=ctrl

[State -1,C Aire]
type=ChangeState
Triggerall=!ailevel
triggerall=numhelper(341)=0
triggerall=numhelper(340)=0
triggerall=cond(numhelper(340),cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=345,1),1),1)
triggerall=cond(numhelper(340),cond(numhelper(340),helper(340),stateno!=161,1),1)
value=611
triggerall=Command="c"
Triggerall=statetype=A
trigger1=ctrl
;================================================AI=====================================================
[State -1, AI A]
type = ChangeState
TriggerALL = cond(var(52),(EnemyNear(var(59)),stateno != var(52)),1) && (EnemyNear(var(59)),stateno != [7255,7256])
triggerall = ailevel && roundstate = 2 && numenemy && alive ;&& (EnemyNear(var(59)),stateno != [1535,1536])&& (EnemyNear(var(59)),stateno != 15003) && (EnemyNear(var(59)),stateno != 1115003)
triggerall = !var(46) && (var(45) < 15) && statetype != A
triggerall = (ctrl || stateno = 21 || stateno = 501 || stateno = 101) && (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -5),(EnemyNear(var(59)),statetype != L))
triggerall = p2bodydist x = [-5,21+enemynear(var(59)),vel x]
triggerall = p2bodydist y = [-46-(EnemyNear(var(59)), movetype = H)*floor(6*(EnemyNear(var(59)),Vel Y)+(6*(6+1)/2)*fvar(20)),0-(EnemyNear(var(59)), movetype = H)*floor(6*(EnemyNear(var(59)),Vel Y)+(6*(6+1)/2)*fvar(20))]
trigger1 = !inguarddist ;|| numhelper(10950)
trigger1 = random < ((260+150*(EnemyNear(var(59)),stateno = 5120)+100*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+400*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+6+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+6+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+6+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+6+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+6+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+6+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+6+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+6+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+6+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+6+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+6+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+6+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+6+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+6+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = 200

[State -1, AI Down-A]
type=ChangeState
TriggerALL = cond(var(52),(EnemyNear(var(59)),stateno != var(52)),1) && (EnemyNear(var(59)),stateno != [7255,7256])
triggerall = ailevel && roundstate = 2 && numenemy && alive ;&& (EnemyNear(var(59)),stateno != [1535,1536])&& (EnemyNear(var(59)),stateno != 15003) && (EnemyNear(var(59)),stateno != 1115003)
triggerall = !var(46) && (var(45) < 15) && statetype != A
triggerall = (ctrl || stateno = 21 || stateno = 501) && (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -3),1)
triggerall = p2bodydist x = [-5,24+enemynear(var(59)),vel x]
triggerall = p2bodydist y = [-32-(EnemyNear(var(59)), movetype = H)*floor(5*(EnemyNear(var(59)),Vel Y)+(5*(5+1)/2)*fvar(20)),0-(EnemyNear(var(59)), movetype = H)*floor(5*(EnemyNear(var(59)),Vel Y)+(5*(5+1)/2)*fvar(20))]
trigger1 = !inguarddist ;|| numhelper(10950)
trigger1 = random < ((40+256*(EnemyNear(var(59)),stateno < 5120 && EnemyNear(var(59)),statetype = L)+100*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+400*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+5+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+5+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+5+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+5+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+5+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+5+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+5+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+5+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+5+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+5+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+5+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+5+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+5+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+5+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value=230

[State -1, AI D4C LOVE TRAIN]
type=ChangeState
triggerall = !numhelper(10950) && !numhelper(340) && !numhelper(10960) && !var(20)
triggerall = life<=lifemax/2 && power >= 3000 && ailevel > 4 && roundstate = 2 && numenemy && alive
triggerall = (!inguarddist && enemynear(var(59)),movetype != A) && statetype != A
trigger1 = ctrl || StateNo = 21 || stateno = 501
trigger1 = p2bodydist x >= 100+(enemynear(var(59)), vel x * 15) || enemynear(var(59)),statetype = L && enemynear(var(59)),time < 2
trigger1 = random < ((125+77*(life<lifemax/2)+99*(life<lifemax/3)+128*(enemynear(var(59)),life>life)+75*(p2bodydist x > 200)+(roundno*3)+(matchno*5)+300*(enemynear(var(59)),movetype = I && enemynear(var(59)), vel x = 0.0)) *(AIlevel ** 2 / 64.0))
value = 10800+var(30)

[State -1, AI B]
type=ChangeState
triggerall = numhelper(341)=0 && numhelper(340)=0 &&cond(numhelper(340),helper(340),stateno!=345,1) &&cond(numhelper(340),helper(340),stateno!=161,1)
TriggerALL = cond(var(52),(EnemyNear(var(59)),stateno != var(52)),1) && (EnemyNear(var(59)),stateno != [7255,7256])
triggerall = ailevel && roundstate = 2 && numenemy && alive ;&& (EnemyNear(var(59)),stateno != [1535,1536])&& (EnemyNear(var(59)),stateno != 15003) && (EnemyNear(var(59)),stateno != 1115003)
triggerall = !var(46) && (var(45) < 15) && statetype != A
triggerall = (ctrl || stateno = 21 || stateno = 501 || stateno = 101) && (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -8),(EnemyNear(var(59)),statetype != L))
triggerall = p2bodydist x = [-5,89+enemynear(var(59)),vel x]
triggerall = p2bodydist y = [-46-(EnemyNear(var(59)), movetype = H)*floor(9*(EnemyNear(var(59)),Vel Y)+(9*(9+1)/2)*fvar(20)),0-(EnemyNear(var(59)), movetype = H)*floor(9*(EnemyNear(var(59)),Vel Y)+(9*(9+1)/2)*fvar(20))]
trigger1 = !inguarddist ;|| numhelper(10950)
trigger1 = random < ((80+40*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+180*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+9+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+9+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+9+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+9+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+9+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+9+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+9+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+9+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+9+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+9+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+9+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+9+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+9+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+9+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value=300

[State -1, AI Jump Over] 
type = ChangeState
value = 40
triggerall = ailevel > 3 && roundstate = 2 && (ctrl || stateno = 21 || stateno = 501)
triggerall = stateno != 40 && statetype != A && !numhelper(10950) && inguarddist && (EnemyNear(var(59)),stateno != [7255,7256])
trigger1 = PlayerIDExist(helper(33333333),var(3)) && var(53) := 1 && frontedgebodydist > 80
trigger1 = PlayerID(helper(33333333),var(3)), pos y > -60
trigger1 = PlayerID(helper(33333333),var(3)), vel x != 0.0 && facing != enemynear(var(59)), facing
trigger1 = ceil(((PlayerID(helper(33333333),var(3)), pos x - pos x)* facing) / PlayerID(helper(33333333),var(3)), vel x ) = floor(abs(const(velocity.jump.y)) / const(movement.yaccel))
trigger1 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 1, 0), 0)
trigger1 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger1 = Random < ((400) * (AIlevel ** 2 / 64.0))

[State -1, AI C]
type=ChangeState
triggerall=numhelper(341)=0 &&numhelper(340)=0 && (EnemyNear(var(59)),stateno != [7255,7256])
triggerall = ailevel && roundstate = 2 && numenemy && alive && power >= 300
triggerall = !var(46) && (var(45) < 15) && statetype != A && frontedgebodydist > 7 && (EnemyNear(var(59)),Vel x >=0.0 || EnemyNear(var(59)),backedgebodydist < 11)
triggerall = (ctrl || stateno = 21|| stateno = 101)
triggerall = p2bodydist x = [-5,56]
triggerall = p2bodydist y = [-80-(EnemyNear(var(59)), movetype = H)*floor(13*(EnemyNear(var(59)),Vel Y)+(13*(13+1)/2)*fvar(20)),0-(EnemyNear(var(59)), movetype = H)*floor(13*(EnemyNear(var(59)),Vel Y)+(13*(13+1)/2)*fvar(20))]
trigger1 = !inguarddist ;|| numhelper(10950)
trigger1 = random < ((30+50*(EnemyNear(var(59)),statetype = L&&EnemyNear(var(59)),time < 2)+25*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+35*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+13+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+13+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+13+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+13+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+13+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+13+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+13+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+13+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+13+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+13+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+13+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+13+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+13+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+13+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = PlayerIdExist(helper(33333333),var(3)) && !numhelper(10950)
trigger16 = PlayerID(helper(33333333),var(3)), pos y > -60 || PlayerID(helper(33333333),var(3)), vel y > 0.0
trigger16 = PlayerID(helper(33333333),var(3)), vel x != 0.0
trigger16 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) = [13,49]
trigger16 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 2, 0), 0)
trigger16 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger16 = random < ((230+256*(PlayerIdExist(helper(33333333),var(3))>=3)+67*(ailevel >= 7 && enemynear(var(59)),ctrl = 0)+100*(life<=lifemax/2)+(roundno*5)+(matchno*6))*(AIlevel ** 2 / 64.0))
trigger16 = ailevel > 4 && facing != enemynear(var(59)),facing && (ctrl || stateno = 21)
value=400

[State -1, AI Down-C]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && alive && power>=150 && (EnemyNear(var(59)),stateno != [7255,7256])
triggerall = !var(46) && (var(45) < 15) && statetype != A && !numhelper(430)
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -(13+floor((p2bodydist x / 25)))),(EnemyNear(var(59)),statetype != L))
triggerall = (ctrl || stateno = 21 || stateno = 501)
triggerall = p2bodydist x = [60-25*(EnemyNear(var(59)), movetype = H),310+((floor((enemynear(var(59)),vel x)*(13))))]
triggerall = p2bodydist y = [-48-(EnemyNear(var(59)), movetype = H)*floor((13+floor((p2bodydist x / 25)))*(EnemyNear(var(59)),Vel Y)+((13+floor((p2bodydist x / 25)))*((13+floor((p2bodydist x / 25)))+1)/2)*fvar(20)),(0-20*(EnemyNear(var(59)),statetype = A&&EnemyNear(var(59)), movetype = H))-(EnemyNear(var(59)), movetype = H)*floor((13+floor((p2bodydist x / 25)))*( EnemyNear(var(59)),Vel Y)+((13+floor((p2bodydist x / 25)))*((13+floor((p2bodydist x / 25)))+1)/2)*fvar(20))]
triggerall = enemynear(var(59)), const(size.height) >= 48 || enemynear(var(59)), pos y < -10
trigger1 = !inguarddist;|| numhelper(10950)
trigger1 = random < ((25+325*(prevstateno = 1100 && time < 2)+10*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+206*(p2bodydist x > 120 && enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = PlayerIdExist(helper(33333333),var(3)) && !numhelper(10950)
trigger2 = PlayerID(helper(33333333),var(3)), pos y > -60 || PlayerID(helper(33333333),var(3)), vel y > 0.0
trigger2 = PlayerID(helper(33333333),var(3)), vel x != 0
trigger2 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) >=13
trigger2 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 3, 0), 0)
trigger2 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger2 = random < ((300+64*(ailevel >= 7 && enemynear(var(59)),ctrl = 0)+100*(life<=lifemax/2)+(roundno*5)+(matchno*5))*(AIlevel ** 2 / 64.0))
trigger2 = ailevel > 4 && facing != enemynear(var(59)),facing && (ctrl || stateno = 21)
value = 410

[State -1, AI Flag Evade]
type=ChangeState
triggerall = !numhelper(387) && power >=200 && inguarddist
triggerall = ailevel > 1 && !numhelper(10950) && roundstate = 2 && numenemy && alive && statetype != A && cond(var(52),(EnemyNear(var(59)),stateno != var(52)),1)
triggerall = (EnemyNear(var(59)),stateno != [5200,5210])&&(EnemyNear(var(59)),statetype != L)
triggerall = (ctrl || stateno = 21 || stateno = 501) && EnemyNear(var(59)),movetype != H
triggerall = (p2bodydist x > 139)
trigger1 = random < ((1+256*(EnemyNear(var(59)),hitdefattr = SCA,HA,HP,AT)+(roundno*2)+(matchno*2))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+1+26< helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+1+26< helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+1+26< helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+1+26< helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+1+26< helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+1+26< helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+1+26< helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+1+26< helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+1+26< helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+1+26< helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+1+26< helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+1+26< helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+1+26< helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+1+26< helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = PlayerIdExist(helper(33333333),var(3)) && !numhelper(10950) && p2bodydist x > 150
trigger16 = PlayerID(helper(33333333),var(3)), pos y > -60 || PlayerID(helper(33333333),var(3)), vel y > 0.0
trigger16 = PlayerID(helper(33333333),var(3)), vel x != 0
trigger16 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) >27
trigger16 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 4, 0), 0)
trigger16 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger16 = random < ((270+90*(ailevel >= 7 && enemynear(var(59)),ctrl = 0)+125*(life<=lifemax/2)+(roundno*5)+(matchno*5))*(AIlevel ** 2 / 64.0))
trigger16 = ailevel > 3 && facing != enemynear(var(59)),facing && (ctrl || stateno = 21)
value=240

[State -1, AI Air Flag Clone]
type=ChangeState
triggerall = !numhelper(385) && power >= 200 && pos y < -20 && (EnemyNear(var(59)),stateno != [7255,7256])
TriggerALL = cond(var(52),(EnemyNear(var(59)),stateno != var(52)),1)
triggerall = ailevel && roundstate = 2 && numenemy && alive ;&& (EnemyNear(var(59)),stateno != [1535,1536])&& (EnemyNear(var(59)),stateno != 15003) && (EnemyNear(var(59)),stateno != 1115003)
triggerall = !var(46) && (var(45) < 15) && statetype = A
triggerall = (ctrl || stateno = 21 || stateno = 501) && (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -25),(EnemyNear(var(59)),statetype != L))
trigger1 = (p2dist y < 120&&p2bodydist x = [90,270])&&(p2bodydist x/p2bodydist y = [2.7,4.45])
trigger1 = random < ((170+(roundno*4)+(matchno*4)+(var(45)*11)+95*(enemynear(var(59)),statetype != A)+25*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger1 = !inguarddist ;|| numhelper(10950)
value=380

[State -1, AI A Air]
type=ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && !var(46) && (var(45) < 15) && pos y < -39 && !inguarddist
triggerall = statetype = A && (enemynear(var(59)),statetype != L) && alive && (EnemyNear(var(59)),stateno != [7255,7256])
triggerall = (enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && ctrl
trigger1 = p2bodydist x = [-6+(vel x * 8.0),28+(vel x * 8.0)]
trigger1 = p2bodydist y = [(-43-floor(8*(enemynear(var(59)),Vel Y)+(8*(8+1)/2)*fvar(20)))+vel y * 8.0,(45-floor(8*(enemynear(var(59)),Vel Y)+(8*(8+1)/2)*fvar(20)))+vel y * 8.0]
trigger1 = random < ((315+50*(sysvar(0)!=0)+(roundno*3)+(matchno*3)+(var(45)*3)+110*(enemynear(var(59)),statetype = A)+135*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
value=600

[State -1, AI B Air]
type=ChangeState
triggerall = !numhelper(341) && !numhelper(340) && (EnemyNear(var(59)),stateno != [7255,7256])
triggerall = ailevel && roundstate = 2 && numenemy && !var(46) && (var(45) < 15) && pos y < -20 && (!inguarddist)
triggerall = statetype = A && (enemynear(var(59)),statetype !=L) && alive
triggerall = (enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && ctrl
triggerall = p2bodydist x = [27,72]
triggerall = p2bodydist y = [-40-floor(9*(enemynear(var(59)),Vel Y)+(9*(9+1)/2)*fvar(20)),45-floor(9*(enemynear(var(59)),Vel Y)+(9*(9+1)/2)*fvar(20))]
trigger1 = random < ((199+59*(sysvar(0)=0)+(roundno*4)+(matchno*3)+(var(45)*3)+110*(enemynear(var(59)),statetype = A)+135*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
value=610

[State -1, AI C Air]
type=ChangeState
triggerall = !numhelper(341) && !numhelper(340) && (EnemyNear(var(59)),stateno != [7255,7256])
triggerall = ailevel && roundstate = 2 && numenemy && !var(46) && (var(45) < 15) && pos y < -20 && (!inguarddist)
triggerall = statetype = A && (enemynear(var(59)),statetype !=L) && alive
triggerall = (enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && ctrl
triggerall = p2bodydist x = [8,65]
triggerall = p2bodydist y = [-46-floor(8*(enemynear(var(59)),Vel Y)+(8*(8+1)/2)*fvar(20)),50-floor(8*(enemynear(var(59)),Vel Y)+(8*(8+1)/2)*fvar(20))]
trigger1 = random < ((150+50*(sysvar(0)=0)+(roundno*3)+(matchno*3)+(var(45)*3)+110*(enemynear(var(59)),statetype = A)+135*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
value=611

[State -1, AI U L T]
type=ChangeState
triggerall = !numhelper(1180) && power >= 3000 && EnemyNear(var(59)),life > 120
TriggerALL = cond(var(52),(EnemyNear(var(59)),stateno != var(52)),1) && (EnemyNear(var(59)),stateno != [7255,7256])
triggerall = ailevel && roundstate = 2 && numenemy && alive
triggerall = !var(46) && (var(45) < 12) && statetype != A
triggerall = (ctrl || stateno = 21 || stateno = 501) && (EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -16),(EnemyNear(var(59)),statetype != L))
triggerall = p2bodydist x = [-5,88+enemynear(var(59)),vel x]
triggerall = p2bodydist y = [-61-(EnemyNear(var(59)), movetype = H)*floor(17*(EnemyNear(var(59)),Vel Y)+(17*(17+1)/2)*fvar(20)),0-(EnemyNear(var(59)), movetype = H)*floor(17*(EnemyNear(var(59)),Vel Y)+(17*(17+1)/2)*fvar(20))]
trigger1 = !inguarddist ;|| numhelper(10950)
trigger1 = random < ((60+99*(EnemyNear(var(59)),stateno = 5120)+25*(life<lifemax/2)+39*(life<lifemax/3)+359*(var(45)=11)+64*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+502*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+18 < helper(161616),var(8)
trigger2 = random < ((518+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+18 < helper(161616),var(9)
trigger3 = random < ((510+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+18 < helper(161616),var(10)
trigger4 = random < ((535+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+18 < helper(161616),var(11)
trigger5 = random < ((520+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+18 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+18 < helper(161616),var(13)
trigger7 = random < ((520+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+18 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+18 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+18 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+18 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+18 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+18 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+18 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+18 < helper(161616),var(28)
trigger15 = random < ((520+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value=3000

[State -1, AI MINNA WATASHI DA!]
type=ChangeState
triggerall = !numhelper(340) && !numhelper(341)
triggerall = cond(numhelper(340),helper(340),stateno!=345,1)
triggerall = cond(numhelper(340),helper(340),stateno!=161,1)
triggerall = ailevel > 3 && roundstate = 2 && numenemy && alive && power >= 2000 && statetype != A
triggerall = (EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -1),(EnemyNear(var(59)),statetype != L))
triggerall = (ctrl || stateno = 21 || stateno = 501) && EnemyNear(var(59)),movetype != H && (inguarddist)
triggerall = (!numhelper(10910) || enemynear(var(59)),name = "Johnny Joestar") && p2bodydist y = [-50,5]
trigger1 = random < ((10+266*(inguarddist)+25*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*3))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = PlayerIdExist(helper(33333333),var(3)) && p2bodydist x > 50
trigger16 = PlayerID(helper(33333333),var(3)), pos y > -60 || PlayerID(helper(33333333),var(3)), vel y > 0.0
trigger16 = PlayerID(helper(33333333),var(3)), vel x != 0.0
trigger16 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) = [0,2]
trigger16 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 5, 0), 0)
trigger16 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger16 = random < ((400-320*(numhelper(10950)&&enemynear(var(59)),name != "Johnny Joestar")+90*(ailevel >= 7)+200*(life<=lifemax/2)+(roundno*5)+(matchno*5))*(AIlevel ** 2 / 64.0))
trigger16 = ailevel > 5 && facing != enemynear(var(59)),facing && (ctrl || stateno = 21)
value=1500

[State -1, AI Walk]
Type = ChangeState
triggerall = AIlevel && alive && (!inguarddist || numhelper(10950))
triggerall = NumEnemy && Anim != 5 && StateType != A
triggerall = Roundstate = 2
triggerall = StateNo != 40
trigger1 = Ctrl || StateNo = 20
trigger1 = P2Bodydist x > 21
trigger1 = Random < ((75+50*(numhelper(10950)>0)+900*(StateNo = 20 || StateNo = 40)+200*((enemynear(var(59)), statetype = A && !var(46) && (var(45) < 15) && enemynear(var(59)),movetype = H))) * (AIlevel ** 2 / 64.0))
trigger1 = var(17) := -1
trigger2 = Ctrl && StateType != A
trigger2 = P2Bodydist x < 100 && P2StateType != A && P2StateNo = 5120 && random < 55
trigger2 = var(17) := -3
trigger3 = StateNo = 20
value = 21

[State -1, AI "MUDA, MUDA, MUDA!", but Valentine]
type=ChangeState
Triggerall = power >= 1500 && frontedgebodydist > 20 && (EnemyNear(var(59)),stateno != [7255,7256])
TriggerALL = cond(var(52),(EnemyNear(var(59)),stateno != var(52)),1)
triggerall = ailevel && roundstate = 2 && numenemy && alive
triggerall = !var(46) && (var(45) < 14) && statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& (EnemyNear(var(59)),statetype != L)
triggerall = !(ctrl || stateno = 21 || stateno = 501)&&numhelper(340)||p2bodydist x = [-5,63+enemynear(var(59)),vel x]
triggerall = !(ctrl || stateno = 21 || stateno = 501)&&numhelper(340)||p2bodydist y = [-62-(EnemyNear(var(59)), movetype = H)*floor(9*(EnemyNear(var(59)),Vel Y)+(9*(9+1)/2)*fvar(20)),0-(EnemyNear(var(59)), movetype = H)*floor(9*(EnemyNear(var(59)),Vel Y)+(9*(9+1)/2)*fvar(20))]
trigger1 = (ctrl || stateno = 21 || stateno = 501) && (!inguarddist)&& numhelper(340)=0 && numhelper(341)=0
trigger1 = random < ((10+(roundno*3)+312*(var(45)=13)+(matchno*2)+200*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+10 < helper(161616),var(8)&& numhelper(340)=0 && numhelper(341)=0
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+10 < helper(161616),var(9)&& numhelper(340)=0 && numhelper(341)=0
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+10 < helper(161616),var(10)&& numhelper(340)=0 && numhelper(341)=0
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+10 < helper(161616),var(11)&& numhelper(340)=0 && numhelper(341)=0
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+10 < helper(161616),var(12)&& numhelper(340)=0 && numhelper(341)=0
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+10 < helper(161616),var(13)&& numhelper(340)=0 && numhelper(341)=0
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+10 < helper(161616),var(14)&& numhelper(340)=0 && numhelper(341)=0
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+10 < helper(161616),var(22)&& numhelper(340)=0 && numhelper(341)=0
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+10 < helper(161616),var(23)&& numhelper(340)=0 && numhelper(341)=0
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+10 < helper(161616),var(24)&& numhelper(340)=0 && numhelper(341)=0
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+10 < helper(161616),var(25)&& numhelper(340)=0 && numhelper(341)=0
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+10 < helper(161616),var(26)&& numhelper(340)=0 && numhelper(341)=0
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+10 < helper(161616),var(27)&& numhelper(340)=0 && numhelper(341)=0
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+10 < helper(161616),var(28)&& numhelper(340)=0 && numhelper(341)=0
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = numhelper(340) && (stateno = 300||stateno = 400)
trigger16 = (helper(340),prevstateno != 404 && helper(340),stateno = 405 && ailevel > 4 &&helper(340),time >=37 && (var(29)= [501,800])||helper(340),stateno = 370 &&(ailevel < 8||var(45)=13)||helper(340),stateno = 360 && (ailevel>4&&ailevel < 7||var(45)=13)||helper(340),stateno = 350 && (ailevel < 5||var(45)=13)) && helper(340),movehit = [1,4]
trigger16 = random < ((290+300*(helper(340),prevstateno != 404 &&helper(340),stateno = 405)+333*(var(45)=13)+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+(var(45)*7))*(AIlevel ** 2 / 64.0))
trigger16 = helper(340),stateno!=345 && helper(340),stateno!=375
trigger17 = (stateno = 200 || stateno = 210 || stateno = 220) && (movehit = [1,4]) && cond(ailevel > 6, random < 15,1)
trigger17 = random < ((150+(roundno*1)+(matchno*2)+200*(ailevel < 7)+28*(life<lifemax/2)+(var(45)*4))*(AIlevel ** 2 / 64.0))
value=1400

[State -1, AI Omae Wa Jamashiteiru]
type=ChangeState
triggerall = power >= 1000 && frontedgebodydist > 40 && (EnemyNear(var(59)),stateno != [7255,7256])
TriggerALL = cond(var(52),(EnemyNear(var(59)),stateno != var(52)),1) && !numhelper(1180)
triggerall = ailevel && roundstate = 2 && numenemy && alive ;&& (EnemyNear(var(59)),stateno != [1535,1536])&& (EnemyNear(var(59)),stateno != 15003) && (EnemyNear(var(59)),stateno != 1115003)
triggerall = !var(46) && (var(45) < 14) && statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& (EnemyNear(var(59)),statetype != L)
triggerall = !(ctrl || stateno = 21 || stateno = 501)&&numhelper(340)||p2bodydist x = [-5,86+enemynear(var(59)),vel x]
triggerall = !(ctrl || stateno = 21 || stateno = 501)&&numhelper(340)||p2bodydist y = [-58-(EnemyNear(var(59)), movetype = H)*floor(1*(EnemyNear(var(59)),Vel Y)+(1*(1+1)/2)*fvar(20)),0-(EnemyNear(var(59)), movetype = H)*floor(1*(EnemyNear(var(59)),Vel Y)+(1*(1+1)/2)*fvar(20))]
trigger1 = (ctrl || stateno = 21 || stateno = 501) && (!inguarddist)&& numhelper(340)=0 && numhelper(341)=0
trigger1 = random < ((3+(roundno*2)+200*(var(45)=13)+(matchno*2)+40*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+1 < helper(161616),var(8)&& numhelper(340)=0 && numhelper(341)=0
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+1 < helper(161616),var(9)&& numhelper(340)=0 && numhelper(341)=0
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+1 < helper(161616),var(10)&& numhelper(340)=0 && numhelper(341)=0
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+1 < helper(161616),var(11)&& numhelper(340)=0 && numhelper(341)=0
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+1 < helper(161616),var(12)&& numhelper(340)=0 && numhelper(341)=0
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+1 < helper(161616),var(13)&& numhelper(340)=0 && numhelper(341)=0
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+1 < helper(161616),var(14)&& numhelper(340)=0 && numhelper(341)=0
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+1 < helper(161616),var(22)&& numhelper(340)=0 && numhelper(341)=0
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+1 < helper(161616),var(23)&& numhelper(340)=0 && numhelper(341)=0
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+1 < helper(161616),var(24)&& numhelper(340)=0 && numhelper(341)=0
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+1 < helper(161616),var(25)&& numhelper(340)=0 && numhelper(341)=0
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+1 < helper(161616),var(26)&& numhelper(340)=0 && numhelper(341)=0
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+1 < helper(161616),var(27)&& numhelper(340)=0 && numhelper(341)=0
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+1 < helper(161616),var(28)&& numhelper(340)=0 && numhelper(341)=0
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = numhelper(340) && (stateno = 300||stateno = 400)
trigger16 = (helper(340),prevstateno != 404 && helper(340),stateno = 405 && ailevel > 4 &&helper(340),time >=37&& (var(29)= [101,300])||helper(340),stateno = 370 && (ailevel < 8||var(45)=13)||helper(340),stateno = 360 && (ailevel>4&&ailevel < 7||var(45)=13)||helper(340),stateno = 350 && (ailevel < 5||var(45)=13)) && helper(340),movehit = [1,4]
trigger16 = random < ((125+255*(helper(340),prevstateno != 404 &&helper(340),stateno = 405)+249*(var(45)=13)+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+(var(45)*7))*(AIlevel ** 2 / 64.0))
trigger16 = helper(340),stateno!=345 && helper(340),stateno!=375 && helper(340), p2dist x > 0
trigger17 = (stateno = 200 || stateno = 210 || stateno = 220) && (movehit = [1,4]) && cond(ailevel > 6, random < 20,1)
trigger17 = random < ((109+(roundno*1)+(matchno*2)+184*(ailevel < 7)+25*(life<lifemax/2)+(var(45)*3))*(AIlevel ** 2 / 64.0))
value=1000

[State -1, AI Asandeyaru! DOJIAAAAAAN!]
type=ChangeState
triggerall = !numhelper(1180) && !numhelper(1205)
triggerall = power >= 1000 && frontedgebodydist > 5 && (EnemyNear(var(59)),stateno != [7255,7256])
TriggerALL = cond(var(52),(EnemyNear(var(59)),stateno != var(52)),1)
triggerall = ailevel && roundstate = 2 && numenemy && alive
triggerall = !var(46) && (var(45) < 14) && statetype != A && (EnemyNear(var(59)),stateno != [5200,5210])
trigger1 = p2bodydist x = [-5,106+enemynear(var(59)),vel x]
trigger1 = p2bodydist y = [-120-(EnemyNear(var(59)), movetype = H)*floor(15*(EnemyNear(var(59)),Vel Y)+(15*(15+1)/2)*fvar(20)),0-(EnemyNear(var(59)), movetype = H)*floor(15*(EnemyNear(var(59)),Vel Y)+(15*(15+1)/2)*fvar(20))]
trigger1 = (EnemyNear(var(59)),stateno!=[120,155])&&(ctrl || stateno = 21 || stateno = 501) && (!inguarddist)&& numhelper(340)=0 && numhelper(341)=0
trigger1 = random < ((4+26*(facing=enemynear(var(59)),facing)+10*(enemynear(var(59)),backedgebodydist < 10)+(roundno*2)+240*(var(45)=13)+(matchno*2)+70*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = numhelper(340) && (stateno = 300||stateno = 400)
trigger2 = (helper(340),prevstateno != 404 && helper(340),stateno = 405 && ailevel > 4 &&helper(340),time >=37&& (!helper(340),movehit||var(29)= [801,1000])||helper(340),stateno = 370 && (ailevel < 8||var(45)=13)||helper(340),stateno = 360 && (ailevel>4&&ailevel < 7||var(45)=13)||helper(340),stateno = 350 && (ailevel < 5||var(45)=13)) && helper(340),movecontact = [1,4]
trigger2 = random < ((169+30*(facing=enemynear(var(59)),facing)+59*(enemynear(var(59)),backedgebodydist < 10)+269*(helper(340),prevstateno != 404 &&helper(340),stateno = 405)+266*(var(45)=13)+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+(var(45)*7))*(AIlevel ** 2 / 64.0))
trigger2 = helper(340),stateno!=345 && helper(340),stateno!=375
trigger3 = (stateno = 200 || stateno = 210 || stateno = 220) && (movehit = [1,4]) && cond(ailevel > 6, random < 20,1)
trigger3 = random < ((120+30*(facing=enemynear(var(59)),facing)+25*(enemynear(var(59)),backedgebodydist < 10)+(roundno*1)+(matchno*2)+184*(ailevel < 7)+25*(life<lifemax/2)+(var(45)*3))*(AIlevel ** 2 / 64.0))
value=1200

[State -1, AI Tsuretekita]
type=ChangeState
triggerall = !numhelper(1180)
triggerall = power >= 1000 && enemynear(var(59)),backedgebodydist > 10 && (EnemyNear(var(59)),stateno != [7255,7256])
TriggerALL = cond(var(52),(EnemyNear(var(59)),stateno != var(52)),1)
triggerall = ailevel && roundstate = 2 && numenemy && alive ;&& (EnemyNear(var(59)),stateno != [1535,1536])&& (EnemyNear(var(59)),stateno != 15003) && (EnemyNear(var(59)),stateno != 1115003)
triggerall = !var(46) && (var(45) < 14) && statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& (EnemyNear(var(59)),statetype != L)
triggerall = p2bodydist y = [-90-(EnemyNear(var(59)), movetype = H)*floor(45*(EnemyNear(var(59)),Vel Y)+(45*(45+1)/2)*fvar(20)),0-(EnemyNear(var(59)), movetype = H)*floor(45*(EnemyNear(var(59)),Vel Y)+(45*(45+1)/2)*fvar(20))]
trigger1 = p2bodydist x >= 0+100*(!inguarddist||enemynear(var(59)),ctrl)
trigger1 = (ctrl || stateno = 21 || stateno = 501) && numhelper(340)=0 && numhelper(341)=0
trigger1 = random < ((4+250*(inguarddist)+15*(life<lifemax/2)+50*(life<lifemax/3)+35*(enemynear(var(59)),life>life)+(roundno*1)+212*(var(45)=13)+(matchno*1)+107*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+1 < helper(161616),var(8)&& numhelper(340)=0 && numhelper(341)=0
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+1 < helper(161616),var(9)&& numhelper(340)=0 && numhelper(341)=0
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+1 < helper(161616),var(10)&& numhelper(340)=0 && numhelper(341)=0
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+1 < helper(161616),var(11)&& numhelper(340)=0 && numhelper(341)=0
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+1 < helper(161616),var(12)&& numhelper(340)=0 && numhelper(341)=0
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+1 < helper(161616),var(13)&& numhelper(340)=0 && numhelper(341)=0
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+1 < helper(161616),var(14)&& numhelper(340)=0 && numhelper(341)=0
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+1 < helper(161616),var(22)&& numhelper(340)=0 && numhelper(341)=0
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+1 < helper(161616),var(23)&& numhelper(340)=0 && numhelper(341)=0
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+1 < helper(161616),var(24)&& numhelper(340)=0 && numhelper(341)=0
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+1 < helper(161616),var(25)&& numhelper(340)=0 && numhelper(341)=0
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+1 < helper(161616),var(26)&& numhelper(340)=0 && numhelper(341)=0
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+1 < helper(161616),var(27)&& numhelper(340)=0 && numhelper(341)=0
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = (ctrl || stateno = 21 || stateno = 501) && helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+1 < helper(161616),var(28)&& numhelper(340)=0 && numhelper(341)=0
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = numhelper(340) && (stateno = 300||stateno = 400)
trigger16 = (helper(340),prevstateno != 404 && helper(340),stateno = 405 && ailevel > 4 &&helper(340),time >=30 && helper(340),time <41&& (var(29)= [0,100])||helper(340),stateno = 370 && ailevel < 7||helper(340),stateno = 360 && (ailevel < 7)||helper(340),stateno = 350 && (ailevel < 5)) && helper(340),movehit = [1,4]
trigger16 = random < ((125+250*(helper(340),prevstateno != 404 &&helper(340),stateno = 405)+240*(var(45)=13)+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+(var(45)*7))*(AIlevel ** 2 / 64.0))
trigger16 = helper(340),stateno!=345 && helper(340),stateno!=375
trigger17 = (stateno = 200 || stateno = 210 || stateno = 220) && (movehit = [1,4]) && cond(ailevel > 6, random < 10,1)
trigger17 = random < ((128+(roundno*1)+(matchno*2)+184*(ailevel < 7)+25*(life<lifemax/2)+(var(45)*3))*(AIlevel ** 2 / 64.0))
trigger18 = PlayerIdExist(helper(33333333),var(3)) && !numhelper(10950)
trigger18 = PlayerID(helper(33333333),var(3)), pos y > -60 || PlayerID(helper(33333333),var(3)), vel y > 0.0
trigger18 = PlayerID(helper(33333333),var(3)), vel x != 0
trigger18 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) >=5
trigger18 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 6, 0), 0)
trigger18 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger18 = random < ((278+55*(ailevel >= 7 && enemynear(var(59)),ctrl = 0)+125*(life<=lifemax/2)+(roundno*5)+(matchno*5))*(AIlevel ** 2 / 64.0))
trigger18 = ailevel > 3 && facing != enemynear(var(59)),facing && (ctrl || stateno = 21)
value=1300

[State -1, AI Run back]
type = ChangeState
triggerall = stateno != 100
triggerall = stateno != 110 ;&& var(6) :=2
triggerall = ailevel && (stateno != [120,155])&& statetype !=A && roundstate = 2 && numenemy && alive && (ctrl || stateno = 501 || StateNo = 21) && !(p2bodydist x < 200 && statetype != A && enemynear(var(59)),movetype = A && (enemynear(var(59)), pos y < -60))
trigger1 = enemynear(var(59)),movetype = A &&!numhelper(10950) && facing != enemynear(var(59)), facing && backedgebodydist > 65 && p2bodydist x = [50,150]
trigger1 = random < ((150+(roundno*4)+(matchno*2)+512*(enemynear(var(59)),movetype = A &&!numhelper(10950))+500*(enemynear(var(59)),hitdefattr = SCA,AT &&!numhelper(10950)))*(AIlevel ** 2 / 64.0))
trigger2 = (enemynear(var(59)), backedgebodydist < 10 || frontedgebodydist < 30) && p2bodydist x < 100 && enemynear(var(59)),statetype = L && enemynear(var(59)), time < 5 && enemynear(var(59)), stateno = [5110,5120]
trigger2 = random < ((40+(roundno*2)+(matchno*2)+25*(enemynear(var(59)),life < life))*(AIlevel ** 2 / 64.0))
value = 110

[State -1, AI Dash Forward]
type = ChangeState
triggerall = stateno != 110 && stateno != 100 && statetype != A && (EnemyNear(var(59)),stateno != [7255,7256])
triggerall = ailevel && roundstate = 2 && numenemy && (ctrl || stateno = 501 || StateNo = 21) && frontedgebodydist > 100 && enemynear(var(59)),statetype != L
trigger1 = (p2bodydist x >= (130+(135*(enemynear(var(59)),ctrl)&&!numhelper(10950)||!numhelper(10950)&&enemynear(var(59)),movetype!=H))) && (!inguarddist && enemynear(var(59)),movetype != A||numhelper(10910) || facing = enemynear(var(59)),facing)
trigger1 = random < ((50+80*(numhelper(10950)>0 && p2bodydist x > 100)+80*(numhelper(10950)||enemynear(var(59)),ctrl = 0 && p2dist x < 190)+(roundno*4)+(matchno*2)+25*(p2bodydist x > 300)+9*(life<lifemax/2)+190*((enemynear(var(59)), statetype = A && !var(46) && (var(45) < 15) && p2bodydist x > 117 && enemynear(var(59)),movetype = H)))*(AILevel ** 2 / 64.0))
trigger2 = p2bodydist x < 200 && statetype != A && enemynear(var(59)),movetype = A && (enemynear(var(59)), pos y < -60)
trigger2 = random < ((321+(roundno*5)+(matchno*2)+55*(life<lifemax/2)+64*(life<lifemax/3))*(AILevel ** 2 / 64.0)) && facing != enemynear(var(59)),facing
value = 100

[State -1, AI Air Dash Forward]
type = ChangeState
triggerall = stateno != 100 && (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -1),(EnemyNear(var(59)),statetype != L))
triggerall = stateno != 110 && pos y < -30 ;&& var(6) :=1 
triggerall = ailevel && roundstate = 2 && numenemy && alive && (ctrl) && statetype = A && frontedgebodydist > 90 && enemynear(var(59)),backedgebodydist > 20 ;&& !(p2bodydist x < 200 && statetype != A && enemynear(var(59)),movetype = A && (enemynear(var(59)), pos y < -60))
trigger1 = (p2bodydist x = [-15,130]) && (p2dist y > 69) && facing != enemynear(var(59)), facing && inguarddist
trigger1 = random < ((200+285*(inguarddist)-167*(numhelper(10950))+(roundno*4)+(matchno*2))*(AIlevel ** 2 / 64.0))
trigger2 = (enemynear(var(59)),ctrl = 0 || enemynear(var(59)),movetype = H || numhelper(10950))&&(p2bodydist x = [90,160])&&!inguarddist && p2dist y = [-60,30]
trigger2 = random < ((240+220*(numhelper(10950))+(roundno*4)+(matchno*2))*(AIlevel ** 2 / 64.0))
value = 111

[State -1, AI Dash back]
type = ChangeState
triggerall = stateno != 100
triggerall = stateno != 110 ;&& var(6) :=2
triggerall = ailevel && roundstate = 2 && numenemy && alive && (ctrl) && statetype = A && backedgebodydist > 75 && !(p2bodydist x < 200 && statetype != A && enemynear(var(59)),movetype = A && (enemynear(var(59)), pos y < -60))
trigger1 = (p2bodydist x = [10,100]) && (enemynear(var(59)),hitdefattr = SCA,AT||inguarddist) &&!numhelper(10950)|| (p2dist y <-59) &&abs(p2bodydist x)<60 && facing = enemynear(var(59)), facing && inguarddist
trigger1 = random < ((150+200*(inguarddist&&!numhelper(10950))+399*(enemynear(var(59)),hitdefattr = SCA,AT &&!numhelper(10950))+(roundno*4)+(matchno*2))*(AIlevel ** 2 / 64.0))
value = 110

[State -1, AI Clones]
type = ChangeState
triggerall = numhelper(1180)<2 && power>=1000 && !inguarddist
triggerall = cond(numhelper(340),helper(340),stateno!=345,1)
triggerall = cond(numhelper(340),helper(340),stateno!=161,1)
TriggerALL = cond(var(52),(EnemyNear(var(59)),stateno != var(52)),1)
triggerall = ailevel > 2 && statetype != A && roundstate = 2 && numenemy && alive && (EnemyNear(var(59)),stateno != [7255,7256]);&& (EnemyNear(var(59)),stateno != 15003) && (EnemyNear(var(59)),stateno != 1115003)
triggerall = p2bodydist x > 100 && (enemynear(var(59)),ctrl = 0)&&!inguarddist||abs(p2bodydist x) < 150 && EnemyNear(var(59)),statetype = L && EnemyNear(var(59)),time < 3
trigger1 = (ctrl || stateno = 21 || stateno = 501)
trigger1 = random < ((10+15*(EnemyNear(var(59)),ctrl=0)-22*(life>EnemyNear(var(59)),life)-15*(ailevel <5)+15*(ailevel>=7)+35*(EnemyNear(var(59)),life - life > 200)+25*(life<lifemax/2)+40*(life<lifemax/3)+(roundno*5)+(matchno*4))*(AIlevel ** 2 / 64.0))
value=1100

[State -1, AI Down-B]
type=ChangeState
triggerall = numhelper(341)=0 && numhelper(340)=0 &&cond(numhelper(340),helper(340),stateno!=345,1) &&cond(numhelper(340),helper(340),stateno!=161,1)
TriggerALL = cond(var(52),(EnemyNear(var(59)),stateno != var(52)),1) && (EnemyNear(var(59)),stateno != [7255,7256])
triggerall = ailevel && roundstate = 2 && numenemy && alive ;&& (EnemyNear(var(59)),stateno != [1535,1536])&& (EnemyNear(var(59)),stateno != 15003) && (EnemyNear(var(59)),stateno != 1115003)
triggerall = !var(46) && (var(45) < 15) && statetype != A && power>=500 && frontedgebodydist > 50
triggerall = (ctrl || stateno = 21 || stateno = 501) && (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -9),(EnemyNear(var(59)),statetype != L))
triggerall = p2bodydist x = [-5+35*(EnemyNear(var(59)),statetype=A),70+enemynear(var(59)),vel x]
triggerall = p2bodydist y = [-75-(EnemyNear(var(59)), movetype = H)*floor(10*(EnemyNear(var(59)),Vel Y)+(10*(10+1)/2)*fvar(20)),0-(EnemyNear(var(59)), movetype = H)*floor(10*(EnemyNear(var(59)),Vel Y)+(10*(10+1)/2)*fvar(20))]
trigger1 = !inguarddist ;|| numhelper(10950)
trigger1 = random < ((25+15*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+25*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+9+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+9+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+9+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+9+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+9+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+9+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+9+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+9+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+9+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+9+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+9+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+9+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+9+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+9+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value=301

[State -1, AI Guard]
type = ChangeState
triggerall = !(enemynear(var(59)),hitdefattr = SCA,AT) && inguarddist && !numhelper(10950)
triggerall = ailevel > 1 && roundstate = 2 && numenemy && alive 
triggerall = (ctrl || StateNo = 21 || stateno = 501 || (Anim = 5120 && AnimTime >= -1)) && (stateno != [120, 155])
trigger1 = ((cond(((enemynear(var(59)),stateno = [200,999]) && enemynear(var(59)),movetype = A), 550, cond((enemynear(var(59)),stateno=[1000,3000]), 600, 700))+(roundno*5)+(matchno*4)+32*(life<lifemax<2)+55*(life<lifemax/3)+64*(life<lifemax/4)-250*(ailevel < 5)+55*(ailevel>6)+666*(prevstateno = [5120,5299])) * (AIlevel ** 2 / 64.0))
trigger1 = !(p2bodydist x < 200 && statetype != A && enemynear(var(59)),movetype = A && (enemynear(var(59)), pos y < -60))
value = 120

[State -1, AI Ground Flag Clone]
type=ChangeState
triggerall = !numhelper(385) && power >= 200 && (EnemyNear(var(59)),stateno != [7255,7256])
TriggerALL = cond(var(52),(EnemyNear(var(59)),stateno != var(52)),1)
triggerall = ailevel && roundstate = 2 && numenemy && alive ;&& (EnemyNear(var(59)),stateno != [1535,1536])&& (EnemyNear(var(59)),stateno != 15003) && (EnemyNear(var(59)),stateno != 1115003)
triggerall = !var(46) && (var(45) < 15) && statetype != A
triggerall = (ctrl || stateno = 21 || stateno = 501) && (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -25),(EnemyNear(var(59)),statetype != L))
triggerall = p2bodydist x = [90+enemynear(var(59)),vel x,134+enemynear(var(59)),vel x]
triggerall = p2bodydist y = [-70-(EnemyNear(var(59)), movetype = H)*floor(26*(EnemyNear(var(59)),Vel Y)+(26*(26+1)/2)*fvar(20)),0-(EnemyNear(var(59)), movetype = H)*floor(26*(EnemyNear(var(59)),Vel Y)+(26*(26+1)/2)*fvar(20))]
trigger1 = !inguarddist ;|| numhelper(10950)
trigger1 = random < ((22+27*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+55*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+1+26< helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+1+26< helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+1+26< helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+1+26< helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+1+26< helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+1+26< helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+1+26< helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+1+26< helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+1+26< helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+1+26< helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+1+26< helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+1+26< helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+1+26< helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+1+26< helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value=380

[State -1, AI Power Charge]
type = ChangeState
triggerall = !numhelper(341) && !numhelper(340)
triggerall = (!inguarddist && enemynear(var(59)),movetype != A||numhelper(10950)) && statetype != A
triggerall = power < const(data.power) && ailevel && roundstate = 2 && numenemy && alive
trigger1 = ctrl || StateNo = 21
trigger1 = p2bodydist x >= 100
trigger1 = random < ((cond(Power<(PowerMax/3.0),27,21)-25*(numhelper(10950)>0)+19*(p2bodydist x > 200)+(roundno*2)+(matchno*1)+180*(!numhelper(10950)&&enemynear(var(59)),movetype = I && enemynear(var(59)), vel x = 0.0)) *(AIlevel ** 2 / 64.0))
value = 500

[State -1, AI POSE ON HIM!]
type = ChangeState
triggerall = alive && !inguarddist && random < 200+325*(enemynear(var(59)),life < 100 && roundstate = 2) && frontedgebodydist > 89
triggerall = ailevel > 3 && (roundstate = 2||win) && (enemynear(var(59)),teammode = single || win)
Triggerall = statetype != A && prevstateno != 550 && !numhelper(341)
trigger1 = ctrl || stateno = 21
trigger1 = enemynear(var(59)),life < 100||var(45)>=15 && p2dist x > 150||(p2bodydist x >= (100)+(enemynear(var(59)), vel x * 12)||win) && ((enemynear(var(59)),stateno = 5101 && enemynear(var(59)),time < 4||enemynear(var(59)),stateno = 5150 && time < 5||enemynear(var(59)),statetype = L&&enemynear(var(59)), stateno < 5120 && enemynear(var(59)), time < 4))
trigger1 = random < ((80+80*(enemynear(var(59)),statetype = L)+150*(enemynear(var(59)),life < 100 && roundstate = 2)+75*(roundstate > 2)+77*(win)+120*(Life>enemynear(var(59)),life))*(AILevel ** 2 / 64.0))
value = 550