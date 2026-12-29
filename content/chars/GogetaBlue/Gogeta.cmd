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
command = x
time = 30

[command]
name = "ult2"
command =  y
time = 30

[command]
name = "SUPER1"
command = /$D,a
time = 30

[command]
name = "SUPER2"
command = /$D,b
time = 30

[command]
name = "SUPER3"
command = /$D,c
time = 30

[command]
name = "SUPER4"
command = /$D,z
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
command = ~B,DB,D,a
time = 30

[command]
name = "SPECIAL 8"
command = ~F,DF,Da
time = 30

[command]
name = "SPECIAL 9"
command = ~B,DB,D,b
time = 30

[command]
name = "SPECIAL 10"
command = ~F,DF,D,b
time = 30

[command]
name = "SPECIAL 11"
command = ~B,DB,D,c
time = 30

[command]
name = "SPECIAL 12"
command = ~F,DF,D,c
time = 30

[command]
name = "instant"
command = y+z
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
command = y+z ; con el botÃƒÂ³n A+B activamos la AI
time = 1

[Command]
name = "AI desactivado"
command = b+c ; Con el boton B+C desactivamos la AI
time = 1
;---------------------------------------------------------------------------
[Statedef -1]
;===========================================================================
;---------------------------Basicos-----------------------------------------
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 70
value = 60
trigger1 = command = "FF"
trigger1 = statetype != C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 70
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

; God Punisher
[State -1, God Punisher]
type = ChangeState
;triggerall = var(2) = 2
Triggerall = power >= 2500
value = 27000
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===========================================================================
; Meteor Attack
[State -1, Meteor Attack]
type = ChangeState
triggerall = var(2) = 5
Triggerall = power >= 3000
value = 34000
triggerall = command = "ULTIMATE"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===============================================================================
;SPECIALS:
;===============================================================================
; Ki Blast Cannon
[State -1, Ki Blast Cannon]
type = ChangeState
triggerall = var(2) = 0||var(2) = 1||var(2) = 2
Triggerall = power >= 500
value = 1000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Super Honda
[State -1, Super Honda]
type = ChangeState
triggerall = var(2) = 3
Triggerall = power >= 500
value = 29000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Vanisher Guard
[State -1, Vanisher Guard]
type = ChangeState
triggerall = var(2) = 3
triggerall = var(3) = 0
Triggerall = power >= 2000
value = 29700
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Spirit Blaster
[State -1, Ki Blast Cannon]
type = ChangeState
triggerall = var(2) = 4||var(2) = 5
Triggerall = power >= 500
value = 31000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
;-------------------------------------------------------------------------------
; Super Explosive Wave
[State -1, Super Explosive Wave]
type = ChangeState
triggerall = var(2) = 0||var(2) = 1||var(2) = 2
Triggerall = power >= 1500
value = 1100
triggerall = command = "SPECIAL 2"
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Super Explosive Wave
[State -1, Super Explosive Wave]
type = ChangeState
triggerall = var(2) = 3
Triggerall = power >= 1500
value = 29100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Ki Push
[State -1, Ki Push]
type = ChangeState
triggerall = var(2) = 4
Triggerall = power >= 1000
value = 31100
triggerall = command = "SPECIAL 2"
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Punisher Shield
[State -1, Punisher Shield]
type = ChangeState
triggerall = var(2) = 5
Triggerall = power >= 1000
value = 33100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
;-------------------------------------------------------------------------------
; Super Mad Dance
[State -1, Super Mad Dance]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1000
value = 1200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Mad Dance
[State -1,Mad Dance]
type = ChangeState
triggerall = var(2) = 1
Triggerall = power >= 1000
value = 25200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Ryu Ken
[State -1, Ryu ken]
type = ChangeState
triggerall = var(2) = 2
Triggerall = power >= 1500
value = 28200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Multiple Kicks
[State -1, Meteor Strike]
type = ChangeState
triggerall = var(2) = 3
triggerall = !numhelper(29250)
Triggerall = power >= 1000
value = 29200
triggerall = command = "SPECIAL 3"
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Super Mad Dance
[State -1, Super Mad Dance]
type = ChangeState
triggerall = var(2) = 4
Triggerall = power >= 1000
value = 31200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Super Mad Dance
[State -1, Super Mad Dance]
type = ChangeState
triggerall = var(2) = 5
Triggerall = power >= 1000
value = 33200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
;-------------------------------------------------------------------------------
; Shunkan Ido
[State -1, Shunkan Ido]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1000
value = 1300
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Final Flash
[State -1, Final Flash]
type = ChangeState
triggerall = var(2) = 1||var(2) = 2
Triggerall = power >= 1500
value = 25300
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Ultimate Impact
[State -1, Ultimate Impact]
type = ChangeState
triggerall = var(2) = 3
Triggerall = power >= 1000
value = 29300
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Ki Blast Cannon
[State -1, God fist]
type = ChangeState
triggerall = var(2) = 4
Triggerall = power >= 500
value = 31300
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Super God Fist
[State -1, Super God Fist]
type = ChangeState
triggerall = var(2) = 5
Triggerall = power >= 1000
value = 33300
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
[State -1, God fist]
type = ChangeState
triggerall = var(2) = 5
Triggerall = power >= 500
value = 31300
triggerall = command = "SPECIAL 10"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
;---------------------------------------------------------------------------
; Kamehameha
[State -1, Kamehameha]
type = ChangeState
triggerall = var(2) = 0||var(2) = 1||var(2) = 2||var(2) = 4||var(2) = 5
Triggerall = power >= 1000
value = 1400
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Super Kamehameha
[State -1, Super Kamehameha]
type = ChangeState
triggerall = var(2) = 3
Triggerall = power >= 1500
value = 29400
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Final Flash
[State -1, Final Flash]
type = ChangeState
triggerall = var(2) = 3
Triggerall = power >= 1500
value = 29600
triggerall = command = "SPECIAL 5"
Triggerall = statetype = A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
;---------------------------------------------------------------------------
; Catch This
[State -1, Catch This]
type = ChangeState
triggerall = var(2) = 0||var(2) = 2
Triggerall = power >= 1000
value = 1500
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Stardust Fall 
[State -1, Stardust Fall]
type = ChangeState
triggerall = var(2) = 1||var(2) = 5
Triggerall = power >= 1500
value = 25500
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Stardust Fall 
[State -1, Stardust Fall]
type = ChangeState
triggerall = var(2) = 1||var(2) = 5
Triggerall = power >= 1000
value = 25503
triggerall = command = "SPECIAL 6"
Triggerall = statetype = A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; Soul Punisher
[State -1, Soul Punisher]
type = ChangeState
triggerall = var(2) = 3
triggerall = !numhelper(29550)
Triggerall = power >= 1000
value = 29500
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; God Punsiher
[State -1, God Punsiher]
type = ChangeState
triggerall = var(2) = 4
Triggerall = power >= 1000
value = 31500
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
; God Punsiher
[State -1, God Punsiher]
type = ChangeState
triggerall = var(2) = 5
Triggerall = power >= 1000
value = 31500
triggerall = command = "SPECIAL 12"
Triggerall = statetype != A
trigger1 = movecontact
trigger2 = numhelper(700) > 0
trigger3 = ctrl
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
;===========================================================================
; TRANSFORM
; Destransformar
[State -1, Destransformar]
type = ChangeState
triggerall = var(2) = 1
value = 711
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl

; Destransformar

; Destransformar
[State -1, Destransformar]
type = ChangeState
triggerall = var(2) = 4
value = 711
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl

; Destransformar
[State -1, Destransformar]
type = ChangeState
triggerall = var(2) = 5
triggerall = numhelper (33860) = 0
value = 711
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl

; SSB
[State -1, SSB]
type = ChangeState
triggerall = var(2) = 4
Triggerall = power >= 500
value = 806
triggerall = command = "z"
Triggerall = statetype != A
trigger1 = ctrl

