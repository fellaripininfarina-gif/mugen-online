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
name = "SPECIAL 7"
command = ~D,DB,B,y
time = 15

[command]
name = "SUPER"
command = ~x
time = 15

[Command]
name = "Charge"
command = s
time = 15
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
type = ChangeState
value = 2100
trigger1 = command = "FF"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
value = 2101
trigger1 = command = "BB"
trigger1 = ctrl
;---------------------------------------------------------------------------
;Super Jump
[State -1, Super Jump]
type            = ChangeState
value      = 60
trigger1     = command = "Super Jump"
trigger1        = statetype = S
trigger1 = ctrl
;===========================================================================
;--------------------------------Ataques Supers-----------------------------
;---------------------------------------------------------------------------

;===========================================================================
;--------------------------------Ataques Especiales-------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; C 1
[State -1, Atake]
type = ChangeState
value = 3500
triggerall = command = "SPECIAL 5"
trigger1 = statetype != A
trigger1 = ctrl
trigger1 = power > 1000

; C 2
[State -1, Atake]
type = ChangeState
value = 3511
triggerall = command = "SPECIAL 6"
trigger1 = statetype != A
trigger1 = ctrl
trigger1 = power > 1000

; B 1
[State -1, Atake]
type = ChangeState
value = 3520
triggerall = command = "SPECIAL 3"
trigger1 = statetype != A
trigger1 = ctrl
trigger1 = power > 500

; B 2
[State -1, Atake]
type = ChangeState
value = 3532
triggerall = command = "SPECIAL 4"
trigger1 = statetype != A
trigger1 = ctrl
trigger1 = power > 500

; A 1
[State -1, Atake]
type = ChangeState
value = 3540
triggerall = command = "SPECIAL 1"
trigger1 = statetype != A
trigger1 = ctrl
trigger1 = power > 1000

; A 2
[State -1, Atake]
type = ChangeState
value = 3550
triggerall = command = "SPECIAL 2"
trigger1 = statetype != A
trigger1 = ctrl
trigger1 = power > 1000

; Super
[State -1, Atake]
type = ChangeState
value = 4000
triggerall = command = "SUPER"
trigger1 = statetype != A
trigger1 = ctrl
trigger1 = power >= 3000
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
; Atake Corriendo
[State -1, Atake Corriendo]
type = ChangeState
value = 300
triggerall = stateno = 20
triggerall = command = "a"
triggerall = command = "holdfwd"
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = power >= 150
;---------------------------------------------------------------------------
; Atake Corriendo
[State -1, Atake Corriendo]
type = ChangeState
value = 310
triggerall = stateno = 20
triggerall = command = "b"
triggerall = command = "holdfwd"
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = power >= 100
;---------------------------------------------------------------------------
; Atake Corriendo
[State -1, Atake Corriendo]
type = ChangeState
value = 320
triggerall = stateno = 20
triggerall = power >= 100
triggerall = command = "c"
triggerall = command = "holdfwd"
triggerall = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Y Super
[State -1, Y Super]
type = ChangeState
value = 4010
triggerall = power >=3000
triggerall = command = "y"
triggerall = statetype = C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Analyze
[State -1, Analyze]
type = ChangeState
value = 3600
triggerall = numexplod(2261) = 0
triggerall = power >=1000
triggerall = command = "c"
triggerall = statetype = C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Y Combo
[State -1, Y Combo]
type = ChangeState
value = 1000
triggerall = power >=350
triggerall = command = "y"
triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Atake
[State -1, Atake]
type = ChangeState
value = 200
triggerall = command = "a"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [210,214]) && movecontact
;---------------------------------------------------------------------------
; Atake
[State -1, Atake]
type = ChangeState
value = 201
triggerall = command = "a"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
;---------------------------------------------------------------------------
; Atake
[State -1, Atake]
type = ChangeState
value = 210
triggerall = command = "b"
triggerall = statetype != A
triggerall = stateno != 4000
triggerall = stateno != 4001
triggerall = stateno != 4002
trigger1 = ctrl
trigger2 = (stateno = [200,201]) && movecontact
;---------------------------------------------------------------------------
; Atake
[State -1, Atake]
type = ChangeState
value = 211
triggerall = command = "b"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 210 && movecontact
;---------------------------------------------------------------------------
; Atake
[State -1, Atake]
type = ChangeState
value = 212
triggerall = command = "b"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 213 && movecontact
;---------------------------------------------------------------------------
; Atake
[State -1, Atake]
type = ChangeState
value = 215
triggerall = command = "c"
triggerall = command != "holddown"
triggerall = statetype != A
trigger1 = ctrl && power >= 155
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
triggerall = power > 100
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Atake Aire
[State -1, Atake Aire]
type = ChangeState
value = 620
triggerall = command = "c"
triggerall = power >= 100
triggerall = statetype = A
trigger1 = ctrl
;-------------------------------------------------------------------------------
;Super Counter
[State -1, Super Counter]
type = ChangeState
value = 2270
triggerall = command = "z"
trigger1 = statetype != A
trigger1 = ctrl
trigger1 = power >= 3000
;-------------------------------------------------------------------------------
;Power Charge
[State -1, Power Charge] ;Código para o char poder executar o movimento
type = ChangeState
value = 760 ;Valor do state do movimento
triggerall = var(59) != 1 || ailevel <= 0 ;Só o player usa
triggerall = command = "hold_s" ;Primeiro botão que você tem que segurar pro char usar o power charge
triggerall = power < powermax ;Só usa o power charge se a barra não estiver cheia
triggerall = statetype != A ;Só usa o power charge se não estiver no ar, ou seja se estiver agachado ou em pé
trigger1 = ctrl ;Você tem que estar controlando o char
;-------------------------------------------------------------------------------
; Activar IA
;-------------------------------------------------------------------------------
[State -2, Activar IA]
type = VarSet
trigger1 = (command = "AI1") ||(Command = "AI2") || (Command = "AI3") || (Command = "AI4") || (Command = "AI5")
trigger2 = (Command = "AI6") || (Command = "AI7") || (Command = "AI8") || (Command = "AI9") || (Command = "AI10")
trigger4 = (Command = "AI11") || (Command = "AI12") || (Command = "AI13") || (Command = "AI14")
var(9) = 1
