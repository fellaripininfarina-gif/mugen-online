;-| Button Remapping |----------------------------------------------------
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
; Default value for the "time" parameter of a Command. Minimum 1.
command.time = 15

; Default value for the "buffer.time" parameter of a Command. Minimum 1,
; maximum 30.
command.buffer.time = 1

;-| Super Motions |--------------------------------------------------------
[Command]
name = "maximum-blaster"
command = D, DF, F, x
time = 30

[Command]
name = "explosive-scream"
command = D, DF, F, y
time = 30

[command]
name = "max-barrier"
command = ~D, DB, B, x
time = 30

[command]
name = "disaster-ray"
command = ~D, DB, B, y
time = 30

[Command]
name = "eye-laser"
command = z
time = 1

[Command]
name = "Guarding"
command = /s
time = 1

[Command]
name = "charge"
command = /c
time = 1

[Command]
name = "zanzoken"
command = y+b
time = 1

[Command]
name = "fly"
command = x+a
time = 1

[Command]
name = "RunFWD"
command = ~F,F, a
time = 25

[Command]
name = "RunFWD"
command = ~F,F+a
time = 25

[Command]
name = "RunUP"
command = ~B,B,F,b
time = 38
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
name = "recovery";Required (do not remove)
command = x+y
time = 1

;-| Dir + Button |---------------------------------------------------------
[Command]
name = "down_a"
command = /$D,a
time = 1

[Command]
name = "down_b"
command = /$D,b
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
name = "start"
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
name = "holdfwd";Required (do not remove)
command = /$F
time = 1

[Command]
name = "holdback";Required (do not remove)
command = /$B
time = 1

[Command]
name = "holdup" ;Required (do not remove)
command = /$U
time = 1

[Command]
name = "holddown";Required (do not remove)
command = /$D
time = 1


[StateDef -1]
;===========================================================================
; Explosive Scream
[State -1]
type = ChangeState
value = 7000
triggerall = command = "explosive-scream"
triggerall = power > 3000
triggerall= StateNo != 2499 && StateNo != 2400 && StateNo != 2401 && StateNo != 7000 && StateNo != 1100 && StateNo != 3000
trigger1 = statetype != C
trigger1 = ctrl = 1
trigger2 = stateno >= 1500 && stateno <= 1504

; Maximum Blaster
[State -1]
type = ChangeState
value = 2499
triggerall = command = "maximum-blaster"
triggerall = power > 1000
triggerall= StateNo != 2499 && StateNo != 2400 && StateNo != 2401 && StateNo != 7000 && StateNo != 1100 && StateNo != 3000
trigger1 = statetype != C
trigger1 = ctrl = 1
trigger2 = stateno >= 1500 && stateno <= 1504
;===========================================================================
; Max Barrier
[State -1, Super Max Barrier]
type = ChangeState
value = 1100
triggerall = command = "max-barrier"
triggerall = power > 1000
triggerall= StateNo != 2499 && StateNo != 2400 && StateNo != 2401 && StateNo != 7000 && StateNo != 1100 && StateNo != 3000
trigger1 = statetype != C
trigger1 = ctrl = 1
trigger2 = stateno >= 1500 && stateno <= 1504

; Disaster Ray
[State -1, Disaster Ray]
type = ChangeState
value = 3000
triggerall = command = "disaster-ray"
triggerall = power > 1500
triggerall= StateNo != 2499 && StateNo != 2400 && StateNo != 2401 && StateNo != 7000 && StateNo != 1100 && StateNo != 3000
trigger1 = statetype != C
trigger1 = ctrl = 1
trigger2 = stateno >= 1500 && stateno <= 1504


;---------------------------------------------------------------------------
;Run Fwd
[State -1, Run Fwd]
type = ChangeState
value = 100
triggerall= StateNo != 2499 && StateNo != 2400 && StateNo != 2401 && StateNo != 7000 && StateNo != 1100 && StateNo != 3000
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
;Run Back
[State -1, Run Back]
type = ChangeState
value = 105
triggerall= StateNo != 2499 && StateNo != 2400 && StateNo != 2401 && StateNo != 7000 && StateNo != 1100 && StateNo != 3000
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl

;Taunt
[State -1, Taunt]
type = ChangeState
value = 195
triggerall= StateNo != 2499 && StateNo != 2400 && StateNo != 2401 && StateNo != 7000 && StateNo != 1100 && StateNo != 3000
triggerall = command = "start"
trigger1 = statetype = S
trigger1 = ctrl


; Eye Laser 
[State -1]
type = ChangeState
value = 725
triggerall = command = "eye-laser"
triggerall = numproj = 0
triggerall = power > 100
trigger1 = statetype != C
trigger1 = ctrl = 1
trigger2 = stateno >= 1500 && stateno <= 1504

;Eye Laser 
[State -1]
type = changestate
value = 726
triggerall = command = "eye-laser"
triggerall = power > 100
triggerall = Time > 12
trigger1 = stateno = 725
trigger2 = stateno >= 1500 && stateno <= 1504

;Eye Laser 
[State -1]
type = changestate
value = 726
triggerall = command = "eye-laser"
triggerall = power > 100
triggerall = Time > 12
trigger1 = stateno = 726
trigger2 = stateno >= 1500 && stateno <= 1504


;Charge
[State -1]
type = ChangeState
value = 540
triggerall = ctrl = 1
triggerall =  power != 4000
trigger1 = command = "charge"
trigger1 = statetype = S
trigger2 = stateno = 1500

;Air Charge
[State -1]
type = ChangeState
value = 540
trigger1 = ctrl = 0
trigger1 = command = "charge"
trigger1 = stateno = 1500

;Teleport
[State -1]
type = ChangeState
value = 360
triggerall = command = "zanzoken"
triggerall= StateNo != 2499 && StateNo != 2400 && StateNo != 2401 && StateNo != 7000 && StateNo != 1100 && StateNo != 3000 && StateNo != 360
trigger1 = ctrl = 1
trigger1 = statetype != C
trigger2 = stateno >= 1500 && stateno <= 1504

;Fly
[State -1]
type = ChangeState
value = 1500
triggerall = command = "fly"
trigger1 = statetype = A
trigger1 = ctrl = 1
;trigger2 = stateno = 600||640

;Fly
[State -1]
type = ChangeState
value = 1510
triggerall = command = "fly"
trigger1 = statetype != A
trigger1 = ctrl = 1
;==============================================

;Stand Light Punch
[State -1, Stand Light Punch]
type = ChangeState
value = 200
triggerall = command = "x"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 210
trigger2 = movecontact
trigger3 = stateno = 230
trigger3 = movecontact
trigger4 = stateno = 240
trigger4 = movecontact 
trigger5 = stateno >= 1500 && stateno <= 1504
;---------------------------------------------------------------------------
;Stand Strong Punch
[State -1, Stand Strong Punch]
type = ChangeState
value = 210
triggerall = command = "y"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200
trigger2 = movecontact
trigger3 = stateno = 230
trigger3 = movecontact
trigger4 = stateno = 240
trigger4 = movecontact 
trigger5 = stateno >= 1500 && stateno <= 1504

;---------------------------------------------------------------------------
;Stand Light Kick
[State -1, Stand Light Kick]
type = ChangeState
value = 230
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 210
trigger2 = movecontact
trigger3 = stateno = 200
trigger3 = movecontact
trigger4 = stateno = 240
trigger4 = movecontact 
trigger5 = stateno >= 1500 && stateno <= 1504

;---------------------------------------------------------------------------
;Standing Strong Kick
[State -1, Standing Strong Kick]
type = ChangeState
value = 240
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 210
trigger2 = movecontact
trigger3 = stateno = 230
trigger3 = movecontact
trigger4 = stateno = 200
trigger4 = movecontact 
trigger5 = stateno >= 1500 && stateno <= 1504

;Crouching Punch
[State -1, Crouching Punch]
type = ChangeState
value = 410
triggerall = command = "x"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl

;Crouching Punch
[State -1, Crouching Punch]
type = ChangeState
value = 410
triggerall = command = "y"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl

