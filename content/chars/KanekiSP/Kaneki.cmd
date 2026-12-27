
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
;-| 按两次 |-----------------------------------------------------------
[Command]
name = "FF"     ;必须包括 (不要删除)
command = F, F
time = 10

[Command]
name = "BB"     ;必须包括 (不要删除)
command = B, B
time = 10

[Command]
name = "前前"
command = F, F
time = 10

[Command]
name = "后后"
command = B, B
time = 10

[Command]
name = "B"
command = B
time = 1

;-| 同时按键 |-----------------------------------------------
[Command]
name = "recovery";必须包括 (不要删除)
command = x+y
time = 1

[Command]
name = "a+b+c"
command = a+b+c
time = 10

[Command]
name = "x+y+z"
command = x+y+z
time = 10
;-| 方向＋攻击键 |---------------------------------------------------------
[Command]
name = "下+a"
command = /$D,a
time = 1

[Command]
name = "下+b"
command = /$D,b
time = 1

[Command]
name = "下+x"
command = /$D,x
time = 1

[Command]
name = "下+c"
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
name = "fwd_s"
command = /$F,s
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
name = "back_s"
command = /$B,s
time = 1

[command]
name = "下前a"
command = ~D,DF,F,a
time = 15

[command]
name = "下后a"
command = ~D,DB,B,a
time = 15

[command]
name = "下前b"
command = ~D,DF,F,b
time = 15

[command]
name = "下后b"
command = ~D,DB,B,b
time = 15

[command]
name = "下前c"
command = ~D,DF,F,c
time = 15

[command]
name = "下后c"
command = ~D,DB,B,c
time = 15

[command]
name = "下前x"
command = ~D,DF,F,x
time = 15

[command]
name = "下后x"
command = ~D,DB,B,x
time = 15

[command]
name = "下前y"
command = ~D,DF,F,y
time = 15

[command]
name = "下后y"
command = ~D,DB,B,y
time = 15

;-| 单攻击键 |---------------------------------------------------------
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
name = "hold_x"
command = /x
time = 1

[Command]
name = "hold_y"
command = /y
time = 1

[Command]
name = "s"
command = s
time = 1

[Command]
name = "start"
command = s
time = 1

;-| 蓄方向键 |--------------------------------------------------------------
[Command]
name = "holdfwd";必须包括 (不要删除)
command = /$F
time = 1

[Command]
name = "holdback";必须包括 (不要删除)
command = /$B
time = 1

[Command]
name = "holdup" ;必须包括 (不要删除)
command = /$U
time = 1

[Command]
name = "holddown";必须包括 (不要删除)
command = /$D
time = 1

[Command]
name = "蓄上方向"
command = /$F
time = 1

[Command]
name = "蓄后方向"
command = /$B
time = 1

[Command]
name = "蓄前方向"
command = /$U
time = 1

[Command]
name = "up" ;Required (do not remove)
command = $U
time = 1

[Command]
name = "down" ;Required (do not remove)
command = $D
time = 1

[Command]
name = "蓄下方向"
command = /$D
time = 1

[Command]
name = "hold_a"
command = /a
time = 1

[Command]
name = "hold_17"
command = /x
time = 17

[Command]
name = "hold_18"
command = /y
time = 1

[Command]
name = "hold_b"
command = /b
time = 10

[Command]
name = "hold_c"
command = /c
time = 1

[Command]
name = "hold_s"
command = /s
time = 1
[Command]
name = "hold_z"
command = /z
time = 1

[Command]
name = "hold_B"
time = 1
command = /B

; 不要删除下面这行。语法标准要求CMD文件必须包括这行。
[Statedef -1]
;===========================================================================
;---------------------------Basicos-----------------------------------------
;---------------------------------------------------------------------------
; Run FWD
[State -1, Run FWD]
type = ChangeState
triggerall = ailevel = 0
triggerall = var(2) != 2
triggerall = stateno != [60,62]
triggerall = stateno != [70,72]
value = 60
trigger1 = command = "FF"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Run BACK
[State -1, Run BACK]
type = ChangeState
triggerall = ailevel = 0
triggerall = var(2) != 2
triggerall = stateno != [60,62]
triggerall = stateno != [70,72]
value = 70
trigger1 = command = "BB"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Run FWD
[State -1, Run FWD]
type = ChangeState
triggerall = var(2) = 2
triggerall = ailevel = 0
triggerall = stateno != 2060
triggerall = stateno != 2070
value = 2060
trigger1 = command = "FF"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Run BACK
[State -1, Run BACK]
type = ChangeState
triggerall = var(2) = 2
triggerall = ailevel = 0
triggerall = stateno != 2060
triggerall = stateno != 2070
value = 2070
trigger1 = command = "BB"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
triggerall = ailevel = 0
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl
;===========================================================================
; SUPERS:
;===========================================================================
;---------------------------------------------------------------------------
[State -1,ChangeState]
type=ChangeState
TriggerALL=AiLevel=0
TriggerALL=var(2)=0
Triggerall=power>=3000
triggerall=Command="x"
Triggerall=statetype!=A
trigger1=ctrl
value=3000

