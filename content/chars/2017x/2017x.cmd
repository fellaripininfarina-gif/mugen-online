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
Command = ~D,U
time = 10

;-| ULTIMATE |-------------------------------------------------------

[Command]
name = "ULTIMATE"
Command = ~D,DF,F,D,DF,F,a+b
time = 30

;-| Supers |-------------------------------------------------------

[Command]
name = "SUPER FWD+A"
Command = ~D,DF,F,D,DF,F,a
time = 30

[Command]
name = "SUPER BACK+A"
Command = ~D,DB,B,D,DB,B,a
time = 30

[Command]
name = "SUPER FWD+B"
Command = ~D,DF,F,D,DF,F,b
time = 30

[Command]
name = "SUPER BACK+B"
Command = ~D,DB,B,D,DB,B,b
time = 30

[Command]
name = "SUPER FWD+C"
Command = ~D,DF,F,D,DF,F,c
time = 30

[Command]
name = "SUPER BACK+C"
Command = ~D,DB,B,D,DB,B,c
time = 30

;-| Specials |-------------------------------------------------------
[Command]
name = "SPECIAL 1"
Command = ~D,DF,F,a
time = 15

[Command]
name = "SPECIAL 2"
Command = ~D,DB,B,a
time = 15

[Command]
name = "SPECIAL 3"
Command = ~D,DF,F,b
time = 15

[Command]
name = "SPECIAL 4"
Command = ~D,DB,B,b
time = 15

[Command]
name = "SPECIAL 5"
Command = ~D,DF,F,c
time = 15

[Command]
name = "SPECIAL 6"
Command = ~D,DB,B,c
time = 15

[Command]
name = "SPECIAL 7"
Command = ~B,DB,D,DF,F,a
time = 30

[Command]
name = "SPECIAL 8"
Command = ~F,DF,D,DB,B,a
time = 30

[Command]
name = "SPECIAL 9"
Command = ~B,DB,D,DF,F,b
time = 30

[Command]
name = "SPECIAL 10"
Command = ~F,DF,D,DB,B,b
time = 30

[Command]
name = "SPECIAL 11"
Command = ~B,DB,D,DF,F,c
time = 30

[Command]
name = "SPECIAL 12"
Command = ~F,DF,D,DB,B,c
time = 30

[Defaults]

;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF"     ;Required (do not remove)
Command = F, F
time = 10

[Command]
name = "BB"     ;Required (do not remove)
Command = B, B
time = 10
;-| 2/3 Button Combination |-----------------------------------------------
[Command]
name = "recovery" ;Required (do not remove)
Command = x+y
time = 1

[Command]
name = "recovery"
Command = y+z
time = 1

[Command]
name = "recovery"
Command = x+z
time = 1

[Command]
name = "recovery"
Command = a+b
time = 1

[Command]
name = "recovery"
Command = b+c
time = 1

[Command]
name = "recovery"
Command = a+c
time = 1
;-| Dir + Button |---------------------------------------------------------
[Command]
name = "back_x"
Command = /$B,x
time = 1

[Command]
name = "back_y"
Command = /$B,y
time = 1

[Command]
name = "back_z"
Command = /$B,z
time = 1

[Command]
name = "down_x"
Command = /$D,x
time = 1

[Command]
name = "down_y"
Command = /$D,y
time = 1

[Command]
name = "down_z"
Command = /$D,z
time = 1

[Command]
name = "fwd_x"
Command = /$F,x
time = 1

[Command]
name = "fwd_y"
Command = /$F,y
time = 1

[Command]
name = "fwd_z"
Command = /$F,z
time = 1

[Command]
name = "up_x"
Command = /$U,x
time = 1

[Command]
name = "up_y"
Command = /$U,y
time = 1

[Command]
name = "up_z"
Command = /$U,z
time = 1

[Command]
name = "back_a"
Command = /$B,a
time = 1

[Command]
name = "back_b"
Command = /$B,b
time = 1

[Command]
name = "back_c"
Command = /$B,c
time = 1

[Command]
name = "down_a"
Command = /$D,a
time = 1