;Crouching Kick
[State -1, Crouching Kick]
type = ChangeState
value = 430
triggerall = command = "a"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl

;Crouching Kick
[State -1, Crouching Kick]
type = ChangeState
value = 430
triggerall = command = "b"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl

;Jump Strong Punch
[State -1, Jump Strong Punch]
type = ChangeState
value = 610
triggerall = command = "x"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 640 
trigger2 = movecontact

;Jump Strong Punch
[State -1, Jump Strong Punch]
type = ChangeState
value = 610
triggerall = command = "y"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 640 
trigger2 = movecontact

;---------------------------------------------------------------------------
;Jump Light Kick
[State -1, Jump Light Kick]
type = ChangeState
value = 640
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 610 
trigger2 = movecontact

;---------------------------------------------------------------------------
;Jump Light Kick
[State -1, Jump Light Kick]
type = ChangeState
value = 640
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 610 
trigger2 = movecontact

; ======================================================
; IA INTELIGENTE – 
; ======================================================

; --- Defesa básica ---
[State -1, Defender]
type = ChangeState
triggerall = var(59) = 1
triggerall = statetype = S
triggerall = ctrl
triggerall = AILevel > 0
trigger1 = P2MoveType = A && P2Dist X < 20
value = 105

; --- Aproximação ---
[State -1, Avançar]
type = ChangeState
triggerall = var(59) = 1
triggerall = ctrl
triggerall = statetype = S
triggerall = stateno != 100
triggerall = P2Dist X > 120
triggerall = alive
triggerall = AILevel > 0
trigger1 = random < 300
value = 100

; ======================================================
; ATAQUES EM PÉ (CORPO A CORPO)
; ======================================================

;========================================================
; PRESSÃO SELVAGEM
;========================================================

[State -1, Ataque 200]
type = ChangeState
triggerall = var(59) = 1
triggerall = AILevel > 0
triggerall = statetype = S
triggerall = ctrl
triggerall = enemynear, movetype != H
triggerall = P2Dist X < 120
trigger1 = random < 250
value = 200


[State -1, Combo 201]
type = ChangeState
triggerall = var(59) = 1
triggerall = stateno = 200
triggerall = movecontact
triggerall = animelemtime(2) > 0
triggerall = AILevel > 0
trigger1 = random < 980
value = 201


[State -1, Combo 202]
type = ChangeState
triggerall = var(59) = 1
triggerall = stateno = 201
triggerall = movecontact
triggerall = animelemtime(2) > 0
triggerall = AILevel > 0
trigger1 = random < 500
value = 202


[State -1, Combo 1100]
type = ChangeState
triggerall = var(59) = 1
triggerall = stateno = 201
triggerall = movecontact
triggerall = animelemtime(2) > 0
triggerall = AILevel > 0
trigger1 = random >= 500
value = 2499


;========================================================
; PRESSÃO 210
;========================================================
[State -1, Ataque 210]
type = ChangeState
triggerall = var(59) = 1
triggerall = AILevel > 0
triggerall = statetype = S
triggerall = ctrl
triggerall = enemynear, movetype != H
triggerall = P2Dist X < 120
trigger1 = random < 250
value = 210


[State -1, Combo 211]
type = ChangeState
triggerall = var(59) = 1
triggerall = stateno = 210
triggerall = movecontact
triggerall = animelemtime(2) > 0
triggerall = AILevel > 0
trigger1 = random < 980
value = 211


[State -1, Combo 212]
type = ChangeState
triggerall = var(59) = 1
triggerall = stateno = 211
triggerall = movecontact
triggerall = animelemtime(2) > 0
triggerall = AILevel > 0
trigger1 = random < 500
value = 212

[State -1, Combo 1100]
type = ChangeState
triggerall = var(59) = 1
triggerall = stateno = 211
triggerall = movecontact
triggerall = animelemtime(2) > 0
triggerall = AILevel > 0
trigger1 = random >= 500
value = 2499

;========================================================
; PRESSÃO SELVAGEM
;========================================================

[State -1, Ataque 230]
type = ChangeState
triggerall = var(59) = 1
triggerall = AILevel > 0
triggerall = statetype = S
triggerall = ctrl
triggerall = enemynear, movetype != H
triggerall = P2Dist X < 120
trigger1 = random < 250
value = 230


