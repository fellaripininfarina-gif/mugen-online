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
name = "SPECIAL 7.5"
command = ~D,DF,F,x
time = 15

[command]
name = "SPECIAL 8"
command = ~F,DF,D,DB,B,a
time = 30
[command]
name = "SPECIAL 8.5"
command = ~D,DB,B,x
time = 15

[command]
name = "SPECIAL 9"
command = ~B,DB,D,DF,F,b
time = 30
[command]
name = "SPECIAL 9.5"
command = ~D,DF,F,y
time = 15

[command]
name = "SPECIAL 10"
command = ~F,DF,D,DB,B,b
time = 30
[command]
name = "SPECIAL 10.5"
command = ~D,DB,B,y
time = 15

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
command = F, F,DF,D,DB,B,c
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
;===========================================================================
;---------------------------------------------------------------------------
;===========================
;---------------------------------------------------------------------------
; Correr frente
[State -1, Correr frente]
type = ChangeState
triggerall = ailevel = 0
triggerall = stateno != 70
triggerall = stateno != 60
value = 60
trigger1 = command = "FF"
trigger1 = statetype != C
trigger1 = ctrl
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = ailevel = 0
triggerall = stateno != 70
triggerall = stateno != 60
value = 70
trigger1 = command = "BB"
trigger1 = statetype != C
trigger1 = ctrl

;=========
;AI

; Correr frente
[State -1, Correr frente]
type = ChangeState
triggerall = p2bodydist x >= 70
triggerall = ailevel > 0
triggerall = stateno != 70
triggerall = stateno != 60
value = 60
trigger1 = command = "FF"
trigger1 = statetype != C
trigger1 = ctrl
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = backedgebodydist > 50
triggerall = p2bodydist x <= 100 && p2movetype = A
triggerall = ailevel > 0
triggerall = stateno != 70
triggerall = stateno != 60
value = 70
trigger1 = command = "BB"
trigger1 = statetype != C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl
;===========================================================================
;SUPERS:
;===========================================================================
; Cho Genkidama
[State -1, Cho Genkidama]
type = NULL;ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
Triggerall = power >= 3000
value = 3000
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
; Cho Genkidama
[State -1, Cho Genkidama]
type = NULL;ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
Triggerall = power >= 3000
value = 3090
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
; kaio Kamehameha
[State -1, Cho Genkidama]
type = NULL;ChangeState
triggerall = var(2) = 0
triggerall = var(3) >= 1
Triggerall = power >= 3000
value = 360000
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
; combo of sayan
[State -1, combo of sayan]
type = NULL;ChangeState
triggerall = var(2) = 0
Triggerall = power >= 3985
value = 4000
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;--------------------------------------------------------------------------
; Instant Kamehameha
[State -1, Instant Kamehameha]
type = NULL;ChangeState
triggerall = var(19) != 1
triggerall = var(2) = 1
Triggerall = power >= 3920
value = 26000
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
; Instant Kamehameha
[State -1, Instant Kamehameha]
type = NULL;ChangeState
triggerall = var(19) != 1
triggerall = var(2) = 1
Triggerall = power >= 3920
value = 260000
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
; Meteor Kamehameha
[State -1, Meteor Kamehameha]
type = NULL;ChangeState
triggerall = var(19) = 1
triggerall = var(2) = 1
Triggerall = power >= 3920
value = 600000
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
; Angry Kamehameha
[State -1, Angry Kamehameha]
type = NULL;ChangeState
triggerall = var(19) != 1
triggerall = var(2) = 1
Triggerall = power >= 3000
value = 3400
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Kamehameha
[State -1, Super Kamehameha]
type = NULL;ChangeState
triggerall = var(2) = 4
Triggerall = power >= 3920
value = 3100
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Kamehameha
[State -1, Super Kamehameha]
type = NULL;ChangeState
triggerall = var(2) = 4
Triggerall = power >= 3920
value = 3200000
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; LIMIT BRAKER MAX
[State -1, LIMIT BRAKER MAX]
type = NULL;ChangeState
triggerall = var(2) = 6
Triggerall = power >= 3500
value = 30000
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; LIMIT BRAKER MAX
[State -1, LIMIT BRAKER MAX]
type = NULL;ChangeState
triggerall = var(2) = 6
Triggerall = power >= 3500
value = 36100
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Godly display
[State -1, Godly display]
type = ChangeState
triggerall = var(2) = 7
Triggerall = power >= 3500
value = 23000
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Ulttra Instinct Sign
[State -1, Ulttra Instinct Sign]
type = ChangeState
triggerall = var(2) = 7
Triggerall = power >= 3500
value = 230000
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Mastered Ultra Smash
[State -1, Mastered Ultra Smash]
type = ChangeState
triggerall = var(2) = 7
Triggerall = power >= 3500
value = 300000
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; kame hame ha blue
[State -1, ssb-kaioken kame hame ha ]
type = NULL;ChangeState
triggerall = var(2) = 5
triggerall = var(3) = 0
triggerall = var(4) != 1
Triggerall = power >= 3900
value = 28001
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
[State -1, ssb-kaioken kame hame ha ]
type = NULL;ChangeState
triggerall = var(2) = 5
triggerall = var(3) = 1
triggerall = var(4) != 1
Triggerall = power >= 3900
value = 28001
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; kame hame ha kkx10
[State -1, kame hame ha times ten]
type = NULL;ChangeState
triggerall = var(2) = 5
triggerall = var(3) = 2
triggerall = var(4) != 1
Triggerall = power >= 3900
value = 34101
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; genki dama kaioken
[State -1, genki dama kaioken]
type = NULL;ChangeState
triggerall = var(2) = 5
triggerall = var(3) = 3
triggerall = var(4) != 1
Triggerall = power >= 3900
value = 3000
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; super sayan blue combo
[State -1, super sayan blue combo]
type = NULL;ChangeState
triggerall = var(2) = 5
triggerall = var(4) = 1
Triggerall = power >= 3900
value = 350000
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
;SPECIALS:
;===========================================================================
; Explosive Wave SS4
[State -1, Explosive Wave SS4]
type = NULL;ChangeState
triggerall = var(2) = 5
Triggerall = power >= 1500
value = 27100
triggerall = command = "SPECIAL 8"
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
; BASE
;---------------------------------------------------------------------------