[Command]
name = "down_b"
Command = /$D,b
time = 1

[Command]
name = "down_c"
Command = /$D,c
time = 1

[Command]
name = "fwd_a"
Command = /$F,a
time = 1

[Command]
name = "fwd_b"
Command = /$F,b
time = 1

[Command]
name = "fwd_c"
Command = /$F,c
time = 1

[Command]
name = "up_a"
Command = /$U,a
time = 1

[Command]
name = "up_b"
Command = /$U,b
time = 1

[Command]
name = "up_c"
Command = /$U,c
time = 1
;-| Single Button |---------------------------------------------------------
[Command]
name = "a"
Command = a
time = 1

[Command]
name = "b"
Command = b
time = 1

[Command]
name = "c"
Command = c
time = 1

[Command]
name = "x"
Command = x
time = 1

[Command]
name = "y"
Command = y
time = 1

[Command]
name = "z"
Command = z
time = 1

[Command]
name = "s"
Command = s
time = 1
;-| Single Dir |------------------------------------------------------------
[Command]
name = "fwd" ;Required (do not remove)
Command = $F
time = 1

[Command]
name = "downfwd"
Command = $DF
time = 1

[Command]
name = "down" ;Required (do not remove)
Command = $D
time = 1

[Command]
name = "downback"
Command = $DB
time = 1

[Command]
name = "back" ;Required (do not remove)
Command = $B
time = 1

[Command]
name = "upback"
Command = $UB
time = 1

[Command]
name = "up" ;Required (do not remove)
Command = $U
time = 1

[Command]
name = "upfwd"
Command = $UF
time = 1
;-| Hold Button |--------------------------------------------------------------
[Command]
name = "hold_x"
Command = /x
time = 1

[Command]
name = "hold_y"
Command = /y
time = 1

[Command]
name = "hold_z"
Command = /z
time = 1

[Command]
name = "hold_a"
Command = /a
time = 1

[Command]
name = "hold_b"
Command = /b
time = 1

[Command]
name = "hold_c"
Command = /c
time = 1

[Command]
name = "hold_s"
Command = /s
time = 1
;-| Hold Dir |--------------------------------------------------------------
[Command]
name = "holdfwd" ;Required (do not remove)
Command = /$F
time = 1

[Command]
name = "holddownfwd"
Command = /$DF
time = 1

[Command]
name = "holddown" ;Required (do not remove)
Command = /$D
time = 1

[Command]
name = "holddownback"
Command = /$DB
time = 1

[Command]
name = "holdback" ;Required (do not remove)
Command = /$B
time = 1

[Command]
name = "holdupback"
Command = /$UB
time = 1

[Command]
name = "holdup" ;Required (do not remove)
Command = /$U
time = 1

[Command]
name = "holdupfwd"
Command = /$UF
time = 1
;---------- Comandos de la Inteligencia Artificial-----------------
; Comandos activadores
[Command]
name = "AI Prueba"
Command = y+z ; con el botï¿½n A+B activamos la AI
time = 1

[Command]
name = "AI desactivado"
Command = b+c ; Con el boton B+C desactivamos la AI
time = 1
;---------------------------------------------------------------------------
[Statedef -1]
;===========================================================================
;---------------------------Basicos-----------------------------------------
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
TriggerALL = AiLevel = 0
triggerall = Stateno != 60
triggerall = Stateno != 70
value = 60
trigger1 = Command = "FF"
trigger1 = StateType != A
trigger1 = Ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
TriggerALL = AiLevel = 0
triggerall = Stateno != 60
triggerall = Stateno != 70
value = 70
trigger1 = Command = "BB"
trigger1 = StateType != A
trigger1 = Ctrl
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
Type = ChangeState
TriggerALL = AiLevel = 0
Value = 80
Trigger1 = Command = "Super Jump"
Trigger1 = StateType = S
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Air Dash Forward
[State -1, Air Dash Forward]
type = ChangeState
TriggerALL = AiLevel = 0
triggerall = Stateno != 110
triggerall = Stateno != 115
value = 110
trigger1 = Command = "FF"
trigger1 = StateType = A
trigger1 = Ctrl
;---------------------------------------------------------------------------
; Air Dash Backwards
[State -1, Air Dash Backwards]
type = ChangeState
TriggerALL = AiLevel = 0
triggerall = stateno != 110
triggerall = stateno != 115
value = 115
trigger1 = Command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
;===========================================================================
;Ultimate:
;===========================================================================
;---------------------------------------------------------------------------
; Subterfuge Ultimate
[State -1, Subterfuge Ultimate]
Type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
Triggerall = power >= 3000
Value = 3000
Triggerall = Command = "x" || Command = "ULTIMATE"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0
;---------------------------------------------------------------------------

