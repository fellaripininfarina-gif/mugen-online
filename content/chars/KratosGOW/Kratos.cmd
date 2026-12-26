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

[command]
name = "SUPER2"
command = ~D,DF,F,D,DF,F,x+y
time = 30

[Command]
name = "SUPER3"
command = ~F, DF, D, DB, B, F, DF, D, DB, B, b
time = 40

[Command]
name="SUPER4"
command=~D, DF, F, D, DF, F, b+y
time=32

[Command]
name="SUPER5"
command=~D, DF, F, D, DF, F, a+x
time=32

;-| Super Motions |--------------------------------------------------------
[Command]
name = "Hiougi Tenha Fujin Zan"
command = ~D, DF, F, b
time = 32
;---------------------------------------------
[Command]
name="Raging Ougi Senpu Retsu Zan"
command=~D, DF, F, a
time=32
;----------------------------------------------
[Command]
name="Tenha Danku Retsu Zan"
command=~D, DB, D, a
time=32
;----------------------------------------------
[Command]
name="Martelo de Guerra Hades"
command=~D, DB, B, b
time=32
;----------------------------------------------

;-| Specials |-------------------------------------------------------
[command]
name = "SPECIAL 1"
command = ~D,DF,F,a
time = 15

[command]
name = "tornado-Blade"
command = x+z
time = 15

[command]
name = "Magia-de-Poseidon"
command = c+a
time = 15

[command]
name = "Cabesa-de-Meduza"
command = c+b
time = 15

[command]
name = "Ejercito-de-Hades"
command = c+x
time = 15

[command]
name = "Orbes-de-Relampagos"
command = a+b
time = 15

[command]
name = "Ojo-de-Atlantis"
command = a+x
time = 15

[command]
name = "Temblor-de-Atlas"
command = c+y
time = 15

[command]
name = "Ira-de-Caronte"
command = a+y
time = 15

[command]
name = "Azote-de-espinas"
command = b+x
time = 15

[command]
name = "El-Genio"
command = x+y
time = 15

[command]
name = "Cuerno-de-Boreas"
command = b+y
time = 15

[command]
name = "Esquivar"
command = c+z
time = 15

[command]
name = "Giro-Heracles-Blade"
command = y+z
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
command = ~D,DF,F,x
time = 30

[command]
name = "SPECIAL 8"
command = ~D,DB,B,x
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

[Command]
name = "DB_y"
command = ~$D, DB, B, y
time = 12
buffer.time = 6

;-------------------------------------------
name = "Ougi Senpu Retsu Zan"
command = ~D, DF, F, x
time = 15
[Command]
name = "Ougi Senpu Retsu Zan"
command = ~D, DF, F, y
time = 15
[Command]
name = "Ougi Senpu Retsu Zan"
command = ~D, DF, F, z
time = 15
;-------------------------------------------

[Command]
name = "EX Ougi Senpu Retsu Zan"
command = ~D, DF, F, x+y
time = 15
[Command]
name = "EX Ougi Senpu Retsu Zan"
command = ~D, DF, F, y+z
time = 15
[Command]
name = "EX Ougi Senpu Retsu Zan"
command = ~D, DF, F, x+z
time = 15

;-------------------------------------------
[Command]
name = "Ougi Resshin Zan"
command = ~D, DB, B, x
time = 15
[Command]
name = "Ougi Resshin Zan"
command = ~D, DB, B, y
time = 15
[Command]
name = "Ougi Resshin Zan"
command = ~D, DB, B, z
time = 15
;-------------------------------------------
[Command]
name = "EX Ougi Resshin Zan"
command = ~D, DB, B, x+y
time = 15
[Command]
name = "EX Ougi Resshin Zan"
command = ~D, DB, B, y+z
time = 15
[Command]
name = "EX Ougi Resshin Zan"
command = ~D, DB, B, x+z
time = 15

;-------------------------------------------
[Command]
name="Ougi Dragon Tooth"
command=~D, DF, F, a
time=15
[Command]
name="Ougi Dragon Tooth"
command=~D, DF, F, b
time=15
[Command]
name="Ougi Dragon Tooth"
command=~D, DF, F, c
time=15
;-------------------------------------------
[Command]
name="EX Ougi Dragon Tooth"
command=~D, DF, F, a+b
time=15
[Command]
name="EX Ougi Dragon Tooth"
command=~D, DF, F, b+c
time=15
[Command]
name="EX Ougi Dragon Tooth"
command=~D, DF, F, a+c
time=15
;-------------------------------------------
[Command]
name = "Sake Kougeki"
command = ~D, DB, B, a
time = 15
[Command]
name = "Sake Kougeki"
command = ~D, DB, B, b
time = 15
[Command]
name = "Sake Kougeki"
command = ~D, DB, B, c
time = 15
;-------------------------------------------
[Command]
name = "EX Sake Kougeki"
command = ~D, DB, B, a+b
time = 15
[Command]
name = "EX Sake Kougeki"
command = ~D, DB, B, b+c
time = 15
[Command]
name = "EX Sake Kougeki"
command = ~D, DB, B, a+c
time = 15
;-------------------------------------------
;-------------------------------------------------------------------------------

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

[Command]
name = "pp"
command = x+y
time = 1
[Command]
name = "pp"
command = x+z
time = 1
[Command]
name = "pp"
command = y+z
time = 1

[Command]
name = "kk"
command = a+b
time = 1
[Command]
name = "kk"
command = a+c
time = 1
[Command]
name = "kk"
command = b+c
time = 1

[Command]
name = "c+z"
command = c+z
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

[Command]
name = "a+x"
command = a+x
time=1
;---------------------------------------------------------------------------
;Other
[command]
name = "highjump"
command = $D, $U
time = 20

[command]
name = "highjump"
command = ~D, U
time = 20

[command]
name = "highjump"
command = D,$U
time = 20

[Command]
name = "DU"
command = D, U
time = 18
[Command]
name = "DU"
command = DB, UF
time = 18
[Command]
name = "DU"
command = DF, UB
time = 18
[Command]
name = "DU"
command = $D, UF
time = 18
[Command]
name = "DU"
command = $D, UB
time = 18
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
;---------------------------------------------------------------------------
;Power Add
[state 0]
type = poweradd
triggerall = roundstate = 2
triggerall = (numhelper(1350) = 0) && ((numhelper(80015) = 0) && (enemy, numhelper(80015) = 0))
triggerall = (stateno != 80) && (stateno != [105, 112]) && (stateno != [190, 199]) && (stateno != [1000, 4999]) && (stateno != [20000, 29999]) && (stateno != 99600)
triggerall = (numhelper(405) = 0)
trigger1 = time % 2 = 0
value = cond(enemy, stateno = 80, -15, cond(movetype = h, (2 / cond(numpartner > 0, (numpartner + 1), 1)), (3 / cond(numpartner > 0, (numpartner + 1), 1))))

; Run Fwd
[State -1, Run Fwd]
type = ChangeState
triggerall = var(12)=4
value = 100
trigger1 = command = "FF"
trigger1 = statetype = S && ctrl

; Run Back
[State -1, Run Back]
type = ChangeState
triggerall = var(12)=4
value = 105
trigger1 = command = "BB"
trigger1 = statetype = S &&ctrl

[State -1, Run Fwd]
type = ChangeState
triggerall = var(12)=3
value = 107
trigger1 = command = "FF"
trigger1 = statetype = S && ctrl

