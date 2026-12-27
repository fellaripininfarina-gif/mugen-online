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
command.time = 15

; Default value for the "buffer.time" parameter of a Command. Minimum 1,
; maximum 30.
command.buffer.time = 1


;-| Super Motions |--------------------------------------------------------
;The following two have the same name, but different motion.
;Either one will be detected by a "command = TripleKFPalm" trigger.
;Time is set to 20 (instead of default of 15) to make the move
;easier to do.

;-| Special Motions |------------------------------------------------------
[Command]
name = "Da"
command = ~D,F,a
time = 20

[Command]
name = "DFa"
command = ~D,F,a
time = 20

[Command]
name = "DBa"     ;Required (do not remove)
command = ~D,B,a
time = 20

[Command]
name = "Db"     ;Required (do not remove)
command = ~D,F,b
time = 20

[Command]
name = "DFb"     ;Required (do not remove)
command = ~D,F,b
time = 20

[Command]
name = "DBb"     ;Required (do not remove)
command = ~D,B,b
time = 20

[Command]
name = "Dc"     ;Required (do not remove)
command = ~D,F,c
time = 20

[Command]
name = "DFc"     ;Required (do not remove)
command = ~D,F,c
time = 20

[Command]
name = "DBc"     ;Required (do not remove)
command = ~D,B,c
time = 20

[Command]
name = "Dx"     ;Required (do not remove)
command = ~D,B,b
time = 20

[Command]
name = "DFx"     ;Required (do not remove)
command = ~D,F,x
time = 20

[Command]
name = "DBx"     ;Required (do not remove)
command = ~D,B,x
time = 20

[Command]
name = "Dy"     ;Required (do not remove)
command = ~D,B,c
time = 20

[Command]
name = "DFy"     ;Required (do not remove)
command = ~D,F,y
time = 20

[Command]
name = "DBy"     ;Required (do not remove)
command = ~D,B,y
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

[Command]
name = "holda";Required (do not remove)
command = /$a
time = 1

[Command]
name = "holdx";Required (do not remove)
command = /$x
time = 1

[Command]
name = "holds";Required (do not remove)
command = /$s
time = 1

