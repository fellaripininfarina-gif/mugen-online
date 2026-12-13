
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
name="SUPER1"
Command=~D,DF,F,D,DF,F,a+b
time=30

[Command]
name="SUPER2"
Command=~D,DF,F,D,DF,F,b+c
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

[State -1,Air Dash Adelante]
type=ChangeState
triggerall=stateno!=100
triggerall=stateno!=110
value=100
trigger1=Command="FF"
trigger1=statetype=A
trigger1=ctrl

[State -1,Air Dash Atras]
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
trigger1=statetype!=A
trigger1=ctrl

[State -1,Correr Atras]
type=ChangeState
triggerall=!var(5)
triggerall=stateno!=60
triggerall=stateno!=70
value=70
trigger1=Command="BB"
trigger1=statetype!=A
trigger1=ctrl

[State -1,Super Jump]
type=ChangeState
value=80
trigger1=Command="Super Jump"
trigger1=statetype=S
trigger1=ctrl

[State -1, Ultimate]
type=ChangeState
Triggerall=power>=3000
value=3000
triggerall=Command="x"
Triggerall=statetype!=A
trigger1=ctrl

[State -1, Especial 1: Carga Adelante]
type=ChangeState
Triggerall=power>=1000
value=1000
triggerall=Command="SPECIAL 1"
Triggerall=statetype!=A
trigger1=ctrl
trigger2=stateno=200&&movecontact
trigger3=stateno=210&&movecontact
trigger4=stateno=220&&movecontact
trigger5=stateno=300&&movecontact
trigger6=stateno=310&&movecontact
trigger7=stateno=320&&movecontact
trigger8=stateno=330&&movecontact
trigger9=stateno=400&&movecontact
trigger10=stateno=410&&movecontact

[State -1, Especial 2: Counter]
type=ChangeState
Triggerall=power>=1000
value=ifelse(pos y<0,1101,1100)
triggerall=Command="SPECIAL 2"
trigger1=ctrl
trigger2=stateno=200&&movecontact
trigger3=stateno=210&&movecontact
trigger4=stateno=220&&movecontact
trigger5=stateno=300&&movecontact
trigger6=stateno=310&&movecontact
trigger7=stateno=320&&movecontact
trigger8=stateno=330&&movecontact
trigger9=stateno=400&&movecontact
trigger10=stateno=410&&movecontact
trigger11=stateno=420&&movecontact
trigger12=stateno=450&&movecontact
trigger13=stateno=600&&movecontact
trigger14=stateno=621&&movecontact

[State -1, Especial 3: Linea Ad.]
type=ChangeState
Triggerall=power>=1500
value=1200
triggerall=Command="SPECIAL 3"
Triggerall=statetype!=A
trigger1=ctrl
trigger2=stateno=200&&movecontact
trigger3=stateno=210&&movecontact
trigger4=stateno=220&&movecontact
trigger5=stateno=300&&movecontact
trigger6=stateno=310&&movecontact
trigger7=stateno=320&&movecontact
trigger8=stateno=350&&movecontact
trigger9=stateno=410&&movecontact
trigger10=stateno=400&&movecontact
trigger11=stateno=410&&movecontact

[State -1, Especial 4: Combo]
type=ChangeState
Triggerall=power>=1000
value=1300
triggerall=Command="SPECIAL 4"
Triggerall=statetype!=A
trigger1=ctrl

[State -1, Especial 5: Getsuga Tenshou]
type=ChangeState
Triggerall=power>=1500
value=1400
triggerall=Command="SPECIAL 5"
Triggerall=statetype!=A
trigger1=ctrl
trigger2=stateno=200&&movecontact
trigger3=stateno=210&&movecontact
trigger4=stateno=220&&movecontact
trigger5=stateno=300&&movecontact
trigger6=stateno=310&&movecontact
trigger7=stateno=320&&movecontact
trigger8=stateno=330&&movecontact
trigger9=stateno=400&&movecontact
trigger10=stateno=410&&movecontact

[State -1, Especial 6: Tornado]
type=ChangeState
Triggerall=power>=2000
value=1500
triggerall=Command="SPECIAL 6"
Triggerall=statetype!=A
trigger1=ctrl
trigger2=stateno=200&&movecontact
trigger3=stateno=210&&movecontact
trigger4=stateno=220&&movecontact
trigger5=stateno=300&&movecontact
trigger6=stateno=310&&movecontact
trigger7=stateno=320&&movecontact
trigger8=stateno=330&&movecontact
trigger9=stateno=400&&movecontact
trigger10=stateno=410&&movecontact

[State -1,Down - A]
type=ChangeState
value=230
triggerall=Command="holddown"
triggerall=Command="a"
Triggerall=statetype!=A
trigger1=ctrl

[State -1,Down - B]
type=ChangeState
value=330
triggerall=Command="holddown"
triggerall=Command="b"
Triggerall=statetype!=A
trigger1=ctrl

[State -1,Down - C]
type=ChangeState
value=450
triggerall=Command="holddown"
triggerall=Command="c"
Triggerall=statetype!=A
trigger1=ctrl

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
value=400
triggerall=Command="c"
Triggerall=statetype!=A
trigger1=ctrl

[State -1,Power Charge]
type=ChangeState
Triggerall=power<3000
value=500
triggerall=Command="s"
Trigger1=statetype!=A
trigger1=ctrl

[State -1,A Aire]
type=ChangeState
triggerall = var(5) = 0
TRIGGERALL=stateno!=600
value=600
triggerall=Command="a"
Triggerall=statetype=A
trigger1=ctrl

[State -1,B Aire]
type=ChangeState
triggerall = var(5) = 0
value=610
triggerall=Command="b"
Triggerall=statetype=A
trigger1=ctrl

[State -1,C Aire]
type=ChangeState
triggerall = var(5) = 0
value=620
triggerall=Command="c"
Triggerall=statetype=A
triggerall=pos y<-30
trigger1=ctrl

[State -1,Z Aire]
type=ChangeState
triggerall=pos y<-30
triggerall = power >= 200
triggerall = var(5) = 0
triggerall = Command = "z"
Triggerall = statetype = A
trigger1 = ctrl
value = 710

[State -1,Z - 1]
type=ChangeState
value=700
Triggerall=power>=200
triggerall=Command="z"
Triggerall=statetype!=A
trigger1=ctrl