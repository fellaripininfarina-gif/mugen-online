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

;----- AI commands -----------------------------------------------------

[Command]
name = "AI_1"
command = D,D,D,F,F,F,a+b+c+x+y+z
time = 1

[Command]
name = "AI_2"
command = D,D,D,F,F,U,a+b+c+x+y+z
time = 1

[Command]
name = "AI_3"
command = D,D,D,F,F,UF,a+b+c+x+y+z
time = 1

[Command]
name = "AI_4"
command = D,D,D,F,F,D,a+b+c+x+y+z
time = 1

[Command]
name = "AI_5"
command = D,D,D,F,F,DF,a+b+c+x+y+z
time = 1

[Command]
name = "AI_6"
command = D,D,D,F,F,B,a+b+c+x+y+z
time = 1

[Command]
name = "AI_7"
command = D,D,D,F,F,DB,a+b+c+x+y+z
time = 1

[Command]
name = "AI_8"
command = D,D,D,F,F,UB,a+b+c+x+y+z
time = 1

[Command]
name = "AI_9"
command = D,D,D,F,U,F,a+b+c+x+y+z
time = 1

[Command]
name = "AI_10"
command = D,D,D,F,UF,F,a+b+c+x+y+z
time = 1

[Command]
name = "AI_11"
command = D,D,D,F,DF,F,a+b+c+x+y+z
time = 1

[Command]
name = "AI_12"
command = D,D,D,F,D,F,a+b+c+x+y+z
time = 1

[Command]
name = "AI_13"
command = D,D,D,F,DB,F,a+b+c+x+y+z
time = 1

[Command]
name = "AI_14"
command = D,D,D,F,B,F,a+b+c+x+y+z
time = 1

;-| Super Motions |--------------------------------------------------------

;-| Special Motions |------------------------------------------------------
[Command]
name = "QCB_A"
command = D,DB,B,a
time = 15
[Command]
name = "Air_Slicer_Double"
command = D,DB,B,b
time = 15
[Command]
name = "QCB_C"
command = D,DB,B,c
time = 15
[Command]
name = "QCB_X"
command = D,DB,B,x
time = 15
[Command]
name = "QCB_Y"
command = D,DB,B,y
time = 15
[Command]
name = "QCB_Z"
command = D,DB,B,z
time = 15
[Command]
name = "QCF_A"
command = D,DF,F,a
time = 15
[Command]
name = "QCF_B"
command = D,DF,F,b
time = 15
[Command]
name = "QCF_C"
command = D,DF,F,c
time = 15
[Command]
name = "QCF_X"
command = D,DF,F,x
time = 15
[Command]
name = "One_hand_slicer"
command = ~D,DF,F,a
time = 15
[Command]
name = "Air_Slicer"
command = ~D,DF,F,b
time = 15
[Command]
name = "Ground_Slicer"
command = ~D,DF,F,c
time = 20
[Command]
name = "Ground_Slicer_Special"
command = ~D,DB,B,c
time = 20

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
;Run Fwd
;ダッシュ
[State -1, Run Fwd]
type = ChangeState
value = 100
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Run Back
[State -1, Run Back]
type = ChangeState
value = 105
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl

;===========================================================================
;Ground slicer special
[State -1, Ground Slicer Special]
type = ChangeState
value = 420
triggerall = var(59) != 1
triggerall =  power >= 1000
triggerall = command = "Ground_Slicer_Special"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl 

;---------------------------------------------------------------------------
;Ground slicer
[State -1, Ground Slicer]
type = ChangeState
value = 410
triggerall = var(59) != 1
triggerall =  power >= 500
triggerall = command = "Ground_Slicer"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl

 ;---------------------------------------------------------------------------
;Air Slicer Double
[State -1, Air slicer double]
type = ChangeState
value = 330
triggerall = var(59) != 1
triggerall =  life <= 200
triggerall =  power >= 3000 
trigger1 = command = "Air_Slicer_Double"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Air Slicer
[State -1, Stand Light Kick]
type = ChangeState
value = 300
triggerall = var(59) != 1
triggerall =  power >= 2000 
trigger1 = command = "Air_Slicer"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;air slicer one hand
[State -1, Stand Strong Punch]
type = ChangeState
value = 250
triggerall = var(59) != 1
triggerall =  power >= 500
triggerall = command = "One_hand_slicer"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Stand Light Punch
[State -1, Stand Light Punch]
type = ChangeState
value = 200
triggerall = var(59) != 1
triggerall = command = "b"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Stand Strong Punch
[State -1, Stand Strong Punch]
type = ChangeState
value = 210
triggerall = var(59) != 1
triggerall = command = "b" 
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = (stateno = 200) && time > 8

;---------------------------------------------------------------------------
;Stand Strong Punch
[State -1, Stand Strong Punch]
type = ChangeState
value = 220
triggerall = var(59) != 1
triggerall = command = "b"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = (stateno = 210) && time > 10

;---------------------------------------------------------------------------
;Stand Light Punch
[State -1, Stand Light Punch]
type = ChangeState
value = 200
triggerall = var(59) != 1
triggerall = command = "a"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Stand Strong Punch
[State -1, Stand Strong Punch]
type = ChangeState
value = 210
triggerall = var(59) != 1
triggerall = command = "a" 
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = (stateno = 200) && time > 8

;---------------------------------------------------------------------------
;Crouching Punch
[State -1, Crouching Light Punch]
type = ChangeState
value = 400
triggerall = var(59) != 1
triggerall = command = "a"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = (stateno = 210) && time > 8

;---------------------------------------------------------------------------
;Stand Strong Punch
;立ち強パンチ
[State -1, Stand Strong Punch]
type = ChangeState
value = 230
triggerall = var(59) != 1
triggerall =  power >= 500
triggerall = command = "x"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Triple air shot
[State -1, Stand Light Kick]
type = ChangeState
value = 260
triggerall = var(59) != 1
trigger1 = command = "c"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Chakra charge
[State -1, Chakra charge]
type = ChangeState
value = 270
triggerall =  power < 3000
trigger1 = command = "s"
trigger1 = statetype != A
trigger1 = ctrl

 ;---------------------------------------------------------------------------
;Kawarimi
[State -1, Chakra charge]
type = ChangeState
value = 320
triggerall = var(59) != 1
triggerall =  power >= 500
trigger1 = command = "s"
trigger1 = statetype = S
trigger1 = ctrl 

;---------------------------------------------------------------------------
;Crouching Punch
[State -1, Crouching Light Punch]
type = ChangeState
value = 400
triggerall = var(59) != 1
triggerall =  power >= 500
triggerall = command = "b"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
trigger2 = (stateno = 210) && time > 8
;---------------------------------------------------------------------------
;Crouching Punch
[State -1, Crouching Light Punch]
type = ChangeState
value = 400
triggerall = var(59) != 1
triggerall = command = "a"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
trigger2 = (stateno = 210) && time > 8

;---------------------------------------------------------------------------
;Jump Punch
[State -1, Jump Light Punch]
type = ChangeState
value = 600
triggerall = var(59) != 1
triggerall = command = "b" 
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
;Jump Punch
[State -1, Jump Light Punch]
type = ChangeState
value = 600
triggerall = command = "a" 
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
;----------------- AI activattion --------------------------
[State -1]
type = VarSet
trigger1 = command = "AI_1"
trigger2 = command = "AI_2"
trigger3 = command = "AI_3"
trigger4 = command = "AI_4"
trigger5 = command = "AI_5"
trigger6 = command = "AI_6"
trigger7 = command = "AI_7"
trigger8 = command = "AI_8"
trigger9 = command = "AI_9"
trigger10 = command = "AI_10"
trigger11 = command = "AI_11"
trigger12 = command = "AI_12"
trigger13 = command = "AI_13"
trigger14 = command = "AI_14"
v = 59
value = 1
;AI hitac ---------------------------------------------------
[State -1, AI direct]
type = ChangeState
triggerall = var(59) = 1
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 0
triggerall = P2bodydist X <= 20
triggerall = random <=1000
trigger1 = p2statetype != L
trigger1 = ctrl = 1
value = 200

