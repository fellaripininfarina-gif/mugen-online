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

;-| Custom Commands |-------------------------------------------------------

[Command]
name="BLauncher"
Command=/$DF,b
time= 15


;-| EX |-------------------------------------------------------
[command]
name = "EX 2"
command = ~D,DF,F,b+c
time = 15

[command]
name = "EX 1"
command = ~D,DF,F,a+b
time = 15
;-| Supers |-------------------------------------------------------

[command]
name = "SUPER1"
command = ~D,DF,F,D,DF,F,a+b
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
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
triggerall = var(5) = 0
triggerall = stateno != 60
triggerall = stateno != 70
value = 60
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
triggerall = var(5) = 0
triggerall = stateno != 60
triggerall = stateno != 70
value = 70
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl

; Super Jump
[State -1, Super Jump]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl

; Air Dash Forward
[State -1, Air Dash Forward]
type = ChangeState
triggerall = !ailevel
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
triggerall = !ailevel
triggerall = stateno != 100
triggerall = stateno != 110
value = 110
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------

;===========================================================================
;SUPERS:
;===========================================================================
; Ex Kikosho
[State -1, Ex Kikosho]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
Triggerall = power >= 500
value = 1600
triggerall = command = "EX 1"
Triggerall = statetype != A  
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3 = stateno = 1001 && helper(450),MoveContact

; Kikosho Max
[State -1, Kikosho Max]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
Triggerall = power >= 3000
value = 3000
Triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3 = stateno = 1401 && movecontact
trigger4 = stateno = 1701 && movecontact

; Kikosho Max
[State -1, Kikosho Max]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
Triggerall = power >= 3000
value = 3200
Triggerall = command = "x"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

; Hosenko
[State -1, Hosenko]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
Triggerall = power >= 3000
value = 3100
Triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3 = stateno = 1401 && movecontact
trigger4 = stateno = 1701 && movecontact
;===========================================================================
;SPECIALS:
;===========================================================================
;---------------------------------------------------------------------------
; Kikoken
[State -1, Kikoken]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
triggerall = numhelper(450) = 0
value = 400
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3=stateno=425&&movecontact
;---------------------------------------------------------------------------
; Ex Lighting Kick
[State -1, Ex Lighting Kick]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
Triggerall = power >= 500
value = 1700
triggerall = command = "EX 2"
Triggerall = statetype = S
trigger1 = ctrl
trigger2 = numhelper(700) > 0

; Push
[State -1, Push]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
Triggerall = power >= 500
value = 1100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Tenshokyaku
[State -1, Tenshokyaku]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
Triggerall = power >= 1000
value = 1200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Spinning Bird Kick
[State -1, Spinning Bird Kick]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
Triggerall = power >= 1500
value = 1300
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

; Spinning Bird Kick
[State -1, Spinning Bird Kick]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
Triggerall = power >= 1500
value = 1350
triggerall = command = "SPECIAL 4"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3=stateno=600&&movecontact
trigger4=stateno=605&&movecontact
trigger5=stateno=610&&movecontact
;---------------------------------------------------------------------------
; Hoyokusen Air
[State -1, Hoyokusen]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
Triggerall = power >= 1000
value = 1425
Triggerall = statetype = A
triggerall = command = "SPECIAL 5"
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3=stateno=600&&movecontact
trigger4=stateno=605&&movecontact
trigger5=stateno=610&&movecontact

; Hoyokusen
[State -1, Hoyokusen]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
Triggerall = power >= 1000
value = 1400
Triggerall = statetype != A
triggerall = command = "SPECIAL 5"
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3=stateno=205&&movecontact
trigger4=stateno=210&&movecontact
trigger5=stateno=215&&movecontact
trigger6=stateno=305&&movecontact
trigger7=stateno=310&&movecontact
trigger8=stateno=420&&movecontact
trigger9=stateno=425&&movecontact
;---------------------------------------------------------------------------
; Shichisei Senkuu Kyaku
[State -1, Shichisei Senkuu Kyaku]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
triggerall = numhelper(1550) = 0
Triggerall = power >= 1500
value = 1500
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
; Low Punch
[State -1, Down + A Low Punch]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
value = 220
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl

; Overhead Punch
[State -1, Fwd + A Low Punch]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
value = 260
triggerall = command = "holdfwd"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl


; DownFwd + D Launcher
[State -1, HownFwd + D Launcher]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
value = 320
triggerall = command = "BLauncher"
Triggerall = statetype != A
trigger1 = ctrl

; Low Punch
[State -1, Down + B Low Kick]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
value = 315
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl



; Low Punch
[State -1, Down + C SweepKick]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
value = 425
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, Drive Dance]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
Triggerall = power >= 250
Triggerall = statetype != A
triggerall = command = "hold_z"
trigger1 = ctrl
value = 1800
;---------------------------------------------------------------------------
; A
[State -1, A]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
value = 200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl

; A
[State -1, A]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
Triggerall = power >= 500
value = 240
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B
[State -1, B]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
value = 300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
;; C
;[State -1, C]
;type = ChangeState
;Triggerall = power >= 200
;value = 400
;triggerall = command = "c"
;Triggerall = statetype != A
;trigger1 = ctrl

; C
[State -1, C]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
value = 420
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
Triggerall = power < 4000
value = 500
triggerall = command = "s"
Trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
value = 600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B Aire
[State -1, B Aire]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
value = 610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
triggerall = ailevel=0 && roundstate = 2
value = 620
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl