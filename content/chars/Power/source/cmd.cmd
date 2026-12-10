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
name="ULTIMATE 1"
command=x
time=30

[command]
name = "ULTIMATE 1"
command = ~F,DF,D,DB,B,b
time = 30

[command]
name = "SUPER1"
command = ~D,DF,F,a+b
time = 30

[command]
name = "SUPER2"
command = ~D,DF,F,b+c
time = 30

[command]
name = "SPECIAL 1"
command=~D,DF,F,a
time=15

[command]
name = "SPECIAL 2"
command=~D,DB,B,a
time=15

[command]
name = "SPECIAL 3"
command=~D,DF,F,b
time=15

[command]
name = "SPECIAL 4"
command=~D,DB,B,b
time=15

[command]
name = "SPECIAL 5"
command=~D,DF,F,c
time=15

[command]
name = "SPECIAL 6"
command=~D,DB,B,c
time=15

[command]
name = "SPECIAL 7"
command = ~D,D,a
time = 15

[command]
name = "SPECIAL 8"
command = ~D,D,b
time = 15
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
;---------------------------------------------------------------------------
[Statedef -1]
;===========================================================================
;---------------------------Basicos-----------------------------------------
[State -1, Wall Jump Back]
type = ChangeState
triggerall = (numhelper(47) = 0) && (statetype = A) && ( pos y < -30) && ( backedgebodydist < 15 )
triggerall = (command = "back" && command = "holdup")
triggerall = ailevel = 0
trigger1 = ctrl
value = 46

[State -1, Wall Jump Fwd]
type = ChangeState
triggerall = (numhelper(49) = 0) && (statetype = A) && ( pos y < -30) && ( frontedgebodydist < 15 )
triggerall = (command = "fwd" && command = "holdup")
triggerall = ailevel = 0
trigger1 = ctrl
value = 48

[State -1, Dash]
type = ChangeState
triggerall = (var(5) = 0) && (statetype != A) && (stateno != 60) && (stateno != 65) && (stateno != 66) && (stateno != 70) && (roundstate = 2) && (!ailevel)
trigger1 = (ctrl) && (command = "FF")
value = 60

[State -1, Air Dash]
type = ChangeState
triggerall = (numexplod(99999) = 0) && (statetype = A) && (stateno != 60) && (stateno != 66)  && (stateno != 70) && (roundstate = 2) && (!ailevel)
trigger1 = (ctrl) && (command = "FF")
value = 65

[State -1, Back Dash]
type = ChangeState
triggerall = (numexplod(99999) = 0) && (var(5) = 0) && (statetype != A) && (stateno != 60) && (stateno != 65) && (stateno != 66)  && (stateno != 70) && (roundstate = 2) && (!ailevel)
trigger1 = (ctrl) && (command = "BB")
value = 70

[State -1, Air Back Dash]
type = ChangeState
triggerall = (numexplod(99999) = 0) && (statetype = A) && (stateno != 60) && (stateno != 65) && (stateno != 70) && (roundstate = 2) && (!ailevel)
trigger1 = (ctrl) && (command = "BB")
value = 66

[State -1, Super Jump]
Type = ChangeState
Triggerall = Ctrl
Triggerall = RoundState = 2 && Alive
Triggerall = StateType != A || StateType = S || StateType = C
Triggerall = Pos Y = 0
Trigger1 = Command = "SU"
Value = 75
;---------------------------------------------------------------------------
; Dogde - Down Counter
[State -1, Dogde - Down Counter]
Type = ChangeState
TriggerALL = !AILevel
TriggerAll = NumHelper(749) = 0
Triggerall = Power >= 700
Value = 740
Triggerall = Command = "z"
Triggerall = Command != "a"
Triggerall = Command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = (Stateno = [150,153]) && Power >= 1000
;---------------------------------------------------------------------------
; String Reset
[State -1, String Reset]
Type = ChangeState
TriggerALL = !AILevel
Triggerall = Power >= 1500
Value = 765
Triggerall = Command = "z"
Triggerall = Command = "holddown"
Triggerall = StateType != A
Trigger1 = NumHelper(700) > 0

[state 0]
type = changestate
triggerall = (roundstate = 2) && (alive) && (ctrl) && (pos y = 0) && (numhelper(8080) = 0)
trigger1 = ((!ailevel) && ((command = "holddown") && (command = "y")))
trigger2 = ((ailevel) && (p2bodydist x <= 30) && (enemynear, p2statetype != l) && (random < ailevel * 60))
value = 920