[State -1, Combo 231]
type = ChangeState
triggerall = var(59) = 1
triggerall = stateno = 230
triggerall = movecontact
triggerall = animelemtime(2) > 0
triggerall = AILevel > 0
trigger1 = random < 980
value = 231


[State -1, Combo 232]
type = ChangeState
triggerall = var(59) = 1
triggerall = stateno = 231
triggerall = movecontact
triggerall = animelemtime(2) > 0
triggerall = AILevel > 0
trigger1 = random < 500
value = 232

[State -1, Combo 1100]
type = ChangeState
triggerall = var(59) = 1
triggerall = stateno = 231
triggerall = movecontact
triggerall = animelemtime(2) > 0
triggerall = AILevel > 0
trigger1 = random >= 500
value = 2499


;========================================================
; PRESSÃO 240
;========================================================

[State -1, Ataque 240]
type = ChangeState
triggerall = var(59) = 1
triggerall = AILevel > 0
triggerall = statetype = S
triggerall = ctrl
triggerall = enemynear, movetype != H
triggerall = P2Dist X < 120
trigger1 = random < 250
value = 240


[State -1, Combo 241]
type = ChangeState
triggerall = var(59) = 1
triggerall = stateno = 240
triggerall = movecontact
triggerall = animelemtime(2) > 0
triggerall = AILevel > 0
trigger1 = random < 980
value = 241


[State -1, Combo 242]
type = ChangeState
triggerall = var(59) = 1
triggerall = stateno = 241
triggerall = movecontact
triggerall = animelemtime(2) > 0
triggerall = AILevel > 0
trigger1 = random < 500
value = 242

[State -1, Combo 1100]
type = ChangeState
triggerall = var(59) = 1
triggerall = stateno = 241
triggerall = movecontact
triggerall = animelemtime(2) > 0
triggerall = AILevel > 0
trigger1 = random >= 500
value = 2499

[State -1, Combo 1100]
type = ChangeState
triggerall = var(59) = 1
triggerall = AILevel > 0
triggerall = StateNo != 3000
triggerall = AnimElemTime(2) > 0
trigger1 = EnemyNear,Name = "TND-Boss_Cell_Max"
trigger1 = EnemyNear,StateNo = 8000
value = 3000

[State -1, Combo 1100]
type = ChangeState
triggerall = var(59) = 1
triggerall = AILevel > 0
triggerall = StateNo != 1100
triggerall = AnimElemTime(2) > 0
trigger1 = EnemyNear,Name = "TND-Boss_Cell_Max"
trigger1 = EnemyNear,StateNo = 2071
value = 1100

[State -1, Combo 1100]
type = ChangeState
triggerall = var(59) = 1
triggerall = AILevel > 0
triggerall = StateNo != 2499
triggerall = StateNo != 2400
triggerall = StateNo != 2401
triggerall = AnimElemTime(2) > 0
trigger1 = EnemyNear,Name = "TND-Boss_Cell_Max"
trigger1 = EnemyNear,StateNo = 204
value = 2499

[State -1, Combo 1100]
type = ChangeState
triggerall = var(59) = 1
triggerall = AILevel > 0
triggerall = StateNo != 2499
triggerall = StateNo != 2400
triggerall = StateNo != 2401
triggerall = AnimElemTime(2) > 0
trigger1 = EnemyNear,Name = "TND-Boss_Cell_Max"
trigger1 = EnemyNear,StateNo = 210
value = 2499

[State -1, Combo 1100]
type = ChangeState
triggerall = var(59) = 1
triggerall = AILevel > 0
triggerall = StateNo != 105
triggerall = AnimElemTime(2) > 0
trigger1 = EnemyNear,Name = "TND-Boss_Cell_Max"
trigger1 = EnemyNear,StateNo = 8002
value = 105