; Run Back
[State -1, Run Back]
type = ChangeState
triggerall = var(12)=3
value = 70
trigger1 = command = "BB"
trigger1 = statetype = S &&ctrl
;------------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = var(12)=1
triggerall = stateno != 18060
triggerall = stateno != 18065
triggerall = stateno != 18070
value = ifelse(pos y >= 0,18060,18065)
trigger1 = command = "FF"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = var(12)=1
triggerall = stateno != 18060
triggerall = stateno != 18065
triggerall = stateno != 18070
value = 18070
trigger1 = command = "BB"
trigger1 = ctrl
;-------------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = var(12)=0
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = ifelse(pos y >= 0,60,65)
trigger1 = command = "FF"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = var(12)=0
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = 70
trigger1 = command = "BB"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
triggerall = var(12)=0
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl
;===========================================================================
;SUPERS:
;===========================================================================
[State -1,Kratos-Rage]
type = ChangeState
value = 12000
triggerall = var(12)=0
triggerall = RoundState < 3
triggerall = numhelper(1650) = 0
triggerall = command= "holddown"
triggerall = command= "z"
triggerall = Power>=3000
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;===========================================================================
[State -1,Kratos-Pandora-Box]
type = ChangeState
value = 161500
triggerall = var(12)=3
triggerall = command = "holddown" && command = "s"
triggerall = Power>=3000
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;----------------------------------------------------------------------------
[State -1,Armadura-de-Dios-Ira-de-Kratos]
type = ChangeState
value = 10000
triggerall = var(12)=0
triggerall = RoundState < 3
triggerall = numhelper(1650) = 0
triggerall = command= "holddown"
triggerall = command= "y"
triggerall = Power>=3000
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;-------------------------------------------------------------------------------
[State -1,Blade of Olympus]
type = ChangeState
value = 4000
triggerall = var(12)=0
triggerall = RoundState < 3
triggerall = numhelper(1650) = 0
triggerall = var(54)=[65,80]
triggerall = command= "holddown"
triggerall = command= "x"
triggerall = power >= 3000
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;===========================================================================
;SPECIALS:
;===========================================================================
;----------------------------------------------------------------------------
;Magias
;----------------------------------------------------------------------------
[State -1,Furia-de-Poseidon]
type = ChangeState
value = 2300
triggerall = var(12)=0
triggerall = RoundState < 3
triggerall = numhelper(1650) = 0
triggerall = command= "Magia-de-Poseidon"
triggerall = Power>=1500
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;---------------------------------------------------------------------------
[State -1,Cabesa-de-Meduza]
type = ChangeState
value = 2400
triggerall = var(12)=0
triggerall = RoundState < 3
triggerall = numhelper(1650) = 0
triggerall = command= "Cabesa-de-Meduza"
triggerall = Power>=1000
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;------------------------------------------------------------------------------
[State -1,Ejercito-de-Hades]
type = ChangeState
value = 3100
triggerall = var(12)=0
triggerall = RoundState < 3
triggerall = numhelper(1650) = 0
triggerall = command= "Ejercito-de-Hades"
triggerall = Power>=1500
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;--------------------------------------------------------------------------
[State -1,Orbes-de-Relampagos]
type = ChangeState
value = 2500
triggerall = var(12)=0
triggerall = RoundState < 3
triggerall = numhelper(1650) = 0
triggerall = command= "Orbes-de-Relampagos"
triggerall = Power>=1000
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;---------------------------------------------------------------------------
[State -1,Ojo-de-Atlantis]
type = ChangeState
value = 2600
triggerall = var(12)=0
triggerall = RoundState < 3
triggerall = numhelper(1650) = 0
triggerall = command= "Ojo-de-Atlantis"
triggerall = Power>=1000
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;---------------------------------------------------------------------------
[State -1,Temblor-de-Atlas]
type = ChangeState
value = 3700
triggerall = var(12)=0
triggerall = RoundState < 3
triggerall = numhelper(1650) = 0
triggerall = command= "Temblor-de-Atlas"
triggerall = Power>=1500
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;------------------------------------------------------------------------------
[State -1,Furia-de-los-Titanes]
type = ChangeState
value = 3807
triggerall = var(12)=0
triggerall = RoundState < 3
triggerall = command= "s"
triggerall = var(54)=[65,80]
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
trigger2 = movecontact && stateno = [200,499]
;----------------------------------------------------------------------------
[State -1,Ira-de-Caronte]
type = ChangeState
value = 2700
triggerall = var(12)=0
triggerall = RoundState < 3
triggerall = numhelper(1650) = 0
triggerall = command= "Ira-de-Caronte"
triggerall = Power>=1000
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;---------------------------------------------------------------------------
[State -1,Azote-de-espinas]
type = ChangeState
value = 2800
triggerall = var(12)=0
triggerall = RoundState < 3
triggerall = numhelper(1650) = 0
triggerall = command= "Azote-de-espinas"
triggerall = Power>=1000
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;---------------------------------------------------------------------------
[State -1,El-Genio]
type = ChangeState
value = 2900
triggerall = var(12)=0
triggerall = RoundState < 3
triggerall = numhelper(1650) = 0
triggerall = command= "El-Genio"
triggerall = Power>=1800
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;---------------------------------------------------------------------------
[State -1,Cuerno-de-Boreas]
type = ChangeState
value = 3000
triggerall = var(12)=0
triggerall = RoundState < 3
triggerall = numhelper(1650) = 0
triggerall = command= "Cuerno-de-Boreas"
triggerall = Power>=1500
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;---------------------------------------------------------------------------
[State -1,Esquivar]
type = ChangeState
value = 520
triggerall = var(12)=0
triggerall = RoundState < 3
triggerall = command= "Esquivar"
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;===========================================================================
;--------------------------------Armas-T-C---------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
[State -1, Barbarian Hammer]
type = ChangeState
value = 1350
triggerall = var(12)=0
triggerall = RoundState < 3
triggerall = numhelper(1650) = 0
triggerall = var(53) >= 400
triggerall = command = "SPECIAL 2"
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;Basic moves cancelable into Specials, DMs and SDMs
trigger2 = movecontact && stateno = [200,499]

[State -1, Destini-Lance]
type = ChangeState
value = 1200
triggerall = var(12)=0
triggerall = RoundState < 3
triggerall = numhelper(1650) = 0
triggerall = var(53) >= 350
triggerall = command = "SPECIAL 3"
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;Basic moves cancelable into Specials, DMs and SDMs
trigger2 = movecontact && stateno = [200,499]
;------------------------------------------------------------------------------
[State -1, Cabeza-de-Helios]
type = ChangeState
value = 1500
triggerall = var(12)=0
triggerall = var(53) >= 500
triggerall = numhelper(1650) = 0
triggerall = RoundState < 3
triggerall = command = "SPECIAL 4"
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;-------------------------------------------------------------------------------
[State -1, Hamuleto-de-Hados]
type = ChangeState
value = 1600
triggerall = var(12)=0
triggerall = var(53) >= 1000
triggerall = numhelper(1650) = 0
triggerall = numhelper(1670) = 0
triggerall = RoundState < 3
triggerall = command = "SPECIAL 5"
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;-------------------------------------------------------------------------------
[State -1, Guantelete-de-Zeus]
type = ChangeState
value = 1700
triggerall = var(12)=0
triggerall = var(53) >= 600
triggerall = numhelper(1650) = 0
triggerall = RoundState < 3
triggerall = command = "SPECIAL 6"
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
trigger2 = movecontact && stateno = [200,499]
;-------------------------------------------------------------------------------
[State -1, Zapatillas-de-Hermes]
type = ChangeState
value = 1800
triggerall = var(12)=0
triggerall = var(53) >= 325
triggerall = numhelper(1650) = 0
triggerall = RoundState < 3
triggerall = command = "SPECIAL 7"
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;-------------------------------------------------------------------------------
[State -1, Espada-de-Artemisa]
type = ChangeState
value = 1150
triggerall = var(12)=0
triggerall = var(53) >= 200
triggerall = RoundState < 3
triggerall = command = "SPECIAL 8"
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
trigger2 = movecontact && stateno = [200,499]
;-------------------------------------------------------------------------------
;-----------------------------------------------------------------------------
[State -1, Fire Bow]
type = ChangeState
value = 1100
triggerall = var(12)=0
triggerall = var(53) >= 200
triggerall = RoundState < 3
triggerall = numhelper(1650) = 0
triggerall = command = "SPECIAL 1"
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;Basic moves cancelable into Specials, DMs and SDMs
trigger2 = movecontact && stateno = [200,499]
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
[State -1, Vellocino-de-Oro]
type = ChangeState
value = 400
triggerall = var(12)=0
triggerall = numhelper(1650) = 0
triggerall = command = "z"|| command = "DB_y"
triggerall = statetype != A
trigger1 = ctrl
;Basic moves cancelable into Specials, DMs and SDMs
trigger2 = movecontact && stateno = [200,699]
trigger3 = (anim = 210 && animelemtime(4) > 0 && animelemtime(7) < 0)
trigger4 = stateno = 240 && animelemtime(8) > 0 && animelemtime(11) < 0 && !movecontact
trigger5 = stateno = 280 && animelemtime(3) > 0 && animelemtime(6) < 0
trigger6 = stateno = 285 && animelemtime(4) > 0 && animelemtime(6) < 0
trigger7 = movecontact && stateno = [820,825]
trigger8 = stateno = 980 && animelemtime(4) > 0 && animelemtime(8) < 0
trigger9 = movecontact && (stateno = 980 || stateno = 990)
;Max cancel
;-------------------------------------------------------------------------------
[State -1, combo blades]
type = ChangeState
value = 350
triggerall = var(12)=0
triggerall = (command = "holdback" || command = "holdfwd") && command = "y" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl

[State -1, combo blades]
type = ChangeState
value = 360
triggerall = var(12)=0
triggerall = (command = "holdback" || command = "holdfwd") && command = "y" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl
trigger2 = movecontact && stateno = 350

[State -1, combo blades]
type = ChangeState
value = 380
triggerall = var(12)=0
triggerall = (command = "holdback" || command = "holdfwd") && command = "y" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl
trigger2 = movecontact && stateno = 360 && animelemtime(10) > 0



[State -1, combo blades]
type = ChangeState
value = 300
triggerall = var(12)=0
triggerall = (command = "holdback" || command = "holdfwd") && command = "x" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl

[State -1, combo blades]
type = ChangeState
value = 310
triggerall = var(12)=0
triggerall = (command = "holdback" || command = "holdfwd") && command = "x" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl
trigger2 = movecontact && stateno = 300

[State -1, combo blades]
type = ChangeState
value = 320
triggerall = var(12)=0
triggerall = (command = "holdback" || command = "holdfwd") && command = "x" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl
trigger2 = movecontact && stateno = 310

[State -1, combo blades]
type = ChangeState
value = 330
triggerall = var(12)=0
triggerall = (command = "holdback" || command = "holdfwd") && command = "x" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl
trigger2 = movecontact && stateno = 320


[State -1, combo blades]
type = ChangeState
value = 1050
triggerall = var(12)=0
triggerall = command = "tornado-Blade"
trigger1 = Statetype = A
trigger1 = ctrl

[State -1, combo blades-Heracles]
type = ChangeState
value = 1460
triggerall = var(12)=0
triggerall = command = "Giro-Heracles-Blade"
trigger1 = Statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
;ataques-aereos
;---------------------------------------------------------------------------
;Jumping Light Punch
[State -1, Jumping Light Punch]
type = ChangeState
value = 600
triggerall = var(12)=0
triggerall = command = "b"
triggerall = Statetype != C
trigger1 = Statetype = A
trigger1 = ctrl
;Jumping Light Kick
[State -1, Jumping Light Kick]
type = ChangeState
value = 630
triggerall = var(12)=0
triggerall = command = "x"
triggerall = Statetype != C
trigger1 = Statetype = A
trigger1 = ctrl
[State -1, Jumping Light Kick]
type = ChangeState
value = 640
triggerall = var(12)=0
triggerall = command = "y"
triggerall = Statetype != C
trigger1 = Statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
;ataques-agachado
;---------------------------------------------------------------------------
;Crouching Light Punch
[State -1, Crouching Light Punch]
type = ChangeState
value = 260
triggerall = var(12)=0
triggerall = command = "holddown" && command = "a" && command != "holdup"
triggerall = Statetype != A
trigger1 = Statetype = C
trigger1 = ctrl
trigger2 = stateno = 101

[State -1, Crouching Light Kick]
type = ChangeState
value = 270
triggerall = var(12)=0
triggerall = command = "holddown" && command = "x" && command != "holdup"
triggerall = Statetype != A
trigger1 = Statetype = C
trigger1 = ctrl

;---------------------------------------------------------------------------
;Crouching Hard Kick
[State -1, Latigos-de-Hefestos]
type = ChangeState
value = 550
triggerall = var(12)=0
triggerall = command = "holddown" && command = "c" && command != "holdup"
triggerall = Statetype != A
trigger1 = Statetype = C
trigger1 = ctrl
trigger2 = stateno = 310

;---------------------------------------------------------------------------
;Crouching Hard Kick
[State -1, Crouching Hard Kick]
type = ChangeState
value = 280
triggerall = var(12)=0
triggerall = command = "holddown" && command = "y" && command != "holdup"
triggerall = Statetype != A
trigger1 = Statetype = C
trigger1 = ctrl
trigger2 = stateno = 101

;Crouching Hard Punch
[State -1, Crouching Hard Punch]
type = ChangeState
value = 285
triggerall = var(12)=0
triggerall = command = "holddown" && command = "b" && command != "holdup"
triggerall = Statetype != A
trigger1 = Statetype = C
trigger1 = ctrl
trigger2 = stateno = 101
;-------------------------------------------------------------------------------
;Ataques-1-Boton
;-------------------------------------------------------------------------------
[State -1, Blade]
type = ChangeState
value = 210
triggerall = var(12)=0
triggerall = command = "x" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl
trigger2 = stateno = 101

[State -1, Blade]
type = ChangeState
value = 215
triggerall = var(12)=0
triggerall = command = "y" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl
trigger2 = stateno = 101

[State -1, golpe]
type = ChangeState
value = 1900
triggerall = var(12)=0
triggerall = numhelper(1650) = 0
triggerall = command = "a" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl
trigger2 = stateno = 101

[State -1, Cestus-de-Nemea]
type = ChangeState
value = 502
triggerall = var(12)=0
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;-------------------------------------------------------------------------------
;Kratos-Gow-1
;-------------------------------------------------------------------------------
[State -1, Daga-Gow-1]
type = ChangeState
value = 16330
triggerall = var(12)=3
triggerall = command = "c"
triggerall = Statetype = A
trigger1 = Statetype = A
trigger1 = ctrl
trigger2 = stateno = 101

[State -1, Daga-Gow-1]
type = ChangeState
value = 16640
triggerall = var(12)=3
triggerall = command = "b"
triggerall = Statetype = A
trigger1 = Statetype = A
trigger1 = ctrl
trigger2 = stateno = 101

[State -1, Daga-Gow-1]
type = ChangeState
value = 16630
triggerall = var(12)=3
triggerall = command = "a"
triggerall = Statetype = A
trigger1 = Statetype = A
trigger1 = ctrl
trigger2 = stateno = 101

[State -1, b-agachado]
type = ChangeState
value = 16320
triggerall = var(12)=3
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype = C
trigger1 = ctrl

[State -1, Poseidon-Power-Gow-1]
type = ChangeState
value = 161200
triggerall = var(12)=3
triggerall = power >=2000
triggerall = command = "z" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl
trigger2 = stateno = 101

[State -1, Medusa-Gow-1]
type = ChangeState
value = 161100
triggerall = var(12)=3
triggerall = power >=1000
triggerall = command = "y" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl
trigger2 = stateno = 101

[State -1, Medusa-Gow-1]
type = ChangeState
value = 161000
triggerall = var(12)=3
triggerall = power >=500
triggerall = command = "x" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl
trigger2 = stateno = 101

[State -1, Daga-Gow-1]
type = ChangeState
value = 16300
triggerall = var(12)=3
triggerall = command = "b" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl
trigger2 = stateno = 101

[State -1, A-agachado]
type = ChangeState
value = 16230
triggerall = var(12)=3
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype = C
trigger1 = ctrl

[State -1, Daga-Gow-1]
type = ChangeState
value = 16200
triggerall = var(12)=3
triggerall = command = "a" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl
trigger2 = stateno = 101

