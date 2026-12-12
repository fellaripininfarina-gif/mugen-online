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
name = "SUPER"
command = ~D,DF,F,y
time = 30

[command]
name = "SUPER2"
command = ~D,DF,F,z
time = 30

[command]
name = "SUPER3"
command = ~D,DB,B,z
time = 30

[command]
name = "114514"
command = ~D, F, y
time = 30

[command]
name = "114"
command = /$F , s
time = 1

[command]
name = "214"
command = /$D , s
time = 1

[command]
name = "314"
command = /$B , s
time = 1

;-| Specials |-------------------------------------------------------
[command]
name = "SPECIAL 1"
command = ~D,DF,F,a
time = 15

[command]
name = "SPECIAL 1300"
command = ~D,DB,B,x
time = 15

[command]
name = "SPECIAL 2"
command = ~D,DB,B,a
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
command = ~D,D,b
time = 15

[command]
name = "SPECIAL 8"
command = ~D,DF,F,D,DF,F,b
time = 50

[command]
name = "SPECIAL 9"
command = ~D,DF,F,D,DF,F,c
time = 50

[command]
name = "DF"
command = ~D,DF,F
time = 15

[command]
name = "SPECIAL 666"
command = ~D,DF,F,x
time = 15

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

[Command]
name = "holda+b"
command = /a+b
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
;===========================================================================
;---------------------------Basicos-----------------------------------------
;---------------------------------------------------------------------------
[Statedef -1]

[State -1, Correr Adelante]
type = ChangeState
value = 104
triggerall = power >= 10
trigger1 = command = "FF"
trigger1 = statetype = A && ctrl


[State -1, Correr Adelante]
type = ChangeState
value = 100
triggerall = power >= 10
trigger1 = command = "FF"
trigger1 = statetype != A && ctrl

;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = var(5) = 0
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = 70
trigger1 = command = "BB"
trigger1 = ctrl

;----------------------------------------------------------------------------
;Super Jump
[State -1, Super Jump]
type            = ChangeState
value      = 80
triggerall      = command = "Super Jump"
trigger1        = (statetype = S) && (ctrl)
;----------------------------------------------------------------------------

;---------------------------------------------------------------------------
;===========================================================================
;SUPERS:
;===========================================================================

[State -1, Lanza del Relampago]
type = ChangeState
triggerall = (power >= 3000) && (command = "SUPER") && (statetype != A)
trigger1 = ctrl
value = 3000

[State -1, Estoque Oscuro]
type = ChangeState
value = 3000
triggerall = (power >= 3000) && (command = "SUPER") && (statetype != A)
triggerall = statetype != A               ; 不在空中

; 普通攻击状态列表（平A）
trigger1 = stateno = 200                  ; 轻拳
trigger2 = stateno = 210                  ; 中拳
trigger3 = stateno = 220                  ; 重拳
trigger4 = stateno = 230                  ; 轻脚
trigger5 = stateno = 420                  ; 中脚
trigger6 = stateno = 421                  ; 重脚
trigger7 = stateno = 300                  ; 特殊技
trigger8 = stateno = 310                  ; 特殊技2
trigger9 = stateno = 320                  ; 特殊技3

[State -1, Lanza del Relampago]
type = ChangeState
triggerall = (power >= 2000) && (command = "SUPER2") && (statetype != A)
trigger1 = ctrl
value = 2500

[State -1, Lanza del Relampago]
type = ChangeState
triggerall = (power >= 2000) && (command = "SUPER3") && (statetype != A)
trigger1 = ctrl
value = 2600

[State -1, Cero]
type = ChangeState
triggerall = (power >= 1500) && (command = "SPECIAL 666") && (statetype != A)
trigger1 = ctrl
trigger2 = numhelper(700) > 0
value = 1900

[State -1, Estoque Oscuro]
type = ChangeState
value = 1900
triggerall = (command = "SPECIAL 666") && (statetype != A)
triggerall = statetype != A               ; 不在空中

; 普通攻击状态列表（平A）
trigger1 = stateno = 200                  ; 轻拳
trigger2 = stateno = 210                  ; 中拳
trigger3 = stateno = 220                  ; 重拳
trigger4 = stateno = 230                  ; 轻脚
trigger5 = stateno = 420                  ; 中脚
trigger6 = stateno = 421                  ; 重脚
trigger7 = stateno = 300                  ; 特殊技
trigger8 = stateno = 310                  ; 特殊技2
trigger9 = stateno = 320                  ; 特殊技3

;===========================================================================
;SPECIALS:
;===========================================================================

[State -1, Estoque Oscuro]
type = ChangeState
triggerall = (power >= 500) && (command = "SPECIAL 1") && (statetype != A)
trigger1 = ctrl
trigger2 = numhelper(700) > 0
value = 1000

[State -1, Estoque Oscuro]
type = ChangeState
value = 1001

; 核心条件：必须是在普通攻击命中后
triggerall = (power >= 500) && (command = "SPECIAL 1")
triggerall = movecontact = 1              ; 必须命中对手
triggerall = statetype != A               ; 不在空中

