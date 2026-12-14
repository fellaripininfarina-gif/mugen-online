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

[command]
name = "PushBlock"
command = b+c
time = 15

[command]
name = "RC"
command = a+b
time = 15


[Command]
name = "longjump"
command = D, $U
time = 18


[Command]
name = "Super Jump"
command = ~D,U
time = 10

;-| Default Values |-------------------------------------------------------
[Defaults]

command.time = 30
[command]
name = "Super Jump"
command = ~D,U
time = 10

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
name = "SUPER"
command = x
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


command.buffer.time = 1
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

;---------- comandos para que la PC active la IA -------------------------
[command]
name = "AI1"
command = b,b,b,b,b,b,b,b,b,b,b
time = 1

[command]
name = "AI2"
command = b,c,b,c,b,c,b,c,b,c,b,c
time = 1

[command]
name = "AI3"
command = b,c,b,c,b,c,b,c,b,c,b
time = 1

[command]
name = "AI4"
command = a,b,a,b,a,b,a,b,a,b,a
time = 1

[command]
name = "AI5"
command = b,a,b,a,b,a,b,a,b,a,b
time = 1

[command]
name = "AI6"
command = b,b,b,b,z,b,z,b,z,z,z
time = 1

[command]
name = "AI7"
command = b,x,b,b,x,b,b,b,b,b,x
time = 1

[command]
name = "AI8"
command = b,y,b,b,b,y,b,b,b,b,y
time = 1

[command]
name = "AI9"
command = b,b,b,b,s,z,y,x,c,b,a
time = 1

[command]
name = "AI10"
command = z,b,x,y,b,b,c,b,b,b,a
time = 1

[command]
name = "AI11"
command = b,x,b,b,x,b,b,b,b,b,z
time = 1

[command]
name = "AI12"
command = b,y,b,s,b,y,b,b,b,b,y
time = 1

[command]
name = "AI13"
command = b,b,b,z,s,z,y,x,c,b,a
time = 1