[State -1, golpe]
type = ChangeState
value = 200
triggerall = var(12)=0
triggerall = command = "b" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl
trigger2 = stateno = 101
;-------------------------------------------------------------------------------
[State -1,Blade of Olympus]
type = ChangeState
value = 203000
triggerall = var(12)=2
triggerall = RoundState < 3
triggerall = command= "SUPER1"
triggerall = power >= 3000
triggerall = statetype != A
trigger1 = ctrl || stateno = 101
;-------------------------------------------------------------------------------
[State -1, Almas-del-Hades]
type = ChangeState
triggerall = var(12) = 2
Triggerall = power >= 1500
value = 201500
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = movecontact && stateno = [20200,20499]
;-------------------------------------------------------------------------------
[State -1, Cadenas-de-Hermes-Schok]
type = ChangeState
triggerall = var(12) = 2
Triggerall = power >= 1500
value = 201400
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = movecontact && stateno = [20200,20499]
;-------------------------------------------------------------------------------
[State -1, Terremoto-de-Nemea]
type = ChangeState
triggerall = var(12) = 2
Triggerall = power >= 1000
value = 201300
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = movecontact && stateno = [20200,20499]
;-------------------------------------------------------------------------------
[State -1, Army-Of Sparta]
type = ChangeState
triggerall = var(12) = 2
Triggerall = power >= 1000
value = 201200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = movecontact && stateno = [20200,20499]
;-------------------------------------------------------------------------------
[State -1, Cabesa-de-Meduza-Jus]
type = ChangeState
triggerall = var(12) = 2
Triggerall = power >= 1000
value = 201100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = movecontact && stateno = [20200,20499]
;-------------------------------------------------------------------------------
[State -1, Destiny-Lancer]
type = ChangeState
triggerall = var(12) = 2
Triggerall = power >= 1000
value = 201000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = movecontact && stateno = [20200,20499]
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = ChangeState
triggerall = var(12)=2
value = 20620
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = ChangeState
triggerall = var(12)=2
value = 20600
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = ChangeState
triggerall = var(12)=2
value = 20600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;-------------------------------------------------------------------------------
; Power Charge
[State -1, Power-Charge]
type = ChangeState
triggerall = var(12)=2
Triggerall = power < 3000
value = 20500
triggerall = command = "s"
Trigger1 = statetype != A
trigger1 = ctrl
;-------------------------------------------------------------------------------
; Poseidon-Counter
[State -1, Poseidon-Counter]
type = ChangeState
value = 20430
triggerall = var(12)=2
Triggerall = power >= 750
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;-------------------------------------------------------------------------------
[State -1, Cestus-de-Nemea]
type = ChangeState
value = 20400
triggerall = var(12)=2
triggerall = command = "c"&& command != "holddown"
Triggerall = statetype != A
trigger1 = Statetype = S
trigger1 = ctrl
trigger2 = stateno = 101
trigger3=stateno=20320&&movecontact
;-------------------------------------------------------------------------------
; Controlar-Cerberus
[State -1, Controlar-Cerberus]
type = ChangeState
value = 20330
triggerall = var(12)=2
Triggerall = power >= 500
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;-------------------------------------------------------------------------------
[State -1, Cadena-de-Hades-combo]
type = ChangeState
value = 20300
triggerall = var(12)=2
triggerall = command = "b" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl
trigger2 = stateno = 101
trigger3=stateno=20210&&movecontact
;----------------------------------------------------------------------
;-------------------------------------------------------------------------------
; Flame Impact
[State -1, Flame Impact]
type = ChangeState
value = 20230
triggerall = var(12)=2
Triggerall = power >= 300
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;-------------------------------------------------------------------------------
[State -1, Daga-del-Exilio-combo]
type = ChangeState
value = 20200
triggerall = var(12)=2
triggerall = command = "a" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl
trigger2 = stateno = 101
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
triggerall = var(12)=2
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = var(12)=2
triggerall = stateno != 20060
triggerall = stateno != 20065
triggerall = stateno != 20070
value = ifelse(pos y >= 0,20060,20065)
trigger1 = command = "FF"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = var(12)=2
triggerall = stateno != 20060
triggerall = stateno != 20065
triggerall = stateno != 20070
value = 20070
trigger1 = command = "BB"
trigger1 = ctrl
;----------------------------------------------------------------------
[State -1, Martillo de Guerra Hades]
type=ChangeState
value=183500
triggerall = var(12)=1
triggerall=!AILevel && RoundState=2 && (stateno!=[183400,183403]) && StateType != A &&var(20) <= 60 && power >= 1000&&command ="Martelo de Guerra Hades"
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])|| (StateNo = [110,111])
trigger2=var(6)|| var(7)
;--------------------------------------------------------------------
;--------------------------------------------------------------------
[State -1, Omega Ougi Senpu Retsu Zan]
type=ChangeState
triggerall = var(12)=1
value=183300
triggerall=!AILevel && RoundState=2 && StateType != A &&var(20)<=0&& power >= 3000&&command ="SUPER5"
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])
trigger2=var(6)
;--------------------------------------------------------------------
[State -1, Tenha Seiou Zan]
type=ChangeState
triggerall = var(12)=1
value=183200
triggerall=!AILevel && RoundState=2 && StateType != A &&var(20)<=0&& power >= 3000&&command ="SUPER4"
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])
trigger2=var(6)

;----------------------------------------------------------------------
;----------------------------------------------------------------------
[State -1, Tenha Danku Retsu Zan]
type=ChangeState
value=183400
triggerall = var(12)=1
triggerall=!AILevel && RoundState=2 && (stateno!=[183400,183403]) && StateType != A &&var(20) <= 60 && power >= 1000&&command ="Tenha Danku Retsu Zan"
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])|| (StateNo = [110,111])
trigger2=var(6)|| var(7)
;----------------------------------------------------------------------
;------------------------------------------------------------------------------
[State -1, Raging Ougi Senpu Retsu Zan]
type=ChangeState
value=183100
triggerall = var(12)=1
triggerall=!AILevel && RoundState=2 && (stateno!=[183100,183101]) && StateType != A &&var(20) <= 60 && power >= 1000&&command ="Raging Ougi Senpu Retsu Zan"
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])|| (StateNo = [110,111])
trigger2=var(6)|| var(7)
;----------------------------------------------------------------------
[State -1, Hiougi Tenha Fujin Zan]
type=ChangeState
value=183000
triggerall = var(12)=1
triggerall=!AILevel && RoundState=2 && (stateno!=[183000,183001]) && StateType != A &&var(20) <= 60 && power >= 1000&&command ="Hiougi Tenha Fujin Zan"
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])
trigger2=var(6)|| var(7)
;------------------------------------------------------------------------
[State -1, EX Sake Kougeki]
type = ChangeState
value = 181450
triggerall = var(12)=1
triggerall =  !AILevel && roundstate=2 && statetype!=A&&var(20) <= 60&&power>=500
triggerall = command = "EX Sake Kougeki"
trigger1 = ctrl
trigger2 = (stateno = [18200,18450])&&stateno!=18420&&movecontact
trigger3= var(5)
;-------------------------------------------------------------------------
[State -1, Sake Kougeki]
type=changestate
value=181400
triggerall = var(12)=1
triggerall=!AILevel && RoundState=2&& statetype!=A
triggerall = command = "Sake Kougeki"
trigger1= ctrl
trigger2 = (stateno = [18200,18450])&&stateno!=18420&&movecontact
trigger3= var(5)
;========================================================================
[State -1, EX Ougi Dragon Tooth]
type = ChangeState
value = 181350
triggerall = var(12)=1
triggerall =  !AILevel && roundstate=2 && statetype!=A&&var(20) <= 60&&power>=500
triggerall = command = "EX Ougi Dragon Tooth"
trigger1 = ctrl
trigger2 = (stateno = [18200,18450])&&stateno!=18420&&movecontact
trigger3= var(5)
;-------------------------------------------------------------------------
[State -1, Ougi Dragon Tooth]
type=changestate
value=181300
triggerall = var(12)=1
triggerall=!AILevel && RoundState=2&& statetype!=A
triggerall = command = "Ougi Dragon Tooth"
trigger1= ctrl
trigger2 = (stateno = [18200,18450])&&stateno!=18420&&movecontact
trigger3= var(5)
;-------------------------------------------------------------------------
[State -1, EX Ougi Resshin Zan]
type = ChangeState
value = 181250
triggerall = var(12)=1
triggerall =  !AILevel && roundstate=2 && statetype!=A&&var(20) <= 60&&power>=500
triggerall = command = "EX Ougi Resshin Zan"
trigger1 = ctrl
trigger2 = (stateno = [18200,18450])&&stateno!=18420&&movecontact
trigger3= var(5)
;-------------------------------------------------------------------------
[State -1, Ougi Resshin Zan]
type = ChangeState
value = 181200
triggerall = var(12)=1
triggerall =  !AILevel && roundstate=2 && statetype!=A
triggerall = command = "Ougi Resshin Zan"
trigger1 = ctrl
trigger2 = (stateno = [18200,18450])&&stateno!=18420&&movecontact
trigger3= var(5)
;-------------------------------------------------------------------------
[State -1, EX Ougi Senpu Retsu Zan]
type = ChangeState
value = 181050
triggerall = var(12)=1
triggerall =  !AILevel && roundstate=2 && statetype!=A&&var(20) <= 60&&power>=500&& !numhelper(181055)
triggerall = command = "EX Ougi Senpu Retsu Zan"
trigger1 = ctrl
trigger2 = (stateno = [18200,18450])&&stateno!=18420&&movecontact
trigger3= var(5)
;------------------------------------------------------------------------------
[State -1, Ougi Senpu Retsu Zan]
type = ChangeState
value = 181000
triggerall = var(12)=1
triggerall =  !AILevel && roundstate=2 && statetype!=A
triggerall = command = "Ougi Senpu Retsu Zan"
trigger1 = ctrl
trigger2 = (stateno = [18200,18450])&&stateno!=18420&&movecontact
trigger3= var(5)
;------------------------------------------------------------------------
[State -1, Throw 1]
type = ChangeState
value = 18800
triggerall = var(12)=1
triggerall = (command = "holdfwd"||command = "holdback")&&command = "pp"
triggerall =!AILevel&&Roundstate=2&&statetype != A&&stateno != 100
trigger1 = ctrl
;------------------------------------------------------------------------
[State -1, Throw 2]
type = ChangeState
value = 18810
triggerall = var(12)=1
triggerall = (command = "holdfwd"||command = "holdback")&&command = "kk"
triggerall =!AILevel&&Roundstate=2&&statetype != A&&stateno != 100
trigger1 = ctrl
;-------------------------------------------------------------------------------
[State -1, Power Charge]
type = ChangeState
value = 18730
triggerall = var(12)=1
trigger1 = command = "hold_b" && command = "hold_y"
trigger1 = !AILevel&&RoundState = 2 && StateType != A
trigger1 = power < const(data.power) && power < PowerMax && !var(20)
trigger1 = ctrl || (StateNo = [100,101])
;-------------------------------------------------------------------------------
[State -1, SIdestep/Dodge]
type = ChangeState
triggerall = var(12)=1
value = Ifelse(command="holdfwd",18710,Ifelse(command="holdback",18715,18700))
triggerall = command = "a+x"
triggerall = !AILevel && RoundState = 2 && StateType != A
trigger1 = (ctrl || (StateNo = [100,101]))
;--------------------------------------------------------------------------
[State -1, Custom Combo]
type = ChangeState
value = 18910
triggerall = var(12)=1
triggerAll = !AILevel
triggerAll = statetype != A
trigger1 = command = "c+z"
trigger1 = RoundState = 2
trigger1 = power >= 1000 && !var(20)
trigger1 = ctrl || StateNo = 52 || (StateNo = [100,650])
trigger1 = !var(41)
;-------------------------------------------------------------------------------
[State -1, Standing Low Punch]
type=ChangeState
value=18200
triggerall = var(12)=1
triggerall=!AILevel&&Roundstate=2&&statetype != A&&command != "holddown"&& command="x"
trigger1=ctrl||stateno=[100,101]
trigger2=var(4)

