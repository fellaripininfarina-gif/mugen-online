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

;-| Default Values |-------------------------------------------------------
[Defaults]

;-| Supers |-------------------------------------------------------
[Command]
name = "SUPER 1"
command = x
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

command.time = 30
[command]
name = "Super Jump"
command = ~D,U
time = 10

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

[Command]
name = "AI14"
command = a, x, a, x, a, x
time = 1

[Command]
name = "AI15"
command = a, x, a, y, a, y
time = 1

[Command]
name = "AI16"
command = a, y, a, y, y, y
time = 1

[Command]
name = "AI17"
command = b, b, x, b, b, x
time = 1

[Command]
name = "AI18"
command = b, b, y, b, b, y
time = 1

[Command]
name = "AI19"
command = z, x, z, x, z, x
time = 1

[Command]
name = "AI20"
command = z, y, z, y, z, y
time = 1

[Command]
name = "AI21"
command = x, z, x, z, x, y
time = 1

[Command]
name = "AI22"
command = a, x, z, a, x, z
time = 1

[Command]
name = "AI23"
command = c, x, x, c, x, x
time = 1

[Command]
name = "AI24"
command = s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s,s
time = 0
[Command]
name = "AI25"
command = F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F,F
time = 0
[Command]
name = "AI26"
command = D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D
time = 0
[Command]
name = "AI27"
command = B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B,B
time = 0
[Command]
name = "AI28"
command = U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U,U
time = 0
[Command]
name = "AI29"
command = a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a,a
time = 0
;---------------------------------------------------------------------------
[Statedef -1]
;===========================================================================
;---------------------------Basicos-----------------------------------------
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = stateno != 2060
triggerall = stateno != 2070
value = 100
trigger1 = command = "FF"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = stateno != 2060
triggerall = stateno != 2070
value = 104
trigger1 = command = "BB"
trigger1 = ctrl
;---------------------------------------------------------------------------
;Super Jump
[State -1, Super Jump]
type            = ChangeState
value      = 60
triggerall      = command = "Super Jump"
trigger1        = (statetype = S) && (ctrl)

;Power Charge
[State -1, Power Charge]
type = ChangeState
value = 760
triggerall = var(59) != 1 || ailevel <= 0
triggerall = command = "hold_s"
triggerall = power < powermax
triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
;--------------------------------Ataques Supers-----------------------------
;---------------------------------------------------------------------------

;===========================================================================
;--------------------------------Ataques Especiales-------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; Atake
;[State -1, Atake]
;type = ChangeState
;value = 9999
;triggerall = command = " "
;trigger1 = statetype != A
;trigger1 = ctrl
;===========================================================================
;--------------------------------Ataques Normales---------------------------

; Atake
[State -2, Atake]
type = ChangeState
value = 2000
triggerall = command = "SPECIAL 1"
triggerall = power >= 1000
triggerall = !ailevel
trigger1 = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 201 && movecontact
trigger4 = stateno = 202 && movecontact
trigger5 = stateno = 210 && movecontact
trigger6 = stateno = 211 && movecontact
trigger7 = stateno = 212 && movecontact
trigger8 = stateno = 213 && movecontact
trigger9 = stateno = 220 && movecontact
trigger10 = stateno = 221 && movecontact
trigger11 = stateno = 230 && movecontact

; Atake
[State -2, Atake]
type = ChangeState
value = 2010
triggerall = command = "SPECIAL 2"
triggerall = power >= 1000
triggerall = !ailevel
trigger1 = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 201 && movecontact
trigger4 = stateno = 202 && movecontact
trigger5 = stateno = 210 && movecontact
trigger6 = stateno = 211 && movecontact
trigger7 = stateno = 212 && movecontact
trigger8 = stateno = 213 && movecontact
trigger9 = stateno = 220 && movecontact
trigger10 = stateno = 221 && movecontact
trigger11 = stateno = 230 && movecontact

; Atake
[State -2, Atake]
type = ChangeState
value = 2100
triggerall = command = "SPECIAL 3"
triggerall = power >= 1000
triggerall = !ailevel
trigger1 = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 201 && movecontact
trigger4 = stateno = 202 && movecontact
trigger5 = stateno = 210 && movecontact
trigger6 = stateno = 211 && movecontact
trigger7 = stateno = 212 && movecontact
trigger8 = stateno = 213 && movecontact
trigger9 = stateno = 220 && movecontact
trigger10 = stateno = 221 && movecontact
trigger11 = stateno = 230 && movecontact

; Atake
[State -2, Atake]
type = ChangeState
value = 2110
triggerall = command = "SPECIAL 4"
triggerall = power >= 1000
triggerall = !ailevel
trigger1 = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 201 && movecontact
trigger4 = stateno = 202 && movecontact
trigger5 = stateno = 210 && movecontact
trigger6 = stateno = 211 && movecontact
trigger7 = stateno = 212 && movecontact
trigger8 = stateno = 213 && movecontact
trigger9 = stateno = 220 && movecontact
trigger10 = stateno = 221 && movecontact
trigger11 = stateno = 230 && movecontact