;[state 0]
;type = poweradd
;triggerall = (roundstate = 2) && (alive) && (stateno != 500) &&(stateno != [190,191]) && (stateno != [1000, 4999]) && (stateno != [11000, 11253])
;trigger1 = 1
;value = cond(movetype = a, 3, cond(movetype = h, 2, 1))
;ignorehitpause = 1
;===========================================================================
;SUPERS:
;===========================================================================
; Blood Devil
[State -1, Blood Devil]
type = ChangeState
triggerall = (power >= 2000) && (command = "x") && (statetype != A) && (teammode != simul) && (!ailevel)
trigger1 = ctrl
trigger2 = numhelper(700) > 0
value = 2600
;===========================================================================
;SPECIALS:
;===========================================================================
; Gazelle Punch
[State -1, Gazelle Punch]
type = ChangeState
Triggerall = power >= 500
value = 1000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3 = (stateno = [200,450]) && movecontact
;---------------------------------------------------------------------------
; New Dempsey Roll
[State -1, New Dempsey Roll]
type = ChangeState
Triggerall = statetype != A
Triggerall = power >= 500
value = 1100
triggerall = command = "SPECIAL 2"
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
 ;Rushing Upper
[State -1, Rushing Upper]
type = ChangeState
triggerall = numexplod(1200) = 0
Triggerall = power >= 1000
value = 1200;cond(random<500,1500,1200)
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Blood Spear
[State -1, Blood Spear]
type = ChangeState
triggerall = (power >= 1000) && (command = "SPECIAL 4") && (statetype != A) && (!ailevel) && (numhelper(1310) = 0)
trigger1 = ctrl
trigger2 = numhelper(700) > 0
value = 1300
;---------------------------------------------------------------------------
; Rushing Upper
[State -1, Blood]
type = ChangeState
triggerall = (power >= 1500) && (command = "SPECIAL 5") && (statetype != A) && (!ailevel) && (numhelper(1400) = 0)
trigger1 = ctrl
trigger2 = numhelper(700) > 0
value = 1400
;---------------------------------------------------------------------------
; Blood Hammer
[State -1, Blood Hammer]
type = ChangeState
triggerall = (power >= 1500) && (command = "SPECIAL 6") && (!ailevel) && (numhelper(1500) = 0)
trigger1 = ctrl
trigger2 = numhelper(700) > 0
value = cond(statetype = A,1510,1500)
;---------------------------------------------------------------------------
[State -1, Malachite]
type = ChangeState
triggerall = (power >= 500) && (command = "SPECIAL 7") && (statetype != A) && (!ailevel)
trigger1 = ctrl
trigger2 = numhelper(700) > 0
value = 1020

[State -1, Bottle Throw]
type = ChangeState
triggerall = (power >= 500) && (command = "SPECIAL 8") && (statetype != A) && (!ailevel) && (numhelper(1235) = 0)
trigger1 = ctrl
trigger2 = numhelper(700) > 0
value =cond(numhelper(1221)>0,1230,1220)
;---------------------------------------------------------------------------
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
[State -1, Down A]
type = ChangeState
triggerall = (command = "a") && (command = "holddown") 
trigger1 = ctrl
value = cond(statetype = A,610,230)

[State -1, Down B]
type = ChangeState
triggerall = (command = "b") && (command = "holddown") 
trigger1 = ctrl
value = cond(statetype = A,630,330)

[State -1, Down C]
type = ChangeState
triggerall = (command = "c") && (command = "holddown") && (statetype != A)
trigger1 = ctrl
value = 440

[State -1, A+B]
type = ChangeState
triggerall = !ailevel
triggerall = (power >= 200) && (command = "a") && (command = "b") && (statetype != A)
trigger1 = ctrl
value = 240

[State -1, B+C]
type = ChangeState
triggerall = numexplod(696) = 0
triggerall = !ailevel
triggerall = (power >= 200) && (command = "b") && (command = "c") && (statetype != A)
trigger1 = ctrl
value = 340

[State -1, A+C]
type = ChangeState
triggerall = !ailevel
triggerall = (power >= 300) && (command = "a") && (command = "c") && (statetype != A)
trigger1 = ctrl
value = 450

[State -1, A]
type = ChangeState
triggerall = (command = "a") 
trigger1 = ctrl
value = cond(statetype = A,600,200)

[State -1, B]
type = ChangeState
triggerall = (command = "b") 
trigger1 = ctrl
value = cond(statetype = A,615,300)

[State -1, C]
type = ChangeState
triggerall = (command = "c") 
trigger1 = ctrl
value =  cond(statetype = A,640,400)

[State -1, Power Charge]
type = ChangeState
triggerall = statetype != A
Triggerall = power < 3000
value = 500
triggerall = command = "s"
trigger1 = ctrl