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
name="skin1"
command=~D,DF,F,a
time=15

[command]
name="skin2"
command=~D,DB,B,a
time=15

[command]
name="skin3"
command=~D,DF,F,b
time=15

[command]
name="skin4"
command=~D,DB,B,b
time=15

[command]
name="skin5"
command=~D,DF,F,c
time=15

[command]
name="skin6"
command=~D,DB,B,c
time=15

[command]
name="hold_a"
command= ~D,D,a
time=50

[command]
name="hold_b"
command=~D,D,b
time=50

[command]
name="hold_c"
command=~D,D,c
time=50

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
;---------------------------------------------------------------------------
[Statedef -1]
;===========================================================================
;---------------------------Basicos-----------------------------------------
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
type = poweradd
triggerall = (roundstate = 2) && (alive) && (stateno != 500) &&(stateno != [190,191]) && (stateno != [1000, 4999]) && (stateno != [11000, 11253])
trigger1 = 1
value = cond(movetype = a, 3, cond(movetype = h, 2, 1))
ignorehitpause = 1
;===========================================================================
;SUPERS:
;===========================================================================
;---------------------------------------------------------------------------
; Rei das asas: ataque!
[State -1, Rei das asas: ataque!!]
type = ChangeState
value = 6300
triggerall = numhelper(1151)=0
triggerall = numhelper(2005)=0
trigger1 = command = "3000"
Triggerall = power >= 1000
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
;SPECIALS:
;===========================================================================
; SANGUE PERFURANTE
[State -1, SANGUE PERFURANTE]
type = ChangeState
Triggerall = power >= 500
value = 1000
triggerall = command = "skin1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3 = stateno = 200 & movecontact
trigger4 = stateno = 210 & movecontact
trigger5 = stateno = 300 & movecontact
trigger6 = stateno = 310 & movecontact
trigger7 = stateno = 320 & movecontact
trigger8 = stateno = 400 & movecontact
trigger9 = stateno = 410 & movecontact
trigger10 = stateno = 420 & movecontact
;---------------------------------------------------------------------------
;Yuuji!
[State -1,]
type = ChangeState
Triggerall = power >= 1000
value = 1799
triggerall = command = "skin2"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
;FLECHA DE SANHUE
[State -1, FECHAS DE SANGUE]
type = ChangeState
Triggerall = power >= 1000
value = 1300
triggerall = command = "skin3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
;Fluxo das escadas flamejantes: Golpes
[State -1, Fluxo das escadas flamejantes: Golpes]
type = ChangeState
Triggerall = power >= 1000
value = 6400
triggerall = command = "skin4"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
;Convergencia: explosão
[State -1, Convergencia]
type = ChangeState
Triggerall = power >= 1000
value = 1901
triggerall = command = "skin5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
;ONDA DE SANGUE
[State -1, Onda de sangue]
type = ChangeState
Triggerall = power >= 1000
value = 1200
triggerall = command = "skin6"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(1200) > 0

;---------------------------------------------------------------------------
; Barrier Curse
[State -1, Barrier Curse]
type = ChangeState
Triggerall = power >= 1000
value = 1600
triggerall = command = "hold_b"
triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Dominio simples
[State -1, Dominio simples]
type = ChangeState
Triggerall = power >= 1000
value = 1500
triggerall = command = "hold_a" 
Triggerall = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
; A
[State -1, A]
type = ChangeState
value = 200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B
[State -1, B]
type = ChangeState
value = 300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
value = 800
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
triggerall = statetype != A
Triggerall = power < 3000
value = 500
triggerall = command = "s"
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = ChangeState
value = 600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B Aire
[State -1, B Aire]
type = ChangeState
value = 610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
value = 560
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl


































