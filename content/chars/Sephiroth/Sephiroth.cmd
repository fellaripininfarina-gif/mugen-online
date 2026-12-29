[Statedef -1]

;=========== IA propia (Shonen Rivals) ===========
[State -1, IA super al conectar]
type = ChangeState
value = 1050
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = power >= 3000
triggerall = movecontact
trigger1 = stateno = 250 || stateno = 290 || stateno = 210 || stateno = 240

[State -1, IA Octaslash al conectar]
type = ChangeState
value = 1010
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = power >= 250
triggerall = movecontact
triggerall = random < 500
trigger1 = stateno = 250 || stateno = 290 || stateno = 210 || stateno = 240

[State -1, IA combo 2]
type = ChangeState
value = 230
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = movecontact
trigger1 = stateno = 260

[State -1, IA combo 2b]
type = ChangeState
value = 280
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = movecontact
trigger1 = stateno = 270

[State -1, IA combo 3]
type = ChangeState
value = 250
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = movecontact
trigger1 = stateno = 230

[State -1, IA combo 3b]
type = ChangeState
value = 290
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = movecontact
trigger1 = stateno = 280

[State -1, IA combo 4]
type = ChangeState
value = 210
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = movecontact
trigger1 = stateno = 250

[State -1, IA combo 4b]
type = ChangeState
value = 240
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = movecontact
trigger1 = stateno = 290

[State -1, IA antiaereo]
type = ChangeState
value = 410
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = ctrl
triggerall = statetype != A
triggerall = enemynear,statetype = A
triggerall = p2bodydist x = [-10,75]
triggerall = p2dist y < -25
triggerall = random < 500
trigger1 = 1

[State -1, IA bloqueo]
type = ChangeState
value = 120
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = ctrl
triggerall = statetype != A
triggerall = enemynear,movetype = A
triggerall = p2bodydist x < 90
triggerall = random < 300
triggerall = stateno != [120,155]
trigger1 = 1

[State -1, IA contra]
type = ChangeState
value = 750
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = ctrl
triggerall = statetype != A
triggerall = stateno != [120,155]
triggerall = enemynear,movetype = A
triggerall = p2bodydist x < 50
triggerall = random < 60
trigger1 = 1

[State -1, IA supernova]
type = ChangeState
value = 1060
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = ctrl
triggerall = statetype != A
triggerall = power >= 3000
triggerall = enemynear,statetype != L
triggerall = random < 120
trigger1 = 1

[State -1, IA materia negra]
type = ChangeState
value = 1070
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = ctrl
triggerall = statetype != A
triggerall = power >= 3000
triggerall = enemynear,statetype != L
triggerall = random < 120
trigger1 = 1

[State -1, IA tajo corto]
type = ChangeState
value = 260
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = ctrl
triggerall = statetype != A
triggerall = p2bodydist x < 50
triggerall = enemynear,statetype != L
triggerall = random < 250
trigger1 = 1

[State -1, IA tajo largo]
type = ChangeState
value = 270
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = ctrl
triggerall = statetype != A
triggerall = p2bodydist x < 75
triggerall = enemynear,statetype != L
triggerall = random < 200
trigger1 = 1

[State -1, IA Heaven Light]
type = ChangeState
value = 970
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = ctrl
triggerall = statetype != A
triggerall = power >= 500
triggerall = p2bodydist x = [50,110]
triggerall = enemynear,statetype != L
triggerall = random < 80
trigger1 = 1

[State -1, IA ondas]
type = ChangeState
value = 1000
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = ctrl
triggerall = statetype != A
triggerall = power >= 250
triggerall = p2bodydist x > 90
triggerall = enemynear,statetype != L
triggerall = random < 50
trigger1 = 1

[State -1, IA cometa]
type = ChangeState
value = 960
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = ctrl
triggerall = statetype != A
triggerall = power >= 2000
triggerall = p2bodydist x > 90
triggerall = random < 60
trigger1 = 1

[State -1, IA trueno]
type = ChangeState
value = 920
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = ctrl
triggerall = statetype != A
triggerall = power >= 1000
triggerall = p2bodydist x > 90
triggerall = random < 40
trigger1 = 1

[State -1, IA fulgor]
type = ChangeState
value = 910
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = ctrl
triggerall = statetype != A
triggerall = power >= 500
triggerall = p2bodydist x > 110
triggerall = random < 30
trigger1 = 1

[State -1, IA muro]
type = ChangeState
value = 950
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = ctrl
triggerall = statetype != A
triggerall = power >= 500
triggerall = var(1) = 0
triggerall = p2bodydist x > 100
triggerall = random < 20
trigger1 = 1

