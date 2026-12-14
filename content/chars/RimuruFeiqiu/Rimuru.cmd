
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
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0)
value = 60
trigger1 = command = "FF"
trigger1 = ctrl || numhelper(700) > 0
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0)
value = 70
trigger1 = command = "BB"
trigger1 = ctrl || numhelper(700) > 0
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0)
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl || numhelper(700) > 0
;===========================================================================
; SUPERS:
;===========================================================================
[State -1, 神之怒]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0) && var(2) = 0
Triggerall = power >= 3000
triggerall = command = "z"
triggerall = statetype != A || stateno = [1910,1921]
trigger1 = ctrl || numhelper(700) > 0
trigger2 = stateno = 1910
trigger3 = stateno = [1920,1921]
trigger4 = stateno = 2010
trigger5 = stateno = [2020,2021]
trigger6 = stateno = 2050
value = 3000+helper(1900),stateno-1900
;===========================================================================
; SPECIALS:
;===========================================================================
[State -1, 操丝妖缚阵]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0)
Triggerall = power >= 1000
value = 1000
Triggerall = command = "a"
Triggerall = command = "holddown"
Triggerall = statetype != A || stateno = [1910,1921]
trigger1 = ctrl || numhelper(700)
trigger2 = stateno = 1910
trigger3 = stateno = [1920,1921]
trigger4 = stateno = 2010
trigger5 = stateno = [2020,2021]
trigger6 = stateno = 2050

[State -1, 威压]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0) && var(2) = 0
Triggerall = power >= 1000
value = 1100
Triggerall = command = "下前a"
Triggerall = statetype != A
trigger1 = ctrl || numhelper(700)
trigger2 = stateno = 2010
trigger3 = stateno = [2020,2021]
trigger4 = stateno = 2050
[State -1, 魔王霸气]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0) && var(2) != 0
Triggerall = power >= 1000
value = 21100
Triggerall = command = "下前a"
Triggerall = statetype != A
trigger1 = ctrl || numhelper(700)
trigger2 = stateno = 2010
trigger3 = stateno = [2020,2021]
trigger4 = stateno = 2050

[State -1, 魔力妨碍]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0)
Triggerall = power >= 1000
value = 1200+ifelse(numhelper(1260),1,0)
Triggerall = command = "下后a"
Triggerall = statetype != A || stateno = [1910,1921]
trigger1 = ctrl || numhelper(700)
trigger2 = stateno = 1910
trigger3 = stateno = [1920,1921]
trigger4 = stateno = 2010
trigger5 = stateno = [2020,2021]
trigger6 = stateno = 2050

[State -1, 黑炎狱]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0)
Triggerall = power >= 1000
value = 1300
Triggerall = command = "b"
Triggerall = command = "holddown"
Triggerall = statetype != A || stateno = [1910,1921]
trigger1 = ctrl || numhelper(700)
trigger2 = stateno = 1910
trigger3 = stateno = [1920,1921]
trigger4 = stateno = 2010
trigger5 = stateno = [2020,2021]
trigger6 = stateno = 2050

[State -1, 水冰大魔散弹]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0) && var(2) = 0
Triggerall = power >= 1000
value = 1400
Triggerall = command = "下前b"
Triggerall = statetype != A || stateno = [1910,1921]
trigger1 = ctrl || numhelper(700)
trigger2 = stateno = 1910
trigger3 = stateno = [1920,1921]
trigger4 = stateno = 2010
trigger5 = stateno = [2020,2021]
trigger6 = stateno = 2050
[State -1, 无限牢狱]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0) && var(2) != 0
Triggerall = power >= 1000 && !numhelper(21450)
value = 21400
Triggerall = command = "下前b"
Triggerall = statetype != A || stateno = [1910,1921]
trigger1 = ctrl || numhelper(700)
trigger2 = stateno = 1910
trigger3 = stateno = [1920,1921]
trigger4 = stateno = 2010
trigger5 = stateno = [2020,2021]
trigger6 = stateno = 2050

[State -1, 黑雷岚]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0)
Triggerall = power >= 1000
value = 1500
Triggerall = command = "下后b"
Triggerall = statetype != A || stateno = [1910,1921]
trigger1 = ctrl || numhelper(700)
trigger2 = stateno = 1910
trigger3 = stateno = [1920,1921]
trigger4 = stateno = 2010
trigger5 = stateno = [2020,2021]
trigger6 = stateno = 2050

[State -1, 炎化爆狱阵]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0) && !numhelper(1650)
Triggerall = power >= 1000
value = 1600
Triggerall = command = "c"
Triggerall = command = "holddown"
Triggerall = statetype != A || stateno = [1910,1921]
trigger1 = ctrl || numhelper(700)
trigger2 = stateno = 1910
trigger3 = stateno = [1920,1921]
trigger4 = stateno = 2010
trigger5 = stateno = [2020,2021]
trigger6 = stateno = 2050

[State -1, 暴食者/暴食之王]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0)
Triggerall = power >= 1000
value = 1700
Triggerall = command = "下前c"
Triggerall = statetype != A || stateno = [1910,1921]
trigger1 = ctrl || numhelper(700)
trigger2 = stateno = 1910
trigger3 = stateno = [1920,1921]
trigger4 = stateno = 2010
trigger5 = stateno = [2020,2021]
trigger6 = stateno = 2050