; 普通攻击状态列表（平A）
trigger1 = stateno = 200                  ; 轻拳
trigger2 = stateno = 210                  ; 中拳
trigger3 = stateno = 220                  ; 重拳
trigger4 = stateno = 230                  ; 轻脚
trigger5 = stateno = 240                  ; 中脚
trigger6 = stateno = 241                  ; 重脚
trigger7 = stateno = 300                  ; 特殊技
trigger8 = stateno = 310                  ; 特殊技2
trigger9 = stateno = 320                  ; 特殊技3

[State -1, Dodge]
type = ChangeState
triggerall = ailevel = 0
Triggerall = power >= 500
triggerall = statetype != A
value = 2222
triggerall = command = "y"
trigger1 = ctrl
; Kuzo Inu!
[State -1, Kuzo Inu!]
type = ChangeState
triggerall = !ailevel
Triggerall = power >= 1000
value = 2223
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 240 && movecontact
trigger7 = stateno = 241 && movecontact
trigger8 = stateno = 300 && movecontact
trigger9 = stateno = 400 && movecontact
trigger10 = stateno = 320 && movecontact
trigger11 = stateno = 400 && movecontact
trigger12 = stateno = 410 && movecontact
trigger13 = stateno = 1000 && movecontact
trigger13 = stateno = 1001 && movecontact
[State -1, Media Luna]
type = ChangeState
triggerall = (power >= 500) && (command = "SPECIAL 2") && (statetype != A)
trigger1 = ctrl
trigger2 = numhelper(700) > 0
value = 1600

;---------------------------------------------------------------------------
[State -1, Estoque Oscuro]
type = ChangeState
value = 1005
triggerall = (power >= 200) && (command = "SPECIAL 3") && (statetype != A)
triggerall = statetype != A               ; 不在空中

; 普通攻击状态列表（平A）
trigger1 = stateno = 200                  ; 轻拳
trigger2 = stateno = 210                  ; 中拳
trigger3 = stateno = 220                  ; 重拳
trigger4 = stateno = 230                  ; 轻脚
trigger5 = stateno = 240                  ; 中脚
trigger6 = stateno = 241                  ; 重脚
trigger7 = stateno = 300                  ; 特殊技
trigger8 = stateno = 310                  ; 特殊技2
trigger9 = stateno = 320                  ; 特殊技3
;---------------------------------------------------------------------------
[State -1, Estoque Oscuro]
type = ChangeState
value = 1005
triggerall = (power >= 200) && (command = "SPECIAL 3") && (statetype != A)
triggerall = statetype != A               ; 不在空中
trigger1 = ctrl

;---------------------------------------------------------------------------
[State -1, Estoque Oscuro]
type = ChangeState
value = 1300
triggerall = (power >= 500) && (command = "SPECIAL 1300") && (statetype != A)
triggerall = statetype != A               ; 不在空中
trigger1 = ctrl

[State -1, Estoque Oscuro]
type = ChangeState
value = 1300
triggerall = (power >= 500) && (command = "SPECIAL 1300") && (statetype != A)
triggerall = statetype != A               ; 不在空中

; 普通攻击状态列表（平A）
trigger1 = stateno = 200                  ; 轻拳
trigger2 = stateno = 210                  ; 中拳
trigger3 = stateno = 220                  ; 重拳
trigger4 = stateno = 230                  ; 轻脚
trigger5 = stateno = 240                  ; 中脚
trigger6 = stateno = 241                  ; 重脚
trigger7 = stateno = 300                  ; 特殊技
trigger8 = stateno = 310                  ; 特殊技2
trigger9 = stateno = 320                  ; 特殊技3

[State -1, Bagre Mastika]
type = ChangeState
triggerall = (power >= 1000) && (command = "SPECIAL 4") && (numhelper(1201)= 0) && (statetype != A)
trigger1 = ctrl
trigger2 = numhelper(700) > 0
value = 1200

[State -1, Cero]
type = ChangeState
triggerall = (power >= 500) && (command = "SPECIAL 5") && (statetype != A)
trigger1 = ctrl
trigger2 = numhelper(700) > 0
value = 1006

;---------------------------------------------------------------------------
[State -1, Estoque Oscuro]
type = ChangeState
value = 1006
triggerall = (power >= 500) && (command = "SPECIAL 5") && (statetype != A)
triggerall = statetype != A               ; 不在空中

; 普通攻击状态列表（平A）
trigger1 = stateno = 200                  ; 轻拳
trigger2 = stateno = 210                  ; 中拳
trigger3 = stateno = 220                  ; 重拳
trigger4 = stateno = 230                  ; 轻脚
trigger5 = stateno = 240                  ; 中脚
trigger6 = stateno = 241                  ; 重脚
trigger7 = stateno = 300                  ; 特殊技
trigger8 = stateno = 310                  ; 特殊技2
trigger9 = stateno = 320                  ; 特殊技3

[State -1, Corte Oscuro]
type = ChangeState
triggerall = (power >= 500) && (command = "SPECIAL 6") && (statetype != A)
trigger1 = ctrl
trigger2 = numhelper(700) > 0
value = 1555

[State -1, Estoque Oscuro]
type = ChangeState
value = 1555
triggerall = (power >= 500) && (command = "SPECIAL 6") && (statetype != A)
triggerall = statetype != A               ; 不在空中

; 普通攻击状态列表（平A）
trigger1 = stateno = 200                  ; 轻拳
trigger2 = stateno = 210                  ; 中拳
trigger3 = stateno = 220                  ; 重拳
trigger4 = stateno = 230                  ; 轻脚
trigger5 = stateno = 240                  ; 中脚
trigger6 = stateno = 241                  ; 重脚
trigger7 = stateno = 300                  ; 特殊技
trigger8 = stateno = 310                  ; 特殊技2
trigger9 = stateno = 420                  ; 特殊技3

[State -1, nullified]
type = null
triggerall = (power >= 0) && (command = "SPECIAL 7") && (statetype != A)
trigger1 = ctrl
trigger2 = numhelper(700) > 0
value = 1600

[State -1, Estoque Oscuro]
type = ChangeState
value = 1600
triggerall = (power >= 500) && (command = "SPECIAL 2") && (statetype != A)
triggerall = statetype != A               ; 不在空中

; 普通攻击状态列表（平A）
trigger1 = stateno = 200                  ; 轻拳
trigger2 = stateno = 210                  ; 中拳
trigger3 = stateno = 220                  ; 重拳
trigger4 = stateno = 230                  ; 轻脚
trigger5 = stateno = 240                  ; 中脚
trigger6 = stateno = 421                  ; 重脚
trigger7 = stateno = 300                  ; 特殊技
trigger8 = stateno = 310                  ; 特殊技2
trigger9 = stateno = 420                  ; 特殊技3

;---------------------------------------------------------------------------
[state 0]
type = changestate
triggerall = (power >= 200)
triggerall = pos y =0
triggerall = time >= 5
triggerall = ctrl = 1
trigger1 = command = "holdfwd"  && command  = "z"
trigger2 = ((ailevel) && ((p2bodydist x <= 90 + (random % 20)) && (random < (ailevel * 3))))
value = 106
;---------------------------------------------------------------------------
[state 0]
type = changestate
triggerall = (power >= 200)
triggerall = pos y =0
triggerall = time >= 5
triggerall = ctrl = 1
trigger1 = command = "holdfwd"  && command  = "z"
trigger2 = ((ailevel) && ((p2bodydist x <= 90 + (random % 20)) && (random < (ailevel * 3))))
value = 106
;---------------------------------------------------------------------------
[State 0]
type = ChangeState
triggerall = power >= 200
triggerall = ctrl = 1
triggerall = statetype != A        ; ← 禁止空中
trigger1 = command = "x"
value = 201
;---------------------------------------------------------------------------
[state 0]
type = changestate
triggerall = (power >= 200)
triggerall = pos y =0
triggerall = time >= 5
triggerall = ctrl = 1
trigger1 = command = "holdback"  && command  = "z"
trigger2 = ((ailevel) && ((p2bodydist x <= 90 + (random % 20)) && (random < (ailevel * 3))))
value = 107
;---------------------------------------------------------------------------
; z
[state 0]
type = changestate
triggerall = (power >= 200)
triggerall = time >= 5
triggerall = ctrl = 1
trigger1 = command  = "z"
trigger2 = ((ailevel) && ((p2bodydist x <= 90 + (random % 20)) && (random < (ailevel * 3))))
value = 105
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------

[State -1, Down A]
type = ChangeState
triggerall = (command = "a") && (command = "holddown") && (statetype != A)
trigger1 = ctrl
value = 240

[State -1, Down B]
type = ChangeState
triggerall = (command = "b") && (command = "holddown") && (statetype != A)
trigger1 = ctrl
value = 350

[State -1, Down C]
type = ChangeState
triggerall = (command = "c") && (command = "holddown") && (statetype != A)
trigger1 = ctrl
value = 410

[State -1, A]
type = ChangeState
triggerall = (command = "a") && (statetype != A)
trigger1 = ctrl
value = 200

[State -1, B]
type = ChangeState
triggerall = (command = "b") && (statetype != A)
trigger1 = ctrl
value = 300

[State -1, C]
type = ChangeState
triggerall = (command = "back_c") && (statetype != A)
trigger1 = ctrl
value = 400

[State -1, C]
type = ChangeState
triggerall = (command = "c") && (statetype != A)
trigger1 = ctrl
value = 420

[State -1, Power Charge]
type = ChangeState
triggerall = (power < 4000) && (command = "s") && (command != "holddown") && (statetype != A)
trigger1 = ctrl
value = 500

[State -1, A Aire]
type = ChangeState
triggerall = (command = "a") && (statetype = A)
trigger1 = ctrl
value = 600

[State -1, B Aire]
type = ChangeState
triggerall = (command = "b") && (statetype = A)
trigger1 = ctrl
value = 610

[State -1, C Aire]
type = ChangeState
triggerall = (command = "c") && (statetype = A)
trigger1 = ctrl
value = 620
