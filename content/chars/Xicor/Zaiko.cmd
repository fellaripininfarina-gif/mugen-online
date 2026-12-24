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
name = "ULTIMATE"
command = ~D, DF, F, D, DF, F, a+b
time = 30

[command]
name = "ULTIMATE 2"
command = ~D, DB, B, D, DB, B, a+b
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
;---------- Comandos de la Inteligencia Artificial-----------------
; Comandos activadores
[Command]
name = "AI Prueba"
command = y+z ; con el botón A+B activamos la AI
time = 1

[Command]
name = "AI desactivado"
command = b+c ; Con el boton B+C desactivamos la AI
time = 1
;---------------------------------------------------------------------------
[Statedef -1]
[State -1, Correr Adelante]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 70
value = 60
trigger1 = (ailevel = 0 && command = "FF")
trigger1 = statetype != C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 70
value = 70
trigger1 = (ailevel = 0 && command = "BB")
trigger1 = statetype != C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
value = 80
trigger1 = (ailevel = 0 && command = "Super Jump")
trigger1 = statetype = S
trigger1 = ctrl
;===========================================================================
;SUPERS:
;===========================================================================
[State -1, Violent Divine Cataclysm]
type = ChangeState
value = 3000
triggerall = power >= 3000
triggerall = (ailevel = 0 && command = "ULTIMATE")
triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
[State -1, Abyssal Wrath Explosion]
type = ChangeState
value = 3300
triggerall = power >= 3000
triggerall = (ailevel = 0 && command = "ULTIMATE 2")
triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===========================================================================
;SPECIALS:
;===========================================================================
[State -1, Savage Impact]
type = ChangeState
Triggerall = power >= 500
value = 1020
triggerall = (ailevel = 0 && command = "SPECIAL 1")
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
[State -1, Phantom Elbow Rush]
type = ChangeState
value = 1700
triggerall = var(38) = 0
triggerall = (ailevel = 0 && command = "SPECIAL 2")
triggerall = statetype != A
triggerall = numhelper(1720) = 0
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3 = (stateno = [200,240]) && movecontact
trigger4 = (stateno = [300,371]) && movecontact
;---------------------------------------------------------------------------
[State -1, Sacred Light Bullet]
type = ChangeState
Triggerall = power >= 1000
value = 1210
triggerall = (ailevel = 0 && command = "SPECIAL 3")
Triggerall = statetype != A
triggerall = numhelper(1215) = 0
trigger1 = ctrl
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; Devil Kamehameha
[State -1, Devil Kamehameha]
type = ChangeState
Triggerall = power >= 1500
value = 1400
triggerall = (ailevel = 0 && command = "SPECIAL 5")
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
[State -1, Devil Kamehameha Aire]
type = ChangeState
Triggerall = power >= 1500
value = 1410
triggerall = (ailevel = 0 && command = "SPECIAL 5")
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Death Ball Attack
[State -1, Hellgrip Detonation]
type = ChangeState
triggerall = (ailevel = 0 && command = "SPECIAL 6")
triggerall = power >= 500
triggerall = numhelper(1530) = 0
value = ifelse(statetype = A, 1521, 1520)
trigger1 = ctrl
trigger2 = numhelper(700) > 0
trigger3 = (stateno = [200,240]) && movecontact
trigger4 = (stateno = [300,371]) && movecontact
trigger5 = (stateno = [600,620]) && movecontact
[State -1, Death Ball Attack]
type = ChangeState
Triggerall = numhelper(1550) = 0
Triggerall = power >= 1500
value = 1500
triggerall = (ailevel = 0 && command = "SPECIAL 4")
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
[State -1, HoldDonw + A]
type = ChangeState
value = 215
triggerall = (ailevel = 0 && command = "a") && (ailevel = 0 && command = "holddown")
Triggerall = statetype != A
trigger1 = ctrl
; A
[State -1, A]
type = ChangeState
value = 200
triggerall = (ailevel = 0 && command = "a")
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, HoldFwd + B]
type = ChangeState
value = 315
triggerall = (ailevel = 0 && command = "b") && (ailevel = 0 && command = "holdfwd")
triggerall = statetype != A
triggerall = numhelper(316) = 0
trigger1 = ctrl
[State -1, Holddown + B]
type = ChangeState
value = 310
triggerall = (ailevel = 0 && command = "b") && (ailevel = 0 && command = "holddown")
triggerall = statetype != A
trigger1 = ctrl
; B
[State -1, B]
type = ChangeState
value = 300
triggerall = (ailevel = 0 && command = "b")
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
value = 400
triggerall = power >= 200
triggerall = (ailevel = 0 && command = "c")
triggerall = numhelper(401) = 0 && numhelper(402) = 0 && numhelper(404) < 3
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Shadow Rush]
type = ChangeState
value = 950
triggerall = ailevel = 0
triggerall = power >= 400
triggerall = numhelper(953) = 0
triggerall = (ailevel = 0 && command = "y")
trigger1 = ctrl
trigger2 = (stateno = [200,240]) && movehit
trigger3 = (stateno = [300,371]) && movehit
trigger4 = (stateno = [600,620]) && movehit
trigger5 = stateno = 1522 && time >= 70
trigger6 = stateno = 1524
trigger7 = stateno = 1702 && var(20) = 2
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
triggerall = power < 4000 || var(52) = 0
value = 500
triggerall = (ailevel = 0 && command = "s")
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = ChangeState
value = 600
triggerall = (ailevel = 0 && command = "a")
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Down + B Aire]
type = ChangeState
value = 617
triggerall = var(50) = 0
triggerall = (ailevel = 0 && command = "b") && (ailevel = 0 && command = "holddown")
triggerall = statetype = A
trigger1 = ctrl
trigger2 = (stateno = [600, 615]) && movecontact
; B Aire 
[State -1, B Aire]
type = ChangeState
value = 610
triggerall = (ailevel = 0 && command = "b")
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Fwd + C Aire]
type = ChangeState
value = 705
triggerall = (ailevel = 0 && command = "c") && (ailevel = 0 && command = "holdfwd")
Triggerall = statetype = A
trigger1 = ctrl

; C Aire
[State -1, C Aire]
type = ChangeState
value = 700
triggerall = (ailevel = 0 && command = "c")
Triggerall = statetype = A
trigger1 = ctrl