[State -1, IA acercarse]
type = ChangeState
value = 100
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = ctrl
triggerall = statetype = S
triggerall = p2bodydist x > 90
triggerall = random < 120
trigger1 = 1

[State -1, IA cargar]
type = ChangeState
value = 700
triggerall = ailevel > 0
triggerall = roundstate = 2
triggerall = ctrl
triggerall = statetype != A
triggerall = power < 1000
triggerall = p2bodydist x > 160
triggerall = enemynear,movetype != A
triggerall = random < 40
trigger1 = 1


;===========================================================================
;---------------------------------------------------------------------------

;===========================================================================
;---------------------------------------------------------------------------
; Run Fwd
[State -1, Run Fwd]
type = ChangeState
triggerall = ailevel = 0
value = 100
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = power >= 500
trigger1 = ctrl

;---------------------------------------------------------------------------
; Run Fwd
[State -1, Air Dash]
type = ChangeState
triggerall = ailevel = 0
value = 60
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = power >= 500
trigger1 = ctrl


;---------------------------------------------------------------------------
; Run Back
[State -1, Run Back]
type = ChangeState
triggerall = ailevel = 0
value = 105
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl

[State -1, Limit Break: Black Materia]
type = ChangeState
triggerall = ailevel = 0
value = 1070
triggerall = command = "Black Materia"
triggerall = power >= 3000
trigger1 = statetype != A
trigger1 = ctrl

[State -1, Limit Break: Supernova]
type = ChangeState
triggerall = ailevel = 0
value = 1060
triggerall = command = "Supernova"
triggerall = power >= 3000
trigger1 = statetype!= A
trigger1 = ctrl

[State -1, Limit Break: Energy Waves]
type = ChangeState
triggerall = ailevel = 0
value = 1000
triggerall = command = "QCF_a"
triggerall = power >= 250
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 220 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 250 && movecontact

[State -1, Limit Break: Octaslash]
type = ChangeState
triggerall = ailevel = 0
value = 1010
triggerall = command = "QCB_a"
triggerall = power >= 250
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 220 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 250 && movecontact