; Ki Liberation
[State -1, Ki Liberation]
type = NULL;ChangeState
triggerall = var(2) != 3
triggerall = var(2) != 4
triggerall = var(2) != 6
triggerall = var(2) != 7
Triggerall = power >= 500
value = 1000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl

; Genkidama
[State -1, Genkidama]
type = NULL;ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1500
value = 1100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl

; Kaioken
[State -1, Kaioken]
type = NULL;ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 0
triggerall = var(4) = 0
Triggerall = power >= 1500
value = 1200
triggerall = command = "holddown"
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl

; Kaioken x 10
[State -1, Kaioken]
type = NULL;ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 1
triggerall = var(4) = 0
Triggerall = power >= 1500
value = 1201
triggerall = command = "holddown"
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl

; Kaioken x 20
[State -1, Kaioken]
type = NULL;ChangeState
triggerall = var(2) = 0
triggerall = var(3) = 2
triggerall = var(4) = 0
Triggerall = power >= 1500
value = 1202
triggerall = command = "holddown"
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl

; Super Kaioken
[State -1, Kaioken]
type = NULL;ChangeState
triggerall = var(19) != 1
triggerall = var(2) = 1
triggerall = var(3) = 0
triggerall = var(4) = 0
Triggerall = power >= 1500
value = 312000
triggerall = command = "holddown"
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl

; Super Kaioken x10
[State -1, Kaioken]
type = NULL;ChangeState
triggerall = var(2) = 1
triggerall = var(3) = 1
triggerall = var(4) = 0
Triggerall = power >= 1500
value = 312010
triggerall = command = "holddown"
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl

; Super Kaioken x20
[State -1, Kaioken]
type = NULL;ChangeState
triggerall = var(2) = 1
triggerall = var(3) = 2
triggerall = var(4) = 0
Triggerall = power >= 1500
value = 312020
triggerall = command = "holddown"
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl

; Fullpower
[State -1, Fullpower]
type = NULL;ChangeState
triggerall = var(2) = 5
triggerall = var(3) = 0
triggerall = var(4) != 1
Triggerall = power >= 1500
value = 31203
triggerall = command = "holddown"
triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl

; Shunkan Ido
[State -1, Shunkan Ido]
type = NULL;ChangeState
triggerall= var(2) = 0
Triggerall = power >= 1000
value = 130000
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl

; Shunkan Ido
[State -1, Shunkan Ido]
type = NULL;ChangeState
triggerall= var(2) < 6
triggerall= var(2) > 0
Triggerall = power >= 500
value = 1300
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl

; Shunkan Ido
[State -1, Shunkan Ido]
type = NULL;ChangeState
triggerall= var(2) = 0
triggerall= var(3) = 0
Triggerall = power >= 500
value = 1300
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl

; kaio ken assault
[State -1, kaio ken assault]
type = NULL;ChangeState
triggerall= var(3) >= 1
triggerall= var(2) = 0
Triggerall = power >= 1500
value = 102010
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl

; Kamehameha
[State -1, Kamehameha]
type = NULL;ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1000
value = 1400
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl

; Super Energy Blast
[State -1, Super Energy Blast]
type = NULL;ChangeState
triggerall = var(2) < 2
Triggerall = power >= 1000
value = 1500
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
; SS1
;---------------------------------------------------------------------------

; Super Explosive Wave
[State -1, Super Explosive Wave]
type = NULL;ChangeState
triggerall = var(2) = 1 
Triggerall = power >= 1500
value = 25100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl

; Meteor Smash
[State -1, Meteor Smash]
type = NULL;ChangeState
triggerall = var(2) = 1
Triggerall = power >= 1000
value = 25200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl

; Super Kamehameha SS1
[State -1, Super Kamehameha SS1]
type = NULL;ChangeState
triggerall = var(2) = 1
Triggerall = power >= 1500
value = 25400
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl

; Super Kamehameha SS2
[State -1, Super Kamehameha SS2]
type = NULL;ChangeState
triggerall = var(2) = 2
Triggerall = power >= 1500
value = 254000
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
; SS2
;---------------------------------------------------------------------------
; barrier
[State -1, barrier]
type = NULL;ChangeState
triggerall = var(2) = 2
Triggerall = power >= 1500
value = 34100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl

; kicks combo
[State -1, barrier]
type = NULL;ChangeState
triggerall = var(2) = 2
Triggerall = power >= 1000
value = 34200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl

; Bakurikimaha

[State -1, Bakurikimaha]
type = NULL;ChangeState
triggerall = var(2) = 2
Triggerall = power >= 1000
value = 34500
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl

;Super kamehameha
[State -1, Super kamehameha]
type = NULL;ChangeState
triggerall = var(2) = 2
Triggerall = power >= 2950
value = 36000
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
; SS3
;---------------------------------------------------------------------------

; Ki Liberation
[State -1, Ki Liberation]
type = NULL;ChangeState
triggerall = var(2) = 3
Triggerall = power >= 700
value = 33000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl

; Super Explosive Wave
[State -1, Super Explosive Wave]
type = NULL;ChangeState
triggerall = var(2) = 3
Triggerall = power >= 1500
value = 32100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl

; SUPER Bakurikimaha
[State -1, Bakurikimaha]
type = NULL;ChangeState
triggerall = var(2) = 3
Triggerall = power >= 1000
value = 32200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl

; Kamehameha SS3
[State -1, Kamehameha SS3]
type = NULL;ChangeState
triggerall = var(2) = 3
Triggerall = power >= 1500
value = 33400
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl

; Super Energy Blast
[State -1, Super Energy Blast]
type = NULL;ChangeState
triggerall = var(2) = 3
Triggerall = power >= 1000
value = 29500
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl

; punho do dragão
[State -1, punho do dragão]
type = NULL;ChangeState
triggerall = var(2) = 3
Triggerall = power >= 3900
value = 35000
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl

;===========================================================================
; SSG
;---------------------------------------------------------------------------

; SSG raio
[State -1,  SSG raio]
type = NULL;ChangeState
triggerall = var(2) = 4
Triggerall = power >= 1000
value = 27000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl


; Explosive Wave SSG
[State -1, Explosive Wave SSG]
type = NULL;ChangeState
triggerall = var(2) = 4
Triggerall = power >= 1500
value = 27100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl

; Bakurikimaha
[State -1, Bakurikimaha]
type = NULL;ChangeState
triggerall = var(2) = 4
Triggerall = power >= 1000
value = 331000
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl

; Kamehameha
[State -1, Kamehameha]
type = NULL;ChangeState
triggerall = var(2) = 4
Triggerall = power >= 900
value = 27400
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, Super Ki blast]
type = NULL;ChangeState
triggerall = var(2) = 4
Triggerall = power >= 200
value = 27500
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl



;===========================================================================
; SSB
;---------------------------------------------------------------------------

; Taiyoken
[State -1, Taiyoken]
type = NULL;ChangeState
triggerall = var(2) = 5
Triggerall = numhelper(31160) = 0
Triggerall = power >= 500
value = 31100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl

; Kaioken
[State -1,  Kaioken]
type = NULL;ChangeState
triggerall = var(2) = 5
triggerall = var(3) = 0
triggerall = var(4) != 1
Triggerall = power >= 1500
value = 31200
triggerall = command = "holddown"
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl

; Kaioken
[State -1,  Kaioken]
type = NULL;ChangeState
triggerall = var(2) = 5
triggerall = var(3) = 1
Triggerall = power >= 1500
value = 31201
triggerall = command = "holddown"
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl

; Kaioken
[State -1,  Kaioken]
type = NULL;ChangeState
triggerall = var(2) = 5
triggerall = var(3) = 2
Triggerall = power >= 1500
value = 31202
triggerall = command = "holddown"
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl

; Kaioken
[State -1,  Kaioken]
type = NULL;ChangeState
triggerall = var(2) = 4
triggerall = var(3) = 0
Triggerall = power >= 1500
value = 312009
triggerall = command = "holddown"
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl

; Kaioken
[State -1,  Kaioken]
type = NULL;ChangeState
triggerall = var(2) = 4
triggerall = var(3) = 1
Triggerall = power >= 1500
value = 312019
triggerall = command = "holddown"
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl

; Kaioken
[State -1,  Kaioken]
type = NULL;ChangeState
triggerall = var(2) = 4
triggerall = var(3) = 2
Triggerall = power >= 1500
value = 312029
triggerall = command = "holddown"
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl

; Kaioken combo
[State -1,  Kaioken combo]
type = NULL;ChangeState
triggerall = var(2) = 5
Triggerall = power >= 1500
value = 31264
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl

; Kamehameha
[State -1, Kamehameha]
type = NULL;ChangeState
triggerall = var(2) = 5
Triggerall = power >= 1500
value = 31400
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl

; Kien zan
[State -1, Kien zan]
type = NULL;ChangeState
triggerall = var(2) = 5
Triggerall = power >= 1000
value = 31500
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
; Limit braker
;---------------------------------------------------------------------------
; Super Ki Liberation
[State -1, Super Ki Liberation]
type = NULL;ChangeState
triggerall = var(2) = 6
Trigger1 = power >= 500
value = 29000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A



; im here
[State -1, im here]
type = NULL;ChangeState
triggerall = var(2) = 6
Triggerall = power >= 500
value = 29100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl

; bakurikimaha 
[State -1, bakurikimaha]
type = NULL;ChangeState
triggerall = var(2) = 6
Triggerall = power >= 1500
value = 29200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl

; soco rapido
[State -1, soco rapido]
type = NULL;ChangeState
triggerall= var(2) = 6
Triggerall = power >= 1000
value = 29301
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl

; Super Kamehameha LIMIT BRAKER
[State -1, Super Kamehameha LIMIT BRAKER]
type = NULL;ChangeState
triggerall = var(2) = 6
Triggerall = power >= 1500
value = 29400
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl

; Super Energy Blast
[State -1, Super Energy Blast]
type = NULL;ChangeState
triggerall = var(2) = 6
Triggerall = power >= 1500
value = 295000
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
; Ultra instinct Complete
;---------------------------------------------------------------------------

; Ki Liberation Punch
[State -1, Ki Liberation]
type = ChangeState
triggerall = var(2) = 7
Triggerall = power >= 1000
value = 51000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl

; Counter attack
[State -1, Counter attack]
type = ChangeState
triggerall = var(2) = 7
Triggerall = power >= 1000
value = 37100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl


; Speed Atack
[State -1, Speed Atack]
type = ChangeState
triggerall = var(2) = 7
Triggerall = power >= 1000
value = 51200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl


; Shunkan Ido Attack
[State -1, Shunkan Ido Attack]
type = ChangeState
triggerall = var(2) = 7
Triggerall = power >= 800
value = 150066
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl


; Super Kamehameha
[State -1, Super Kamehameha]
type = ChangeState
triggerall = var(2) = 7
Triggerall = power >= 1400
value = 51400
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl


; Ki pressure
[State -1, Ki pressure]
type = ChangeState
triggerall = var(2) = 7
Triggerall = power >= 1000
value = 51500
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl

; Killer Instinct
[State -1, Ki pressure]
type = ChangeState
triggerall = var(2) = 7
Triggerall = power >= 1000
value = 515000
triggerall = command = "SPECIAL 7.5"
Triggerall = statetype != A
trigger1 = ctrl

; Ultra Slash
[State -1, Ultra Slash]
type = ChangeState
triggerall = var(2) = 7
Triggerall = power >= 1500
value = 37200
triggerall = command = "SPECIAL 8.5"
Triggerall = statetype != A
trigger1 = ctrl

; Ultra Kamehameha 
[State -1, Kamehameha ]
type = ChangeState
triggerall = var(2) = 7
Triggerall = power >= 2500
value = 37400
triggerall = command = "SPECIAL 9.5"
Triggerall = statetype != A
trigger1 = ctrl

; Ultra Raid 
[State -1, Raid ]
type = ChangeState
triggerall = var(2) = 7
Triggerall = power >= 1500
value = 37300
triggerall = command = "SPECIAL 10.5"
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
;LIFE POWER ATTACK
;===========================================================================

[State -1, AttackMulSet]
type = AttackMulSet
triggerall = var(3) = 1
trigger1 = 1
value = 1.2

[State -1, AttackMulSet]
type = AttackMulSet
triggerall = var(4) = 1
trigger1 = 1
value = 1.5

[State -1, AttackMulSet]
type = AttackMulSet
triggerall = var(2) = 5
triggerall = var(3) = 0
trigger1 = 1
value = 1.1

[State -1, AttackMulSet]
type = AttackMulSet
triggerall = var(2) = 6
trigger1 = 1
value = 0.7

[State 0, PowerAdd]
type = PowerAdd
triggerall = var(4) = 1
trigger1 = gametime%10 = 0
value = -8
ignorehitpause = 1
;---------------------------------------------------------------------------

;---------------------------------------------------------------------------
;---------------------------------------------------------------------------

;---------------------------------------------------------------------------

;---------------------------------------------------------------------------

;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
; LIMIT BRAKER
[State -1, limit braker]
type = NULL;ChangeState
triggerall = var(2) = 0
value = 900
triggerall = power >= 3900
triggerall = command = "holddown"
triggerall = command = "a"
triggerall = command != "x"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; LIMIT BRAKER
[State -1, limit braker]
type = NULL;ChangeState
triggerall = var(2) = 5
value = 901
triggerall = power >= 3900
triggerall = command = "holddown"
triggerall = command = "a"
triggerall = command != "x"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Migate no Gokui mastered
[State -1, Migate no Gokui mastered]
type = NULL;ChangeState
triggerall = var(2) = 6
triggerall = power >= 3900
value = 50000
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; LIMIT BRAKER
[State -1, limit braker]
type = NULL;ChangeState
triggerall = var(2) = 6
triggerall = var(3) = 0
triggerall = var(17) = 0
value = 905
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SSb
[State -1, SSb]
type = NULL;ChangeState
triggerall = power >= 2000-var(2)*1000
triggerall = var(19) != 1
triggerall = var(2) = 1
value = 1900
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SSb
[State -1, SSb]
type = NULL;ChangeState
triggerall = power >= 2000-var(2)*1000
triggerall = var(2) = 0
triggerall = var(3) >= 1
value = 190000
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SSb
[State -1, SSb]
type = NULL;ChangeState
triggerall = power >= 2000-var(2)*1000
triggerall = var(2) = 0
triggerall = var(3) = 0
value = 190000
triggerall = command = "x"
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; TRANSIÇÃO DE SSB e SSG
; SSb apartir do God
[State -1, SSb]
type = NULL;ChangeState
triggerall = numhelper(1963) != 1
triggerall = var(2) = 4
value = 190001
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl
; SSb apartir do God
[State -1, SSb]
type = NULL;ChangeState
triggerall = numhelper(1963) = 1
triggerall = var(2) = 4
value = 1490
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SSG apartir do blue
[State -1, SSb]
type = NULL;ChangeState
triggerall = var(4) = 0
triggerall = var(2) = 5
value = 15900
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SSb Cancelar
[State -1, SSb Cancelar]
type = NULL;ChangeState
triggerall = var(2) = 5
triggerall = var(3) = 0
value = 1905
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SSF
[State -1, SS1]
type = NULL;ChangeState
triggerall = power >= 500
triggerall = var(2) = 0
Triggerall = var(3) = 0
value = 700000
triggerall = command = "x"
triggerall = command = "holddown"
Triggerall = statetype != A
trigger1 = ctrl