[State -1, AI hook]
type = ChangeState
triggerall = var(59) = 1
triggerall = random <= 1000
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 0
triggerall = P2bodydist X <= 20
trigger1 = p2statetype != L
trigger1 = ctrl = 1
Trigger2 = Stateno = 200 && movehit
value = 210

[State -1, AI slicer]
type = ChangeState
triggerall = random <= 80
triggerall = var(59) = 1
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 0
triggerall = P2bodydist X <= 50
triggerall = random <=1000
trigger1 = p2statetype != L
trigger1 = ctrl = 1
Trigger2 = Stateno = 210 && movehit
value = 220

[State -1, AI slicer light]
type = ChangeState
triggerall = random <= 80
triggerall = var(59) = 1
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 0
triggerall = P2bodydist X <= 50
triggerall = random <=100
triggerall = power >= 500
trigger1 = p2statetype != L
trigger1 = ctrl = 1
Trigger2 = Stateno = 210
value = 230

[State -1, AI  upslicer]
type = ChangeState
triggerall = random <= 80
triggerall = var(59) = 1
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 0
triggerall = P2bodydist X <= 30
triggerall = random <=500
trigger1 = p2statetype != L
trigger1 = ctrl = 1
Trigger2 = Stateno = 210
value = 400

[State -1, AI air slicer]
type = ChangeState
triggerall = var(59) = 1
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 0
triggerall = P2bodydist X >= 100
triggerall = power >= 2000
triggerall = random <=150
trigger1 = p2statetype != L
trigger1 = ctrl = 1
value = 300

[State -1, AI air slicer double]
type = ChangeState
triggerall = var(59) = 1
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 0
triggerall = P2bodydist X >= 100
triggerall = power >= 3000
triggerall = life <= 300
triggerall = random <=1000
trigger1 = p2statetype != L
trigger1 = ctrl = 1
value = 330

[State -1, AI ground slicer light]
type = ChangeState
triggerall = var(59) = 1
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 600
triggerall = P2bodydist X >= 100
triggerall = power >= 500
triggerall = random <=80
trigger1 = p2statetype != L
trigger1 = ctrl = 1
value = 410

[State -1, AI ground slicer]
type = ChangeState
triggerall = var(59) = 1
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 500
triggerall = P2bodydist X >= 100
triggerall = power >= 1000
triggerall = random <=100
trigger1 = p2statetype != L
trigger1 = ctrl = 1
value = 420

[State -1, AI slicer one hand]
type = ChangeState
triggerall = random <= 80
triggerall = var(59) = 1
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 0
triggerall = p2bodydist x = [30,80]
triggerall = random <=100
triggerall = power >= 500
trigger1 = p2statetype = A
trigger1 = ctrl = 1
value = 250

[State -1, AI slicer second hand]
type = ChangeState
triggerall = random <= 80
triggerall = var(59) = 1
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 0
triggerall = p2bodydist x = [30,80]
triggerall = random <=100
triggerall = power >= 500
triggerall = p2statetype = A
Trigger2 = Stateno = 250 && movehit
trigger1 = ctrl = 1
value = 255

[State -1, AI slicer triple]
type = ChangeState
triggerall = random <= 80
triggerall = var(59) = 1
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 0
triggerall = P2bodydist X >= 100
triggerall = random <=100
triggerall = p2statetype != L
trigger1 = ctrl = 1
value = 260

[State -1, AI kawarimi]
type = ChangeState
triggerall = var(59) = 1
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 0
triggerall = P2bodydist X <= 40
triggerall = power >= 500
triggerall = random <=1000
triggerall = p2movetype = A
triggerall = enemy,NumProj = 1
trigger1 = ctrl = 1
value = 320

[State -1, AI chakra charge]
type = ChangeState
triggerall = var(59) = 1
triggerall = StateType != A
triggerall = Movetype != H
triggerall = P2Life > 0
triggerall = P2bodydist X >= 0
triggerall = power < 3000
triggerall = random <=1000
triggerall = p2statetype = L
trigger1 = ctrl = 1
value = 270

;---------------------------------------------------------------------------
