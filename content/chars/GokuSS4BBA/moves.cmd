
[Remap]
x=x
y=y
z=z
a=a
b=b
c=c
s=s

[command]
name = "grab"
command = a+b
time = 1

[command]
name = "risingdragon"
command = b+c
time = 1


[Command]
name="ALauncher"
Command=/$DF,a
time= 15

[Command]
name="BLauncher"
Command=/$DF,b
time= 15

[Command]
name="Super Jump"
Command=~D,U
time=10

[Command]
name="SUPER1"
Command=~D,DF,F,D,DF,F,a+b
time=30

[Command]
name="SUPER2"
Command=~D,DF,F,D,DF,F,b+c
time=30

[Command]
name="SUPER3"
Command=~D,DB,B,D,DB,B,a+b
time=30

[Command]
name="ULTIMATE"
Command=~D,DB,B,D,DB,B,b+c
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

[State -1,Correr Adelante]
type=ChangeState
triggerall=!var(5)
triggerall=stateno!=60
triggerall=stateno!=70
value=60
trigger1=Command="FF"
trigger1=ctrl

[State -1,Correr Atras]
type=ChangeState
triggerall=!var(5)
triggerall=stateno!=60
triggerall=stateno!=70
value=70
trigger1=Command="BB"
trigger1=ctrl

[State -1,Super Jump]
type=ChangeState
value=80
trigger1=Command="Super Jump"
trigger1=statetype=S
trigger1=ctrl

;Double Jump
[State -1, Double Jump]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
triggerall = var(5) = 0
value = 90
Triggerall = statetype = A
trigger1 = stateno != 80
trigger1 = command = "up"
trigger1 = ctrl

[State -1,Meteor Smash]
type=ChangeState
Triggerall=power>=3000
value=3000
triggerall=Command="SUPER1"
Triggerall=statetype!=A
trigger1=ctrl

[State -1,Super Explosion Wave]
type=ChangeState
Triggerall=power>=2500
value=2000
triggerall=Command="x" && command = "holddown"
Triggerall=statetype!=A
trigger1=ctrl
trigger2=stateno=380&&movecontact

[State -1,Meteor Smash]
type=ChangeState
Triggerall=power>=3000
value=3000
triggerall=Command="x"
Triggerall=statetype!=A
trigger1=ctrl

[State -1,GENKIDAMA]
type=ChangeState
Triggerall=power>=4000
value=3200
triggerall=Command="SUPER2"
Triggerall=statetype!=A
trigger1=ctrl

[State -1,Super Explosion Wave]
type=ChangeState
Triggerall=power>=2500
value=2000
triggerall=Command="SUPER3"
Triggerall=statetype!=A
trigger1=ctrl
trigger2=stateno=380&&movecontact

[State -1,GENKIDAMA]
type=ChangeState
Triggerall=power>=4000
value=3200
triggerall=Command="y"
Triggerall=statetype!=A
trigger1=ctrl

[State -1,SUPER SAIYAN 5]
type=ChangeState
Triggerall = power = 4000
triggerall = enemynear,life < (Enemy,Lifemax)/3.5
triggerall = teammode != simul && enemy,teammode != simul
value=4000
triggerall=Command="ULTIMATE"
Triggerall=statetype!=A
trigger1=ctrl
trigger2=stateno=200&&movecontact
trigger3=stateno=210&&movecontact
trigger4=stateno=220&&movecontact
trigger5=stateno=230&&movecontact
trigger6=stateno=300&&movecontact
trigger7=stateno=310&&movecontact
trigger8=stateno=320&&movecontact
trigger9=stateno=321&&movecontact
trigger10=stateno=1000&&movecontact
trigger11=stateno=1100&&movecontact

[State -1,SUPER SAIYAN 5]
type=ChangeState
Triggerall = power = 4000
triggerall = teammode != simul && enemy,teammode != simul
value=4000
triggerall=Command="z"
Triggerall=statetype!=A
trigger1=ctrl
trigger2=stateno=200&&movecontact
trigger3=stateno=210&&movecontact
trigger4=stateno=220&&movecontact
trigger5=stateno=230&&movecontact
trigger6=stateno=300&&movecontact
trigger7=stateno=310&&movecontact
trigger8=stateno=320&&movecontact
trigger9=stateno=321&&movecontact
trigger10=stateno=1000&&movecontact
trigger11=stateno=1100&&movecontact


[State -1,Meteor Crash Combo]
type=ChangeState
triggerall = var(35) = 0
Triggerall=power>=500
value=1000
Triggerall=statetype=A
triggerall=Command="SPECIAL 1"
trigger1=ctrl
trigger2=stateno=600&&movecontact
trigger3=stateno=605&&movecontact
trigger4=stateno=610&&movecontact
trigger5=stateno=615&&movecontact
trigger6=stateno=606&&movecontact

[State -1,Meteor Crash Combo]
type=ChangeState
triggerall = var(33) = 0
Triggerall=power>=500
value=1000
Triggerall=statetype!=A
triggerall=Command="SPECIAL 1"
trigger1=ctrl
trigger2=stateno=200&&movecontact
trigger3=stateno=210&&movecontact
trigger4=stateno=220&&movecontact
trigger5=stateno=260&&movecontact
trigger6=stateno=300&&movecontact
trigger7=stateno=310&&movecontact
trigger8=stateno=320&&movecontact
trigger9=stateno=321&&movecontact
trigger10=stateno=330&&movecontact

[State -1,Meteor Fall]
type=ChangeState
Triggerall=power>=1000
value=1100
triggerall=Command="SPECIAL 2"
Triggerall=statetype!=A
trigger1=ctrl
trigger2=stateno=200&&movecontact
trigger3=stateno=210&&movecontact
trigger4=stateno=220&&movecontact
trigger5=stateno=230&&movecontact
trigger6=stateno=240&&movecontact
trigger7=stateno=300&&movecontact
trigger8=stateno=310&&movecontact
trigger9=stateno=320&&movecontact
trigger10=stateno=330&&movecontact
trigger11=stateno=340&&movecontact

[State -1,Breaker Energy Wave]
type=ChangeState
triggerall=numhelper(980)=0
Triggerall=power>=1000
value=1200
triggerall=Command="SPECIAL 3"
trigger1=ctrl
trigger2=stateno=200&&movecontact
trigger3=stateno=210&&movecontact
trigger4=stateno=220&&movecontact
trigger5=stateno=300&&movecontact
trigger6=stateno=310&&movecontact
trigger7=stateno=320&&movecontact
trigger8=stateno=321&&movecontact
trigger9=stateno=600&&movecontact
trigger10=stateno=605&&movecontact
trigger11=stateno=606&&movecontact
trigger12=stateno=610&&movecontact
trigger13=stateno=615&&movecontact


[State -1,Breaker Energy Wave]
type=ChangeState
triggerall=numhelper(980)=1
Triggerall=power>=1000
value=1200
triggerall=Command="SPECIAL 3"
Triggerall=statetype=A
trigger1=ctrl
trigger2=stateno=200&&movecontact
trigger3=stateno=210&&movecontact
trigger4=stateno=220&&movecontact
trigger5=stateno=300&&movecontact
trigger6=stateno=310&&movecontact
trigger7=stateno=320&&movecontact
trigger8=stateno=321&&movecontact
trigger9=stateno=600&&movecontact
trigger10=stateno=605&&movecontact
trigger11=stateno=610&&movecontact
trigger12=stateno=615&&movecontact

[State -1,Breaker Energy Wave]
type=ChangeState
triggerall=numhelper(980)=1
Triggerall=power>=1500
value=1250
triggerall=Command="SPECIAL 3"
Triggerall=statetype!=A
trigger1=ctrl

[State -1,Super Energy Blast]
type=ChangeState
Triggerall=power>=1000
value=1300
triggerall=Command="SPECIAL 4"
Triggerall=statetype!=A
trigger1=ctrl
trigger2=stateno=200&&movecontact
trigger3=stateno=210&&movecontact
trigger4=stateno=220&&movecontact
trigger5=stateno=230&&movecontact
trigger6=stateno=300&&movecontact
trigger7=stateno=310&&movecontact
trigger8=stateno=320&&movecontact
trigger9=stateno=355&&p2stateno=371

[State -1,Super Energy Blast]
type=ChangeState
Triggerall=power>=1000
value=1380
triggerall=Command="SPECIAL 4"
Triggerall=statetype=A
trigger1=ctrl
trigger2=stateno=240&&movecontact
trigger3=stateno=330&&movecontact
trigger4=stateno=340&&movecontact
trigger5=stateno=600&&movecontact
trigger6=stateno=605&&movecontact
trigger7=stateno=606&&movecontact
trigger8=stateno=610&&movecontact
trigger10=stateno=615&&movecontact
trigger11=stateno=616&&movecontact

[State -1,Kamehameha]
type=ChangeState
Triggerall=power>=2500
value=ifelse(pos y>=0,1400,1410)
triggerall=Command="SPECIAL 5"
trigger1=ctrl
trigger2=stateno=200&&movecontact
trigger3=stateno=210&&movecontact
trigger4=stateno=220&&movecontact
trigger5=stateno=230&&movecontact
trigger6=stateno=240&&movecontact
trigger7=stateno=300&&movecontact
trigger8=stateno=310&&movecontact
trigger9=stateno=320&&movecontact
trigger10=stateno=330&&movecontact
trigger11=stateno=340&&movecontact
trigger12=stateno=600&&movecontact
trigger13=stateno=605&&movecontact
trigger14=stateno=606&&movecontact
trigger15=stateno=610&&movecontact
trigger16=stateno=615&&movecontact
trigger16=stateno=616&&movecontact

