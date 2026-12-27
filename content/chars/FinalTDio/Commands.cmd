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
name = "Super"
command = x
time = 30


[command]
name = "ULTIMATE"
command = a+b
time = 30

;-| Specials |-------------------------------------------------------
[command]
name = "SPECIAL 1"
command = ~D,DF,F,a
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
command = ~B,DB,D,DF,F,a
time = 30

[command]
name = "SPECIAL 8"
command = ~F,DF,D,DB,B,a
time = 30

[command]
name = "SPECIAL 9"
command = ~B,DB,D,DF,F,b
time = 30

[command]
name = "SPECIAL 10"
command = ~F,DF,D,DB,B,b
time = 30

[command]
name = "SPECIAL 11"
command = ~B,DB,D,DF,F,c
time = 30

[command]
name = "SPECIAL 12"
command = ~F,DF,D,DB,B,c
time = 30

[command]
name = "SPECIAL 13"
command =~F,a+c
time = 30

[command]
name = "SUPER MUDA"
command =~D,DF,F,z
time = 30

[command]
name = "HIGH MUDA"
command =~D,DB,B,z
time = 30

[command]
name = "TIME"
command =~D,z
time = 10

[command]
name = "S 14"
command =~D,DF,F,y
time = 30

[command]
name = "S 15"
command =~D,DB,B,y
time = 30

[command]
name = "A+B"
command =~a+b
time = 30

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
[Statedef -1]
;===========================================================================
;---------------------------Basicos-----------------------------------------
;---------------------------------------------------------------------------
; Air Dash Forward

[State -1, The World]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = numhelper(340) = 0
triggerall = numhelper(1370) = 0
triggerall = numhelper(1350) = 0
value = 8000
triggerall = command = "a"&&command = "b"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, The World]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = numhelper(340) = 0
triggerall = numhelper(1370) = 0
triggerall = numhelper(1350) = 0
value = 113645
triggerall = command = "c"&&command = "b"
Triggerall = statetype != A
trigger1 = ctrl


[State -1, Air Dash Forward]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = stateno != 100
triggerall = stateno != 110
value = 100
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Air Dash Backwards
[State -1, Air Dash Backwards]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = stateno != 100
triggerall = stateno != 110
value = 110
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = var(5) = 0
triggerall = stateno != 60
triggerall = stateno != 70
value = 60
trigger1 = command = "FF"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = var(5) = 0
triggerall = stateno != 60
triggerall = stateno != 70
value = 70
trigger1 = command = "BB"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl
;===========================================================================
;===========================================================================
;SPECIALS:
;===========================================================================
; Space Ripper Stingy Eyes
[State -1, Space Ripper Stingy Eyes]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
value = 1000
triggerall = command =  "c" && command = "holddown"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 240 && movecontact
trigger7 = stateno = 300 && helper(340),movecontact
trigger8 = stateno = 310 && helper(340),movecontact
trigger9 = stateno = 320 && helper(340),movecontact
trigger10 = stateno = 330 && helper(340),movecontact
trigger11 = stateno = 400 && helper(340),movecontact
trigger12 = stateno = 410 && helper(340),movecontact
trigger13 = stateno = 420 && helper(340),movecontact
;---------------------------------------------------------------------------
; Knife Throw
[State -1, Knife Throw]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
Triggerall = power >= 1000
value = 3000
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 240 && movecontact
trigger7 = stateno = 300 && helper(340),movecontact
trigger8 = stateno = 310 && helper(340),movecontact
trigger9 = stateno = 320 && helper(340),movecontact && time > 20
trigger10 = stateno = 330 && helper(340),movecontact
trigger11 = stateno = 400 && helper(340),movecontact
trigger12 = stateno = 410 && helper(340),movecontact
trigger13 = stateno = 420 && helper(340),movecontact
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; Checkmate
[State -1, Checkmate]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = helper(340),stateno != 345
triggerall = helper(340),stateno != 161
triggerall = numhelper(1350) = 0
Triggerall = power >= 1000
value = 1200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 300 && helper(340),movecontact
trigger6 = stateno = 310 && helper(340),movecontact
trigger7 = stateno = 320 && helper(340),movecontact
trigger8 = stateno = 400 && helper(340),movecontact
trigger9 = stateno = 410 && helper(340),movecontact
trigger10 = stateno = 420 && helper(340),movecontact