;---------------------------------------------------------------------------
[State -1, Standing Medium Punch]
type=ChangeState
value=18210
triggerall = var(12)=1
triggerall=!AILevel&&Roundstate=2&&statetype != A&&command != "holddown"&& command="y"
trigger1=ctrl||stateno=[100,101]
trigger2=var(4)
trigger3=((stateno=[18200,18209])||(stateno=[18230,18239])||(stateno=[18400,18409])||(stateno=[18430,18439]))&&movecontact
;---------------------------------------------------------------------------
[State -1, Standing High Punch]
type=ChangeState
value=18220
triggerall = var(12)=1
triggerall=!AILevel&&Roundstate=2&&statetype != A&&command != "holddown"&& command="z"
trigger1=ctrl||stateno=[100,101]
trigger2=var(4)
trigger3=((stateno=[18200,18219])||(stateno=[18230,18249])||(stateno=[18400,18419])||(stateno=[18430,18449]))&&movecontact
;---------------------------------------------------------------------------
[State -1, Standing Low Kick]
type=ChangeState
value=18231
triggerall = var(12)=1
triggerall=!AILevel&&Roundstate=2&&statetype != A&&command != "holddown"&& command="a"
trigger1=ctrl||stateno=[100,101]
trigger2=var(4)
trigger3=(stateno=[18200,18209])&&movecontact
;---------------------------------------------------------------------------
[State -1, Standing Medium Kick]
type=ChangeState
value=18240
triggerall = var(12)=1
triggerall=!AILevel&&Roundstate=2&&statetype != A&&command != "holddown"&& command="b"
trigger1=ctrl||stateno=[100,101]
trigger2=var(4)
trigger3=((stateno=[18200,18219])||(stateno=[18230,18239])||(stateno=[18400,18419])||(stateno=[18430,18439]))&&movecontact
;--------------------------------------------------------------------------------------
[State -1, Standing High Kick]
type=ChangeState
triggerall = var(12)=1
value=18250
triggerall=!AILevel&&Roundstate=2&&statetype != A&&command != "holddown"&& command="c"
trigger1=ctrl||stateno=[100,101]
trigger2=var(4)
trigger3=stateno=18240&&movecontact
trigger4=stateno=18230&&movecontact
trigger5=stateno=18220&&movecontact
trigger6=stateno=18210&&movecontact
trigger7=stateno=18200&&movecontact
;---------------------------------------------------------------------------
[State -1, Crouching Low Punch]
type=ChangeState
triggerall = var(12)=1
value=18400
triggerall=!AILevel&&Roundstate=2&&statetype != A&&command="holddown"&& command="x"
trigger1=ctrl||stateno=[100,101]
trigger2=var(4)
;---------------------------------------------------------------------------
[State -1, Crouching Medium Punch]
type=ChangeState
triggerall = var(12)=1
value=18410
triggerall=!AILevel&&Roundstate=2&&statetype != A&&command= "holddown"&& command="y"
trigger1=ctrl||stateno=[100,101]
trigger2=var(4)
trigger3=((stateno=[18200,18209])||(stateno=[18230,18239])||(stateno=[18400,18409])||(stateno=[18430,18439]))&&movecontact
;---------------------------------------------------------------------------
[State -1, Crouching High Punch]
type=ChangeState
triggerall = var(12)=1
value=18420
triggerall=!AILevel&&Roundstate=2&&statetype != A&&command="holddown"&& command="z"
trigger1=ctrl||stateno=[100,101]
trigger2=var(4)
trigger3=((stateno=[18200,18219])||(stateno=[18230,18249])||(stateno=[18400,18419])||(stateno=[18430,18449]))&&movecontact
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
[State -1, Crouching Low Kick]
type=ChangeState
triggerall = var(12)=1
value=18430
triggerall=!AILevel&&Roundstate=2&&statetype != A&&command="holddown"&& command="a"
trigger1=ctrl||stateno=[100,101]
trigger2=var(4)
trigger3=((stateno=[18200,18209])||(stateno=[18400,18409]))&&movecontact
;---------------------------------------------------------------------------
[State -1, Crouching Medium Kick]
type=ChangeState
triggerall = var(12)=1
value=18440
triggerall=!AILevel&&Roundstate=2&&statetype != A&&command="holddown"&& command="b"
trigger1=ctrl||stateno=[100,101]
trigger2=var(4)
trigger3=((stateno=[18200,18219])||(stateno=[18230,18239])||(stateno=[18400,18419])||(stateno=[18430,18439]))&&movecontact
;---------------------------------------------------------------------------
[State -1, Crouching High Kick]
type=ChangeState
triggerall = var(12)=1
value=18450
triggerall=!AILevel&&Roundstate=2&&statetype != A&&command="holddown"&& command="c"
trigger1=ctrl||stateno=[100,101]
trigger2=var(4)
trigger3=((stateno=[18200,18249])||(stateno=[18400,18449]))&&movecontact
;---------------------------------------------------------------------------
[State -1, Jumping Low Punch]
type=ChangeState
triggerall = var(12)=1
value=18600
triggerall=!AILevel&&Roundstate=2&&statetype=A&&command="x"
trigger1=ctrl
trigger2=var(4)
;---------------------------------------------------------------------------
[State -1, Jumping Medium Punch]
type=ChangeState
triggerall = var(12)=1
value=18610
triggerall=!AILevel&&Roundstate=2&&statetype=A&&command="y"
trigger1=ctrl
trigger2=var(4)
trigger3=((stateno=[18600,18609])||(stateno=[18630,18639]))&&movecontact
trigger4=stateno=18600&&movecontact
;---------------------------------------------------------------------------
[State -1, Jumping High Punch]
type=ChangeState
triggerall = var(12)=1
value=18620
triggerall=!AILevel&&Roundstate=2&&statetype=A&&command="z"
trigger1=ctrl
trigger2=var(4)
trigger3=((stateno=[18600,18619])||(stateno=[18630,18649]))&&movecontact
trigger4=stateno=18610&&movecontact
;---------------------------------------------------------------------------
[State -1, Jumping Low Kick]
type=ChangeState
triggerall = var(12)=1
value=18630
triggerall=!AILevel&&Roundstate=2&&statetype=A&&command="a"
trigger1=ctrl
trigger2=var(4)
trigger3=(stateno=[18600,18609])&&movecontact
;---------------------------------------------------------------------------
[State -1, Jumping Medium Kick]
type=ChangeState
triggerall = var(12)=1
value=18640
triggerall=!AILevel&&Roundstate=2&&statetype=A&&command="b"
trigger1=ctrl
trigger2=var(4)
trigger3=((stateno=[18600,18619])||(stateno=[18630,18639]))&&movecontact
trigger4=stateno=18630&&movecontact
;---------------------------------------------------------------------------
[State -1, Jumping High Kick]
type=ChangeState
triggerall = var(12)=1
value=18650
triggerall=!AILevel&&Roundstate=2&&statetype=A&&command="c"
trigger1=ctrl
trigger2=var(4)
trigger3=(stateno=[18600,818649])&&movecontact
trigger4=stateno=18640&&movecontact
;------------------------------------------------------------------------------
[State -1, Taunt]
type = ChangeState
value = 18195
triggerall = var(12)=1
triggerall = command = "s"
triggerall = !AILevel&&Roundstate=2&&StateType != A
triggerall = StateNo != [18200,18699]
trigger1 = ctrl || (StateNo = [100,101])
;---------------------------------------------------------------------------

