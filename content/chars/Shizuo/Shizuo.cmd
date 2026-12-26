[remap]
x=x
y=y
z=z
a=a
b=b
c=c
s=s

[command]
name="su"
command=~D,U
time=10

[command]
name = "3000"
command = a+b+c
time = 15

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

[defaults]

[command]
name="ff"     
command=F,F
time=10

[command]
name="bb"     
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
trigger1=(prevstateno!=60)&&(prevstateno!=65)&&(prevstateno!=66)&&(prevstateno!=70)
trigger1=(stateno!=60)||(stateno!=65)||(stateno!=66)||(stateno!=70)
trigger1=(ctrl)&&(command="ff")
value=cond(pos y>=0,60,65)

[state 0]
type=changestate
trigger1=(prevstateno!=60)&&(prevstateno!=65)&&(prevstateno!=66)&&(prevstateno!=70)
trigger1=(stateno!=60)||(stateno!=65)||(stateno!=66)||(stateno!=70)
trigger1=(ctrl)&&(command="bb")
value=cond(pos y>=0,70,66)

[state 0]
type=changestate
trigger1=(ctrl)&&(command="su")&&(statetype=s)
value=80

[state -2, Adrenaline Scaling]
type = VarSet
trigger1 = 1
var(30) = cond(life > lifemax * (2.0/3.0), 1, cond(life > lifemax * (1.0/3.0), 1 + ((lifemax * (2.0/3.0) - life) / (lifemax * (1.0/3.0))), 2))
ignorehitpause = 1
[state -2, Energy Passive]
type = PowerAdd
triggerall = stateno != 195
triggerall = roundstate = 2
triggerall = ctrl || (stateno = [0,110])
trigger1 = gametime % 1 = 0
value = ceil(1 * var(30))
ignorehitpause = 1
[state -2, Energy On Attack]
type = PowerAdd
trigger1 = time = 1
trigger1 = (stateno = [200,899]) || (stateno = [2200,2899])
value = ceil((40 + (random % 20)) * var(30))
ignorehitpause = 1
[state -2, Energy On Damage]
type = PowerAdd
trigger1 = time = 1
trigger1 = stateno = [5000,5020]
value = ceil((20 + (random % 10)) * var(30))
ignorehitpause = 1