; TENTH TORCH (2017X And Faker) P2 Life Down
[State -1, TENTH TORCH (2017X And Faker)]
Type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 1
triggerall = EnemyNear,life < 600
Triggerall = power >= 3000
triggerall = numhelper(1850) = 0
Value = 3200
Triggerall = Command = "holddown"
Triggerall = Command = "x"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0

; TENTH TORCH (2017X And Faker) P1 Life Down
[State -1, TENTH TORCH (2017X And Faker)]
Type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 1
triggerall = Life < 600
Triggerall = power >= 3000
triggerall = numhelper(1850) = 0
Value = 3200
Triggerall = Command = "holddown"
Triggerall = Command = "x"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0
;---------------------------------------------------------------------------
; Exploding Fire X
[State -1, Exploding Fire X]
Type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 1
Triggerall = power >= 3000
Value = 3100
Triggerall = Command = "x" || Command = "ULTIMATE"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0

; Inner Blaze Unleashed X
[State -1, Inner Blaze Unleashed X]
Type = ChangeState
triggerall = var(2) = 1
triggerall = var(3) = 0
Triggerall = power >= 3000
Value = 3300
Triggerall = Command = "x" || Command = "ULTIMATE"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0
;===========================================================================
;SKILL:
;===========================================================================
;---------------------------------------------------------------------------
; Aren't We Having Fun?
[State -1, Aren't We Having Fun?]
Type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
Triggerall = power >= 1000
Value = 1000
Triggerall = Command = "SPECIAL 1"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0

; Aren't We Having Fun? (Aire)
[State -1, Aren't We Having Fun? (Aire)]
Type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
Triggerall = power >= 1000
Value = 1005
Triggerall = Command = "SPECIAL 1"
Triggerall = StateType = A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0

; Fire Catapult
[State -1, Fire Catapult]
Type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 1
Triggerall = power >= 1000
Value = 22000
Triggerall = Command = "SPECIAL 1"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0

; Fire Catapult (Air)
[State -1, Fire Catapult (Air)]
Type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 1
Triggerall = power >= 1000
Value = 22005
Triggerall = Command = "SPECIAL 1"
Triggerall = StateType = A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0

; Ethereal Scream
[State -1, Ethereal Scream]
Type = ChangeState
triggerall = var(2) = 1
triggerall = var(3) = 0
Triggerall = power >= 1000
Value = 25400
Triggerall = Command = "SPECIAL 1"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0
;---------------------------------------------------------------------------
; Down With You
[State -1, Down With You]
Type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
triggerall = numhelper(1150) = 0
Triggerall = power >= 1000
Value = 1100
Triggerall = Command = "SPECIAL 6"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0

; Down With You (Aire)
[State -1, Down With You (Aire)]
Type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
triggerall = numhelper(1150) = 0
Triggerall = power >= 1000
Value = 1105
Triggerall = Command = "SPECIAL 6"
Triggerall = StateType = A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0

; Down With You
[State -1, Down With You]
Type = ChangeState
triggerall = var(2) = 1
triggerall = var(3) = 0
triggerall = numhelper(1150) = 0
Triggerall = power >= 1000
Value = 25100
Triggerall = Command = "SPECIAL 6"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0
;---------------------------------------------------------------------------
; 2017X Fire Blast
[State -1, 2017X Fire Blast]
Type = ChangeState
triggerall = var(3) = 1
triggerall = numhelper(1150) = 0
Triggerall = power >= 1000
Value = 22500
Triggerall = Command = "SPECIAL 6"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0

; 2017X Fire Blast
[State -1, 2017X Fire Blast]
Type = ChangeState
triggerall = var(3) = 1
triggerall = numhelper(1150) = 0
Triggerall = power >= 1000
Value = 22505
Triggerall = Command = "SPECIAL 6"
Triggerall = StateType = A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0
;---------------------------------------------------------------------------
;Boost
[State -1, Boost Combo]
type = ChangeState
triggerall = var(2) = 0
value = 1200
Triggerall = power >= 1000
triggerall = command = "SPECIAL 3"
trigger1 = ctrl
Trigger2 = numhelper(900) > 0

;Boost
[State -1, Boost Combo (Beast)]
type = ChangeState
triggerall = var(2) = 1
value = 25200
Triggerall = power >= 1000
triggerall = command = "SPECIAL 3"
trigger1 = ctrl
Trigger2 = numhelper(900) > 0
;---------------------------------------------------------------------------
; Claw Your Way Out
[State -1, Claw Your Way Out]
type = ChangeState
triggerall = var(2) = 1
Triggerall = power >= 1000
value = 25300
triggerall = command = "SPECIAL 4"
Triggerall = StateType != A
trigger1 = ctrl
trigger2 = numhelper(900) > 0
;---------------------------------------------------------------------------
; You Dare Shun Me?
[State -1, You Dare Shun Me?]
type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
Triggerall = power >= 1000
value = 1300
triggerall = command = "SPECIAL 4"
Triggerall = StateType != A
trigger1 = ctrl
trigger2 = numhelper(900) > 0


; You Dare Shun Me? (Aire)
[State -1,You Dare Shun Me? (Aire)]
Type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
Triggerall = power >= 1000
Value = 1305
triggerall = command = "SPECIAL 4"
Triggerall = StateType = A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0
;---------------------------------------------------------------------------
; Fire Combo
[State -1, Fire Combo]
type = ChangeState
triggerall = var(3) = 1
Triggerall = power >= 1000
value = 22300
triggerall = command = "SPECIAL 4"
Triggerall = StateType != A
trigger1 = ctrl
trigger2 = numhelper(900) > 0

; Fire Combo (Air)
[State -1, Fire Combo (Air)]
type = ChangeState
triggerall = var(3) = 1
Triggerall = power >= 1000
value = 22305
triggerall = command = "SPECIAL 4"
Triggerall = StateType = A
trigger1 = ctrl
trigger2 = numhelper(900) > 0
;---------------------------------------------------------------------------
; Fire Ball
[State -1, Fire Ball]
Type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
Triggerall = power >= 1000
Value = 1400
Triggerall = Command = "SPECIAL 5"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0

; Fire Ball (Aire)
[State -1, Fire Ball (Aire)]
Type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
Triggerall = power >= 1000
Value = 1402
Triggerall = Command = "SPECIAL 5"
Triggerall = StateType = A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0

; Fire Blasta
[State -1, Fire Blasta]
Type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 1
Triggerall = power >= 1000
Value = 22400
Triggerall = Command = "SPECIAL 5"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0

; Fire Blasta
[State -1, Fire Blasta (Aire)]
Type = ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 1
Triggerall = power >= 1000
Value = 22405
Triggerall = Command = "SPECIAL 5"
Triggerall = StateType = A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0

; Fire Blaste (Beast)
[State -1, Fire Blaste (Beast)]
Type = ChangeState
triggerall = var(2) = 1
triggerall = var(3) = 0
Triggerall = power >= 1000
Value = 25000
Triggerall = Command = "SPECIAL 5"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0
;---------------------------------------------------------------------------
; 2017X Combo Hunt
[State -1, 2017X Combo Hunt]
Type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1500
Value = 1500
Triggerall = Command = "SPECIAL 2"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0

; 2017X Combo Hunt (Air)
[State -1, 2017X Combo Hunt (Air)]
Type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1500
Value = 1506
Triggerall = Command = "SPECIAL 2"
Triggerall = StateType = A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0

; Apocalytic Dark Nova
[State -1, Apocalytic Dark Nova]
Type = ChangeState
triggerall = var(3) = 0
triggerall = var(2) = 1
Triggerall = power >= 1500
Value = 25500
Triggerall = Command = "SPECIAL 2"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0
;---------------------------------------------------------------------------
; Beast Form
[State -1, Beast Form]
type = ChangeState
triggerall = power >= 3000
triggerall = var(2) = 0 
triggerall = var(3) = 0
triggerall = var(3) != 1
triggerall = Life < 650
value = 705
triggerall = command = "holddown"
triggerall = command = "z"
Triggerall = statetype != A
trigger1 = ctrl

; Fire Form
[State -1, Fire Form]
type = ChangeState
triggerall = power >= 2000
triggerall = var(2) = 0 
triggerall = var(3) = 0
triggerall = var(3) != 1
value = 700
triggerall = command != "holddown"
triggerall = command = "z"
Triggerall = statetype != A
trigger1 = ctrl

; Form - Off
[State -1, Form - Off]
type = ChangeState
triggerall = power >= 0
triggerall = var(3) = 1
value = 702
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl

; Beast Form - Off
;[State -1,Beast Form - Off]
;type = ChangeState
;triggerall = power >= 0
;triggerall = var(2) = 1
;value = 706
;triggerall = command = "holddown"
;triggerall = command = "s"
;Triggerall = statetype != A
;trigger1 = ctrl
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
; Down + A
[State -1, Down + A]
Type = ChangeState
Value = 280
triggerall = var(2) = 0
Triggerall = Command = "a"
Triggerall = Command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl

;---------------------------------------------------------------------------
; Down + B (Beast)
[State -1, Down + A (Beast)]
Type = ChangeState
Value = 2280
triggerall = var(2) = 1
Triggerall = Command = "a"
Triggerall = command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; A
[State -1, A]
Type = ChangeState
Value = 200
triggerall = var(2) = 0
Triggerall = Command = "a"
Triggerall = StateType != A
Trigger1 = Ctrl

; A(Beast)
[State -1, A (Beast)]
Type = ChangeState
Value = 2200
triggerall = var(2) = 1
Triggerall = Command = "a"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Down + B
[State -1, Down + B]
Type = ChangeState
Value = 380
triggerall = var(2) = 0
Triggerall = Command = "b"
Triggerall = command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl

;---------------------------------------------------------------------------
; Down + B (Beast)
[State -1, Down + B (Beast)]
Type = ChangeState
Value = 2380
triggerall = var(2) = 1
Triggerall = Command = "b"
Triggerall = command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; B
[State -1, B]
Type = ChangeState
Value = 300
triggerall = var(2) = 0
Triggerall = Command = "b"
Triggerall = StateType != A
Trigger1 = Ctrl

; B (Beast)
[State -1, B (Beast)]
Type = ChangeState
Value = 2300
triggerall = var(2) = 1
Triggerall = Command = "b"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Down + C
[State -1,Down + C]
type=ChangeState
value = 470
triggerall = var(2) = 0
triggerall = numhelper(475) = 0
triggerall = power >= 350
triggerall = Command = "c"
triggerall = Command = "holddown"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C (Beast)]
Type = ChangeState
Value = 2450
triggerall = var(2) = 1 
triggerall = var(3) = 0
Triggerall = power >= 250
Triggerall = Command = "c"
Triggerall = StateType != A
Trigger1 = Ctrl

; C
[State -1, C]
Type = ChangeState
Value = 400
triggerall = var(2) = 0 
triggerall = var(3) = 0
triggerall = var(3) != 1
triggerall = numhelper(405) = 0
Triggerall = power >= 250
Triggerall = Command = "c"
Triggerall = StateType != A
Trigger1 = Ctrl

; C
[State -1, C (Fire)]
Type = ChangeState
Value = 2400
triggerall = var(2) = 0 
triggerall = var(3) = 1
triggerall = numhelper(405) = 0
Triggerall = power >= 250
Triggerall = Command = "c"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Down + B Aire (Beast)
[State -1, Down + A Aire (Beast)]
Type = ChangeState
Value = 2631
triggerall = var(2) = 1
Triggerall = Command = "a"
Triggerall = command = "holddown"
Triggerall = StateType = A
Trigger1 = Ctrl

; Down + A Aire
[State -1, Down + A Aire]
Type = ChangeState
Value = 290
triggerall = var(2) = 0
Triggerall = Command = "a"
Triggerall = command = "holddown"
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
Type = ChangeState
Value = 600
triggerall = var(2) = 0
Triggerall = Command = "a"
Triggerall = StateType = A
Trigger1 = Ctrl

; A Aire (Beast)
[State -1, A Aire (Beast)]
Type = ChangeState
Value = 2600
triggerall = var(2) = 1
Triggerall = Command = "a"
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------

; Down + B Aire (Beast)
[State -1, Down + B Aire (Beast)]
Type = ChangeState
Value = 2631
triggerall = var(2) = 1
Triggerall = Command = "b"
Triggerall = command = "holddown"
Triggerall = StateType = A
Trigger1 = Ctrl

; Down + B Aire (Beast)
[State -1, Down + C Aire (Beast)]
Type = ChangeState
Value = 2631
triggerall = var(2) = 1
Triggerall = Command = "c"
Triggerall = command = "holddown"
Triggerall = StateType = A
Trigger1 = Ctrl

; Down + B Aire (Fire)
[State -1, Down + B Aire (Fire)]
Type = ChangeState
Value = 2615
triggerall = var(2) = 0 
triggerall = var(3) = 1
Triggerall = Command = "b"
Triggerall = command = "holddown"
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Down + B Aire
[State -1, Down + B Aire]
Type = ChangeState
Value = 615
triggerall = var(3) = 0
Triggerall = Command = "b"
Triggerall = command = "holddown"
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; B Aire
[State -1, B Aire]
Type = ChangeState
Value = 610
triggerall = var(2) = 0
Triggerall = Command = "b"
Triggerall = StateType = A
Trigger1 = Ctrl

; B Aire (Beast)
[State -1, B Aire (Beast)]
Type = ChangeState
Value = 2610
triggerall = var(2) = 1
Triggerall = Command = "b"
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
Type = ChangeState
Value = 620
triggerall = var(2) = 0 
triggerall = var(3) = 0
triggerall = var(3) != 1
triggerall = numhelper(625) = 0
triggerall = power >= 250
Triggerall = power >= 350
Triggerall = Command = "c"
Triggerall = StateType = A
Trigger1 = Ctrl

; C Aire
[State -1, C Aire (Fire)]
Type = ChangeState
Value = 2620
triggerall = var(2) = 0 
triggerall = var(3) = 1
triggerall = numhelper(625) = 0
triggerall = power >= 250
Triggerall = power >= 350
Triggerall = Command = "c"
Triggerall = StateType = A
Trigger1 = Ctrl

; C Aire
[State -1, C Aire (Beast)]
Type = ChangeState
Value = 2602
triggerall = var(2) = 1 
triggerall = var(3) = 0
triggerall = power >= 250
Triggerall = power >= 350
Triggerall = Command = "c"
Triggerall = StateType = A
Trigger1 = Ctrl
;===========================================================================
; CODING FOR ALL VAR	
;===========================================================================
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
Triggerall = power < 3000
value = 500
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Dash
[State -1, Super Dash]
Type = ChangeState
Value = 750
triggerall = var(2) = 0 
Triggerall = NumHelper(780) = 0
Triggerall = Power >= 200
Triggerall = Command = "y"
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0

; Super Dash
[State -1, Super Dash]
Type = ChangeState
Value = 750
triggerall = var(3) = 1
Triggerall = NumHelper(780) = 0
Triggerall = Power >= 200
Triggerall = Command = "y"
Trigger1 = Ctrl
Trigger2 = numhelper(900) > 0