[command]
name = "AI14"
command = z,b,x,y,b,b,c,b,b,c,a
time = 1
;---------------------------------------------------------------------------
[Statedef -1]
;===========================================================================
;---------------------------Basicos-----------------------------------------
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = !ailevel
triggerall = var(3) = 0
triggerall = var(5) = 0
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = 60
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = var(3) = 0
triggerall = var(5) = 0
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = 70
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = !ailevel
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
;Double Jump
[State -1, Double Jump]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = !ailevel
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = var(15) = 0
value = 90
Triggerall = statetype = A
trigger1 = stateno != 80
trigger1 = command = "up"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Air Dash Forward
[State -1, Air Dash Forward]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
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
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = stateno != 100
triggerall = stateno != 110
value = 110
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
;===========================================================================
;--------------------------------Ataques Supers-----------------------------
;MAX ON
[State -1, MAX ON]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = !ailevel
Triggerall = power >= 2000
value = 2000
triggerall = command = "y"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(7900) > 0
;Rising Force
[State -1, Rising Force]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = !ailevel
Triggerall = power >= 3000
value = 3000
triggerall = command = "SUPER"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(7900) > 0
;---------------------------------------------------------------------------
;-------------------------------SPECIALS--------------------------------------
; Burn Knuckle
[State -1, Burn Knuckle]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = !ailevel
Triggerall = power >= 500
value = 1000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(7900) > 0
; Rising Tack
[State -1, Rising Tackle]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = !ailevel
Triggerall = power >= 1000
value = 1100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(7900) > 0
; Rising Tack
[State -1, Rising Tackle Air]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = !ailevel
Triggerall = power >= 1000
value = 1101
triggerall = command = "SPECIAL 2"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = numhelper(7900) > 0
; Quick Burning Barrage
[State -1, Quick Burning Barrage]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = !ailevel
Triggerall = power >= 100
value = 1200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(7900) > 0
; Crack Shoot
[State -1, Crack Shoot]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = var(16) = 0
triggerall = !ailevel
Triggerall = power >= 500
value = 1300
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(7900) > 0
; Crack Shoot
[State -1, Crack Shoot]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = var(16) = 1
triggerall = !ailevel
Triggerall = power >= 500
value = 1302
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(7900) > 0
; Crack Shoot
[State -1, Crack Shoot Air]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = !ailevel
Triggerall = power >= 500
value = 1301
triggerall = command = "SPECIAL 4"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = numhelper(7900) > 0
; Power Geyser
[State -1,  Power Geyser]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = !ailevel
Triggerall = power >= 1000
value = 1400
triggerall = (command = "SPECIAL 5")
triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(7900) > 0
; Triple Geyser
[State -1,  Triple Geyser]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = !ailevel
Triggerall = power >= 1250
value = 1500
triggerall = (command = "SPECIAL 6")
triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(7900) > 0
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
; Atake Corriendo
[State -1, Atake Corriendo]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
value = 300
triggerall = stateno = 100
triggerall = command = "a"
triggerall = command = "holdfwd"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Atake Corriendo
[State -1, Atake Corriendo]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
value = 310
triggerall = stateno = 100
triggerall = command = "b"
triggerall = command = "holdfwd"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Atake Corriendo
[State -1, Atake Corriendo]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
value = 320
triggerall = stateno = 100
triggerall = command = "c"
triggerall = command = "holdfwd"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Low A
[State -1, Low A]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
value = 215
triggerall = (command = "a")
triggerall = (command = "holddown")
triggerall = statetype = C
trigger1 = ctrl
trigger2 = stateno = 200 & movecontact
trigger3 = stateno = 205 & movecontact
; A Combo
[State -1, A Combo]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
value = 200
triggerall = command = "a"
trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Low Punch A]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
value = 310
triggerall = (command = "b")
triggerall = (command = "holddown")
Triggerall = statetype = C
trigger1 = ctrl
trigger2 = stateno = 200 & movecontact
trigger3 = stateno = 205 & movecontact
trigger4 = stateno = 210 & movecontact
trigger5 = stateno = 300 & movecontact
trigger6 = stateno = 305 & movecontact
; B Combo
[State -1, B Combo]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
value = 300
triggerall = command = "b"
trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C-Attack
[State -1,  C-Attack]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = !ailevel
Triggerall = power >= 500
value = 450
triggerall = (command = "c")
triggerall = (command = "holddown")
triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(7900) > 0
; C-Attack
[State -1,  C-Attack]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
value = 400
triggerall = (command = "c")
trigger1 = statetype != A
trigger1 = ctrl
; Power Charge
[State -1, Power Charge]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = !ailevel
Triggerall = power < 4000
value = 500
triggerall = command = "s"
Trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Atake Aire
[State -1, Atake Aire]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
value = 600
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Low Punch A]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
value = 615
triggerall = (command = "b")
triggerall = (command = "holddown")
Triggerall = statetype = a
trigger1 = ctrl
; Atake Aire
[State -1, Atake Aire]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
value = 610
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Atake Aire
[State -1, Atake Aire]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
value = 620
triggerall = command = "c"
trigger1 = statetype = A
trigger1 = ctrl

; Push Block (Stand)
[State -1]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
value = 6140
triggerall = power >= 500
triggerall = var(59) = 0
triggerall = command = "PushBlock"
triggerall = stateno = [150, 154]
trigger1 = movetype = h
trigger1 = enemynear,hitdefattr = sca, na
trigger2 = (!ailevel)

[State -1, Roman Cancel]
triggerall = ailevel = 0 && Roundstate = 2
type = changeState
triggerall = !ailevel
triggerall = power >= 1000
value = 7200
triggerall = command = "RC"
Triggerall = statetype != A
trigger2 = numhelper(7900) > 0
trigger3 = numhelper(7950) > 0
trigger1 = ctrl
;-------------------------------------------------------------------------------
; Activar IA
;-------------------------------------------------------------------------------
[State -2, Activar IA]
type = VarSet
trigger1 = (command = "AI1") ||(Command = "AI2") || (Command = "AI3") || (Command = "AI4") || (Command = "AI5")
trigger2 = (Command = "AI6") || (Command = "AI7") || (Command = "AI8") || (Command = "AI9") || (Command = "AI10")
trigger4 = (Command = "AI11") || (Command = "AI12") || (Command = "AI13") || (Command = "AI14")
var(9) = 1