; SS1
[State -1, SS1]
type = NULL;ChangeState
triggerall = power >= 500
triggerall = var(19) = 1
triggerall = var(2) = 1
Triggerall = var(3) = 0
value = 777777
triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl

; SS1
[State -1, SS1]
type = NULL;ChangeState
triggerall = power >= 500
triggerall = var(2) = 0
Triggerall = var(3) = 0
value = 700
triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl

; SS2
[State -1, SS2]
type = NULL;ChangeState
triggerall = var(19) != 1
triggerall = power >= 500
triggerall = var(2) = 1
Triggerall = var(3) = 0
value = 8000
triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl

; SS3
[State -1, SS3]
type = NULL;ChangeState
triggerall = ailevel = 0
triggerall = power >= 500
triggerall = var(2) = 2
value = 4700
triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SSF Cancelar
[State -1, SS1 Cancelar]
type = NULL;ChangeState
triggerall = var(19) = 1
triggerall = var(2) = 1
value = 705000
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl

; SS1 Cancelar
[State -1, SS1 Cancelar]
type = NULL;ChangeState
triggerall = var(2) = 1
triggerall = var(3) = 0
value = 705
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl

; SS2 Cancelar
[State -1, SS2 Cancelar]
type = NULL;ChangeState
triggerall = var(2) = 2
value = 8005
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl


; SS3 Cancelar
[State -1, SS3 Cancelar]
type = NULL;ChangeState
triggerall = var(2) = 3
value = 4705
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SSG
[State -1, SSG]
type = NULL;ChangeState
triggerall = power >= 500
Triggerall = var(2) = 0
Triggerall = var(3) = 0
value = 800
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SSG
[State -1, SS3]
type = NULL;ChangeState
triggerall = ailevel = 0
triggerall = power >= 500
triggerall = var(2) = 3
value = 801
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SSG Cancelar
[State -1, SSG Cancelar]
type = NULL;ChangeState
triggerall = var(2) = 4
triggerall = var(3) = 0
value = 805
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
; A
[State -1, A]
type = NULL;ChangeState
triggerall = ailevel = 0
triggerall = var(2) = 0
value = 200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl

; A
[State -1, A]
type = NULL;ChangeState
triggerall = ailevel > 0
triggerall = p2bodydist x < 30
triggerall = var(2) = 0
value = 200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
; A - FULL POWER
[State -1, A - power]
type = NULL;ChangeState
triggerall = var(4) = 1
value = 70200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
; B - FULL POWER
[State -1, A - power]
type = NULL;ChangeState
triggerall = var(4) = 1
value = 70210
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B
[State -1, B]
type = NULL;ChangeState
triggerall = var(2) = 0
value = 300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B
[State -1, B]
type = NULL;ChangeState
triggerall = var(4) = 1
value = 70300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = NULL;ChangeState
triggerall = var(2) = 6
value = 13400
triggerall = power >= 200
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = NULL;ChangeState
value = 400
triggerall = var(2) != 4
triggerall = var(2) != 7
triggerall = power >= 200
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
; X
[State -1, X]
type = NULL;ChangeState
value = 15402
triggerall = var(2) = 5
triggerall = power >= 200
triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl
; X
[State -1, X]
type = NULL;ChangeState
value = 15403
triggerall = var(2) = 5
triggerall = power >= 200
triggerall = command = "x"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = NULL;ChangeState
value = 401
triggerall = var(2) = 4
triggerall = power >= 200
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
triggerall = var(2) = 7
value = 420
triggerall = power >= 200
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
value = 90300
triggerall = power >= 200
triggerall = command = "z"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
Triggerall = power < 4000
value = 500
triggerall = command = "s"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge SSB
[State -1, Power Charge]
type = NULL;ChangeState
triggerall = var(2) = 5
triggerall = var(4) = 0
Triggerall = power < 3000
value = 577
triggerall = command = "s"
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = NULL;ChangeState
triggerall = var(2) = 0
value = 600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire full power
[State -1, A Aire]
type = NULL;ChangeState
triggerall = var(4) = 1
value = 70600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B Aire
[State -1, B Aire]
type = NULL;ChangeState
triggerall = var(2) = 0
value = 610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B Aire full power
[State -1, B Aire]
type = NULL;ChangeState
triggerall = var(4) = 1
value = 70610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire UI
[State -1, C Aire]
type = NULL;ChangeState
triggerall = var(2) = 6
value = 13620
triggerall = power >= 200
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = NULL;ChangeState
triggerall = var(2) != 4
triggerall = var(2) != 6
triggerall = var(2) != 7
value = 620
triggerall = power >= 200
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = NULL;ChangeState
triggerall = var(2) = 4
value = 622
triggerall = power >= 200
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
triggerall = var(2) = 7
value = 621
triggerall = power >= 200
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A SS1
[State -1, A SS1]
type = NULL;ChangeState
triggerall = var(2) = 1
value = 2200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl

; A SS2
[State -1, A SS2]
type = NULL;ChangeState
triggerall = var(2) = 2
value = 19200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl

; A SS3
[State -1, A SS3]
type = NULL;ChangeState
triggerall = var(2) = 3
value = 17200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B SS1
[State -1, B SS1]
type = NULL;ChangeState
triggerall = var(2) = 1
value = 2300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl

; B SS2
[State -1, B SS2]
type = NULL;ChangeState
triggerall = var(2) = 2
value = 19300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl

; B Ss3
[State -1, B Ss3]
type = NULL;ChangeState
triggerall = var(2) = 3
value = 17300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire SS1
[State -1, A Aire SS1]
type = NULL;ChangeState
triggerall = var(2) = 1
value = 2600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl

; A Aire SS2
[State -1, A Aire SS2]
type = NULL;ChangeState
triggerall = var(2) = 2
value = 19600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl

; A Aire SS3
[State -1, A Aire SS3]
type = NULL;ChangeState
triggerall = var(2) = 3
value = 17600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B Aire SS1
[State -1, B Aire SS1]
type = NULL;ChangeState
triggerall = var(2) = 1
value = 2610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl

; B Aire SS2
[State -1, B Aire SS2]
type = NULL;ChangeState
triggerall = var(2) = 2
value = 19610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl


; B Aire SS3
[State -1, B Aire SS3]
type = NULL;ChangeState
triggerall = var(2) = 3
value = 17610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A SSG
[State -1, A SSG]
type = NULL;ChangeState
triggerall = var(2) = 4
value = 11200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B SSG
[State -1, B SSG]
type = NULL;ChangeState
triggerall = var(2) = 4
value = 11300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire SS2
[State -1, A Aire SS2]
type = NULL;ChangeState
triggerall = var(2) = 4
value = 11600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B Aire SS2
[State -1, B Aire SS2]
type = NULL;ChangeState
triggerall = var(2) = 4
value = 11610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A UI
[State -1, A UI]
type = NULL;ChangeState
triggerall = var(2) = 6
value = 13200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B UI
[State -1, B UI]
type = NULL;ChangeState
triggerall = var(2) = 6
value = 13300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire UI
[State -1, A Aire UI]
type = NULL;ChangeState
triggerall = var(2) = 6
value = 13600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire UI
[State -1, A Aire UI]
type = NULL;ChangeState
triggerall = var(2) = 6
value = 13599
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;===========================================================================
;---------------------------------------------------------------------------
; A Miggate no gokui
[State -1, A]
type = ChangeState
triggerall = ailevel = 0
triggerall = var(2) = 7
value = 21200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl

; B Miggate no gokui
[State -1, A]
type = ChangeState
triggerall = ailevel = 0
triggerall = var(2) = 7
value = 21300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl

; A air Miggate no gokui
[State -1, A air]
type = ChangeState
triggerall = ailevel = 0
triggerall = var(2) = 7
value = 21600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl

; B air Miggate no gokui
[State -1, B air]
type = ChangeState
triggerall = ailevel = 0
triggerall = var(2) = 7
value = 21610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A SSB
[State -1, A SSB]
type = NULL;ChangeState
triggerall = var(3) = 0
triggerall = var(2) = 5
triggerall = var(4) != 1
value = 15200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B SSB
[State -1, B SSB]
type = NULL;ChangeState
triggerall = var(3) = 0
triggerall = var(2) = 5
triggerall = var(4) != 1
value = 15300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire SSB
[State -1, A Aire SSB]
type = NULL;ChangeState
triggerall = var(3) = 0
triggerall = var(2) = 5
triggerall = var(4) != 1
value = 15620
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B Aire SSB
[State -1, B Aire SSB]
type = NULL;ChangeState
triggerall = var(3) = 0
triggerall = var(2) = 5
triggerall = var(4) != 1
value = 15610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;====================================
;SSB KAIOKEN COMBO
;====================================
; A
[State -1, A]
type = NULL;ChangeState
triggerall = var(2) = 5
triggerall = var(3) >= 1
triggerall = var(4) != 1
value = 15700
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
; A ar
[State -1, A]
type = NULL;ChangeState
triggerall = var(2) = 5
triggerall = var(3) >= 1
triggerall = var(4) != 1
value = 158800
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl

; B
[State -1, B]
type = NULL;ChangeState
triggerall = var(2) = 5
triggerall = var(3) >= 1
triggerall = var(4) != 1
value = 15800
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
; B ar
[State -1, B]
type = NULL;ChangeState
triggerall = var(2) = 5
triggerall = var(3) >= 1
triggerall = var(4) != 1
value = 158810
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;==============================================
; UI LIMITE
;==============================================
;----------------------------------------------

[State 0, Limite]
type = VarAdd
triggerall = numhelper(29571) = 1
triggerall =  var(5) < 1000 
trigger1 = timemod = 5,0
v = 5
value = 2

;------------------------------
[State 0, Limite definitivo]
type = Varset
trigger1 = var(5) >= 1000
v = 5
value = 1000
[State 0, Limite definitivo]
type = Varset
triggerall = numhelper(29570) = 1
trigger1 = var(5) <= 50
v = 5
value = 0
[State 0, Limite definitivo]
type = Varset
triggerall = numhelper(29570) = 1
trigger1 = var(5) <= -1
v = 5
value = 0
;------------------------------


[State 0, UI  regen]
type = Helper
trigger1 =  var(5) > 49 & var(5) <= 1000 
triggerall = numhelper(29570) = 0
triggerall = numhelper(29571) = 0
helpertype = normal
name = "UI  regen"
ID = 29570
stateno = 29570
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 1
supermove = 999999
pausemove = 999999
supermovetime = 999999
pausemovetime = 999999
[State 0, UI Stop regen]
type = Helper
trigger1 = var(5) < 50
triggerall = numhelper(29571) = 0
helpertype = normal
name = "UI stop regen"
ID = 29571
stateno = 29571
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 1
supermove = 999999
pausemove = 999999
supermovetime = 999999
pausemovetime = 999999
;===========================================================
; INSTINTO SUPERIOR
[State 0, ReversalDef]
type = ReversalDef
triggerall = numhelper(29570) = 1
triggerall = numhelper(29571) = 0
triggerall = stateno != [13200,13620]
triggerall = stateno != [5000,5300]
triggerall = stateno != [120,155]
triggerall = stateno != [60,70]
triggerall = stateno != [29000,29500]
triggerall = command != "holdback"
triggerall = var(2) >= 6
trigger1 = var(5) > 50
reversal.attr = SCA,NA,SA,ST,HT,NP
p1stateno = 29505
pausetime = 0,2
;---------------------------------------------------------------------------
; Counter
[State -1, C Aire]
type = ChangeState
triggerall = var(2) = 7
value = 51100
triggerall = power >= 200
triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; X Aire SSB
[State -1, B Aire SSB]
type = ChangeState
triggerall = var(2) = 7
value = 156100
triggerall = command = "x"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Counter
[State -1, C Aire]
type = ChangeState
triggerall = var(2) = 7
value = 51300
triggerall = power >= 200
triggerall = command = "y"
trigger1 = ctrl
;---------------------------------------------------------------------------
; X Aire SSB
[State -1, B Aire SSB]
type = NULL;ChangeState
triggerall = var(2) = 6
triggerall = var(17) = 0
triggerall = numhelper(35552) = 0
value = 35500
triggerall = power >= 1000
triggerall = command = "holddown"
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl