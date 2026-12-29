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
[Command]
name = "Super Jump"
command = ~D,U
time = 10
;-| Special Motions |------------------------------------------------------
[command]
name = "Especial 5"
command = ~D,B,c
time = 15

b = b
[command]
name = "Especial 3"
command = ~D,B,b
time = 15

c = c
[command]
name = "Especial 1"
command = ~D,B,a
time = 15

[command]
name = "Especial 4"
command = ~D,F,b
time = 15

[command]
name = "Especial 6"
command = ~D,F,c
time = 15

[command]
name = "Especial 2"
command = ~D,F,a
time = 15

[command]
name = "Especial 7"
command = a+b
time = 15

[command]
name = "Especial 8"
command = b+c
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
;---------------------------------------------------------------------------
; Transform
[State -1, Z]
type = ChangeState
Triggerall = numhelper(986)=0
Triggerall = numhelper(985)=0
value = 900
triggerall = command = "z"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Z
[State -1, Z]
type = ChangeState
Triggerall = numhelper(985)=1
value = 905
triggerall = command = "z"
trigger1 = ctrl
;===========================================================================
;===========================================================================
[State -1, Super2]
type = ChangeState
value = 3500
triggerall = numhelper(985)=1
Triggerall = teammode != simul
triggerall = power >= 3000
triggerall = command = "x"
trigger1 = (statetype = s) && ctrl
;===========================================================================
[State -1, Super]
type = ChangeState
value = 3000
triggerall = numhelper(985)=0
Triggerall = teammode != simul
triggerall = power >= 3000
triggerall = command = "x"
trigger1 = (statetype = s) && ctrl
;===========================================================================
[State -1, Super Dash]
type = ChangeState
value = 4800
triggerall = power >= 500
triggerall = command = "y"
trigger1 = (statetype = s) && ctrl
;---------------------------------------------------------------------------
[State -1, Especial 1 Transform]
type = ChangeState
value = cond(pos y >= 0,1300,1301)
triggerall = numhelper(985)=0
triggerall = power >= 1500
triggerall = command = "Especial 5"
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 240 && movecontact
trigger7 = stateno = 300 && movecontact
trigger8 = stateno = 310 && movecontact
trigger9 = stateno = 320 && movecontact
trigger10 = stateno = 330 && movecontact
trigger11 = stateno = 340 && movecontact
trigger12 = stateno = 260 && movecontact
trigger13 = stateno = 270 && movecontact
trigger14 = stateno = 360 && movecontact
trigger15 = stateno = 370 && movecontact
trigger16 = stateno = 375 && movecontact
trigger17 = stateno = 600 && movecontact
trigger18 = stateno = 610 && movecontact
trigger19 = stateno = 620 && movecontact
trigger20 = stateno = 630 && movecontact
trigger21 = stateno = 700 && movecontact
trigger22 = stateno = 710 && movecontact
trigger23 = stateno = 720 && movecontact
trigger24 = stateno = 640 && movecontact
;---------------------------------------------------------------------------
[State -1, Especial 1]
type = ChangeState
value = 1000
triggerall = power >= 1000
triggerall = command = "Especial 1"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 240 && movecontact
trigger7 = stateno = 300 && movecontact
trigger8 = stateno = 310 && movecontact
trigger9 = stateno = 320 && movecontact
trigger10 = stateno = 330 && movecontact
trigger12 = stateno = 340 && movecontact
trigger13 = stateno = 260 && movecontact
trigger14 = stateno = 270 && movecontact
trigger15 = stateno = 360 && movecontact
trigger16 = stateno = 370 && movecontact
trigger17 = stateno = 375 && movecontact
;---------------------------------------------------------------------------
[State -1, Especial 2]
type = ChangeState
value = 1050
Triggerall = numhelper(986)=0
Triggerall = numhelper(985)=0
triggerall = power >= 1000
triggerall = command = "Especial 2"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 240 && movecontact
trigger7 = stateno = 300 && movecontact
trigger8 = stateno = 310 && movecontact
trigger9 = stateno = 320 && movecontact
trigger10 = stateno = 330 && movecontact
trigger12 = stateno = 340 && movecontact
trigger13 = stateno = 260 && movecontact
trigger14 = stateno = 270 && movecontact
trigger15 = stateno = 360 && movecontact
trigger16 = stateno = 370 && movecontact
trigger17 = stateno = 375 && movecontact

;---------------------------------------------------------------------------
[State -1, Especial 2 - Transform]
type = ChangeState
value = 2500
Triggerall = numhelper(985)=1
triggerall = power >= 1000
triggerall = command = "Especial 2"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 240 && movecontact
trigger7 = stateno = 300 && movecontact
trigger8 = stateno = 310 && movecontact
trigger9 = stateno = 320 && movecontact
trigger10 = stateno = 330 && movecontact
trigger12 = stateno = 340 && movecontact
trigger13 = stateno = 260 && movecontact
trigger14 = stateno = 270 && movecontact
trigger15 = stateno = 360 && movecontact
trigger16 = stateno = 370 && movecontact
trigger17 = stateno = 375 && movecontact
;---------------------------------------------------------------------------
[State -1, Especial 3]
type = ChangeState
value = 1100
triggerall = power >= 1000
triggerall = command = "Especial 3"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 240 && movecontact
trigger7 = stateno = 300 && movecontact
trigger8 = stateno = 310 && movecontact
trigger9 = stateno = 320 && movecontact
trigger10 = stateno = 330 && movecontact
trigger12 = stateno = 340 && movecontact
trigger13 = stateno = 260 && movecontact
trigger14 = stateno = 270 && movecontact
trigger15 = stateno = 360 && movecontact
trigger16 = stateno = 370 && movecontact
trigger17 = stateno = 375 && movecontact
;------------------------------------
[State -1, Especial 4]
type = ChangeState
value = 1700
triggerall = power >= 1500
triggerall = command = "Especial 4"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 240 && movecontact
trigger7 = stateno = 300 && movecontact
trigger8 = stateno = 310 && movecontact
trigger9 = stateno = 320 && movecontact
trigger10 = stateno = 330 && movecontact
trigger12 = stateno = 340 && movecontact
trigger13 = stateno = 260 && movecontact
trigger14 = stateno = 270 && movecontact
trigger15 = stateno = 360 && movecontact
trigger16 = stateno = 370 && movecontact
trigger17 = stateno = 375 && movecontact
;---------------------------------------------------------------------------
[State -1, Especial 5]
type = ChangeState
value = 1200
triggerall = numhelper(985)=1
triggerall = power >= 2000
triggerall = command = "Especial 5"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 240 && movecontact
trigger7 = stateno = 300 && movecontact
trigger8 = stateno = 310 && movecontact
trigger9 = stateno = 320 && movecontact
trigger10 = stateno = 330 && movecontact
trigger12 = stateno = 340 && movecontact
trigger13 = stateno = 260 && movecontact
trigger14 = stateno = 270 && movecontact
trigger15 = stateno = 360 && movecontact
trigger16 = stateno = 370 && movecontact
trigger17 = stateno = 375 && movecontact
;---------------------------------------------------------------------------
[State -1, Especial 5 - Aereo]
type = ChangeState
value = 1205
triggerall = numhelper(985)=1
triggerall = power >= 2000
triggerall = command = "Especial 5"
trigger1 = (statetype = a) && ctrl
trigger2 = stateno = 600 && movecontact
trigger3 = stateno = 610 && movecontact
trigger4 = stateno = 620 && movecontact
trigger5 = stateno = 630 && movecontact
trigger6 = stateno = 700 && movecontact
trigger7 = stateno = 710 && movecontact
trigger8 = stateno = 720 && movecontact
trigger9 = stateno = 640 && movecontact
;----------------------------------
[State -1, Especial 6]
type = ChangeState
value = 1250
triggerall = power >=1250
triggerall = command = "Especial 6"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 240 && movecontact
trigger7 = stateno = 300 && movecontact
trigger8 = stateno = 310 && movecontact
trigger9 = stateno = 320 && movecontact
trigger10 = stateno = 330 && movecontact
trigger12 = stateno = 340 && movecontact
trigger13 = stateno = 260 && movecontact
trigger14 = stateno = 270 && movecontact
trigger15 = stateno = 360 && movecontact
trigger16 = stateno = 370 && movecontact
trigger17 = stateno = 375 && movecontact
;----------------------------------
[State -1, Especial 7]
type = ChangeState
value = 1900
triggerall = power >= 2000
triggerall = command = "Especial 7"
trigger1 = (statetype = s) && ctrl
;----------------------------------
[State -1, Especial 8]
type = ChangeState
value = 2100
triggerall = power >= 1000
triggerall = command = "Especial 8"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 240 && movecontact
trigger7 = stateno = 300 && movecontact
trigger8 = stateno = 310 && movecontact
trigger9 = stateno = 320 && movecontact
trigger10 = stateno = 330 && movecontact
trigger12 = stateno = 340 && movecontact
trigger13 = stateno = 260 && movecontact
trigger14 = stateno = 270 && movecontact
trigger15 = stateno = 360 && movecontact
trigger16 = stateno = 370 && movecontact
trigger17 = stateno = 375 && movecontact
trigger18 = stateno = 250 && movecontact
;----------------------------------
[State -1, Especial 8 - Aereo]
type = ChangeState
value = 2105
triggerall = power >= 1000
triggerall = command = "Especial 8"
trigger1 = (statetype = a) && ctrl
trigger2 = stateno = 600 && movecontact
trigger3 = stateno = 610 && movecontact
trigger4 = stateno = 620 && movecontact
trigger5 = stateno = 630 && movecontact
trigger6 = stateno = 700 && movecontact
trigger7 = stateno = 710 && movecontact
trigger8 = stateno = 720 && movecontact
trigger9 = stateno = 640 && movecontact
;---------------------------------------------------------------------------
; Salto Aereo
[State -1, Salto Aereo]
type = ChangeState
value = 90
triggerall = Pos Y >= -150
triggerall = time > 20
trigger1 = command = "holdup"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Run Fwd
[State -1, Correr]
type = ChangeState
value = 100
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
; Run Back
[State -1, Para atras]
type = ChangeState
value = 105
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl
;-----------------------------------------------------------------------------
[State -1, AirDash Adelante]
type = ChangeState
value = 110
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = ctrl
;-----------------------------------------------------------------------------
[State -1, AirDash Atras]
type = ChangeState
value = 112
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
Triggerall = power < 3000
value = 500
triggerall = command = "s"
Trigger1 = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Combo A
[State -1, Combo A]
type = ChangeState
value = 200
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; A - Agachado
[State -1, A - Agachado]
type = ChangeState
value = 260
triggerall = command = "a"
trigger1 = statetype = C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Combo B
[State -1, Combo B]
type = ChangeState
value = 300
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; B - Agachado
[State -1, B - Agachado]
type = ChangeState
value = 360
triggerall = command = "b"
trigger1 = statetype = C
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Combo C]
type = ChangeState
value = 400
triggerall = command = "c"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; C - Agachado
[State -1, C - Agachado]
type = ChangeState
value = 420
triggerall = power >= 500
trigger1 = numhelper(421) = 0
triggerall = command = "c"
trigger1 = statetype = C
trigger1 = ctrl
;---------------------------------------------------------------------------
; Air Spin Dash 
[State -1, Spin Dash]
type = ChangeState
value = 850
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Combo A Aereo
[State -1, Combo A Aereo]
type = ChangeState
value = 600
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Combo B Aereo
[State -1, Combo B Aereo]
type = ChangeState
value = 700
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Skill C Aereo
[State -1, Skill C Aereo]
type = ChangeState
value = 800
triggerall = command = "c"
trigger1 = statetype = A
trigger1 = ctrl