[State -1, 分身体]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0) && numhelper(4000) < 2
Triggerall = power >= 1000
value = 1800
Triggerall = command = "下后c"
Triggerall = statetype != A || stateno = [1910,1921]
trigger1 = ctrl || numhelper(700)
trigger2 = stateno = 1910
trigger3 = stateno = [1920,1921]
trigger4 = stateno = 2010
trigger5 = stateno = [2020,2021]
trigger6 = stateno = 2050

[State -1, 飞行]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0) && var(2) = 0
triggerall = command = "s"
triggerall = command != "holddown"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
value = 1912

[State -1, 拟态]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0)
triggerall = roundstate = 2 && helper(2000),stateno = 2001
triggerall = stateno != [60,70]
triggerall = stateno != 1000 || (stateno = 1000 && time > 30)
triggerall = stateno != 1100
triggerall = stateno != 1200 || (stateno = 1200 && time > 30)
triggerall = stateno != 1300
triggerall = stateno != 1400
triggerall = stateno != 1401 || (stateno = 1401 && time > 10)
triggerall = stateno != 1450 || (stateno = 1450 && time > 10)
triggerall = stateno != 1500
triggerall = stateno != 1600 || (stateno = 1600 && time > 30)
triggerall = stateno != 1700
triggerall = stateno != 1800
triggerall = stateno != [1910,1921]
triggerall = stateno != [1960,1971]
triggerall = stateno != [2011,2012]
triggerall = stateno != 2100
triggerall = stateno != [2200,2201]
triggerall = stateno != [3000,3004]
triggerall = movetype != H
value = 2011
Trigger1 = command = "x"
[State -1, 拟态]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0)
triggerall = roundstate = 2 && helper(2000),stateno = 2000
triggerall = stateno != [60,70]
triggerall = stateno != 1000 || (stateno = 1000 && time > 30)
triggerall = stateno != 1100
triggerall = stateno != 1200 || (stateno = 1200 && time > 30)
triggerall = stateno != 1300
triggerall = stateno != 1400
triggerall = stateno != 1401 || (stateno = 1401 && time > 10)
triggerall = stateno != 1450 || (stateno = 1450 && time > 10)
triggerall = stateno != 1500
triggerall = stateno != 1600 || (stateno = 1600 && time > 30)
triggerall = stateno != 1700
triggerall = stateno != 1800
triggerall = stateno != [1910,1921]
triggerall = stateno != [1960,1971]
triggerall = stateno != [2000,2099]
triggerall = stateno != 2100
triggerall = stateno != [2200,2201]
triggerall = stateno != [3000,3004]
value = 2012
Trigger1 = command = "x"

[State -1, 心无者]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0) && (numhelper(2199) || numhelper(2198)) && (helper(2199),var(1) || helper(2198),var(1)) && var(2) = 0
Triggerall = power >= 500
value = 2100
Triggerall = command = "y"
triggerall = command != "holddown"
Triggerall = statetype != A || stateno = [1910,1921]
trigger1 = ctrl || numhelper(700)
trigger2 = stateno = 1910
trigger3 = stateno = [1920,1921]
trigger4 = stateno = 2010
trigger5 = stateno = [2020,2021]
trigger6 = stateno = 2050

[State -1, 觉醒魔王]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0) && var(2) = 0 && var(8) = 1
value = 2200
Triggerall = command = "y"
triggerall = command = "holddown"
Triggerall = statetype != A
trigger1 = ctrl || numhelper(700)
trigger2 = stateno = 2010
trigger3 = stateno = [2020,2021]
trigger4 = stateno = 2050

[State -1, 大贤者/智慧之王]
type = ChangeState
triggerall = !ishelper && power >= 500
value = 1970
Triggerall = command = "s"
triggerall = command = "holddown"
Triggerall = statetype != A || stateno = [1910,1921]
trigger1 = ctrl || numhelper(700)
trigger2 = stateno = 1910
trigger3 = stateno = [1920,1921]
trigger4 = stateno = 2010
trigger5 = stateno = [2020,2021]
trigger6 = stateno = 2050
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; A
[State -1, A]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0)
value = ifelse(helper(2000),stateno = 2000,200,200+var(11))
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 2010
trigger3 = stateno = [2020,2021]
trigger4 = stateno = 2050
;---------------------------------------------------------------------------
; B
[State -1, B]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0)
value = 300+var(11)
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 2010
trigger3 = stateno = [2020,2021]
trigger4 = stateno = 2050
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0) && power >= 100
value = ifelse(helper(2000),stateno = 2000,400,400+var(11))
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 2010
trigger3 = stateno = [2020,2021]
trigger4 = stateno = 2050
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0)
value = 600+var(11)
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 1910
trigger3 = stateno = [1920,1921]
trigger4 = stateno = [2040,2045]
;---------------------------------------------------------------------------
; B Aire
[State -1, B Aire]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0) && power >= 100
value = ifelse(helper(2000),stateno = 2000,610,10600)
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 1910
trigger3 = stateno = [1920,1921]
trigger4 = stateno = [2040,2045]
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0) && power >= 100
value = ifelse(helper(2000),stateno = 2000,620,10620)
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 1910
trigger3 = stateno = [1920,1921]
trigger4 = stateno = [2040,2045]
;---------------------------------------------------------------------------
[State -1, Power Charge]
type = ChangeState
triggerall = (ailevel = 0 && var(59) = 0)
triggerall = power < powermax
value = 500
triggerall = command = "s"
triggerall = command != "holddown"
Triggerall = statetype != A || stateno = [1910,1921]
trigger1 = ctrl
trigger2 = stateno = 1910
trigger3 = stateno = [1920,1921]
trigger4 = stateno = 2010
trigger5 = stateno = [2020,2021]
trigger6 = stateno = 2050