; SSB
[State -1, SSB Instant]
type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 500
value = 806
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Dash
[State -1, Super Dash]
type = ChangeState
value = 750
triggerall = power >= 200
triggerall = command = "holdfwd"
triggerall = command = "s"
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; A BASE 
[State -1, A SS1]
type = ChangeState
triggerall = var(2) = 0
value = 200
triggerall = command != "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
; A SS1
[State -1, A SS1]
type = ChangeState
triggerall = var(2) = 1
value = 2200
triggerall = command != "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
; A SS2
[State -1, A]
type = ChangeState
triggerall = var(2) = 2
value = 11200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
; A SS4
[State -1, A ]
type = ChangeState
triggerall = var(2) = 3
value = 12200
triggerall = command != "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
; A SSG
[State -1, A SSG]
type = ChangeState
triggerall = var(2) = 4
value = 15200
triggerall = command != "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
; A SSBLUE
[State -1, A SSG]
type = ChangeState
triggerall = var(2) = 5
value = 17200
triggerall = command != "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B - Base
[State -1, B]
type = ChangeState
triggerall = var(2) = 0
value = 300
triggerall = command != "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
; B SS1
[State -1, B]
type = ChangeState
triggerall = var(2) = 1
value = 2300
triggerall = command != "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
; B SS2
[State -1, B]
type = ChangeState
triggerall = var(2) = 2
value = 11300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
; B SS4
[State -1, B]
type = ChangeState
triggerall = var(2) = 3
value = 12300
triggerall = command != "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
; Down + B SS4
[State -1, Down + B]
type = ChangeState
triggerall = var(2) = 3
value = 12350
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
; B SSG
[State -1, B SSG]
type = ChangeState
triggerall = var(2) = 4
value = 15300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
; B SSBLUE
[State -1, B SSG]
type = ChangeState
triggerall = var(2) = 5
value = 17300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Base
[State -1, C]
type = ChangeState
triggerall = var(2) = 0||var(2) = 1||var(2) = 2||var(2) = 4||var(2) = 5
value = 400
triggerall = command = "c"
triggerall = power > 20
Triggerall = statetype != A
trigger1 = ctrl
; C SS4
[State -1, C]
type = ChangeState
triggerall = var(2) = 3
value = 12400
triggerall = power >= 200
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
Triggerall = power < 3000
value = 500
triggerall = command = "s"
trigger1 = ctrl
;---------------------------------------------------------------------------
; A - Aire Base
[State -1, A - Aire]
type = ChangeState
triggerall = var(2) = 0
value = 600
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl
; A Aire SS1, SS2
[State -1, A Aire]
type = ChangeState
triggerall = var(2) = 1||var(2) = 2
value = 2600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
; A Aire SS4
[State -1, A Aire]
type = ChangeState
triggerall = var(2) = 3
value = 12600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
; A Aire SSG
[State -1, A Aire SSG]
type = ChangeState
triggerall = var(2) = 4
value = 15600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
; A Aire SSBLUE
[State -1, A Aire SSG]
type = ChangeState
triggerall = var(2) = 5
value = 17600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B - 1 Aire Base
[State -1, Jump Medium Punch]
type = ChangeState
triggerall = var(2) = 0
value = 610
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600
trigger2 = movehit
; B Aire SS1, SS2
[State -1, B Aire]
type = ChangeState
triggerall = var(2) = 1||var(2) = 2
value = 2610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
; B Aire SS4
[State -1, B Aire]
type = ChangeState
triggerall = var(2) = 3
value = 12610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
; B Aire SSG
[State -1, B Aire SSG]
type = ChangeState
triggerall = var(2) = 4
value = 15610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
; B Aire SSBLUE
[State -1, B Aire SSG]
type = ChangeState
triggerall = var(2) = 5
value = 17610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire Base
[State -1, Jump Strong Punch]
type = ChangeState
triggerall = var(2) = 0||var(2) = 1||var(2) = 2||var(2) = 4||var(2) = 5
value = 620
triggerall = command = "c"
triggerall = power > 20
trigger1 = statetype = A
trigger1 = ctrl
; C Aire SS4
[State -1, C Aire]
type = ChangeState
triggerall = var(2) = 3
value = 12620
triggerall = power >= 200
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; SSB - Kaioken 100x
[State -1, SSB - Kaioken 10x]
type = ChangeState
triggerall = var(2) = 5
triggerall = numhelper(33860) = 0
Triggerall = power >= 1000
value = 33800
triggerall = command = "z"
Triggerall = statetype != A
trigger1 = ctrl

;========================================

[State -2, AngleDraw]
type = AngleDraw
triggerall = var(2) = 1
triggerall = var(4) = 1
trigger1 = 1
value = 0
scale = 1.1,1.1
ignorehitpause = 1