; ======================================================
; ATAQUES AÉREOS
; ======================================================
[State -1, Ataque Aéreo -> 410]
type = ChangeState
triggerall = var(59) = 1
triggerall = ctrl
triggerall = statetype = C
triggerall = AILevel > 0
trigger1 = Cond(AILevel, ((EnemyNear, Facing != Facing) && (P2movetype = A)), 0)
trigger1 = random < 250
value = 410

[State -1, Fire Ball]
type = ChangeState
triggerall = var(59) = 1
triggerall = stateno = 410
triggerall = movecontact
triggerall = animelemtime(2) > 0
triggerall = AILevel > 0
trigger1 = random < 980
value = 415

[State -1, Fire Ball 2]
type = ChangeState
triggerall = var(59) = 1
triggerall = stateno = 415
triggerall = movecontact
triggerall = animelemtime(2) > 0
triggerall = AILevel > 0
trigger1 = random < 980
value = 416

[State -1, Ataque Aéreo -> 430]
type = ChangeState
triggerall = var(59) = 1
triggerall = ctrl
triggerall = statetype = C
triggerall = AILevel > 0
trigger1 = Cond(AILevel, ((EnemyNear, Facing != Facing) && (P2movetype = A)), 0)
trigger1 = random < 250
value = 430
; ======================================================
; ATAQUES BAIXOS
; ======================================================
[State -1, Ataque Baixo -> 610]
type = ChangeState
triggerall = var(59) = 1
triggerall = ctrl
triggerall = statetype = A
triggerall = P2BodyDist X < 70
triggerall = enemy, statetype = S
triggerall = AILevel > 0
trigger1 = random < 120
value = 610

[State -1, Ataque Baixo -> 630]
type = ChangeState
triggerall = var(59) = 1
triggerall = ctrl
triggerall = statetype = A
triggerall = P2BodyDist X < 70
triggerall = enemy, statetype = S
triggerall = AILevel > 0
trigger1 = random < 130
value = 640

; ======================================================
; FINAL ATTACK EM OPONENTE DEITADO
; ======================================================

[State -1, Ataque Final -> 640]
type = ChangeState
triggerall = var(59) = 1
triggerall = ctrl
triggerall = statetype = A
triggerall = enemy, statetype = L
triggerall = P2BodyDist X < 80
triggerall = AILevel > 0
trigger1 = random < 200
value = 640
; ======================================================
; ESQUIVA REATIVA
; ======================================================
[State -1, Esquiva de Reflexo]
type = ChangeState
triggerall = var(59) = 1
triggerall = ctrl
triggerall = enemy, movetype = A
triggerall = P2Dist X < 60
triggerall = statetype = S
triggerall = AILevel > 0
trigger1 = random < 200
value = 360
;========================================================
; Bloqueia 1500 e 1510 da IA
;========================================================
[State -1, Bloqueio]
type = Null
triggerall = var(59) = 1
trigger1 = stateno = 1500
trigger2 = stateno = 1510
;========================================================
; Se tentar usar 1500/1510 no ar -> usa 360
;========================================================
[State -1, Substitui por 360]
type = ChangeState
triggerall = var(59) = 1
triggerall = statetype = A
triggerall = AILevel > 0
trigger1 = stateno = 1500
trigger2 = stateno = 1510
value = 360


[State -1, Reversal 1100]
type = ChangeState
triggerall = var(59) = 1
triggerall = statetype != A
triggerall = movetype = H
triggerall = AILevel > 0
triggerall = power >= 1000
trigger1 = GetHitVar(HitCount) >= 2
trigger1 = random < 500
value = 1100

[State -1, Reversal 1100]
type = ChangeState
triggerall = var(59) = 1
triggerall = statetype != A
triggerall = movetype = H
triggerall = AILevel > 0
triggerall = power >= 1500
trigger1 = GetHitVar(HitCount) >= 2
trigger1 = random < 500
value = 3000
; ======================================================
; ESPECIAIS / SUPER
; ======================================================
[State -1, Super Confirm]
type = ChangeState
triggerall = var(59) = 1
triggerall = power >= 3000
triggerall = movehit
triggerall = stateno = 242
triggerall = AILevel > 0
trigger1 = random < 950
value = 7000

;==============================================================
; Fim da IA Agressiva
;==============================================================