;===========================================================================
;ULTIMATE:
;===========================================================================
; KILL KILL KILL KILL!!
[State -1, KILL KILL KILL KILL!!]
type = ChangeState
Triggerall = power >= 3000
value = 3000
triggerall = command = "3000" || command = "x"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3 = movecontact && (cond(numhelper(8053), (helper(8053), time = [60, 180]), 0))
;===========================================================================
;suPERS:
;===========================================================================
; FEEL THAT!?
[State -1, FEEL THAT!?]
type = ChangeState
Triggerall = power >= 1500
value = 1400
triggerall = command = "1400"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3 = (movecontact || stateno = 1000 || stateno = 1201) && (cond(numhelper(8053), (helper(8053), time = [60, 180]), 0))
;---------------------------------------------------------------------------
; PISSING ME Off!!
[State -1, PISSING ME Off!!]
type = ChangeState
Triggerall = power >= 1500
value = 1500
triggerall = command = "1500"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3 = (movecontact || stateno = 1000 || stateno = 1201) && (cond(numhelper(8053), (helper(8053), time = [60, 180]), 0))
;===========================================================================
;SPECIALS:
;===========================================================================
; YOU CAN'T RUN!!
[State -1, YOU CAN'T RUN!!]
type = ChangeState
Triggerall = power >= 1000
value = 1000
triggerall = command = "1000"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3 = (movecontact || stateno = 1000 || stateno = 1201) && (cond(numhelper(8053), (helper(8053), time = [60, 180]), 0))
;---------------------------------------------------------------------------
; COME ON...!!
[State -1, COME ON...!!]
type = ChangeState
Triggerall = power >= 1000
value = 1100
triggerall = command = "1100"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3 = (movecontact || stateno = 1000 || stateno = 1201) && (cond(numhelper(8053), (helper(8053), time = [60, 180]), 0)) && (stateno != 1100)
;---------------------------------------------------------------------------
; WHAT WAS THAT!?
[State -1, WHAT WAS THAT!?]
type = ChangeState
Triggerall = power >= 1000
value = 1200
triggerall = command = "1200"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3 = movecontact && (cond(numhelper(8053), (helper(8053), time = [60, 180]), 0)) && (stateno != 1201)

; YOU PEST!!
[State -1, YOU PEST!!]
type = ChangeState
Triggerall = power >= 1000
value = 1250
triggerall = command = "1200"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3 = movecontact && (cond(numhelper(8053), (helper(8053), time = [60, 180]), 0))
;---------------------------------------------------------------------------
; I'LL SQUASH YOU!!
[State -1, I'LL SQUASH YOU!!]
type = ChangeState
Triggerall = power >= 1000
value = 1300
triggerall = command = "1300"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3 = (movecontact || stateno = 1000 || stateno = 1201) && (cond(numhelper(8053), (helper(8053), time = [60, 180]), 0))
;---------------------------------------------------------------------------

;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
; Gut Punch
[State -1, Gut Punch]
type = ChangeState
value = 800
triggerall = command = "a" && command = "b"
Triggerall = statetype = s
triggerall = power >= 500
triggerall = enemynear, stateno != 890
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Down + A
[State -1, Down+A]
type = ChangeState
value = cond(statetype = c, 250, 602)
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != s
trigger1 = ctrl
;---------------------------------------------------------------------------
; A
[State -1, A]
type = ChangeState
value = 200
triggerall = command = "a"
Triggerall = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Down + B
[State -1, Down+B]
type = ChangeState
value = cond(statetype = c, 350, 612)
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != s
trigger1 = ctrl
;---------------------------------------------------------------------------
; B
[State -1, B]
type = ChangeState
value = 300
triggerall = command = "b"
Triggerall = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Down + C
[State -1, Down+C]
type = ChangeState
value = cond(statetype = c, cond(enemy, statetype = l && !numtarget(460) && p2bodydist x < 35, 460, 450), 625)
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != s
triggerall = cond(enemy, statetype = l, !numtarget(460), 1)
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
value = 400
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Taunt
[State -1, Taunt]
type = ChangeState
Triggerall = stateno != 195
value = 195
triggerall = command = "holddown"
triggerall = command = "s"
Trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
Triggerall = power < 3000
value = 500
triggerall = command = "s"
Trigger1 = statetype != A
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
value = 620
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Parry]
type = ChangeState
value = 165
triggerall = !ishelper
triggerall = !AIlevel
triggerall = command = "z"
triggerall = command = "holddown"
triggerall = command != "holdback"
triggerall = command != "holdfwd"
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Forward Dodge]
type = ChangeState
value = 161
triggerall = power >= 150
triggerall = !ishelper
triggerall = !AIlevel
triggerall = command = "z"
triggerall = command != "holddown"
triggerall = command != "holdback"
triggerall = command = "holdfwd"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 100
trigger3 = stateno = 5120 && time >= 3
;---------------------------------------------------------------------------
[State -1, Back Dodge]
type = ChangeState
value = 162
triggerall = power >= 150
triggerall = !ishelper
triggerall = !AIlevel
triggerall = command = "z"
triggerall = command != "holddown"
triggerall = command = "holdback"
triggerall = command != "holdfwd"
triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Dodge]
type = ChangeState
value = 160
triggerall = power >= 150
triggerall = !ishelper
triggerall = !AIlevel
triggerall = command = "z"
triggerall = command != "holddown"
triggerall = command != "holdback"
triggerall = command != "holdfwd"
triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Pushback]
type = changestate
triggerall = power >= 500
triggerall = stateno = [150, 154]
trigger1 = !ailevel && (command = "a" && command = "b")
trigger2 = movetype = h
trigger2 = enemynear, hitdefattr = sca, na, np
trigger2 = ((ailevel) && ((p2bodydist x <= 40 + (random % 20)) && (random < (ailevel * 3))))
value = 168