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

;-| Default Values |-------------------------------------------------------
[command]
name = "Especial01"
command = ~D,DF,F,a
time = 15

[command]
name = "Especial02"
command = ~D,DB,B,a
time = 15

[command]
name = "Especial03"
command = ~D,DF,F,b
time = 15

[command]
name = "Especial05"
command = ~B,DB,D,DF,F,c
time = 40

[command]
name = "Especial06"
command = ~D,DB,B,b
time = 15

[command]
name = "Especial07"
command = ~F,DF,D,DB,B,b
time = 40

[command]
name = "Especial08"
command = ~D,DF,F,c
time = 15

[command]
name = "Especial09"
command = ~D,DB,B,c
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

;Determina la dificultad de la AI
[State -1, Dificultad de la AI]
type = VarSet
trigger1 = 8 ;Dificultad a 50%
var(50) = 500
;===========================================================================
;---------------------------Basicos-----------------------------------------
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = statetype != A
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = 60
trigger1 = command = "FF"
trigger1 = ctrl
;IA
trigger2 = AIlevel > 0
trigger2 = P2dist x >= 100
trigger2 = random < 500
trigger2 = (ctrl) && (statetype=S)

; Dash Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
triggerall = statetype != A
value = 70
trigger1 = command = "BB"
trigger1 = ctrl
;IA
trigger2 = AIlevel > 0
trigger2 = P2dist x <=10
trigger2 = random < 500
trigger2 = (ctrl) && (statetype=S)
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl

;===========================================================================
;--------------------------------Ataques Especiales-------------------------
;---------------------------------------------------------------------------

;BolaFuego
[State -1, BolaFuego]
type = ChangeState
triggerall = power >= 1000
triggerall = statetype = S
triggerall =ctrl
trigger1 = command = "Especial02"
;Condiciones de AI
trigger2 = Ailevel > 0  ;Si la AI activada
trigger2 = P2statetype != L ;No ataca mientras P2 este derrivado
trigger2 = P2BodyDist x > 40
trigger2 = Random < var(50);50% de probabilidades que lo haga.

value = 1000

;AtaqueEspalda
[State -1, AtaqueEspalda]
type = ChangeState
triggerall = power >= 1000
triggerall = statetype = S
triggerall =ctrl
trigger1 = command = "Especial01"
;Condiciones de AI
trigger2 = Ailevel > 0  ;Si la AI activada
trigger2 = P2statetype != L ;No ataca mientras P2 este derrivado
trigger2 = P2BodyDist x > 30
trigger2 = Random < 200;50% de probabilidades que lo haga.
value = 1100

;Fuego
[State -1, Fuego]
type = ChangeState
triggerall = power >= 1000
triggerall = statetype = S
triggerall =ctrl
trigger1 = command = "Especial03"
;Condiciones de AI
trigger2 = Ailevel > 0  ;Si la AI activada
trigger2 = P2BodyDist x < 100
trigger2 = Random < var(50);50% de probabilidades que lo haga.
value = 1300

;ManoDeFuego
[State -1, ManoDeFuego]
type = ChangeState
triggerall = power >= 1500
triggerall = statetype = S
triggerall =ctrl
trigger1 = command = "Especial06"
;Condiciones de AI
trigger2 = Ailevel > 0  ;Si la AI activada
trigger2 = P2BodyDist x > 40
trigger2 = Random < 9999;50% de probabilidades que lo haga.
value = 1400

;Arpon
[State -1, Arpon]
type = ChangeState
triggerall = power >= 1000
triggerall = statetype = S
triggerall =ctrl
trigger1 = command = "Especial08"
;Condiciones de AI
trigger2 = Ailevel > 0  ;Si la AI activada
trigger2 = P2statetype != L ;No ataca mientras P2 este derrivado
trigger2 = P2BodyDist x > 50
trigger2 = Random < 600;50% de probabilidades que lo haga.
value = 1500

;Fuego Infernal
[State -1, Fuego]
type = ChangeState
triggerall = power >= 2000
triggerall = statetype = S
triggerall =ctrl
trigger1 = command = "Especial09"
;Condiciones de AI
trigger2 = Ailevel > 0  ;Si la AI activada
trigger2 = P2statetype != L ;No ataca mientras P2 este derrivado
trigger2 = P2BodyDist x < 180
trigger2 = Random < 999;50% de probabilidades que lo haga.
value = 1600

;Brutal
[State -1, Brutal]
type = ChangeState
triggerall = power >= 3000
triggerall = statetype = S
triggerall =ctrl
;triggerall = life < 500
trigger1 = command = "x"
;Condiciones de AI
trigger2 = Ailevel > 0  ;Si la AI activada
trigger2 = P2statetype != L ;No ataca mientras P2 este derrivado
trigger2 = P2BodyDist x > 50
trigger2 = Random < 999;50% de probabilidades que lo haga.
value = 3000
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
; Combo A
[State -1, Combo 1]
type = ChangeState
value = 200
triggerall = statetype != A
triggerall = ctrl
trigger1 = command = "a"
trigger1 = command != "holddown"
;Condiciones de AI
trigger2 = Ailevel > 0  ;Si la AI activada
trigger2 = P2statetype != L ;No ataca mientras P2 este derrivado
trigger2 = P2BodyDist x <= 30
trigger2 = Random < var(50);50% de probabilidades que lo haga.

;---------------------------------------------------------------------------
; Combo B
[State -1, Combo 2]
type = ChangeState
value = 300
triggerall = statetype != A
triggerall = ctrl
trigger1 = command = "b"
trigger1 = command != "holddown"
;Condiciones de AI
trigger2 = Ailevel > 0  ;Si la AI activada
trigger2 = P2statetype != L ;No ataca mientras P2 este derrivado
trigger2 = P2BodyDist x <= 30
trigger2 = Random < var(50);50% de probabilidades que lo haga.

;---------------------------------------------------------------------------
; Combo C
[State -1, Combo 2]
type = ChangeState
value = 400
triggerall = statetype != A
triggerall = ctrl
trigger1 = command = "c"
trigger1 = command != "holddown"
;Condiciones de AI
trigger2 = Ailevel > 0  ;Si la AI activada
trigger2 = P2statetype != L ;No ataca mientras P2 este derrivado
trigger2 = P2BodyDist x <= 30
trigger2 = Random < var(50);50% de probabilidades que lo haga.

;---------------------------------------------------------------------------
; Combo ABC gancho
[State -1, Combo 3]
type = ChangeState
triggerall = statetype = C
triggerall = ctrl
value = 420
trigger1 = command = "a"||command = "b"||command = "c"
trigger1 = command = "holddown"
;Condiciones de AI
trigger2 = Ailevel > 0  ;Si la AI activada
trigger2 = P2statetype != L ;No ataca mientras P2 este derrivado
trigger2 = P2BodyDist x <= 30
trigger2 = Random < var(50);50% de probabilidades que lo haga.

;---------------------------------------------------------------------------
; Combo Aire
[State -1, Combo Aire]
type = ChangeState
triggerall = stateno != 1020
triggerall = statetype = A
triggerall = ctrl
value = 600
;Player
trigger1 = command = "a"||command = "b"||command = "c"
;Condiciones de AI
trigger2 = Ailevel > 0  ;Si la AI activada
trigger2 = P2BodyDist x <= 35
trigger2 = P2BodyDist y <= 35
trigger2 = Random < 500 ;50% de probabilidades que lo haga.

;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
Triggerall = power < 3000
value = 500
triggerall = command = "s"
Trigger1 = statetype != A
trigger1 = ctrl