[State -1,ChangeState]
type = ChangeState
value = 3200
triggerall = ailevel = 0
triggerall = var(2) = 2
triggerall = power >= 3000
triggerall = command = "x"
triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
; SPECIALS:
;===========================================================================

[State -1]
type=ChangeState
TriggerALL=AiLevel=0
TriggerALL=var(2)=0
TriggerALL=Power>=1000
TriggerALL=Command="下前a"
TriggerALL=statetype!=A
trigger1=ctrl
value=1100

[State -1]
type=ChangeState
TriggerALL=AiLevel=0
TriggerALL=var(2)=0
TriggerALL=Power>=1000
TriggerALL=Command="下后a"
TriggerALL=statetype!=A
trigger1=ctrl
value=1050

[State -1,ChangeState]
type=ChangeState
TriggerALL=AiLevel=0
TriggerALL=var(2)=0
TriggerALL=Power>=1500
TriggerALL=StateType!=A
TriggerALL=Command="下前b"
trigger1=ctrl
value=1550

[State -1]
type=ChangeState
TriggerALL=AiLevel=0
TriggerALL=var(2)!=1
TriggerALL=Power>=1000
TriggerALL=Command="下后b"
TriggerALL=statetype!=A
trigger1=ctrl
value=1250

[State -1,ChangeState]
type=ChangeState
TriggerALL=AiLevel=0
TriggerALL=Power>=1500
TriggerALL=StateType!=A
TriggerALL=Command="下前c"
trigger1=ctrl
value=1600

[State -1,ChangeState]
type=ChangeState
TriggerALL=AiLevel=0
TriggerALL=var(2)=0
TriggerALL=Power>=2000
TriggerALL=StateType!=A
TriggerALL=Command="下后c"
trigger1=ctrl
value=1200

[State -1]
type=ChangeState
TriggerALL=AiLevel=0
TriggerALL=var(2)=1
TriggerALL=Power>=500
TriggerALL=Command="下前a"
TriggerALL=statetype!=A
trigger1=ctrl
value=21100

[State -1]
type=ChangeState
TriggerALL=AiLevel=0
TriggerALL=var(2)=1
TriggerALL=Power>=1000
TriggerALL=Command="下前b"
TriggerALL=statetype!=C
trigger1=ctrl
value=21200+((StateType=A)*1)

[State -1]
type=ChangeState
TriggerALL=AiLevel=0
TriggerALL=var(2)=2
TriggerALL=Power>=1000
TriggerALL=Command="下前a"
TriggerALL=statetype!=A
trigger1=ctrl
value=111200

[State -1]
type=ChangeState
TriggerALL=AiLevel=0
TriggerALL=var(2)=2
TriggerALL=Power>=1000
TriggerALL=Command="下后a"
TriggerALL=statetype!=A
trigger1=ctrl
value=111100










;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; A Down
[State -1, A Aire]
type = ChangeState
triggerall = ailevel = 0
value = 230
trigger1 = command = "a"
trigger2 = command = "b"
trigger3 = command = "c"
Triggerall = statetype = C
Triggerall = ctrl
;---------------------------------------------------------------------------
; A
[State -1, A]
type = ChangeState
triggerall = ailevel = 0
value = 200+var(11)
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B
[State -1, B]
type = ChangeState
triggerall = ailevel = 0
value = 300+var(11)
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
triggerall = ailevel = 0
value = 400+var(11)
triggerall = power >= 500
trigger1 = command = "c"
Triggerall = statetype != A
triggerall = ctrl
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = ChangeState
triggerall = ailevel = 0
value = 600+var(11)
triggerall = command = "hold_a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B Aire
[State -1, B Aire]
type = ChangeState
triggerall = ailevel = 0
value = 610+var(11)
triggerall = command = "hold_b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
triggerall = ailevel = 0
value = 445+var(11)
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Power Charge]
type = ChangeState
triggerall = ailevel = 0
triggerall = power < powermax
value = 500
triggerall = command = "s"
triggerall = command != "holddown"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, Sengeng]
type = ChangeState
triggerall = ailevel = 0
triggerall = var(2) = 0
value = 2190
triggerall = command = "s"
triggerall = command = "holddown"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, Dragon]
type = ChangeState
triggerall = ailevel = 0
triggerall = var(2) = 1
value = 11190
triggerall = command = "s"
triggerall = command = "holddown"
Triggerall = statetype != A
trigger1 = ctrl