[Command]
name = "holdy";Required (do not remove)
command = /$y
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
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
Triggerall = power < 3000
value = 115
triggerall = command = "start"
Trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
;Shin Tensin no Jutsu
[State -1,Shin Tensin no Jutsu]
type = ChangeState
value = 6025
triggerall = var(10) = 0
triggerall = power >= 1000
triggerall = command = "Da"
trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
;Hanabiramau Hanazono
[State -1,Hanabiramau Hanazono]
type = ChangeState
value = 6065
triggerall = var(10) = 0
triggerall = power >= 2000
triggerall = command = "Db"
trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
;Ninpou Hyakka Ryouran
[State -1,Ninpou Hyakka Ryouran]
type = ChangeState
value = 6070
triggerall = var(10) = 0
triggerall = power >= 2000
triggerall = command = "Dc"
trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
;Shin Ranshin no Jutsu
[State -1,Shin Ranshin no Jutsu]
type = ChangeState
value = 6040
triggerall = var(10) = 0
triggerall = power >= 1000
triggerall = command = "Dx"
trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
;Ninpou Gekka Bijin
[State -1,Ninpou Gekka Bijin]
type = ChangeState
value = 6050
triggerall = var(10) = 0
triggerall = power >= 3000
triggerall = command = "Dy"
trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
;Awakening
[State -1,Awakening]
type = ChangeState
value = 6060
triggerall = var(10) = 0
triggerall = var(1) = 0
triggerall = power >= 1000
triggerall = command = "z"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Dash Forward
[State -1,Dash Forward]
type = ChangeState
value = 6005
triggerall = var(10) = 0
triggerall = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
;Dash Backward
[State -1,Dash Backward]
type = ChangeState
value = 6007
triggerall = var(10) = 0
triggerall = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
;Air Attack 1
[State -1,Air Attack 1]
type = ChangeState
value = 6075
triggerall = var(10) = 0
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
;Air Attack 2
[State -1,Air Attack 2]
type = ChangeState
value = 6076
triggerall = var(10) = 0
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
;Air Attack 3
[State -1,Air Attack 3]
type = ChangeState
value = 6075
triggerall = var(10) = 0
triggerall = command = "x"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
;Air Attack 4
[State -1,Air Attack 4]
type = ChangeState
value = 6076
triggerall = var(10) = 0
triggerall = command = "y"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
;Air Attack 5 (Shuriken)
[State -1,Air Attack 5 (Shuriken)]
type = ChangeState
value = 6085
triggerall = var(10) = 0
triggerall = command = "c"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
;Attack 1
[State -1,Attack 1]
type = ChangeState
value = 6010
triggerall = var(10) = 0
triggerall = command = "a"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
;Attack 1
[State -1, Attack 1]
type = ChangeState
value = 6011
triggerall = var(10) = 0
triggerall = command = "a"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = movecontact && time > 10
trigger2 = stateno = 6010
;---------------------------------------------------------------------------
;Attack 1
[State -1, Attack 1]
type = ChangeState
value = 6012
triggerall = var(10) = 0
triggerall = command = "a"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = movecontact && time > 10
trigger2 = stateno = 6011
;---------------------------------------------------------------------------
;Attack 2
[State -1,Attack 2]
type = ChangeState
value = 6015
triggerall = var(10) = 0
triggerall = command = "b"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
;Attack 2
[State -1, Attack 2]
type = ChangeState
value = 6016
triggerall = var(10) = 0
triggerall = command = "b"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = movecontact && time > 10
trigger2 = stateno = 6015
;---------------------------------------------------------------------------
;Attack 2
[State -1, Attack 2]
type = ChangeState
value = 6017
triggerall = var(10) = 0
triggerall = command = "b"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = movecontact && time > 10
trigger2 = stateno = 6016
;---------------------------------------------------------------------------
;Attack 2
[State -1, Attack 2]
type = ChangeState
value = 6018
triggerall = var(10) = 0
triggerall = command = "b"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = movecontact && time > 20
trigger2 = stateno = 6017
;---------------------------------------------------------------------------
;Attack 3
[State -1,Attack 3]
type = ChangeState
value = 6030
triggerall = var(10) = 0
triggerall = command = "x"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
;Attack 3
[State -1, Attack 3]
type = ChangeState
value = 6031
triggerall = var(10) = 0
triggerall = command = "x"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = movecontact && time > 12
trigger2 = stateno = 6030
;---------------------------------------------------------------------------
;Attack 3
[State -1, Attack 3]
type = ChangeState
value = 6032
triggerall = var(10) = 0
triggerall = command = "x"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = movecontact && time > 12
trigger2 = stateno = 6031
;---------------------------------------------------------------------------
;Attack 3
[State -1, Attack 3]
type = ChangeState
value = 6033
triggerall = var(10) = 0
triggerall = command = "x"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = movecontact && time > 12
trigger2 = stateno = 6032
;---------------------------------------------------------------------------
;Attack 4
[State -1,Attack 4]
type = ChangeState
value = 6035
triggerall = var(10) = 0
triggerall = command = "y"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
;Attack 4
[State -1, Attack 4]
type = ChangeState
value = 6036
triggerall = var(10) = 0
triggerall = command = "y"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = movecontact && time > 12
trigger2 = stateno = 6035
;---------------------------------------------------------------------------
;Attack 4
[State -1, Attack 4]
type = ChangeState
value = 6037
triggerall = var(10) = 0
triggerall = command = "y"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = movecontact && time > 12
trigger2 = stateno = 6036
;---------------------------------------------------------------------------
;Attack 5 (Shuriken)
[State -1,Attack 5 (Shuriken)]
type = ChangeState
value = 6080
triggerall = var(10) = 0
triggerall = command = "c"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;AI
;---------------------------------------------------------------------------
[State -1, AI on]
type = VarSet
triggerAll = Var(10) < 1
triggerAll = RoundState = 2
trigger1 = AILevel > 0
v = 10
value = 1
Ignorehitpause = 1