[State -1, Checkmate]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = helper(340),stateno != 345
triggerall = helper(340),stateno != 161
triggerall = numhelper(1350) = 1
TRIGGERALL =  NUMHELPER(1150)<=18
TRIGGERALL=NUMHELPER(1250)=0
Triggerall = power >= 1000
value = 1203
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 300 && helper(340),movecontact
trigger6 = stateno = 310 && helper(340),movecontact
trigger7 = stateno = 320 && helper(340),movecontact
trigger8 = stateno = 400 && helper(340),movecontact
trigger9 = stateno = 410 && helper(340),movecontact
trigger10 = stateno = 420 && helper(340),movecontact

;---------------------------------------------------------------------------
; The World
[State -1, The World]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = helper(340),stateno != 345
triggerall = helper(340),stateno != 161
triggerall = numhelper(340) = 0
triggerall = numhelper(1370) = 0
triggerall = numhelper(1350) = 0
Triggerall = power >= 3000
value = 1300
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl




[State -1, The World]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = helper(340),stateno != 345
triggerall = helper(340),stateno != 161
triggerall = numhelper(340) = 0
triggerall = numhelper(1370) = 0
triggerall = numhelper(1350) = 0
Triggerall = power >= 3000
value = 13000
triggerall = command = "SPECIAL 4"
Triggerall = statetype = A
trigger1 = ctrl

[State -1, The World]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = helper(340),stateno != 345
triggerall = helper(340),stateno != 161
triggerall = numhelper(340) = 0
triggerall = numhelper(1370) = 0
triggerall = numhelper(1350) = 0
Triggerall = power >= 1500
value = 1800
triggerall = command = "S 15"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, The World]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = helper(340),stateno != 345
triggerall = helper(340),stateno != 161
triggerall = numhelper(340) = 0
triggerall = numhelper(1370) = 0
Triggerall = power >= 2500
value = 1900
triggerall = command = "S 14"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, The World]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = helper(340),stateno != 345
triggerall = helper(340),stateno != 161
triggerall = numhelper(340) = 0
triggerall = numhelper(1370) = 0
Triggerall = power >= 1250
value = 1936
triggerall = command = "z"&& command = "holddown" 
Triggerall = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
; SUPER

[State -1, U]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = helper(340),stateno != 345
triggerall = helper(340),stateno != 161
triggerall = numhelper(340) = 0
triggerall = numhelper(1370) = 0
triggerall = p2stateno != [5110,5120]
triggerall = numhelper(1350) = 0
Triggerall = life >=1000
Triggerall = power >=8000
value = 30100
triggerall = command = "Super" && command = "holddown" 
Triggerall = statetype != A
trigger1 = ctrl


[State -1, SUPER]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = helper(340),stateno != 345
triggerall = helper(340),stateno != 161
triggerall = numhelper(340) = 0
triggerall = numhelper(1370) = 0
triggerall = p2stateno != [5110,5120]
triggerall = numhelper(1350) = 0
Triggerall = power >= 4000
value = 20100
triggerall = command = "Super"
Triggerall = statetype != A
trigger1 = ctrl



;---------------------------------------------------------------------------
; MUDA MUDA MUDA!
[State -1, MUDA MUDA MUDA!]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = helper(340),stateno != 345
triggerall = helper(340),stateno != 161
Triggerall = power >= 2000
value = 2200
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 300 && helper(340),movecontact
trigger7 = stateno = 310 && helper(340),movecontact
trigger8 = stateno = 320 && helper(340),movecontact
trigger9 = stateno = 400 && helper(340),movecontact
trigger10 = stateno = 410 && helper(340),movecontact
trigger11 = stateno = 420 && helper(340),movecontact



[State -1, Checkmate]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = helper(340),stateno != 345
triggerall = helper(340),stateno != 161
Triggerall = power >= 1000
value = 1450
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 300 && helper(340),movecontact
trigger6 = stateno = 310 && helper(340),movecontact
trigger7 = stateno = 320 && helper(340),movecontact
trigger8 = stateno = 400 && helper(340),movecontact
trigger9 = stateno = 410 && helper(340),movecontact
trigger10 = stateno = 420 && helper(340),movecontact



[State -1, Checkmate]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
Triggerall = power >= 1000
value = 145000
trigger1 = command = "SUPER MUDA"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, Checkmate]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
Triggerall = power >= 1000
value = 1145000
trigger1 = command = "SUPER MUDA"
Triggerall = statetype = A
trigger1 = ctrl


[State -1, Checkmate]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
Triggerall = power >= 1500
value = 1450000
trigger1 = command = "HIGH MUDA"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, Checkmate]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
Triggerall = power >= 1500
value = 11450000
trigger1 = command = "HIGH MUDA"
Triggerall = statetype = A
trigger1 = ctrl