[State -1, otro-golpe]
type = ChangeState
value = 230
triggerall = var(12)=0
triggerall = command = "b" && command != "holddown"
triggerall = Statetype != A
trigger1 = Statetype = S
trigger1 = ctrl
trigger2 = movecontact && stateno = 200 && animelemtime(3) > 0
;-------------------------------------------------------------------
[State -1, Throw]
type = ChangeState
value = 18800
triggerall = var(12)=1
triggerall = AILevel&&random < (500 * (AIlevel ** 2 / 64.0))
triggerall = roundstate=2&&statetype!=A&& enemynear,statetype!=L&&(enemynear,stateno!=[5120,5201]) && !var(20)
triggerall = enemynear,movetype!=H&&enemynear,statetype!=A&&enemynear,Hitover&&(p2bodydist x =[0,30])
triggerall = ctrl||stateno=100||stateno=52
trigger1 = random>=800
trigger2 = enemynear,stateno=[120,155]
trigger2 = random>=500
trigger3 = stateno=100
trigger4=(p2bodydist x=[0,30])&&random<250
trigger5=(p2stateno=[120,155])&&(p2bodydist x=[0,30])&&random<500
;-------------------------------------------------------------------
[State -1, Throw]
type = ChangeState
value = 18810
triggerall = var(12)=1
triggerall = AILevel&&random < (500 * (AIlevel ** 2 / 64.0))
triggerall = roundstate=2&&statetype!=A&& enemynear,statetype!=L&&(enemynear,stateno!=[5120,5201]) && !var(20)
triggerall = enemynear,movetype!=H&&enemynear,statetype!=A&&enemynear,Hitover&&(p2bodydist x =[0,30])
triggerall = ctrl||stateno=100||stateno=52
trigger1 = random>=800
trigger2 = enemynear,stateno=[120,155]
trigger2 = random>=500
trigger3 = stateno=100
trigger4=(p2bodydist x=[0,30])&&random<250
trigger5=(p2stateno=[120,155])&&(p2bodydist x=[0,30])&&random<500
;-------------------------------------------------------------------------
[State -1, Martelo de Guerra Hades AI]
type=ChangeState
value=183500
triggerall = var(12)=1
triggerall=AILevel && numenemy && RoundState=2 && (stateno!=[183400,183403]) && StateType != A &&var(20)<=60&& power >= 1000 && random < (250 * (AIlevel ** 2 / 64.0))
triggerall=(p2stateno != [120, 155]) && (enemynear,statetype != L) &&(enemynear,stateno!=[5100,5220]) &&(p2bodydist x =[20,80]) && (p2bodydist y =[-80,5]) &&(enemynear, statetype =S)
trigger1=ctrl || StateNo=52 || (StateNo=[100,101])|| (StateNo=[110,111])
trigger2=(var(6)) && movehit && random<200
trigger3=(var(7)) && movehit && random<50
;---------------------------------------------------------------------------
;-------------------------------------------------------------------------
[State -1, Tenha Danku Retsu Zan AI]
type=ChangeState
value=183400
triggerall = var(12)=1
triggerall=AILevel && numenemy && RoundState=2 && (stateno!=[183400,183403]) && StateType != A &&var(20)<=60&& power >= 1000 && random < (250 * (AIlevel ** 2 / 64.0))
triggerall=(p2stateno != [120, 155]) && (enemynear,statetype != L) &&(enemynear,stateno!=[5100,5220]) &&(p2bodydist x =[20,80]) && (p2bodydist y =[-80,5]) &&(enemynear, statetype =S)
trigger1=ctrl || StateNo=52 || (StateNo=[100,101])|| (StateNo=[110,111])
trigger2=(var(6)) && movehit && random<200
trigger3=(var(7)) && movehit && random<50
;---------------------------------------------------------------------------
;------------------------------------------------------------------------
[State -1, Raging Ougi Senpu Retsu Zan AI]
type=ChangeState
value=183100
triggerall = var(12)=1
triggerall=AILevel && numenemy && RoundState=2 && (stateno!=[183100,183101]) && StateType != A &&var(20) <= 60 && power >= 1000 && random < (80 * (AIlevel ** 2 / 64.0))
triggerall=(enemynear,statetype != L) &&(enemynear,stateno!=[5100,5220]) &&(p2bodydist x >=10) && (p2bodydist y =[-90,5])
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])|| (StateNo=[110,111])
trigger2=(var(6)) && movehit && random<200
trigger3=(var(7)) && movehit && random<50
;---------------------------------------------------------------------------
;------------------------------------------------------------------------
[State -1, Hiougi Tenha Fujin Zan AI]
type=ChangeState
value=183000
triggerall = var(12)=1
triggerall=AILevel && RoundState=2 && numenemy && StateType != A &&(stateno!=[183000,183002])&& var(20)<=0 && power >= 1000
triggerall=(p2bodydist x=[20,90]) && (p2bodydist y = [ -110, 5]) && random < (200 * (AIlevel ** 2 / 64.0))
triggerall=(enemynear,stateno!=[120,155]) && (enemynear,stateno!=[5120,5220])
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])
trigger2=var(6)|| var(7)
trigger3=(stateno=[18200,18450]) && movehit && random < (100 * (AIlevel ** 2 / 64.0))
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
[State -1, Sake Kougeki AI]
type=ChangeState
triggerall = var(12)=1
value=Ifelse((power >= 500 && random < 100), 181450, 181400)
triggerall=AILevel && RoundState=2 && numenemy && StateType != A
triggerall=(p2bodydist x=[30,200]) && (p2bodydist y = [ -80, 5])&& enemynear,statetype!=L && random < (150 * (AIlevel ** 2 / 64.0))
triggerall=(enemynear,stateno!=[5100,5220]) && !Numtarget(1350) && (!var(16) && var(15)<1||var(20))
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])
trigger2=var(5)
trigger3=(stateno=[18200,18440]) && movehit && random < (50 * (AIlevel ** 2 / 64.0))
;---------------------------------------------------------------------------
[State -1, Ougi Dragon Tooth AI]
type = ChangeState
triggerall = var(12)=1
value = ifElse(Power >= 500 && Random < 100 && (P2BodyDist x = [0,145]), 181350, 181300)
triggerall=AILevel && RoundState=2 && numenemy && StateType != A && var(20)<=60
triggerAll = (P2BodyDist x = [0,185]) && P2StateType != L
triggerAll = (EnemyNear, const(size.head.pos.y) <= -40) || (EnemyNear, StateType = A)
trigger1 = (ctrl || StateNo = 52 || (StateNo = [100,101])) && Random < (50 * (AILevel ** 2 / 64.0))
trigger2 = var(5) && MoveContact && Random < (100 * (AILevel ** 2 / 64.0))
trigger3 = (stateno = [18200, 18250]) && (movehit = [1, 16]) && random < (150 * (AIlevel ** 2 / 64.0))
;---------------------------------------------------------------------------
[State -1, Ougi Resshin Zan AI]
type = changestate
triggerall = var(12)=1
value=Ifelse((power >= 500 && random < 100), 181250, 181200)
triggerall=AILevel && RoundState=2 && numenemy && StateType != A && var(20)<=60
triggerall = numenemy >= 2 || var(15) < 2
triggerall = (p2bodydist x = [0, 50]) && (p2dist y = [ -100, 0]) && (p2statetype != L) && (enemynear, vel y >= 0)
triggerall = (enemynear, const(size.head.pos.y) <= -40) || (enemynear, statetype = A)
trigger1 = (ctrl || (stateno = [100, 101]) || stateno = 52) && random < (50 * (AIlevel ** 2 / 64.0))
trigger2 = var(5) && (movecontact || var(18)) && random < (50 * (AIlevel ** 2 / 64.0))
trigger3=(stateno=[18200,18450]) && movehit && random < (550 * (AIlevel ** 2 / 64.0))
;---------------------------------------------------------------------------
[State -1, Ougi Senpu Retsu Zan AI]
type=ChangeState
triggerall = var(12)=1
value=Ifelse((power >= 500 && random < 100), 181050, 181000)
triggerall=AILevel && numenemy && RoundState=2 && StateType != A &&var(20)<=60&& random < (60 * (AIlevel ** 2 / 64.0))
triggerall=(enemynear,statetype != L) &&(enemynear,stateno!=[5100,5220]) &&(p2bodydist x >=60) && (p2bodydist y =[-80,5])
triggerall=(enemynear, statetype != A) &&(enemynear, statetype = S)&& !numhelper(3005) && !Numhelper(3055) && !Numhelper(1805) && Ifelse(!var(20), !numhelper(1005), numhelper(1005)<=4)
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])|| (StateNo=[110,111])
trigger2=var(5)
trigger3=(stateno=[18200,18440])&&movehit&&random<200
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
[State -1, Standing Low Punch AI]
type = ChangeState
triggerall = var(12)=1
value = 18200
triggerall = AILevel && numenemy&&roundstate=2&&StateType != A
triggerall = p2bodydist x <=45&&(p2bodydist y = [-80,5])&&P2statetype != A&&P2statetype != C&&P2statetype != L&& random < (650 * (AIlevel ** 2 / 64.0))
trigger1 = ctrl
trigger2 = (stateno = [100,101]) && random < 100
;---------------------------------------------------------------------------
[State -1, Standing Medium Punch AI]
type = ChangeState
triggerall = var(12)=1
value = 18210
triggerall = AILevel && numenemy && roundstate=2 && StateType != A && P2statetype != A && P2statetype != C
triggerall = (p2bodydist x = [0, 30]) && p2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (150 * (AIlevel ** 2 / 64.0))
trigger2 = ((stateno = [18200,18209])|| (stateno = [18230,18239])||(stateno = [18400,18409])||(stateno = [18430,18439]))&& movehit&&var(55)
trigger2 = random < 350
;---------------------------------------------------------------------------
[State -1, Standing High Punch AI]
type = ChangeState
triggerall = var(12)=1
value = 18220
triggerall = AILevel && numenemy && roundstate=2 && StateType != A
triggerall = (p2bodydist x = [0, 55]) && (p2bodydist y = [ -80, 80]) && p2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (80 * (AIlevel ** 2 / 64.0))
trigger2 = ((stateno = [18210,18219])|| (stateno = [18240,18249])||(stateno = [18410,18419])||(stateno = [18440,18449]))&& movehit&&var(55)
trigger2 = random < 650
;---------------------------------------------------------------------------
[State -1, Standing Low Kick AI]
type = ChangeState
triggerall = var(12)=1
value = 18231
triggerall = AILevel && numenemy && roundstate=2 && StateType != A && P2statetype != A
triggerall = (p2bodydist x = [0, 40]) && p2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (80 * (AIlevel ** 2 / 64.0))
trigger2 = ((stateno = [18200,18209])|| (stateno = [18400,18409]))&& movehit&&var(55)
trigger2 = random < 200
trigger3 = (stateno = [100,101]) && random < 100
;---------------------------------------------------------------------------
[State -1, Standing Medium Kick AI]
type = ChangeState
triggerall = var(12)=1
value = 18240
triggerall = AILevel && numenemy && roundstate=2 && StateType != A && P2statetype != A && P2statetype != C
triggerall = (p2bodydist x = [0, 55]) && p2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (100 * (AIlevel ** 2 / 64.0))
trigger2 = ((stateno = [18210,18219])|| (stateno = [18230,18239])||(stateno = [18410,18419])||(stateno = [18430,18439]))&& movehit&&var(55)
trigger2 = random < 350
;---------------------------------------------------------------------------
[State -1, Standing High Kick AI]
type = ChangeState
triggerall = var(12)=1
value = 18250
triggerall = AILevel && numenemy && roundstate=2 && StateType != A && P2statetype != C
triggerall = (p2bodydist x = [0, 60]) && (p2bodydist y = [ -60, 50]) && p2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (100 * (AIlevel ** 2 / 64.0))
trigger2 = ((stateno = [18240,18249])|| (stateno = [18440,18449]))&& movehit && stateno != 18225&&var(55)
trigger2 = random < 800
;---------------------------------------------------------------------------
[State -1, Crouching Low Punch]
type = ChangeState
triggerall = var(12)=1
value = 18400
triggerall = AILevel && numenemy && roundstate=2 && StateType != A
triggerall = (p2bodydist x = [0, 40]) &&(p2bodydist y = [-50,25]) && P2statetype != A && P2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (100 * (AIlevel ** 2 / 64.0))
trigger2 = stateno = [100,101]
;---------------------------------------------------------------------------
[State -1, Crouching Medium Punch]
type = ChangeState
triggerall = var(12)=1
value = 18410
triggerall = AILevel && numenemy && roundstate=2 && StateType != A
triggerall = (p2bodydist x = [0, 55]) &&(p2bodydist y = [-50,25]) && P2statetype != A && P2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (150 * (AIlevel ** 2 / 64.0))
trigger2 = ((stateno = [18200,18209])|| (stateno = [18230,18239])||(stateno = [18400,18409])||(stateno = [18430,18439]))&& movehit&&var(55)
trigger2 = random < 800
;---------------------------------------------------------------------------
[State -1, Crouching High Punch]
type = ChangeState
triggerall = var(12)=1
value = 18420
triggerall = AILevel && numenemy && roundstate=2 && StateType != A
triggerall = (p2bodydist x = [0, 70]) &&(p2bodydist y = [-80,5]) && P2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (125 * (AIlevel ** 2 / 64.0))
trigger2 = ((stateno = [18210,18219])|| (stateno = [18240,18249])||(stateno = [18410,18419])||(stateno = [18440,18449]))&& movehit&&var(55)
trigger2 = random < 600
;---------------------------------------------------------------------------
[State -1, Crouching Low Kick]
type = ChangeState
triggerall = var(12)=1
value = 18430
triggerall = AILevel && numenemy && roundstate=2 && StateType != A
triggerall = (p2bodydist x = [0, 35]) &&(p2bodydist y = [-50,25]) && P2statetype != A && P2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (50 * (AIlevel ** 2 / 64.0))
trigger2 = ((stateno = [18200,18209])|| (stateno = [18400,18409]))&& movehit&&var(55)
;---------------------------------------------------------------------------
[State -1, Crouching Medium Kick]
type = ChangeState
triggerall = var(12)=1
value = 18440
triggerall = AILevel && numenemy && roundstate=2 && StateType != A
triggerall = (p2bodydist x = [0, 45]) &&(p2bodydist y = [-50,25]) && P2statetype != A && P2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (75 * (AIlevel ** 2 / 64.0))
trigger2 = ((stateno = [18210,18219])|| (stateno = [18230,18239])||(stateno = [18410,18419])||(stateno = [18430,18439]))&& movehit&&var(55)
trigger2 = random < 350
;---------------------------------------------------------------------------
[State -1, Crouching High Kick]
type = ChangeState
triggerall = var(12)=1
value = 18450
triggerall = AILevel && numenemy && roundstate=2 && StateType != A && P2statetype != A
triggerall = (p2bodydist x = [0, 55]) && (p2bodydist y = [ -50, 50]) && p2statetype != L && p2statetype = S && !(enemynear, hitfall)
trigger1 = ctrl && random < (100 * (AIlevel ** 2 / 64.0))
trigger2 = ((stateno = [18220,18229])|| (stateno = [18240,18249])||(stateno = [18420,18429])||(stateno = [18440,18449]))&& movehit&&var(55)
trigger2 = random < 900
;---------------------------------------------------------------------------
[State -1, Jumping Low Punch]
type = ChangeState
triggerall = var(12)=1
value = 18600
triggerall = AILevel && numenemy&&roundstate=2&&statetype = A && (p2bodydist x = [0,60]) && (p2bodydist y = [ -50, 50]) && p2statetype != L
trigger1 = ctrl && random < (500 * (AIlevel ** 2 / 64.0))
;---------------------------------------------------------------------------
[State -1, Jumping Medium Punch]
type = ChangeState
triggerall = var(12)=1
value = 18610
triggerall = AILevel && numenemy&&roundstate=2&&statetype = A && (p2bodydist x = [0, 70]) && (p2bodydist y = [ -50, 50]) && p2statetype != L
trigger1 = ctrl && random < (ifelse((vel x > 0 && p2statetype = A), 250, 125) * (AIlevel ** 2 / 64.0))
trigger2 = (stateno = [18600,18609])&& movehit && var(55)=2 && random < 750
trigger3 = (stateno = [18630,18639])&& movehit && var(55)=2 && random < 250
;---------------------------------------------------------------------------
[State -1, Jumping High Punch]
type = ChangeState
triggerall = var(12)=1
value = 18620
triggerall = AILevel && numenemy&&roundstate=2&&statetype = A && (p2bodydist x = [0, 100]) && (p2bodydist y = [ -80, 50]) && p2statetype != L
trigger1 = ctrl && random < (150 * (AIlevel ** 2 / 64.0)) && !(enemynear, hitfall)
trigger2 = (stateno = [18610,18619])&& movehit && var(55)=2 && random < 700
trigger3 = (stateno = [18640,18649])&& movehit && var(55)=2 && random < 200
;---------------------------------------------------------------------------
[State -1, Jumping Low Kick]
type = ChangeState
triggerall = var(12)=1
value = 18630
triggerall = AILevel && numenemy&&roundstate=2&&statetype = A && (p2bodydist x = [0, 70]) && (p2bodydist y = [ -50, 50]) && p2statetype != L
trigger1 = ctrl && random < (50 * (AIlevel ** 2 / 64.0))
trigger2 = (stateno = [18600,18609])&& movehit && var(55)=2 && random < 250
;---------------------------------------------------------------------------
[State -1, Jumping Medium Kick]
type = ChangeState
triggerall = var(12)=1
value = 18640
triggerall = AILevel && numenemy&&roundstate=2&&statetype = A && (p2bodydist x = [0, 90]) && (p2bodydist y = [ -50, 50]) && p2statetype != L
trigger1 = ctrl && random < (250 * (AIlevel ** 2 / 64.0)) && !(enemynear, hitfall)
trigger2 = (stateno = [18610,18619])&& movehit && var(55)=2 && random < 100
trigger3 = (stateno = [18630,18639])&& movehit && var(55)=2 && random < 750
;---------------------------------------------------------------------------
[State -1, Jumping High Kick]
type = ChangeState
triggerall = var(12)=1
value = 18650
triggerall = AILevel && numenemy &&roundstate=2&&statetype = A && (p2bodydist x = [0, 130]) && (p2bodydist y = [ -50, 50]) && p2statetype != L
trigger1 = ctrl && random < (250 * (AIlevel ** 2 / 64.0)) && !(enemynear, hitfall)
trigger2 = (stateno = [18610,18619])&& movehit && var(55)=2 && random < 250
trigger3 = (stateno = [18640,18649])&& movehit && var(55)=2 && random < 750
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
[State -1, run]
type = changestate
triggerall = var(12)=1
value = 18060
trigger1 = AIlevel && numenemy
trigger1 = statetype = S && roundstate = 2 && ctrl && random < (300 * (AIlevel ** 2 / 64.0))
trigger1 = (stateno != [18060, 18070]) && enemynear, movetype != A && p2bodydist x > 120