[State -1, Limit Break: Hell's Gate]
type = ChangeState
triggerall = ailevel = 0
value = 1020
triggerall = command = "QCF_b"
triggerall = power >= 500
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 220 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 250 && movecontact

[State -1, Limit Break: Shadow Flare]
type = ChangeState
triggerall = ailevel = 0
value = 1030
triggerall = command = "QCB_b"
triggerall = power >= 1000
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 220 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 250 && movecontact

[State -1, Limit Break: Oblivion]
type = ChangeState
triggerall = ailevel = 0
value = 1040
triggerall = command = "QCF_c"
triggerall = power >= 1000
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 220 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 250 && movecontact

[State -1, Limit Break: Heartless Angel]
type = ChangeState
triggerall = ailevel = 0
value = 1050
triggerall = command = "QCB_c"
triggerall = power >= 3000
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 220 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 250 && movecontact

[State -1, Super Magic: Comet]
type = ChangeState
triggerall = ailevel = 0
value = 960
triggerall = command = "Meteor"
triggerall = power >= 2000
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 220 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 210 && movecontact

[State -1, Magic: Freeze]
type = ChangeState
triggerall = ailevel = 0
value = 900
triggerall = command = "QCF_y"
triggerall = power >= 750
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 220 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 210 && movecontact

[State -1, Magic: Flare]
type = ChangeState
triggerall = ailevel = 0
value = 910
triggerall = command = "QCF_x"
triggerall = power >= 500
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 220 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 210 && movecontact

[State -1, Magic: Thunder]
type = ChangeState
triggerall = ailevel = 0
value = 920
triggerall = command = "QCF_z"
triggerall = power >= 1000
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 220 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 210 && movecontact

[State -1, Magic: Tornado]
type = ChangeState
triggerall = ailevel = 0
value = 930
triggerall = command = "QCB_y"
triggerall = power >= 750
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 220 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 210 && movecontact

[State -1, Magic: Bio]
type = ChangeState
triggerall = ailevel = 0
value = 940
triggerall = command = "QCB_z"
triggerall = power >= 1000
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 220 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 210 && movecontact

[State -1, Magic: Wall]
type = ChangeState
triggerall = ailevel = 0
value = 950
triggerall = command = "QCB_x"
triggerall = power >= 500
triggerall = var(1) = 0
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 220 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 210 && movecontact

[State -1, Heaven's Light]
type = ChangeState
triggerall = ailevel = 0
value = 970
triggerall = power >= 500
trigger1 = command = "BF_z"
trigger1 = statetype = S || statetype = A
trigger1 = ctrl
trigger2 = command = "BF_z"
trigger2 = var(5) = 1
trigger2 = movehit
trigger3 = command = "BF_z"
trigger3 = stateno = [610,640]
trigger3 = stateno != 630
trigger3 = movehit

[State -1, Pale Horse]
type = ChangeState
triggerall = ailevel = 0
value = 980
triggerall = power >= 500
trigger1 = command = "BF_c"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = command = "BF_c"
trigger2 = var(5) = 1
trigger2 = movehit
trigger3 = command = "BF_c"
trigger3 = movehit

[State -1, Counter-Attack]
type = ChangeState
triggerall = ailevel = 0
value = 750
triggerall = command = "x"
trigger1 = statetype = S
trigger1 = ctrl

[State -1, Charge]
type = ChangeState
triggerall = ailevel = 0
value = 700
triggerall = command = "s"
trigger1 = statetype != A
trigger1 = ctrl

[State -1, Uppercut 1]
type = ChangeState
triggerall = ailevel = 0
value = 400
triggerall = command = "a"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
trigger2 = var(5) = 1
trigger2 = movehit
trigger2 = stateno != [400,410]

[State -1, Uppercut 2]
type = ChangeState
triggerall = ailevel = 0
value = 410
triggerall = command = "b"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
trigger2 = var(5) = 1
trigger2 = movehit
trigger2 = stateno != [400,410]

[State -1, Combo 1 - Slash 1]
type = ChangeState
triggerall = ailevel = 0
value = 260
trigger1 = command = "a"
trigger1 = statetype = S
trigger1 = ctrl

[State -1, Combo 1 - Slash 2]
type = ChangeState
triggerall = ailevel = 0
value = 230
triggerall = stateno = 260 || stateno = 270
triggerall = movecontact
trigger1 = command = "a"

[State -1, Combo 1 - Slash 3]
type = ChangeState
triggerall = ailevel = 0
value = 250
triggerall = stateno = 230 || stateno = 280
triggerall = movecontact
trigger1 = command = "a"

[State -1, Combo 1 - Slash 4]
type = ChangeState
triggerall = ailevel = 0
value = 210
triggerall = stateno = 250 || stateno = 290
triggerall = movecontact
trigger1 = command = "a"

[State -1, Combo 2 - Slash 1]
type = ChangeState
triggerall = ailevel = 0
value = 270
trigger1 = command = "b"
trigger1 = statetype = S
trigger1 = ctrl

[State -1, Combo 2 - Slash 2]
type = ChangeState
triggerall = ailevel = 0
value = 280
triggerall = stateno = 270 || stateno = 260
triggerall = movecontact
trigger1 = command = "b"

[State -1, Combo 2 - Slash 3]
type = ChangeState
triggerall = ailevel = 0
value = 290
triggerall = stateno = 280 || stateno = 230
triggerall = movecontact
trigger1 = command = "b"

[State -1, Combo 2 - Slash 4]
type = ChangeState
triggerall = ailevel = 0
value = 240
triggerall = stateno = 290 || stateno = 250
triggerall = movecontact
trigger1 = command = "b"

[State -1, Air Slash 1]
type = ChangeState
triggerall = ailevel = 0
value = 620
trigger1 = command = "a"
trigger1 = statetype = A
trigger1 = ctrl
trigger1 = var(7) := 1
trigger2 = command = "a" || command = "b" || command = "x" || command = "y"
trigger2 = stateno = 640 && movehit && var(7) = 2

[State -1, Air Slash 2]
type = ChangeState
triggerall = ailevel = 0
value = 610
trigger1 = command = "a" || command = "b" || command = "x" || command = "y"
trigger1 = stateno = 620 && movehit

[State -1, Air Slash 3]
type = ChangeState
triggerall = ailevel = 0
value = 640
trigger1 = command = "a" || command = "b" || command = "x" || command = "y"
trigger1 = stateno = 610 && movehit && var(7) = 1
trigger2 = command = "b"
trigger2 = statetype = A
trigger2 = ctrl
trigger2 = var(7) := 2

[State -1, Air Slash 4]
type = ChangeState
triggerall = ailevel = 0
value = 630
trigger1 = command = "a" || command = "b" || command = "x" || command = "y"
trigger1 = stateno = 640 && movehit && var(7) = 1
trigger2 = command = "a" || command = "b" || command = "x" || command = "y"
trigger2 = stateno = 610 && movehit && var(7) = 2