; Kaneki Sense
[State -1, Kaneki Sense]
type = ChangeState
triggerall = numhelper(2225) = 0
Triggerall = power >= 1500
triggerall = !ailevel
value = 2200
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 201 && movecontact
trigger4 = stateno = 202 && movecontact
trigger5 = stateno = 210 && movecontact
trigger6 = stateno = 211 && movecontact
trigger7 = stateno = 212 && movecontact
trigger8 = stateno = 213 && movecontact
trigger9 = stateno = 220 && movecontact
trigger10 = stateno = 221 && movecontact

[State -1, Kaneki Sense]
type = ChangeState
Triggerall = power >= 1500
triggerall = !ailevel
value = 2210
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 201 && movecontact
trigger4 = stateno = 202 && movecontact
trigger5 = stateno = 210 && movecontact
trigger6 = stateno = 211 && movecontact
trigger7 = stateno = 212 && movecontact
trigger8 = stateno = 213 && movecontact
trigger9 = stateno = 220 && movecontact
trigger10 = stateno = 221 && movecontact
trigger11 = stateno = 230 && movecontact

[State -1, Super]
type = ChangeState
Triggerall = power >= 3000
triggerall = !ailevel
value = 4000
triggerall = command = "SUPER 1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 201 && movecontact
trigger4 = stateno = 202 && movecontact
trigger5 = stateno = 210 && movecontact
trigger6 = stateno = 211 && movecontact
trigger7 = stateno = 212 && movecontact
trigger8 = stateno = 213 && movecontact
trigger9 = stateno = 220 && movecontact
trigger10 = stateno = 221 && movecontact
trigger11 = stateno = 230 && movecontact

;---------------------------------------------------------------------------

; Atake
[State -1, Atake]
type = ChangeState
value = 200
triggerall = command = "a"
trigger1 = statetype = S
trigger1 = ctrl

; Atake
[State -1, Atake]
type = ChangeState
value = 202
triggerall = command = "a"
trigger1 = statetype = C
trigger1 = ctrl

; Atake
[State -1, Atake]
type = ChangeState
value = 210
triggerall = command = "b"
trigger1 = statetype = S
trigger1 = ctrl

; Atake
[State -1, Atake]
type = ChangeState
value = 230
triggerall = power >= 250
triggerall = command = "b"
trigger1 = statetype = C
trigger1 = ctrl

; Atake
[State -1, Atake]
type = ChangeState
value = 220
triggerall = command = "c"
trigger1 = statetype = S
trigger1 = ctrl

; Atake
[State -1, Atake]
type = ChangeState
value = 213
triggerall = command = "c"
trigger1 = statetype = C
trigger1 = ctrl


;---------------------------------------------------------------------------
; Atake
;[State -1, Atake]
;---------------------------------------------------------------------------
; Atake Aire
[State -1, Atake Aire]
type = ChangeState
value = 600
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Atake Aire
[State -1, Atake Aire]
type = ChangeState
value = 610
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Atake Aire
[State -1, Atake Aire]
type = ChangeState
value = 620
triggerall = command = "c"
trigger1 = statetype = A
trigger1 = ctrl
;-------------------------------------------------------------------------------
; Activar IA
;-------------------------------------------------------------------------------
[State -2, Activar IA]
type = VarSet
trigger1 = (command = "AI1") ||(Command = "AI2") || (Command = "AI3") || (Command = "AI4") || (Command = "AI5")
trigger2 = (Command = "AI6") || (Command = "AI7") || (Command = "AI8") || (Command = "AI9") || (Command = "AI10")
trigger4 = (Command = "AI11") || (Command = "AI12") || (Command = "AI13") || (Command = "AI14")
trigger31 = AILevel > 0
trigger32 = Command = "AI1"
trigger33 = Command = "AI2"
trigger34 = Command = "AI3"
trigger5 = Command = "AI4"
trigger6 = Command = "AI5"
trigger7 = Command = "AI6"
trigger8 = Command = "AI7"
trigger9 = Command = "AI8"
trigger10 = Command = "AI9"
trigger11 = Command = "AI10"
trigger12 = Command = "AI11"
trigger13 = Command = "AI12"
trigger14 = Command = "AI13"
trigger15 = Command = "AI14"
trigger16 = Command = "AI15"
trigger17 = Command = "AI16"
trigger18 = Command = "AI17"
trigger19 = Command = "AI18"
trigger20 = Command = "AI19"
trigger21 = Command = "AI20"
trigger22 = Command = "AI21"
trigger23 = Command = "AI22"
trigger24 = Command = "AI23"
trigger25 = Command = "AI24"
trigger26 = Command = "AI25"
trigger27 = Command = "AI26"
trigger28 = Command = "AI27"
trigger29 = Command = "AI28"
trigger30 = Command = "AI29"
var(9) = 1