[State -1, dash]
type = changestate
triggerall = var(12)=1
value = 18070
triggerall = AIlevel && numenemy
triggerall = statetype = S && roundstate = 2 && ctrl
triggerall = (p2bodydist x = [0, 80]) && backedgebodydist > 80 && (stateno != [18060, 18070])
trigger1 = enemynear, movetype = A && random < (50 * (AIlevel ** 2 / 64.0))
trigger2 = enemynear, stateno = 5120 && enemynear, animtime = -3 && random < (300 * (AIlevel ** 2 / 64.0))

[State -1, Jump]
type = changestate
triggerall = var(12)=1
value = 40
triggerall = AIlevel && numenemy&&random < (50 * (AIlevel ** 2 / 64.0))
triggerall = roundstate = 2 && statetype != A
triggerall = enemynear, movetype = A && p2bodydist x < 160 && enemynear, hitdefattr = SC, AT
trigger1=ctrl

[State -1, Guard]
type = changestate
triggerall = var(12)=1
value = 120
trigger1 = AIlevel && numenemy
trigger1 = roundstate = 2 && inguarddist
trigger1 = ctrl && (stateno != [120, 155]) && !var(20)
trigger1 = !(enemynear, hitdefattr = SCA, AT) && (enemynear, time < 120)
trigger1 = statetype != A || p2statetype = A
trigger1 = random < (ifelse((p2stateno = [18200, 18699]), 300, ifelse((p2stateno = [181000, 182999]), 500, 1000)) * (AIlevel ** 2 / 64.0))

[State -1, Guard]
type = ChangeState
triggerall = var(12)=1
value = 120
triggerall= AILevel && numenemy&& (StateNo!=[120,155]) && !(enemynear,ctrl) && random < (450 * (AIlevel ** 2 / 64.0))
triggerall= Ctrl||stateno = 21
triggerall=enemynear,Movetype=A && !(enemynear,hitdefattr=SCA,AT)
trigger1 = inguarddist

[State -1, powercharge]
type = changestate
triggerall = var(12)=1
value = 18730
trigger1 = AIlevel && numenemy
trigger1 = !numhelper(3033)
trigger1 = roundstate = 2 && statetype != A && ctrl
trigger1 = power < const(data.power) && power < powermax && !var(20)
trigger1 = random < (50 * (AIlevel ** 2 / 64.0)) && !inguarddist && p2movetype != A && p2dist x >= 160

[State -1, airrecover]
type=changestate
value=ifelse((pos y>=-20),5200,5210)
triggerall= AILevel && numenemy
triggerall= roundstate=2 && stateno=5050
trigger1= vel y>-1 && alive && canrecover && random < (350 * (AIlevel ** 2 / 64.0))