[State -1,Instant Kamehameha]
type=ChangeState
Triggerall=power>=2000
value=1500
triggerall=Command="SPECIAL 6"
Triggerall=statetype!=A
trigger1=ctrl
trigger2=stateno=200&&movecontact
trigger3=stateno=210&&movecontact
trigger4=stateno=220&&movecontact
trigger5=stateno=230&&movecontact
trigger6=stateno=240&&movecontact
trigger7=stateno=300&&movecontact
trigger8=stateno=310&&movecontact
trigger9=stateno=320&&movecontact
trigger10=stateno=330&&movecontact
trigger11=stateno=340&&movecontact
trigger12=stateno=600&&movecontact
trigger13=stateno=605&&movecontact
trigger14=stateno=606&&movecontact
trigger15=stateno=610&&movecontact
trigger16=stateno=615&&movecontact
trigger16=stateno=616&&movecontact

[State -1,]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
triggerall = var(33) = 0
value = 750
triggerall = command = "holdfwd"
triggerall = command != "holddown"
triggerall = command = "s"
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3 = stateno = 1002 && helper(1055),movehit 


[State -1,Meteor Smash]
type=ChangeState
triggerall=numhelper(980)=0
Triggerall=power>=1500
value=900
triggerall=Command="holddown" 
triggerall = command = "s"
Triggerall=statetype!=A
trigger1=ctrl

[State -1, A Launcher]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 255
trigger1 = command = "ALauncher"
Triggerall = statetype = C
trigger1 = ctrl

[State -1, B Launcher]
type = ChangeState
triggerall = ailevel = 0 && roundstate = 2
value = 355
trigger1 = command = "BLauncher"
Triggerall = statetype = C
trigger1 = ctrl

[State -1,Low Kick]
type=ChangeState
triggerall = var(43) = 0
value=330
triggerall=Command="holddown"
triggerall=Command="b"
Triggerall=statetype!=A
trigger1=ctrl


[State -1, Air A Launcher]
type = ChangeState
triggerall = var(34) = 0
triggerall = ailevel = 0 && roundstate = 2
value = 602
trigger1 = command = "holddown"
trigger1 = command = "a"
Triggerall = statetype = A
trigger1 = ctrl

[State -1,Low Kick]
type=ChangeState
value=260
triggerall=Command="holddown"
triggerall=Command="a"
Triggerall=statetype!=A
trigger1=ctrl

[State -1,Rapid Kick Rush]
type=ChangeState
value=607
Triggerall=power>=500
triggerall=Command="grab"
Triggerall=statetype=A
trigger1=ctrl

[State -1,Instant Transmission]
type=ChangeState
triggerall = var(33) = 0
triggerall=power>=500
value=380
triggerall=Command="holddown"
triggerall=Command="c"
Triggerall=statetype!=A
trigger1=ctrl

[State -1, A+B] ;Grab
type = ChangeState
triggerall = (power >= 250) && (command = "grab") && (statetype != A)
trigger1 = ctrl
value = 112

[State -1, B+C] ;risingdragon
type = ChangeState
triggerall = (power >= 250) && (command = "risingdragon") && (statetype != A)
trigger1 = ctrl
value = 113

[State -1,A]
type=ChangeState
value=200
triggerall=Command="a"
Triggerall=statetype!=A
trigger1=ctrl

[State -1,B]
type=ChangeState
value=300
triggerall=Command="b"
Triggerall=statetype!=A
trigger1=ctrl


[State -1,C]
type=ChangeState
triggerall=power>=200
value=400
triggerall=Command="c"
Triggerall=statetype!=A
trigger1=ctrl

[State -1,Power Charge]
type=ChangeState
Triggerall=power<4000
value=500
triggerall=Command="s"
Trigger1=statetype!=A
trigger1=ctrl

[State -1,A Aire]
type=ChangeState
value=600
triggerall=Command="a"
Triggerall=statetype=A
trigger1=ctrl

[State -1,B Aire]
type=ChangeState
value=610
triggerall=Command="b"
Triggerall=statetype=A
trigger1=ctrl

[State -1,C Aire]
type=ChangeState
triggerall=pos y<-30
triggerall=power>=200
value=620
triggerall=Command="c"
Triggerall=statetype=A
trigger1=ctrl
