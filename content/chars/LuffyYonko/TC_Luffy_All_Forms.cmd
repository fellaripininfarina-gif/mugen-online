;===============================================================================
;-------------------------------Comandos---------------------------------------- 45!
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
name = "Elephant Gatling"
command = ~x
time = 30

[command]
name = "SnakeMan"
command = ~D,DF,F,x
time = 15

[command]
name = "BoundMan"
command = ~D,DB,B,x
time = 15

[command]
name = "Nightmare"
command = x
time = 1

;-| Specials |-------------------------------------------------------
[command]
name = "Red Hawk"
command = ~D,DF,F,a
time = 15

[command]
name = "Jet Pistol"
command = ~D,DB,B,a
time = 15

[command]
name = "Haoshoku Haki"
command = ~D,DF,F,b
time = 15

[command]
name = "Kenbunshoku Haki"
command = ~D,DB,B,b
time = 15

[command]
name = "Eagle Bazooka"
command = ~D,DF,F,c
time = 15

[command]
name = "Hawk Gatling"
command = ~D,DB,B,c
time = 15

[command]
name = "Python Deformed"
command = ~D,DF,F,z
time = 15

[command]
name = "Jet Culverin Gatling"
command = ~D,DB,B,z
time = 15

[command]
name = "Jet Python Left Arm"
command = ~D,DB,B,y
time = 15

[command]
name = "Sword MAX"
command = ~D,DF,F,y
time = 20

[Defaults]