[State -1, Down+B]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
value = 382
TRIGGERALL=POWER>=500
triggerall = command = "y" && command = "z" 
trigger1 = ctrl

[State -1, Checkmate]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
TRIGGERALL=NUMHELPER(1150)<20
TRIGGERALL=NUMHELPER(1250)=0
Triggerall = power >= 1000
value = 1100
trigger1 = command = "z"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, Checkmate]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = helper(340),stateno != 345
triggerall = helper(340),stateno != 161
Triggerall = power >= 1000
value = 14500
triggerall = command = "SPECIAL 5"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 300 && helper(340),movecontact
trigger6 = stateno = 310 && helper(340),movecontact
trigger7 = stateno = 320 && helper(340),movecontact
trigger8 = stateno = 400 && helper(340),movecontact
trigger9 = stateno = 410 && helper(340),movecontact
trigger10 = stateno = 420 && helper(340),movecontact

;---------------------------------------------------------------------------
; Blend
[State -1, Blend]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
Triggerall = power >= 1000
value = 1180
TRIGGERALL=NUMHELPER(1350)=0
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 300 && helper(340),movecontact
trigger7 = stateno = 310 && helper(340),movecontact
trigger8 = stateno = 320 && helper(340),movecontact
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;--------------------------------------------------------------------------
;---------------------------------------------------------------------------
; Down + B






[State -1, Down+B]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
value = 380
triggerall = command = "y" ;&& command = "holddown" 
Triggerall = statetype != A
trigger1 = ctrl



[State -1, Down+B]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
value = 307
TRIGGERALL=NUMHELPER(345)=0
triggerall = command = "b" && command = "holddown" 
Triggerall = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------



;---------------------------------------------------------------------------

[State -1, Down+START]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
value = 379
triggerall = command = "s" && command = "holddown" 
Triggerall = statetype != A
trigger1 = ctrl

[State -1, A]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
value = 250
triggerall = command = "a"&& command = "holddown" 
Triggerall = statetype != A
trigger1 = ctrl
; A
[State -1, A]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
value = 200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl



;---------------------------------------------------------------------------
; B
[State -1, B]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = helper(340),stateno != 345
triggerall = helper(340),stateno != 161
TRIGGERALL=VAR(40)<1
value = 300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
;Triggerall = power >= 500
triggerall = helper(340),stateno != 345
triggerall = helper(340),stateno != 161
TRIGGERALL=NUMHELPER(340)=0
value = 372
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = numhelper(1350) = 0
Triggerall = power < 10000
value = 500
triggerall = command = "s"
Trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
value = 601
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B Aire
[State -1, B Aire]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = NUMhelper(340)=0
triggerall = helper(340),stateno != 345
triggerall = helper(340),stateno != 161
value = 610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
triggerall = !ishelper
triggerall = ailevel = 0
triggerall = NUMhelper(340)=0
triggerall = helper(340),stateno != 345
triggerall = helper(340),stateno != 161
value = 373
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl


;===============================================================================
;[State 0, Dash Forward]
;type = ChangeState
;triggerall = statetype != A
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x > 50
;trigger1 = random < (ailevel * 100)/6
;value = 60
;
;[State 0, Dash Backwards]
;type = ChangeState
;triggerall = statetype != A
;triggerall = backedgebodydist > 50
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x < 50 && p2movetype = A
;triggerall = p2bodydist x < 50 && p2movetype = H
;trigger1 = random < (ailevel * 100)/4
;value = 70
;
;[State 0, Air Dash Forward]
;type = ChangeState
;triggerall = statetype = A
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x > 50
;trigger1 = random < (ailevel * 100)/6
;value = 100
;
;[State 0, Air Dash Backwards]
;type = ChangeState
;triggerall = statetype = A
;triggerall = backedgebodydist > 50
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x < 50 && p2movetype = A
;trigger1 = random < (ailevel * 100)/4
;value = 110
;
;[State 0, Guard]
;type = ChangeState
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = (p2bodydist x < 50 && p2movetype = A) || (enemy,numproj > 0)
;trigger1 = random < (ailevel * 100)/2
;value = ifelse(statetype = A,132,130)
;
;[State 0, Power Charge]
;type = ChangeState
;triggerall = numhelper(1350) = 0
;triggerall = statetype != A
;triggerall = power < 3000
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x > 100
;trigger1 = random < (ailevel * 100)/4
;value = 500
;
;[State 0, Power Charge End]
;type = ChangeState
;triggerall = time >= 12
;triggerall = stateno = 500
;triggerall = ailevel > 0
;trigger1 = (p2bodydist x < 50) || (enemy,numproj > 0)
;trigger2 = power = 3000
;value = 501
;
;[State 0, A]
;type = ChangeState
;triggerall = statetype != A
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x < 30
;trigger1 = random < (ailevel * 100)
;value = 200
;
;[State 0, A]
;type = ChangeState
;triggerall = statetype != A
;triggerall=power>3000
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x < 30
;trigger1 = random < (ailevel * 100)
;value = 20000
;[State 0, A]
;type = ChangeState
;triggerall = statetype != A
;triggerall=life<400
;triggerall=power>1000
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x < 50
;trigger1 = random < (ailevel * 100)
;value = 20000
;[State 0, B]
;type = ChangeState
;triggerall = helper(340),stateno != 345
;triggerall = helper(340),stateno != 161
;triggerall = statetype != A
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x < 30
;trigger1 = random < (ailevel * 100)
;value = 300
;[State 0, A]
;type = ChangeState
;triggerall = statetype != A
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x > 100
;trigger1 = random < (ailevel * 100)/4
;value = 1450
;
;[State 0, C]
;type = ChangeState
;triggerall = helper(340),stateno != 345
;triggerall = helper(340),stateno != 161
;triggerall = statetype != A
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x < 30
;trigger1 = random < (ailevel * 100)
;value = 3000
;
;[State 0, A Aire]
;type = ChangeState
;triggerall = statetype = A
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x < 30
;trigger1 = random < (ailevel * 100)
;value = 600
;
;[State 0, B Aire]
;type = ChangeState
;triggerall = helper(340),stateno != 345
;triggerall = helper(340),stateno != 161
;triggerall = statetype = A
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x < 30
;trigger1 = random < (ailevel * 100)
;value = 610
;
;[State 0, C Aire]
;type = ChangeState
;triggerall = helper(340),stateno != 345
;triggerall = helper(340),stateno != 161
;triggerall = statetype = A
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x < 30
;trigger1 = random < (ailevel * 100)
;value = 1110
;
;[State 0, Space Ripper Stingy Eyes]
;type = ChangeState
;triggerall = power >= 500
;triggerall = statetype != A
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x >= 100
;trigger1 = random < (ailevel * 100)/4
;value = 1000
;[State 0, Knife Throw]
;type = ChangeState
;triggerall = power >= 500
;triggerall = statetype != A
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x >= 60
;trigger1 = random < (ailevel * 100)/4
;value = 1180
;[State -1, I stopped time...]
;type = ChangeState
;triggerall = (enemynear(var(59)),stateno != [5200,5210]) && (enemynear(var(59)),stateno != [5100,5150]) && (enemynear(var(59)),statetype !=L) && (enemynear(var(59)),stateno !=5120) && (enemynear(var(59)), stateno !=[455,457]) && (cond(numhelper(1350),1,enemynear(var(59)), stateno != 1005))
;triggerall = !numhelper(340) && !numhelper(1350) && power >= 1000 && statetype != A && !numhelper(1370)
;triggerall = ailevel > 3 && roundstate = 2 && numenemy && (enemynear(var(59)),stateno!=[1255,1258])
;triggerall = ctrl || stateno = 61 || stateno = 20 || StateNo = 52
;trigger1 = p2bodydist x = [(cond(enemynear(var(59)), movetype = H,-5,20)+cond((numhelper(1350)),0,((floor((enemynear(var(59)),vel x)*(6)))))),350]
;trigger1 = p2bodydist y = [-45-(!numhelper(1350) && enemynear(var(59)), movetype = H)*floor(10*(enemynear(var(59)),Vel Y)+(10*(10+1)/2)*fvar(20)),cond((enemynear(var(59)),statetype =A && enemynear(var(59)), movetype = H),-25,0)-(!numhelper(1350) && enemynear(var(59)), movetype = H)*floor(10*(enemynear(var(59)),Vel Y)+(10*(10+1)/2)*fvar(20))]
;trigger1 = random < ((50-50*(power = [1000,1499])+50*(power = [2000,2999])+50*(power >= const(data.power))+100*(enemynear(var(59)), movetype = A && p2bodydist x > 120)+120*(life<lifemax/2)+400*((enemynear(var(59)),statetype = A && enemynear(var(59)), movetype = H)))*(AIlevel ** 2 / 64.0))
;trigger2 = PlayerIdExist(helper(33333333),var(3))
;trigger2 = PlayerID(helper(33333333),var(3)), pos y > -60 || PlayerID(helper(33333333),var(3)), vel y > 0
;trigger2 = PlayerID(helper(33333333),var(3)), vel x != 0 
;trigger2 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) = [10,230]
;trigger2 = random < ((300+200*(life<=lifemax/2))*(AILevel ** 2 / 64.0))
;trigger2 = ailevel > 4 && p2bodydist x > 150
;value = 1300
;
;[State -1, Jump Star Platinum]
;type = changestate
;triggerall = AILevel && numenemy && roundstate = 2
;triggerall = statetype != A && (ctrl || stateno = 501 || stateno = 20 || ((stateno = 61 && (p2bodydist x = [50,100]) || stateno = 70)))
;trigger1 = enemynear(var(59)),statetype = A && (p2bodydist x = [0,cond((enemynear(var(59)), vel x >= 1 || enemynear(var(59)), vel x <= -1),50,70)]) && (p2dist y = [-150,cond(enemynear(var(59)),vel y > 0.5,-75,cond(enemynear(var(59)), vel y < -0.5,-40,0))])
;trigger1 = !(enemynear(var(59)),movetype = A) && random < ((10-160*(enemynear(var(59)), pos y >= -45 && !numhelper(1350)))*(AILevel ** 2 / 64.0))
;trigger1 = enemynear(var(59)), vel x > 0.5 || enemynear(var(59)), vel x < 0.5 || numhelper(1350)
;trigger2 = numexplod(33330001) = 1
;trigger2 = sysvar(1) = 1 && ailevel > 4
;trigger2 = random < ((300)*(AILevel ** 2 / 64.0))
;trigger3 = PlayerIDExist(helper(33333333),var(3))
;trigger3 = PlayerID(helper(33333333),var(3)), pos y > -60
;trigger3 = PlayerID(helper(33333333),var(3)), vel x != 0.0
;trigger3 = cond(numhelper(33333333),helper(33333333), cond(1, var(20) := 2, 0), 0)
;trigger3 = cond(helper(33333333),numexplod((helper(33333333),var(20)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(20)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
;trigger3 = ceil(((PlayerID(helper(33333333),var(3)), pos x - pos x)* facing) / PlayerID(helper(33333333),var(3)), vel x ) = floor(abs(const(velocity.jump.y)) / const(movement.yaccel))
;trigger3 = random < ((300)*(AILevel ** 2 / 64.0))
;trigger3 = ailevel >= 5 && !numhelper(1350)
;trigger4 = enemynear(var(59)),movetype = A && (p2bodydist x = [50,160])
;trigger4 = random < ((300)*(AILevel ** 2 / 64.0))
;trigger4 = ailevel > 3 && !numhelper(1350)
;trigger5 = numhelper(1350)
;trigger5 = enemynear(var(59)),statetype = A && enemynear(var(59)),movetype = A
;trigger5 = random < ((350)*(AILevel ** 2 / 64.0))
;trigger5 = (p2bodydist x =[-25,60]) &&  enemynear(var(59)), pos y < -40
;value = 40
;[State 0, Knife Throw]
;type = ChangeState
;triggerall = power >= 500
;triggerall = statetype != A
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x >= 100
;trigger1 = random < (ailevel * 100)/4
;value = 1100
;[State 0, Knife Throw]
;type = ChangeState
;triggerall = power >= 2000
;triggerall = statetype != A
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x <= 50
;trigger1 = random < (ailevel * 100)/4
;value = 2100
;[State 0, Checkmate!]
;type = ChangeState
;triggerall = helper(340),stateno != 345
;triggerall = helper(340),stateno != 161
;triggerall = numhelper(1350) = 0
;triggerall = power >= 1500
;triggerall = statetype != A
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x < 50
;trigger1 = random < (ailevel * 100)
;value = 1200
;
;[State 0, The World]
;type = ChangeState
;triggerall = numhelper(1370) = 0
;triggerall = p2stateno != [5110,5120]
;triggerall = numhelper(340) = 0
;triggerall = numhelper(1350) = 0
;Triggerall = power >= 1500
;triggerall = statetype != A
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x = [50,300]
;trigger1 = random < (ailevel * 100)/2
;value = 1300
;
;[State 0, MUDA MUDA MUDA!]
;type = ChangeState
;triggerall = helper(340),stateno != 345
;triggerall = helper(340),stateno != 161
;Triggerall = power >= 1500
;triggerall = statetype != A
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x < 50
;trigger1 = random < (ailevel * 100)/2
;value = 2100
;
;[State 0, Blend]
;type = ChangeState
;Triggerall = power >= 1000
;triggerall = statetype != A
;triggerall = ailevel > 0 && roundstate = 2
;triggerall = ctrl
;triggerall = p2bodydist x < 50
;trigger1 = random < (ailevel * 100)*1.25
;value = 1500