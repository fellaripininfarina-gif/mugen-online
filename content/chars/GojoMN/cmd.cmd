;#ADD004BASIC PIEs#
[defaults]
[command]
name = "taunt"
command = /$D, s
time = 10
[command]
name = "skill_1"
command = ~D,F,a
time = 20
[command]
name = "skill_2"
command = ~D,F,b
time = 20
[command]
name = "skill_3"
command = ~D,B,a
time = 20
[command]
name = "skill_4"
command = ~D,B,b
time = 20
[command]
name = "super_1"
command = ~D,F,c
time = 20
[command]
name = "super_2"
command = ~D,B,c
time = 20
[command]
name = "ultimate"
command = ~D, x
time = 60
[command]
name = "ultimate"
command = x
time = 1
[command]
name = "charge"
command = s
time = 1
[command]
name = "FF"
command = F, F
time = 10
[command]
name = "BB"
command = B, B
time = 10
[command]
name = "recovery"
command = x+y
time = 1
[command]
name = "recovery"
command = y+z
time = 1
[command]
name = "recovery"
command = x+z
time = 1
[command]
name = "recovery"
command = a+b
time = 1
[command]
name = "recovery"
command = b+c
time = 1
[command]
name = "recovery"
command = a+c
time = 1
[command]
name = "back_x"
command = /$B, x
time = 1
[command]
name = "back_y"
command = /$B, y
time = 1
[command]
name = "back_z"
command = /$B, z
time = 1
[command]
name = "down_x"
command = /$D, x
time = 1
[command]
name = "down_y"
command = /$D, y
time = 1
[command]
name = "down_z"
command = /$D, z
time = 1
[command]
name = "fwd_x"
command = /$F, x
time = 1
[command]
name = "fwd_y"
command = /$F, y
time = 1
[command]
name = "fwd_z"
command = /$F, z
time = 1
[command]
name = "up_x"
command = /$U, x
time = 1
[command]
name = "up_y"
command = /$U, y
time = 1
[command]
name = "up_z"
command = /$U, z
time = 1
[command]
name = "back_a"
command = /$B, a
time = 1
[command]
name = "back_b"
command = /$B, b
time = 1
[command]
name = "back_c"
command = /$B, c
time = 1
[command]
name = "down_a"
command = /$D, a
time = 1
[command]
name = "down_b"
command = /$D, b
time = 1
[command]
name = "down_c"
command = /$D, c
time = 1
[command]
name = "fwd_a"
command = /$F, a
time = 1
[command]
name = "fwd_b"
command = /$F, b
time = 1
[command]
name = "fwd_c"
command = /$F, c
time = 1
[command]
name = "up_a"
command = /$U, a
time = 1
[command]
name = "up_b"
command = /$U, b
time = 1
[command]
name = "up_c"
command = /$U, c
time = 1
[command]
name = "a"
command = a
time = 1
[command]
name = "b"
command = b
time = 1
[command]
name = "c"
command = c
time = 1
[command]
name = "x"
command = x
time = 1
[command]
name = "y"
command = y
time = 1
[command]
name = "z"
command = z
time = 1
[command]
name = "s"
command = s
time = 1
[command]
name = "fwd"
command = $F
time = 1
[command]
name = "downfwd"
command = $DF
time = 1
[command]
name = "down"
command = $D
time = 1
[command]
name = "downback"
command = $DB
time = 1
[command]
name = "back"
command = $B
time = 1
[command]
name = "upback"
command = $UB
time = 1
[command]
name = "up"
command = $U
time = 1
[command]
name = "upfwd"
command = $UF
time = 1
[command]
name = "hold_x"
command = /x
time = 1
[command]
name = "hold_y"
command = /y
time = 1
[command]
name = "hold_z"
command = /z
time = 1
[command]
name = "hold_a"
command = /a
time = 1
[command]
name = "hold_b"
command = /b
time = 1
[command]
name = "hold_c"
command = /c
time = 1
[command]
name = "hold_s"
command = /s
time = 1
[command]
name = "holdfwd"
command = /$F
time = 1
[command]
name = "holddownfwd"
command = /$DF
time = 1
[command]
name = "holddown"
command = /$D
time = 1
[command]
name = "holddownback"
command = /$DB
time = 1
[command]
name = "holdback"
command = /$B
time = 1
[command]
name = "holdupback"
command = /$UB
time = 1
[command]
name = "holdup"
command = /$U
time = 1
[command]
name = "holdupfwd"
command = /$UF
time = 1

[statedef 999999999]
type = u
anim = 6

[state 0]
type = destroyself
trigger1 = !time

[statedef -3]

[State -1, A ]
type = ChangeState
triggerall =roundstate = 2
triggerall=numhelper(3006)=1
triggerall=stateno!=3082
triggerall=helper(6900),stateno=6901
triggerall=helper(6900),stateno!=6900
value = 3082
triggerall = command = "x"
Triggerall = statetype != A
trigger1 =ailevel=0&& ctrl
trigger2=ailevel>0 && p2life<lifemax/3 && random=[150,600]

;-------------------------------------------------------------------------------
[State 0, Pared Rota]
type = Helper
triggerall = p2movetype = H
triggerall = !numhelper(280) 
trigger1 = p2stateno = 82739
trigger2 = p2stateno = 82755
helpertype = normal
name = "Pared Rota"
ID = 280
stateno = 288880
pos = 0,-30
postype = p2
ownpal = 1
persistent = 5

;===============================================================================
; Thrown - Pared Rota:
;-------------------------------------------------------------------------------
[State 0,Pared Rota]
type=Helper
triggerall = p2movetype = H
triggerall = numhelper(8405) = 0
trigger1 = p2stateno = 8401
helpertype=normal
name = "Rocas Pared"
ID = 8405
stateno = 8405
pos=0,-30
postype=p2
ownpal=1
Facing=-1
persistent=0



[State 0, AtkBoost];Full Power Mode 
type = AttackMulSet
trigger1 = helper(6900),stateno=6901&&numhelper(3006)=1
value = .30