[State -1, AI OFF]
type=VarSet
trigger1 = var(10) > 0
trigger1 = RoundState != 2
trigger2 = AILevel = 0
v = 10
value = 0
Ignorehitpause = 1
;---------------------------------------------------------------------------
;ai Shin Tensin no Jutsu
[State -1,ai Shin Tensin no Jutsu]
type = ChangeState
value = 6025
triggerall = var(10) = 1
triggerall = power >= 1000
triggerall = (p2dist y) = 0
triggerall = p2movetype != H
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = random < 20
trigger1 = (p2dist x) > 100
trigger1 = (p2dist x) < 250
;---------------------------------------------------------------------------
;ai Hanabiramau Hanazono
[State -1,ai Hanabiramau Hanazono]
type = ChangeState
value = 6065
triggerall = var(10) = 1
triggerall = power >= 2000
triggerall = (p2dist y) = 0
triggerall = p2movetype != H
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = random < 30
trigger1 = (p2dist x) > 0
trigger1 = (p2dist x) < 60
;---------------------------------------------------------------------------
;ai Ninpou Hyakka Ryouran
[State -1,ai Ninpou Hyakka Ryouran]
type = ChangeState
value = 6070
triggerall = var(10) = 1
triggerall = power >= 2000
triggerall = (p2dist y) = 0
triggerall = p2movetype != H
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = random < 30
trigger1 = (p2dist x) > 120
trigger1 = (p2dist x) < 170
;---------------------------------------------------------------------------
;ai Shin Ranshin no Jutsu
[State -1,ai Shin Ranshin no Jutsu]
type = ChangeState
value = 6040
triggerall = var(10) = 1
triggerall = power >= 1000
triggerall = (p2dist y) = 0
triggerall = p2movetype != H
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = random < 20
trigger1 = (p2dist x) > 0
trigger1 = (p2dist x) < 60
;---------------------------------------------------------------------------
;ai Ninpou Gekka Bijin
[State -1,ai Ninpou Gekka Bijin]
type = ChangeState
value = 6050
triggerall = var(10) = 1
triggerall = power >= 3000
triggerall = (p2dist y) = 0
triggerall = p2movetype != H
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = random < 50
trigger1 = (p2dist x) > 0
trigger1 = (p2dist x) < 60
;---------------------------------------------------------------------------
;ai Awakening
[State -1,ai Awakening]
type = ChangeState
value = 6060
triggerall = var(10) = 1
triggerall = var(1) = 0
triggerall = power >= 1000
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = random > 0 && random < 20
;---------------------------------------------------------------------------
;ai Power up
[State -1, ai Power up]
type = ChangeState
value = 6000
triggerall = var(10) = 1
triggerall = power < 3000
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = random < 10
trigger1 = (p2dist x) > 150
trigger1 = (p2dist x) < 200
;---------------------------------------------------------------------------
;ai Dash Forward
[State -1, ai Dash Forward]
type = ChangeState
value = 6005
triggerall = var(10) = 1
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = random > 130 && random < 135
trigger1 = (p2dist x) > 50
;---------------------------------------------------------------------------
;ai Dash Back
[State -1, ai Dash Back]
type = ChangeState
value = 6007
triggerall = var(10) = 1
triggerall = power >= 1000
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = random > 120 && random < 122
trigger1 = (p2dist x) < 50
trigger1 = (p2dist x) >= 0
;---------------------------------------------------------------------------
;ai Air Attack 1
[State -1, ai Air Attack 1]
type = ChangeState
value = 6075
triggerall = var(10) = 1
trigger1 = statetype = A
trigger1 = ctrl
trigger1 = random < 100
trigger1 = (p2dist x) < 50
trigger1 = (p2dist x) > -50
;---------------------------------------------------------------------------
;ai Air Attack 2
[State -1, ai Air Attack 2]
type = ChangeState
value = 6076
triggerall = var(10) = 1
trigger1 = statetype = A
trigger1 = ctrl
trigger1 = random < 100
trigger1 = (p2dist x) < 50
trigger1 = (p2dist x) > -50
;---------------------------------------------------------------------------
;ai Air Attack 3
[State -1, ai Air Attack 3]
type = ChangeState
value = 6075
triggerall = var(10) = 1
trigger1 = statetype = A
trigger1 = ctrl
trigger1 = random > 100 && random < 150
trigger1 = (p2dist x) < 100
trigger1 = (p2dist x) > -50
;---------------------------------------------------------------------------
;ai Air Attack 4
[State -1, ai Air Attack 4]
type = ChangeState
value = 6076
triggerall = var(10) = 1
trigger1 = statetype = A
trigger1 = ctrl
trigger1 = random < 100
trigger1 = (p2dist x) < 50
trigger1 = (p2dist x) > -50
;---------------------------------------------------------------------------
;ai Air Attack 5 (Shuriken)
[State -1,ai Air Attack 5 (Shuriken)]
type = ChangeState
value = 6085
triggerall = var(10) = 1
triggerall = p2stateno != 5150
trigger1 = statetype = A
trigger1 = ctrl
trigger1 = random >= 0 && random < 100
trigger1 = (p2dist x) >= 50
trigger1 = (p2dist x) < 150
;---------------------------------------------------------------------------
;ai Attack 1
[State -1, ai Attack 1]
type = ChangeState
value = 6010
triggerall = var(10) = 1
triggerall = p2stateno != 5150
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = random >= 0 && random < 200
trigger1 = (p2dist x) < 50
;---------------------------------------------------------------------------
;ai Attack 2
[State -1, ai Attack 2]
type = ChangeState
value = 6015
triggerall = var(10) = 1
triggerall = p2stateno != 5110
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = random > 0 && random < 200
trigger1 = (p2dist x) < 50
;---------------------------------------------------------------------------
;ai Attack 3
[State -1, ai Attack 3]
type = ChangeState
value = 6030
triggerall = var(10) = 1
triggerall = p2stateno != 5110
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = random > 0 && random < 200
trigger1 = (p2dist x) < 50
;---------------------------------------------------------------------------
;ai Attack 4
[State -1, ai Attack 4]
type = ChangeState
value = 6035
triggerall = var(10) = 1
triggerall = p2stateno != 5110
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = random > 0 && random < 200
trigger1 = (p2dist x) < 50
;---------------------------------------------------------------------------
;ai Attack 5 (Shuriken)
[State -1,ai Attack 5 (Shuriken)]
type = ChangeState
value = 6080
triggerall = var(10) = 1
triggerall = p2stateno != 5150
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = random >= 0 && random < 100
trigger1 = (p2dist x) >= 70
trigger1 = (p2dist x) < 400