;-| Double Tap |-----------------------------------------------------------
[Command]
name = "F"     ;Required (do not remove)
command = F
time = 10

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
name = "Stay Away" ;Required (do not remove)
command = D,D
time = 15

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
;---------------------------Esquive-----------------------------------------
;---------------------------------------------------------------------------
[State -1, Dodge Atras]
type = ChangeState
triggerall = var(13) = 0
triggerall = var(14) = 0
value = 710
Triggerall = statetype != A
Triggerall = p2dist x >= 25
triggerall = command = "Stay Away"
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Dodge Adelante]
type = ChangeState
triggerall = var(13) = 0
triggerall = var(14) = 0
value = 715
Triggerall = statetype != A
Triggerall = p2dist x < 25
triggerall = command = "Stay Away"
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Dodge Atras Air]
type = ChangeState
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
value = 720
Triggerall = statetype = A
Triggerall = p2dist x >= 25
triggerall = command = "Stay Away"
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Dodge Adelante Air]
type = ChangeState
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
value = 725
Triggerall = statetype = A
Triggerall = p2dist x < 25
triggerall = command = "Stay Away"
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Gear 5 Dodge Atras Air]
type = ChangeState
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
value = 70720
Triggerall = statetype = A
Triggerall = p2dist x >= 45
triggerall = command = "Stay Away"
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Gear 5 Dodge Adelante Air]
type = ChangeState
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
value = 70725
Triggerall = statetype = A
Triggerall = p2dist x < 45
triggerall = command = "Stay Away"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 5 - Go Down
[State -1, Gear 5 - Go Down]
type = ChangeState
value = 70813
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
triggerall = command = "holddown"
triggerall = command = "s"
Triggerall = statetype = A
trigger1 = ctrl
;===========================================================================
;---------------------------Movimiento-----------------------------------------
;---------------------------------------------------------------------------
[State -1, Correr Adelante]
type = ChangeState
Triggerall = var(13) = 0
Triggerall = var(14) = 0
Triggerall = var(16) = 0
triggerall = stateno != 2060
triggerall = stateno != 2070
value = 2060
trigger1 = command = "FF"
trigger1 = statetype != C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
Triggerall = var(13) = 0
Triggerall = var(14) = 0
Triggerall = var(16) = 0
triggerall = stateno != 2060
triggerall = stateno != 2070
value = 2070
trigger1 = command = "BB"
trigger1 = statetype != C
trigger1 = ctrl
;---------------------------------------------------------------------------
; SnakeMan Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
Triggerall = var(13) >  0
triggerall = stateno != 4060
triggerall = stateno != 4070
value = 4060
trigger1 = command = "FF"
trigger1 = statetype != C
trigger1 = ctrl
;---------------------------------------------------------------------------
; SnakeMan Correr Atras
[State -1, Correr Atras]
type = ChangeState
Triggerall = var(13) >  0
triggerall = stateno != 4060
triggerall = stateno != 4070
value = 4070
trigger1 = command = "BB"
trigger1 = statetype != C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 5 Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
Triggerall = var(2) = 0
Triggerall = var(13) = 0
Triggerall = var(14) = 0
Triggerall = var(16) > 0
triggerall = stateno != 70060
triggerall = stateno != 70070
value = 70060
trigger1 = command = "FF"
trigger1 = statetype != C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 5 Correr Atras
[State -1, Correr Atras]
type = ChangeState
Triggerall = var(2) = 0
Triggerall = var(13) = 0
Triggerall = var(14) = 0
Triggerall = var(16) > 0
triggerall = stateno != 70060
triggerall = stateno != 70070
value = 70070
trigger1 = command = "BB"
trigger1 = statetype != C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
value = 80
triggerall = var(13) =  0
triggerall = var(14) =  0
Triggerall = var(16) = 0
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; SnakeMan Super Jump
[State -1, SnakeMan Super Jump]
type = ChangeState
value = 4080
Triggerall = var(13) >  0
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 5 Super Jump
[State -1, Gear 5 Super Jump]
type = ChangeState
value = 70080
Triggerall = var(16) >  0
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl
;----------------------------------------------------------------------------
; SnakeMan Stay Away
[State -1, Stay Away]
type = ChangeState
value = 4201
triggerall = var(13)>0
triggerall = command = "Stay Away"
Triggerall = statetype != A
trigger1 = ctrl
;----------------------------------------------------------------------------
; SnakeMan Stay Away Air
[State -1, Stay Away Air]
type = ChangeState
value = 4202
triggerall = var(13)>0
triggerall = command = "Stay Away"
Triggerall = statetype = A
trigger1 = ctrl
;===========================================================================
;--------------------------------Ataques Supers-----------------------------
;===========================================================================
;---------------------------------------------------------------------------
; Gear4
[State -1, Gear4]
type = ChangeState
triggerall = life > 300
triggerall = power >= 2000
Triggerall = var(16) = 0
Triggerall = var(2) = 0
Triggerall = var(6) = 0
Triggerall = var(13) = 0
triggerall = var(14) = 0
value = 900
triggerall = command = "BoundMan"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Bound Man a Gear 5
[State -1, } Bound Man A Gear 5]
type = ChangeState
triggerall = var(6) = 0
triggerall = var(2) > 0
Triggerall = power >= 500
value = 46550
triggerall = command = "holddown"
triggerall = command = "s"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear4 - SnakeMan
[State -1, Gear4 - SnakeMan]
type = ChangeState
triggerall = life > 300
triggerall = power >= 2000
Triggerall = var(16) = 0
Triggerall = var(13) = 0
Triggerall = var(2) = 0
Triggerall = var(6) = 0
triggerall = var(14) = 0
value = 901
triggerall = command = "SnakeMan"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Snake Man a Gear 5
[State -1, } Snake Man A Gear 5]
type = ChangeState
triggerall = var(2) = 0
triggerall = var(6) = 0
triggerall = var(13) > 0
triggerall = var(14) = 0
triggerall = var(16) = 0
Triggerall = power >= 500
value = 47550
triggerall = command = "holddown"
triggerall = command = "s"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 4 - TankMan
[State -1, Gear 5]
type = ChangeState
value = 13600
triggerall = power >= 1000
Triggerall = var(16) = 0
Triggerall = var(14) = 0
Triggerall = var(13) = 0
Triggerall = var(6) = 0
Triggerall = var(2) = 0
triggerall = command = "holddown"
triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Nightmare
[State -1, Nightmare]
type = ChangeState
triggerall = power >= 3000
Triggerall = var(16) = 0
Triggerall = var(14) = 0
Triggerall = var(13) = 0
Triggerall = var(2) = 0
value = 5999
triggerall = command != "holddown"
triggerall = command = "Nightmare"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 5 - NikaMan
[State -1, Gear 5]
type = ChangeState
value = 69999
triggerall = power >= 1500
Triggerall = var(16) = 0
Triggerall = var(14) = 0
Triggerall = var(13) = 0
Triggerall = var(2) = 0
triggerall = command = "holddown"
triggerall = command = "s"
trigger1 = ctrl
;===========================================================================
; OVER Kong Gun!
[State -1, OVER Kong Gun!]
type = ChangeState
triggerall = var(6) = 0
triggerall = var(2) > 0
Triggerall = power >= 3000
value = 50000
triggerall = command = "y"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gomu Gomu Bajrang GUN!!
[State -1, Gomu Gomu Bajrang GUN!]
type = ChangeState
value = 73000
Triggerall = var(16) > 0
Triggerall = var(14) = 0
Triggerall = var(13) = 0
Triggerall = var(2) = 0
Triggerall = power >= 3000
triggerall = var(2)=0
triggerall = command != "holddown"
triggerall = command = "x"
triggerall = Statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gomu Gomu Bajrang GUN Variant
[State -1, Gomu Gomu Bajrang GUN Variant]
type = ChangeState
value = 73023
Triggerall = var(16) > 0
Triggerall = var(14) = 0
Triggerall = var(13) = 0
Triggerall = var(2) = 0
Triggerall = power >= 3000
triggerall = command = "holddown"
triggerall = command = "x"
triggerall = Statetype != A
trigger1 = ctrl
;===========================================================================
;--------------------------------Ataques Especiales-------------------------
;===========================================================================
; Red Hawk
[State -1, Roc Gun]
type = ChangeState
triggerall = var(2) = 0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
Triggerall = power >= 1000
value = 1000
triggerall = command = "Red Hawk"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===========================================================================
; Kong Gun
[State -1, Kong Gun]
type = ChangeState
triggerall = var(6) = 0
triggerall = var(2) > 0
Triggerall = power >= 1000
value = 41000
triggerall = command = "Red Hawk"
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Neo Red Hawk
[State -1, Neo Red Hawk]
type = ChangeState
triggerall = var(2) = 0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
triggerall = var(17) >  0
Triggerall = power >= 1000
value = 1910
triggerall = command = "Red Hawk"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Jet Riffle
[State -1, Jet Riffle]
type = ChangeState
triggerall = var(2) = 0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
Triggerall = power >= 1000
value = 1100
triggerall = command = "Jet Pistol"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Haoshoku Haki
[State -1, Haoshoku Haki]
type = ChangeState
triggerall = var(6) = 0
triggerall = var(2) = 0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
triggerall = numhelper(1260) = 0
Triggerall = power >= 1000
value = 1199
triggerall = command = "Haoshoku Haki"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Kenbunshoku Haki
[State -1, Kenbunshoku Haki]
type = ChangeState
triggerall = var(6) = 0
triggerall = var(2) = 0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
triggerall = numhelper(1360) = 0
triggerall = numhelper(1350) = 0
Triggerall = power >= 1000
value = 1300
triggerall = command = "Kenbunshoku Haki"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Taunt
[State -1, Taunt]
type = ChangeState
triggerall = var(2) > 0
Triggerall = power >= 1000
value = 45000
triggerall = command = "Kenbunshoku Haki"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Roc Gatling
[State -1, Roc Gatling]
type = ChangeState
triggerall = var(2) = 0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
Triggerall = power >= 1000
value = 3055
triggerall = command = "Hawk Gatling"
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Kong Gatling
[State -1, Kong Gatling]
type = ChangeState
triggerall = var(2) > 0
Triggerall = power >= 1500
value = 46010
triggerall = command = "Hawk Gatling"
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Grizzly Magnum
[State -1, Grizzly Magnum]
type = ChangeState
triggerall = var(2) = 0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
Triggerall = power >= 1000
value = 3001
triggerall = command = "Eagle Bazooka"
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Spinning Top
[State -1, Spinning Top]
type = ChangeState
value = 71613
Triggerall = power >= 1500
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
triggerall = command = "Red Hawk"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Dawn Rocket
[State -1, Dawn Rocket]
type = ChangeState
value = 710000
Triggerall = power >= 1000
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
triggerall = command = "Jet Pistol"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Mole Pistol!
[State -1, Mole Pistol]
type = ChangeState
value = 71620
Triggerall = power >= 1500
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
triggerall = command = "Kenbunshoku Haki"
trigger1 = ctrl
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
; A
[State -1, A]
type = ChangeState
value = 200
type = PlaySnd
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
triggerall = command != "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A - Down
[State -1, A - Down]
type = ChangeState
value = 340
type = PlaySnd
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A - Down Air
[State -1, A - Down Air]
type = ChangeState
value = 341
type = PlaySnd
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; G4 A
[State -1, A]
type = ChangeState
value = 2200
type = PlaySnd
triggerall = var(2) > 0
triggerall = command != "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; G4 A - Down 
[State -1, G4 A - Down]
type = ChangeState
value = 2221
triggerall = var(2) > 0
triggerall = command = "holddown"
triggerall = command = "a"
trigger1 = ctrl
;---------------------------------------------------------------------------
; SnakeMan - A
[State -1, SnakeMan - A]
type = ChangeState
value = 4200
type = PlaySnd
triggerall = var(13) > 0
triggerall = command != "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A - Down SnakeMan
[State -1, A - Down SnakeMan]
type = ChangeState
value = 4510
triggerall = var(13) > 0
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A - Down SnakeMan Air
[State -1, A - Down SnakeMan Air]
type = ChangeState
value = 4515
triggerall = var(13) > 0
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B
[State -1, B]
type = ChangeState
value = 300
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
triggerall = command != "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B - Down
[State -1, B - Down]
type = ChangeState
value = 336
type = PlaySnd
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
Triggerall = p2dist x < 350
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; G4 B
[State -1, B]
type = ChangeState
value = 2300
triggerall = var(2) > 0
triggerall = command != "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; G4 B - Down 
[State -1, G4 B - Down]
type = ChangeState
value = 2321
triggerall = var(2) > 0
triggerall = command = "holddown"
triggerall = command = "b"
trigger1 = ctrl
;---------------------------------------------------------------------------
; SnakeMan - B
[State -1, SnakeMan - B]
type = ChangeState
value = 4300
type = PlaySnd
triggerall = var(13) > 0
triggerall = command != "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B - Down SnakeMan
[State -1, B - Down SnakeMan]
type = ChangeState
value = 4520
triggerall = var(13) > 0
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B - Down SnakeMan Air
[State -1, B - Down SnakeMan Air]
type = ChangeState
value = 4521
triggerall = var(13) > 0
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
value = 400
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
triggerall = command != "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C - Down
[State -1, C - Down]
type = ChangeState
value = 665
type = PlaySnd
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
triggerall = var(17) = 0
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C - Down - Fin
[State -1, C - Down - Fin]
type = ChangeState
value = 664
type = PlaySnd
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
triggerall = var(17) > 0
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
value = 2400
triggerall = var(2) > 0
triggerall = command != "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SnakeMan - C
[State -1, SnakeMan - C]
type = ChangeState
value = 4400
triggerall = var(13) > 0
triggerall = command != "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C - Down SnakeMan
[State -1, C - Down SnakeMan]
type = ChangeState
value = 4412
triggerall = var(13) > 0
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C - Down SnakeMan Air
[State -1, C - Down SnakeMan Air]
type = ChangeState
value = 4415
triggerall = var(13) > 0
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SnakeMan - Y
[State -1, SnakeMan - Y]
type = ChangeState
value = 4632
type = PlaySnd
triggerall = var(13) > 0
triggerall = command != "holddown"
triggerall = command = "y"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
Triggerall = power < 3000
value = 500
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Aire
[State -1, Aire]
type = ChangeState
triggerall = var(6) = 0
triggerall = var(2)=0
triggerall = var(5) = 0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
value = 600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; G4 Aire
[State -1, Aire]
type = ChangeState
triggerall = var(2) > 0
value = 2600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SnakeMan - Aire - A
[State -1, SnakeMan - Aire - A]
type = ChangeState
triggerall = var(13) > 0
value = 4600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;----------------------------------------------------------------------------
; Aire 2
[State -1, Aire]
type = ChangeState
triggerall = var(2) = 0
triggerall = var(5) = 0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
value = 610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;----------------------------------------------------------------------------
; G4 Aire 2
[State -1, Aire]
type = ChangeState
triggerall = var(2) > 0
triggerall = var(5) = 0
value = 2610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SnakeMan - Aire - B
[State -1, SnakeMan - Aire - B]
type = ChangeState
triggerall = var(13) > 0
value = 4610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SnakeMan - Hydra
[State -1, SnakeMan - Hydra]
type = ChangeState
triggerall = var(13) > 0
value = 43550
triggerall = command = "Jet Culverin Gatling"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Aire 2
[State -1, Aire]
type = ChangeState
triggerall = var(2) = 0
triggerall = var(5) = 0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) = 0
value = 800
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; G4 Aire 2
[State -1, Aire]
type = ChangeState
triggerall = var(2) > 0
triggerall = var(5) = 0
value = 2620
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SnakeMan - Aire - C
[State -1, SnakeMan - Aire - C]
type = ChangeState
triggerall = var(13) > 0
value = 4630
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SnakeMan - Aire - Y
[State -1, SnakeMan - Aire - Y]
type = ChangeState
triggerall = var(13) > 0
value = 4632
triggerall = command = "y"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SnakeMan - Aire - Z
[State -1, SnakeMan - Aire - Z]
type = ChangeState
triggerall = var(13) > 0
value = 4640
triggerall = command = "z"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SnakeMan Power Charge
[State -1, Power Charge]
type = ChangeState
triggerall = var(13) > 0
Triggerall = power < 3000
value = 4500
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; SnakeMan Power Charge Air
[State -1, Power Charge Air]
type = ChangeState
triggerall = var(13) > 0
Triggerall = power < 3000
value = 4500
triggerall = command = "s"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 5 Spin Punch
[State -1, Gear 5 Spin Punch]
type = ChangeState
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
value = 70810
triggerall = command = "b"
triggerall = command = "a"
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Gear 5 Red Punch
[State -1, Gear 5 Red Punch]
type = ChangeState
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
value = 70816
triggerall = command = "a"
triggerall = command = "c"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 5 Fuusen
[State -1, Gear 5 Fuusen]
type = ChangeState
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
value = 70814
triggerall = command = "c"
triggerall = command = "b"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 5 Fuusen
[State -1 Gear 5 Fuusen]
type = HitOverride
;PLAYER
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
value = 70814
trigger1 = command = "recovery"
attr = SCA,NA,SA,HA,NP,SP,HP,ST,HT
time = 30
stateno = 70814
;---------------------------------------------------------------------------
; Gear 5 Cartoon Face
[State -1, Gear 5 Cartoon Face]
type = ChangeState
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
value = 70818
triggerall = command = "y"
triggerall = command = "c"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 5 Giant Punch
[State -1, Gear 5 Giant Punch]
type = ChangeState
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
value = 70820
triggerall = command = "a"
triggerall = command = "z"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 5 - Rebote Piso
[State -1, Gear 5]
type = ChangeState
value = 70819
triggerall = var(16) > 0
Triggerall = var(14) = 0
Triggerall = var(13) = 0
Triggerall = var(2) = 0
triggerall = command = "holddown"
triggerall = command = "x"
triggerall = Statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 5 A - 1
[State -1, Gear 5 A - 1]
type = ChangeState
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
value = 70200
triggerall = command != "holddown"
triggerall = command = "a"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 5 A - Down 
[State -1, Gear 5 A - Down]
type = ChangeState
value = 70300
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
triggerall = command = "holddown"
triggerall = command = "a"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 5 B - 1
[State -1, Gear 5 B - 1]
type = ChangeState
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
value = 70220
triggerall = command != "holddown"
triggerall = command = "b"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 5 B - Down 
[State -1, Gear 5 B - Down]
type = ChangeState
value = 70310
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
triggerall = command = "holddown"
triggerall = command = "b"
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Gear 5 C - 1
[State -1, Gear 5 C - 1]
type = ChangeState
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
value = 70235
triggerall = command != "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 5 C - 1 - Air
[State -1, Gear 5 C - 1 - Air]
type = ChangeState
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
value = 70236
triggerall = command != "holddown"
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 5 C - Down 
[State -1, Gear 5 C - Down]
type = ChangeState
value = 70315
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Gear 5 C - Down  - Air
[State -1, Gear 5 C - Down - Air]
type = ChangeState
value = 70316
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Gear 5 Y - 1
[State -1, Gear 5 Y - 1]
type = ChangeState
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
value = 70245
triggerall = command != "holddown"
triggerall = command = "y"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 5 Z - 1
[State -1, Gear 5 Z - 1]
type = ChangeState
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
value = 70270
triggerall = command != "holddown"
triggerall = command = "z"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Gear 5 Z - Down 
[State -1, Gear 5 Z - Down]
type = ChangeState
value = 70318
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
Triggerall = p2dist x < 175
triggerall = command = "holddown"
triggerall = command = "z"
triggerall = Statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Gear 5 Z - Down  Air
[State -1, Gear 5 Z - Down Air]
type = ChangeState
value = 70319
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
Triggerall = p2dist x >= 175
triggerall = command = "holddown"
triggerall = command = "z"
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
triggerall = var(2)=0
triggerall = var(13) = 0
triggerall = var(14) = 0
triggerall = var(16) > 0
Triggerall = power < 3000
value = 70499
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl