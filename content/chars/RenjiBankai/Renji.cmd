;-| Button Remapping |-----------------------------------------------------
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
command.buffer.time = 1

;-| Super Motions |--------------------------------------------------------
[command]
name = "Renji Super Combo"
command = ~D,F,a
time = 15

;-| Special Motions |------------------------------------------------------
[command]
name = "Renjis Bankai Combo"
command = ~D,B,b
time = 15

[command]
name = "Renjis Bankai Combo"
command = ~D,F,b
time = 15

[command]
name = "Bankai Beam"
command = ~D,F,c
time = 15

[command]
name = "Bankai Beam"
command = ~D,B,c
time = 15

;-| Artificial Intelligence |----------------------------------------------
[Command]
name = "cpu1"
command = U, D, F
time = 1

[Command]
name = "cpu2"
command = U, B, F
time = 1

[Command]
name = "cpu3"
command = U, D, D
time = 1

[Command]
name = "cpu4"
command = F, B, U
time = 1

[Command]
name = "cpu5"
command = U, F, U, B
time = 1

[Command]
name = "cpu6"
command = U, D, B
time = 1

[Command]
name = "cpu7"
command = F, F, B
time = 1

[Command]
name = "cpu8"
command = U, D, U
time = 1

[Command]
name = "cpu9"
command = F, B, B
time = 1

[Command]
name = "cpu10"
command = F, F, B, B
time = 1

[Command]
name = "cpu11"
command = U, U, F
time = 1

[Command]
name = "cpu12"
command = U, B, B
time = 1

[Command]
name = "cpu13"
command = U, B, F, F
time = 1

[Command]
name = "cpu14"
command = U, F, B, U
time = 1

[Command]
name = "cpu15"
command = U, B, F, U
time = 1

[Command]
name = "cpu16"
command = U, B, B, B
time = 1

[Command]
name = "cpu17"
command = U, D, B, F
time = 1

[Command]
name = "cpu18"
command = U, D, B, D
time = 1

[Command]
name = "cpu19"
command = U, D, F, U
time = 1

[Command]
name = "cpu20"
command = U, D, U, B
time = 1

[Command]
name = "cpu21"
command = U, D, F, F
time = 1

[Command]
name = "cpu22"
command = F, F, F, F
time = 1

[Command]
name = "cpu23"
command = U, U, U, D
time = 1

[Command]
name = "cpu24"
command = B, B, B
time = 1

[Command]
name = "cpu25"
command = D, D, D, D
time = 1

[Command]
name = "cpu26"
command = D, D, D
time = 1

[Command]
name = "cpu27"
command = F, F, F
time = 1

[Command]
name = "cpu28"
command = U, U, U
time = 1

[Command]
name = "cpu29"
command = U, U, B, B
time = 1

[Command]
name = "cpu30"
command = D, D, F, F
time = 1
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
[State -1, AI TRIGGER]
type = Varset
triggerall = RoundState = 2
trigger1 = command = "cpu1"
trigger2 = command = "cpu2"

v = 7
value = 1

;Renji Super Combo
[State -1, Renji Super Combo]
type = ChangeState
value = 1400
triggerall = command = "Renji Super Combo"
triggerall = var(7) !=1
trigger1 = (statetype = s) && ctrl
triggerall = power>= 3000
Trigger2 = MoveContact
Trigger2 = Stateno = 200
Trigger3 = MoveContact
Trigger3 = Stateno = 210
Trigger4 = MoveContact
Trigger4 = Stateno = 220
Trigger5 = MoveContact
Trigger5 = Stateno = 230
Trigger6 = MoveContact
Trigger6 = Stateno = 240

[State -1, AI]
type = Changestate
value = 1400
triggerall = var(7)
triggerall = !Win
triggerall = StateType != A
triggerall = P2BodyDist X >= 8
triggerall = StateType = S
trigger1 = ctrl
trigger1 = Random <= 100
triggerall = power>= 3000

;Bankai Beam
[State -1, Bankai Beam]
type = ChangeState
value = 1300
triggerall = command = "Bankai Beam"
triggerall = var(7) !=1
trigger1 = (statetype = s) && ctrl
triggerall = power>= 2000 
Trigger2 = MoveContact
Trigger2 = Stateno = 200
Trigger3 = MoveContact
Trigger3 = Stateno = 210
Trigger4 = MoveContact
Trigger4 = Stateno = 220
Trigger5 = MoveContact
Trigger5 = Stateno = 230
Trigger6 = MoveContact
Trigger6 = Stateno = 240

[State -1, AI]
type = Changestate
value = 1300
triggerall = var(7)
triggerall = !Win
triggerall = StateType != A
triggerall = P2BodyDist X >= 8
triggerall = StateType = S
trigger1 = ctrl
trigger1 = Random <= 100
triggerall = power>= 2000

;Renjis Bankai Combo
[State -1, Renjis Bankai Combo]
type = ChangeState
value = 1200
triggerall = command = "Renjis Bankai Combo"
triggerall = var(7) !=1
trigger1 = (statetype = s) && ctrl
triggerall = power>= 1000
Trigger2 = MoveContact
Trigger2 = Stateno = 200
Trigger3 = MoveContact
Trigger3 = Stateno = 210
Trigger4 = MoveContact
Trigger4 = Stateno = 220
Trigger5 = MoveContact
Trigger5 = Stateno = 230
Trigger6 = MoveContact
Trigger6 = Stateno = 240

[State -1, AI]
type = Changestate
value = 1200
triggerall = var(7)
triggerall = !Win
triggerall = StateType != A
triggerall = P2BodyDist X >= 8
triggerall = StateType = S
trigger1 = ctrl
trigger1 = Random <= 100
triggerall = power>= 1000

;===========================================================================
;---------------------------------------------------------------------------

;===========================================================================
;---------------------------------------------------------------------------
[State -1, powercharge]
type = Changestate
value = 1000
trigger1 = power<const(data.power) || power<powermax
trigger1 = command = "hold_a" && command = "hold_b"
triggerall = var(7) !=1
trigger1 = statetype = S && ctrl

[State -1, AI]
type = Changestate
value = 1000
triggerall = var(7)
triggerall = !Win
triggerall = StateType != A
triggerall = P2BodyDist X >= 8
triggerall = StateType = S
trigger1 = ctrl
trigger1 = Random <= 10

; Run Fwd
[State -1, Run Fwd]
type = ChangeState
value = 100
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
; Run Back
[State -1, Run Back]
type = ChangeState
value = 105
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl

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

;===========================================================================
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
Triggerall = power < 3000
value = 115
triggerall = command = "s"
Trigger1 = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Stand Light Punch
[State -1, Stand Light Punch]
type = ChangeState
value = 200
triggerall = command = "x"
triggerall = command != "holddown"
triggerall = var(7) !=1
trigger1 = statetype = S
trigger1 = ctrl
Trigger2 = MoveContact
Trigger2 = Stateno = 400
Trigger3 = MoveContact
Trigger3 = Stateno = 410
Trigger4 = MoveContact
Trigger4 = Stateno = 420
Trigger5 = MoveContact
Trigger5 = Stateno = 430
Trigger6 = MoveContact
Trigger6 = Stateno = 440

[State -1, AI]
type = ChangeState
triggerall = var(7)
triggerall = random >= 100
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 0
triggerall = P2bodydist X <= 30
trigger1 = ctrl
value = 200

;---------------------------------------------------------------------------
; Stand Medium Punch
[State -1, Stand Medium Punch]
type = ChangeState
value = 210
triggerall = command = "y"
triggerall = command != "holddown"
triggerall = var(7) !=1
trigger1 = statetype = S
trigger1 = ctrl
Trigger2 = MoveContact
Trigger2 = Stateno = 200
Trigger3 = MoveContact
Trigger3 = Stateno = 400
Trigger4 = MoveContact
Trigger4 = Stateno = 410
Trigger5 = MoveContact
Trigger5 = Stateno = 420
Trigger6 = MoveContact
Trigger6 = Stateno = 430
Trigger7 = MoveContact
Trigger7 = Stateno = 440

[State -1, AI]
type = ChangeState
triggerall = var(7)
triggerall = random >= 100
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 0
triggerall = P2bodydist X <= 30
trigger1 = ctrl
Trigger2 = MoveContact
Trigger2 = Stateno = 200
value = 210

;---------------------------------------------------------------------------
; Stand Strong Punch
[State -1, Stand Strong Punch]
type = ChangeState
value = 220
triggerall = command = "z"
triggerall = command != "holddown"
triggerall = var(7) !=1
trigger1 = statetype = S
trigger1 = ctrl
Trigger2 = MoveContact
Trigger2 = Stateno = 210
Trigger3 = MoveContact
Trigger3 = Stateno = 400
Trigger4 = MoveContact
Trigger4 = Stateno = 410
Trigger5 = MoveContact
Trigger5 = Stateno = 420
Trigger6 = MoveContact
Trigger6 = Stateno = 430
Trigger7 = MoveContact
Trigger7 = Stateno = 440

[State -1, AI]
type = ChangeState
triggerall = var(7)
triggerall = random >= 100
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 0
triggerall = P2bodydist X <= 30
trigger1 = ctrl
Trigger2 = MoveContact
Trigger2 = Stateno = 210
value = 220

;---------------------------------------------------------------------------
; Stand Light Kick
[State -1, Stand Light Kick]
type = ChangeState
value = 230
triggerall = command = "a"
triggerall = command != "holddown"
triggerall = var(7) !=1
trigger1 = statetype = S
trigger1 = ctrl
Trigger2 = MoveContact
Trigger2 = Stateno = 200
Trigger3 = MoveContact
Trigger3 = Stateno = 400
Trigger4 = MoveContact
Trigger4 = Stateno = 410
Trigger5 = MoveContact
Trigger5 = Stateno = 420
Trigger6 = MoveContact
Trigger6 = Stateno = 430
Trigger7 = MoveContact
Trigger7 = Stateno = 440

[State -1, AI]
type = ChangeState
triggerall = var(7)
triggerall = random >= 100
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 0
triggerall = P2bodydist X <= 30
trigger1 = ctrl
Trigger2 = MoveContact
Trigger2 = Stateno = 220
value = 230

;---------------------------------------------------------------------------
; Standing Medium Kick
[State -1, Standing Medium Kick]
type = ChangeState
value = 240
triggerall = command = "b"
triggerall = command != "holddown"
triggerall = var(7) !=1
trigger1 = statetype = S
trigger1 = ctrl
Trigger2 = MoveContact
Trigger2 = Stateno = 230
Trigger3 = MoveContact
Trigger3 = Stateno = 400
Trigger4 = MoveContact
Trigger4 = Stateno = 410
Trigger5 = MoveContact
Trigger5 = Stateno = 420
Trigger6 = MoveContact
Trigger6 = Stateno = 430
Trigger7 = MoveContact
Trigger7 = Stateno = 440

[State -1, AI]
type = ChangeState
triggerall = var(7)
triggerall = random >= 100
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 0
triggerall = P2bodydist X <= 30
trigger1 = ctrl
Trigger2 = MoveContact
Trigger2 = Stateno = 230
value = 240

;---------------------------------------------------------------------------
; Standing Strong Kick
[State -1, Standing Strong Kick]
type = ChangeState
value = 250
triggerall = command = "c"
triggerall = command != "holddown"
triggerall = var(7) !=1
trigger1 = statetype = S
trigger1 = ctrl
Trigger2 = MoveContact
Trigger2 = Stateno = 200
Trigger3 = MoveContact
Trigger3 = Stateno = 210
Trigger4 = MoveContact
Trigger4 = Stateno = 220
Trigger5 = MoveContact
Trigger5 = Stateno = 230
Trigger6 = MoveContact
Trigger6 = Stateno = 240

[State -1, AI]
type = Changestate
value = 250
triggerall = var(7)
triggerall = !Win
triggerall = StateType != A
triggerall = P2BodyDist X >= 8
triggerall = StateType = S
trigger1 = ctrl
trigger1 = Random <= 50

;---------------------------------------------------------------------------
; Crouching Light Punch
[State -1, Crouching Light Punch]
type = ChangeState
value = 400
triggerall = command = "x"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
Trigger2 = MoveContact
Trigger2 = Stateno = 200
Trigger3 = MoveContact
Trigger3 = Stateno = 210
Trigger4 = MoveContact
Trigger4 = Stateno = 220
Trigger5 = MoveContact
Trigger5 = Stateno = 230
Trigger6 = MoveContact
Trigger6 = Stateno = 240

;---------------------------------------------------------------------------
; Crouching Medium Punch
[State -1, Crouching Medium Punch]
type = ChangeState
value = 410
triggerall = command = "y"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
Trigger2 = MoveContact
Trigger2 = Stateno = 200
Trigger3 = MoveContact
Trigger3 = Stateno = 210
Trigger4 = MoveContact
Trigger4 = Stateno = 220
Trigger5 = MoveContact
Trigger5 = Stateno = 230
Trigger6 = MoveContact
Trigger6 = Stateno = 240

;---------------------------------------------------------------------------
; Crouching Strong Punch
[State -1, Crouching Strong Punch]
type = ChangeState
value = 420
triggerall = command = "z"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
Trigger2 = MoveContact
Trigger2 = Stateno = 200
Trigger3 = MoveContact
Trigger3 = Stateno = 210
Trigger4 = MoveContact
Trigger4 = Stateno = 220
Trigger5 = MoveContact
Trigger5 = Stateno = 230
Trigger6 = MoveContact
Trigger6 = Stateno = 240

;---------------------------------------------------------------------------
; Crouching Light Kick
[State -1, Crouching Light Kick]
type = ChangeState
value = 430
triggerall = command = "a"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
Trigger2 = MoveContact
Trigger2 = Stateno = 200
Trigger3 = MoveContact
Trigger3 = Stateno = 210
Trigger4 = MoveContact
Trigger4 = Stateno = 220
Trigger5 = MoveContact
Trigger5 = Stateno = 230
Trigger6 = MoveContact
Trigger6 = Stateno = 240

;---------------------------------------------------------------------------
; Crouching Medium Kick
[State -1, Crouching Medium Kick]
type = ChangeState
value = 440
triggerall = command = "b"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
Trigger2 = MoveContact
Trigger2 = Stateno = 200
Trigger3 = MoveContact
Trigger3 = Stateno = 210
Trigger4 = MoveContact
Trigger4 = Stateno = 220
Trigger5 = MoveContact
Trigger5 = Stateno = 230
Trigger6 = MoveContact
Trigger6 = Stateno = 240

;---------------------------------------------------------------------------
; Crouching Strong Kick
[State -1, Crouching Strong Kick]
type = ChangeState
value = 450
triggerall = command = "c"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
Trigger2 = MoveContact
Trigger2 = Stateno = 200
Trigger3 = MoveContact
Trigger3 = Stateno = 210
Trigger4 = MoveContact
Trigger4 = Stateno = 220
Trigger5 = MoveContact
Trigger5 = Stateno = 230
Trigger6 = MoveContact
Trigger6 = Stateno = 240

;---------------------------------------------------------------------------
; Jump Light Punch
[State -1, Jump Light Punch]
type = ChangeState
value = 600
triggerall = command = "x"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Jump Medium Punch
[State -1, Jump Medium Punch]
type = ChangeState
value = 610
triggerall = command = "y"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Jump Strong Punch
[State -1, Jump Strong Punch]
type = ChangeState
value = 620
triggerall = command = "z"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Jump Light Kick
[State -1, Jump Light Kick]
type = ChangeState
value = 630
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Jump Medium Kick
[State -1, Jump Medium Kick]
type = ChangeState
value = 640
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Jump Strong Kick
[State -1, Jump Strong Kick]
type = ChangeState
value = 650
triggerall = command = "c"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
