; The CMD file.
;
; Two parts: 1. Command definition and  2. State entry
; (state entry is after the commands def section)
;
; 1. Command definition
; ---------------------
; Note: The commands are CASE-SENSITIVE, and so are the command names.
; The eight directions are:
;   B, DB, D, DF, F, UF, U, UB     (all CAPS)
;   corresponding to back, down-back, down, downforward, etc.
; The six buttons are:
;   a, b, c, x, y, z               (all lower case)
;   In default key config, abc are are the bottom, and xyz are on the
;   top row. For 2 button characters, we recommend you use a and b.
;   For 6 button characters, use abc for kicks and xyz for punches.
;
; Each [Command] section defines a command that you can use for
; state entry, as well as in the CNS file.
; The command section should look like:
;
;   [Command]
;   name = some_name
;   command = the_command
;   time = time (optional -- defaults to 15 if omitted)
;
; - some_name
;   A name to give that command. You'll use this name to refer to
;   that command in the state entry, as well as the CNS. It is case-
;   sensitive (QCB_a is NOT the same as Qcb_a or QCB_A).
;
; - command
;   list of buttons or directions, separated by commas.
;   Directions and buttons can be preceded by special characters:
;   slash (/) - means the key must be held down
;          egs. command = /D       ;hold the down direction
;               command = /DB, a   ;hold down-back while you press a
;   tilde (~) - to detect key releases
;          egs. command = ~a       ;release the a button
;               command = ~D, F, a ;release down, press fwd, then a
;          If you want to detect "charge moves", you can specify
;          the time the key must be held down for (in game-ticks)
;          egs. command = ~30a     ;hold a for at least 30 ticks, then release
;   dollar ($) - Direction-only: detect as 4-way
;          egs. command = $D       ;will detect if D, DB or DF is held
;               command = $B       ;will detect if B, DB or UB is held
;   plus (+) - Buttons only: simultaneous press
;          egs. command = a+b      ;press a and b at the same time
;               command = x+y+z    ;press x, y and z at the same time
;   You can combine them:
;     eg. command = ~30$D, a+b     ;hold D, DB or DF for 30 ticks, release,
;                                  ;then press a and b together
;   It's recommended that for most "motion" commads, eg. quarter-circle-fwd,
;   you start off with a "release direction". This matches the way most
;   popular fighting games implement their command detection.
;
; - time (optional)
;   Time allowed to do the command, given in game-ticks. Defaults to 15
;   if omitted
;
; If you have two or more commands with the same name, all of them will
; work. You can use it to allow multiple motions for the same move.
;
; Some common commands examples are given below.
;
; [Command] ;Quarter circle forward + x
; name = "QCF_x"
; command = ~D, DF, F, x
;
; [Command] ;Half circle back + a
; name = "HCB_a"
; command = ~F, DF, D, DB, B, a
;
; [Command] ;Two quarter circles forward + y
; name = "2QCF_y"
; command = ~D, DF, F, D, DF, F, y
;
; [Command] ;Tap b rapidly
; name = "5b"
; command = b, b, b, b, b
; time = 30
;
; [Command] ;Charge back, then forward + z
; name = "charge_B_F_z"
; command = ~60$B, F, z
; time = 10
; 
; [Command] ;Charge down, then up + c
; name = "charge_D_U_c"
; command = ~60$D, U, c
; time = 10
; 

;-| Button Remapping |-----------------------------------------------------
; This section lets you remap the player's buttons (to easily change the
; button configuration). The format is:
;   old_button = new_button
; If new_button is left blank, the button cannot be pressed.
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
command.time = 30

; Default value for the "buffer.time" parameter of a Command. Minimum 1,
; maximum 30.

command.buffer.time = 1

;-| Super Motions |--------------------------------------------------------

;-| Special Motions |------------------------------------------------------

;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF"     ;Required (do not remove)
command = F, F
time = 10

[command]
name = "Super Jump"
command = D,U
time = 20

[Command]
name = "BB"     ;Required (do not remove)
command = B, B
time = 10

[command]
name = "GLaciacion-suprema"
command = z
time = 30

[command]
name = "SUPER1"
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

[command]
name = "SPECIAL 7"
command = ~B,DB,D,DF,F,a
time = 30

[command]
name = "SPECIAL 8"
command = ~F,DF,D,DB,B,a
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

;---------------------------------------------------------------------------
; 2. State entry
; --------------
; This is where you define what commands bring you to what states.
;
; Each state entry block looks like:
;   [State -1, Label]           ;Change Label to any name you want to use to
;                               ;identify the state with.
;   type = ChangeState          ;Don't change this
;   value = new_state_number
;   trigger1 = command = command_name
;   . . .  (any additional triggers)
;
; - new_state_number is the number of the state to change to
; - command_name is the name of the command (from the section above)
; - Useful triggers to know:
;   - statetype
;       S, C or A : current state-type of player (stand, crouch, air)
;   - ctrl
;       0 or 1 : 1 if player has control. Unless "interrupting" another
;                move, you'll want ctrl = 1
;   - stateno
;       number of state player is in - useful for "move interrupts"
;   - movecontact
;       0 or 1 : 1 if player's last attack touched the opponent
;                useful for "move interrupts"
;
; Note: The order of state entry is important.
;   State entry with a certain command must come before another state
;   entry with a command that is the subset of the first.  
;   For example, command "fwd_a" must be listed before "a", and
;   "fwd_ab" should come before both of the others.
;
; For reference on triggers, see CNS documentation.
;
; Just for your information (skip if you're not interested):
; This part is an extension of the CNS. "State -1" is a special state
; that is executed once every game-tick, regardless of what other state
; you are in.


; Don't remove the following line. It's required by the CMD standard.
[Statedef -1]

;===========================================================================
;---------------------------------------------------------------------------

;===========================================================================
;---------------------------------------------------------------------------
; Throw
[State -1, Throw]
type = ChangeState
value = 800
triggerall = command = "y" || command = "z"
triggerall = statetype = S
triggerall = ctrl
triggerall = stateno != 100
trigger1 = command = "holdfwd"
trigger1 = p2bodydist X < 10
trigger1 = (p2statetype = S) || (p2statetype = C)
trigger1 = p2movetype != H
trigger2 = command = "holdback"
trigger2 = p2bodydist X < 10
trigger2 = (p2statetype = S) || (p2statetype = C)
trigger2 = p2movetype != H
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
Triggerall = var(22)=0
triggerall = stateno != 100
triggerall = stateno != 105
value = 100
trigger1 = command = "FF"
trigger1 = statetype != C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
Triggerall = var(22)=0
triggerall = stateno != 100
triggerall = stateno != 105
value = 105
trigger1 = command = "BB"
trigger1 = statetype != C
trigger1 = ctrl
;-----------------------------------------------------------------------------
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = var(22) = 10
triggerall = stateno != 11100
triggerall = stateno != 11105
value = 11100
trigger1 = command = "FF"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = var(22) = 10
triggerall = stateno != 11100
triggerall = stateno != 11105
value = 11105
trigger1 = command = "BB"
trigger1 = ctrl

[State -1, Super Jump]
type = ChangeState
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge-saiyan]
type = ChangeState
triggerall=var(22)=10
Triggerall = power < 3000
value = 11500
triggerall = command = "s"
Trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
triggerall=var(22)=0
Triggerall = power < 3000
value = 500
triggerall = command = "s"
Trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Modo-Ozaru
[State -1, Modo-ozaru]
type = ChangeState
Triggerall = var(22)=0
Triggerall = power = 3000
value = 700
triggerall = command = "s"
Trigger1 = statetype != A
trigger1 = ctrl
;===========================================================================
;===========================================================================
;Super:
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; Super-kamehameha
[State -1, Super-beam-bestia]
type = ChangeState
Triggerall = var(22)=10
Triggerall = power >= 2500
value = 113000
triggerall = command = "x"
Triggerall = statetype != A
trigger1 = ctrl
;-------------------------------------------------------------------------------
; Masenko
[State -1, Masenko]
type = ChangeState
Triggerall = var(22)=0
Triggerall = power >= 3000
value = 3000
triggerall = command = "SUPER1"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
;specials
;===========================================================================
;===========================================================================
; salto-ozaru
[State -1, salto-ozaru]
type = ChangeState
Triggerall = var(22)=10
Triggerall = power >= 600
value = 111000
triggerall = command = "SPECIAL 1"
Triggerall = statetype = S
trigger1 = ctrl
trigger2=stateno=[200,210]
;-------------------------------------------------------------------------------
; Hostia
[State -1, cabesaso con ki]
type = ChangeState
Triggerall = var(22)=0
Triggerall = power >= 600
value = 1000
triggerall = command = "SPECIAL 1"
Triggerall = statetype = S
trigger1 = ctrl
trigger2=stateno=[200,210]
;===========================================================================
; Explociones-epilepticas-genericas
[State -1, Explociones-epilepticas-genericas]
type = ChangeState
Triggerall = var(22)=10
Triggerall = power >= 1000
value = 111100
triggerall = command = "SPECIAL 2"
Triggerall = statetype = S
trigger1 = ctrl
;===========================================================================
; counter-chafa
[State -1,counter-chafa]
type = ChangeState
Triggerall = var(22)=0
Triggerall = power >= 1000
value = 1100
triggerall = command = "SPECIAL 2"
Triggerall = statetype = S
trigger1 = ctrl
;-------------------------------------------------------------------------------
[State -1,lansar piedra pa rellenar]
type = ChangeState
value = 111200
Triggerall = var(22)=10
triggerall = command = "SPECIAL 3"
triggerALL = statetype != A
trigger1 = ctrl
;-------------------------------------------------------------------------------
; bola-de-energia-de-salto
[State -1, bola-de-energia-de-salto]
type = ChangeState
Triggerall = var(22)=0
Triggerall = power >= 1000
value = 1200
triggerall = command = "SPECIAL 3"
Triggerall = statetype = S
trigger1 = ctrl
;-------------------------------------------------------------------------------
; agarre-senxual
[State -1, agarre-senxual]
type = ChangeState
Triggerall = var(22)=10
Triggerall = power >= 1000
value = 111300
triggerall = command = "SPECIAL 4"
Triggerall = statetype = S
trigger1 = ctrl
trigger2=stateno=[300,320]
;-------------------------------------------------------------------------------
; combo-de-golpes-donde no hay sprites
[State -1, combo-de-golpes-donde no hay sprites]
type = ChangeState
Triggerall = var(22)=0
Triggerall = power >= 1000
value = 1300
triggerall = command = "SPECIAL 4"
Triggerall = statetype = S
trigger1 = ctrl
trigger2=stateno=[300,320]
;-------------------------------------------------------------------------------
;muchas-explociones grandes
[State -1, muchas-explociones grandes]
type = ChangeState
Triggerall = var(22)=10
Triggerall = power >= 1500
value = 111400
triggerall = command = "SPECIAL 5"
Triggerall = statetype = S
trigger1 = ctrl
;-------------------------------------------------------------------------------
;rafaga de ki
[State -1, rafaga de ki]
type = ChangeState
Triggerall = var(22)=0
Triggerall = power >= 1500
value = 1400
triggerall = command = "SPECIAL 5"
Triggerall = statetype = S
trigger1 = ctrl
;-------------------------------------------------------------------------------
; bolas de energia-con-movimiento-sinodusual
[State -1, bolas de energia-con-movimiento-sinodusual]
type = ChangeState
Triggerall = var(22)=0
Triggerall = power >= 1500
value = 1500
triggerall = command = "SPECIAL 6"
Triggerall = statetype = S
trigger1 = ctrl
trigger2=stateno=[200,210]
trigger3=stateno=[300,320]
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; Stand Light Punch
[State -1, Stand A -1]
type = ChangeState
value = 200
Triggerall = var(22)=0
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Stand Light Punch
[State -1, Stand A-ozaru -1]
type = ChangeState
value = 11200
Triggerall = var(22)=10
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Stand Light Punch
[State -1, Stand A -2]
type = ChangeState
Triggerall = var(22)=0
value = 300
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Stand Light Punch
[State -1, Stand B-ozaru -2]
type = ChangeState
value = 11300
Triggerall = var(22)=10
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
value = 400
Triggerall = var(22)=0
Triggerall = power >= 500
triggerall = command = "c"
Triggerall = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
type = ChangeState
value = 11400
Triggerall = var(22)=10
Triggerall = power >= 500
triggerall = command = "c"
Triggerall = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Dash
[State -1, Super Dash]
type = ChangeState
Triggerall = var(22)=0
value = 750
Triggerall = power >= 200
triggerall = command = "y"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Jump Light Punch
[State -1, Jump A Punch]
type = ChangeState
Triggerall = var(22)=0
value = 600
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A/B/C Aire
[State -1, A/B/C Aire]
type = ChangeState
triggerall = pos y < -30
Triggerall = var(22)=10
value = 11600
triggerall = command = "a" || command = "b"|| command = "c"
Triggerall = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Jump Medium Punch
[State -1, Jump Medium Punch]
type = ChangeState
Triggerall = var(22)=0
value = 610
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Jump Strong Punch
[State -1, Jump Strong Punch]
type = ChangeState
Triggerall = var(22)=0
value = 620
triggerall = command = "c"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; cura-Sheng-long
[State -1, invoca-la-luna-Shen-long]
type = ChangeState
Triggerall = var(22)=0
Triggerall = var(29)=0
value = 730
triggerall = life <= 200
triggerall = command = "z"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
;New-IA
;------------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
[State -1, 3000]
type=ChangeState
value=3000
Triggerall = var(22)=0
triggerall=AILevel && RoundState=2 && numenemy && StateType != A &&(stateno!=[3000,3002])&& var(20)<=0 && power >= 3000
triggerall=(p2bodydist x=[0,300]) && (p2bodydist y = [ -110, 15]) && random < (200 * (AIlevel ** 2 / 64.0))
triggerall=(enemynear,stateno!=[120,155]) && (enemynear,stateno!=[5120,5220])
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])
trigger2=var(6)|| var(7)
trigger3=(stateno=[300,320]) && movehit && random < (100 * (AIlevel ** 2 / 64.0))
;-------------------------------------------------------------------------------------
[State -1, 1500]
type=ChangeState
Triggerall = var(22)=0
Triggerall = power >= 1500
value=1500
triggerall=AILevel && RoundState=2 && numenemy && StateType != A
triggerall=(p2bodydist x=[0,40]) && (p2bodydist y = [ -80, 5])&& enemynear,statetype!=L && random < (150 * (AIlevel ** 2 / 64.0))
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])
trigger2=var(5)
trigger3=random < (100 * (AIlevel ** 2 / 64.0))
;------------------------------------------------------------------------------
[State -1, 1400]
type=ChangeState
Triggerall = var(22)=0
Triggerall = power >= 1500
value=1400
triggerall=AILevel && RoundState=2 && numenemy && StateType != A
triggerall=(p2bodydist x=[0,300]) && (p2bodydist y = [ -80, 20])&& enemynear,statetype!=L && random < (100 * (AIlevel ** 2 / 64.0))
triggerall=(enemynear,stateno!=[5100,5220]) && (!var(16) && var(15)<1||var(20))
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])
trigger2=var(5)
trigger3=random < (100 * (AIlevel ** 2 / 64.0))
;---------------------------------------------------------------------------
[State -1, 1300]
type=ChangeState
Triggerall = var(22)=0
Triggerall = power >= 1000
value=1300
triggerall=AILevel && RoundState=2 && numenemy
triggerall=(p2bodydist x=[0,80]) && (p2bodydist y = [ -2, 20])&& enemynear,statetype!=L && random < (150 * (AIlevel ** 2 / 64.0))
triggerall=(enemynear,stateno!=[5100,5220]) && (!var(16) && var(15)<1||var(20))
triggerall=(enemynear, statetype != A) &&(enemynear, statetype = S)
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])
trigger2=var(5)
;-------------------------------------------------------------------------------------
[State -1, 1200]
type = ChangeState
Triggerall = var(22)=0
Triggerall = power >= 1000
value = 1200
triggerall=AILevel && RoundState=2 && numenemy && StateType != A && var(20)<=60
triggerAll = (P2BodyDist x = [0,60]) && P2StateType != L
triggerAll = (EnemyNear, const(size.head.pos.y) <= -40) || (EnemyNear, StateType = A)
trigger1 = (ctrl || StateNo = 52 || (StateNo = [100,101])) && Random < (50 * (AILevel ** 2 / 64.0))
trigger2 = var(5) && MoveContact && Random < (100 * (AILevel ** 2 / 64.0))
trigger3 = (stateno = [300, 320]) && (movehit = [1, 3]) && random < (150 * (AIlevel ** 2 / 64.0))
;-------------------------------------------------------------------------------
[State -1, 1100]
type = changestate
Triggerall = var(22)=0
Triggerall = power >= 1000
value=1100
triggerall=AILevel && RoundState=2 && numenemy && StateType != A && var(20)<=60
triggerall = (p2bodydist x > 40) && (p2dist y = [ -10, 10]) && (p2statetype != L) && (enemynear, vel y >= 0)
triggerall = (enemynear, const(size.head.pos.y) <= -40) || (enemynear, statetype = A)
trigger1 = (ctrl || (stateno = [100, 101]) || stateno = 52) && random < (50 * (AIlevel ** 2 / 64.0))
trigger2 = var(5) && (movecontact || var(18)) && random < (50 * (AIlevel ** 2 / 64.0))
;--------------------------------------------------------------------------------------------
[State -1, 1000]
type=ChangeState
Triggerall = var(22)=0
Triggerall = power >= 1000
value=1000
triggerall=AILevel && numenemy && RoundState=2 && StateType != A &&var(20)<=60&& random < (60 * (AIlevel ** 2 / 64.0))
triggerall=(enemynear,statetype != L) &&(enemynear,stateno!=[5100,5220]) &&(p2bodydist x <=60) && (p2bodydist y =[-80,5])
triggerall=(enemynear, statetype != A) &&(enemynear, statetype = S)
trigger1=ctrl || StateNo=40 || StateNo=52 || (StateNo=[100,101])|| (StateNo=[110,111])
trigger2=var(5)
trigger3=(stateno=[300,320])&&movehit&&random<200
;-------------------------------------------------------------------------------
[State -1, Standing Low Punch AI]
type = ChangeState
Triggerall = var(22)=0
value = 200
triggerall = AILevel && numenemy && roundstate=2 &&StateType != A
triggerall = p2bodydist x <=35 &&(p2bodydist y = [-80,5])&&P2statetype != A&&P2statetype != C&&P2statetype != L&& random < (650 * (AIlevel ** 2 / 64.0))
trigger1 = ctrl
trigger2 = (stateno = [100,101]) && random < (ailevel * 100)
;---------------------------------------------------------------------------
[State -1, Standing Medium Punch AI]
type = ChangeState
Triggerall = var(22)=0
value = 300
triggerall = AILevel && numenemy && roundstate=2 && StateType != A && P2statetype != A && P2statetype != C
triggerall = (p2bodydist x = [0, 30]) && p2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (100 * (AIlevel ** 2 / 64.0))
trigger2 = ((stateno = [200,210]))&& movehit && var(55)
trigger2 = random < 350
;------------------------------------------------------------------------------
[State -1, Crouching Low Punch]
type = ChangeState
Triggerall = var(22)=0
value = 400
triggerall = AILevel && numenemy && roundstate=2 && StateType != A
triggerall = (p2bodydist x = [50, 200]) && (p2bodydist y = [-50,25]) && P2statetype != A && P2statetype != L && !(enemynear, hitfall)
trigger1 = ctrl && random < (ailevel * 100)/8
trigger2 = stateno = [100,101]
;-------------------------------------------------------------------------------
[State -1, Jumping Low Punch]
type = ChangeState
Triggerall = var(22)=0
value = 600
triggerall = AILevel && numenemy&&roundstate=2&&statetype = A && (p2bodydist x = [0,60]) && (p2bodydist y = [ -50, 50]) && p2statetype != L
trigger1 = ctrl && random < (500 * (AIlevel ** 2 / 64.0))
;---------------------------------------------------------------------------
[State -1, Jumping Medium Punch]
type = ChangeState
Triggerall = var(22)=0
value = 610
triggerall = numhelper(1280)=0
triggerall = AILevel && numenemy&&roundstate=2&&statetype = A && (p2bodydist x = [0, 70]) && (p2bodydist y = [ -50, 50]) && p2statetype != L
trigger1 = ctrl && random < (ifelse((vel x > 0 && p2statetype = A), 250, 125) * (AIlevel ** 2 / 64.0))
trigger2 = (stateno = [600,602])&& movehit && var(55)=2 && random < 250
;---------------------------------------------------------------------------
[State -1, Jumping High Punch]
type = ChangeState
Triggerall = var(22)=0
value = 620
triggerall = AILevel && numenemy&&roundstate=2&&statetype = A && (p2bodydist x = [0, 100]) && (p2bodydist y = [ -80, 50]) && p2statetype != L
trigger1 = ctrl && random < (150 * (AIlevel ** 2 / 64.0)) && !(enemynear, hitfall)
trigger2 = (stateno = [600,601])&& movehit && var(55)=2 && random < 700
;---------------------------------------------------------------------------------
[State -1, run]
type = changestate
Triggerall = var(22)=0
value = 100
trigger1 = AIlevel && numenemy
trigger1 = statetype = S && roundstate = 2 && ctrl && random < (300 * (AIlevel ** 2 / 64.0))
trigger1 = (stateno != [100, 105]) && enemynear, movetype != A && p2bodydist x > 120
;-------------------------------------------------------------------------------------------
[State -1, Jump]
type = changestate
value = 40
triggerall = AIlevel && numenemy&&random < (50 * (AIlevel ** 2 / 64.0))
triggerall = roundstate = 2 && statetype != A
triggerall = enemynear, movetype = A && p2bodydist x < 160 && enemynear, hitdefattr = SC, AT
trigger1=ctrl
;-------------------------------------------------------------------------------
[State -1, Modo-ozaru]
type = changestate
Triggerall = var(22)=0
value = 700
trigger1 = AIlevel && numenemy && random < (ailevel * 100)/4
trigger1 = roundstate = 2 && statetype != A && ctrl
trigger1 = power =3000
;-------------------------------------------------------------------------------------------------------
;-------------------------------------------------------------------------------
[State -1, powercharge]
type = changestate
Triggerall = var(22)=0
value = 500
trigger1 = AIlevel && numenemy
trigger1 = roundstate = 2 && statetype != A && ctrl
trigger1 = power < const(data.power) && power < powermax && !var(20)
trigger1 = random < (100 * (AIlevel ** 2 / 64.0)) && !inguarddist && p2movetype != A && p2dist x >= 100
;-------------------------------------------------------------------------------------------------------
[State -1, airrecover]
type=changestate
value=ifelse((pos y>=-20),5200,5210)
triggerall= AILevel && numenemy
triggerall= roundstate=2 && stateno=5050
trigger1= vel y>-1 && alive && canrecover && random < (350 * (AIlevel ** 2 / 64.0))
