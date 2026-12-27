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
;---------------------------------------------------------------------------
; Air Dash Forward
[State -1, Air Dash Forward]
type = ChangeState
triggerall = stateno != 110
triggerall = stateno != 100
value = 100
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Air Dash Backwards
[State -1, Air Dash Backwards]
type = ChangeState
triggerall = stateno != 110
triggerall = stateno != 100
value = 110
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl


[State -1, AI ON] ; Turn the AI on when
Type = VarSet
TriggerAll = Var(59) < 1; it is not on yet and
TriggerAll = RoundState=2 ; the fight has started and is not over yet and
Trigger1 =AILevel>0 ; the computer is playing the character
v = 59
value= 1 ; value of 1 will mean the AI is on
Ignorehitpause=1

[State -1, AI OFF] ; Turn the AI off when
Type=VarSet
Trigger1=var(59)>0 ; it is on and
Trigger1=RoundState!=2 ; the round is not started yet or is already over
Trigger2=!IsHelper ; OR if we are a player, but
Trigger2=AILevel=0 ; the computer is not in control
v=59
value=0 ; value of 0 will mean the AI is off. values other than 0 and 1 are not used in this example, we have only one AI mode, the normal one.
Ignorehitpause=1

[State -1]
Type=VarSet
Trigger1=1
var(50)=(AILevel=1)*3+(AILevel=2)*7+(AILevel=3)*16+(AILevel=4)*30+(AILevel=5)*58+(AILevel=6)*90+ (AILevel=7)*150+(AILevel=8)*300
;===========================================================================
;===========================================================================
;===========================================================================

;---------------------------------------------------------------------------

[State -1, air slash thing]
type = ChangeState
value = 1000
triggerall = power >= 0
triggerall = command = "Especial 2"
trigger1 = (statetype = s) && ctrl
[State -1, air slash air]
type = ChangeState
value = 1350
triggerall = power >= 0
triggerall = command = "Especial 2"
trigger1 = (statetype = a) && ctrl

;---------------------------------------------------------------------------
[State -1, Tornado GO!]
type = ChangeState
value = 1050
triggerall = power >= 550
triggerall = numhelper(9001) = 0
triggerall = command = "Especial 1"
trigger1 = (statetype = s) && ctrl

;---------------------------------------------------------------------------

;---------------------------------------------------------------------------
[State -1,  Wolf RUSH]
type = ChangeState
value = 1200
triggerall = power >= 0
triggerall = command = "Especial 3"
trigger1 = (statetype = s) && ctrl

[State -1, Wolf PACK]
type = ChangeState
value = 1405
triggerall = power >= 0
triggerall = command = "Especial 4"
trigger1 = (statetype = s) && ctrl

;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
[state -1, slash dash]
type = changestate
Value = 1300
Triggerall = power >= 0
Triggerall = command = "Especial 5"
trigger1 = (statetype = s) && ctrl



[state -1, Level 1]
type = changestate
Value = 1600
Triggerall = power >= 2000
Triggerall = command = "back_x"
trigger1 = (statetype = s) && ctrl

[state -1, Level 1]
type = changestate
Value = 1500
Triggerall = power >= 1000
Triggerall = command = "x"
trigger1 = (statetype = s) && ctrl

[state -1, Level 3]
type = changestate
Value = 3000
triggerall = stateno != 3000
Triggerall = power >= 3000
Triggerall = command = "z"
trigger1 = (statetype = s) && ctrl
;---------------------------------------------------------------------------
[State -1, FLASH]
type = ChangeState
value = 1700
triggerall = power >= 0
triggerall = command = "Especial 6"
trigger1 = (statetype = s) && ctrl
;---------------------------------------------------------------------------
[State -1, FLASH air]
type = ChangeState
value = 1750
triggerall = power >= 0
triggerall = command = "Especial 6"
trigger1 = (statetype = a) && ctrl

;---------------------------------------------------------------------------

;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 70
value = 60
trigger1 = command = "FF"
trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 70
value = 70
trigger1 = command = "BB"
trigger1 = statetype != A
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
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Dash
[State -1, Super Dash]
type = ChangeState
value = 950
triggerall = power >= 0
triggerall = command = "y"
triggerall = var(36) < 1
trigger1 = ctrl
[State -1, Down + c]
Type = ChangeState
TriggerALL = !AILevel

Value = 460
Triggerall = Command = "c"
Triggerall = command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl
[State -1, Down + B]
Type = ChangeState
TriggerALL = !AILevel

Value = 360
Triggerall = Command = "b"
Triggerall = command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; A + B Dragon Rush
[State -1, A + B Dragon Rush]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Triggerall = NumHelper(920) < 2
Value = 900
Triggerall = Command = "a" && Command = "b"
Triggerall = ailevel = 0
Trigger1 = Ctrl

;---------------------------------------------------------------------------
[State -1, Combo A]
type = ChangeState
value = 480
triggerall = command = "c"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
[State -1, Combo A]
type = ChangeState
value = 200
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
; Ki Blast Aire
[State -1, c AIRE]
type = ChangeState
value = 620
triggerall = var(37) = 0
triggerall = command = "c"
Triggerall = statetype = A
triggerall = command != "holddown"
trigger1 = ctrl
[State -1,down Combo c Aereo]
type = ChangeState
value = 640
triggerall = command = "down_c"

trigger1 = statetype = A
trigger1 = ctrl
[State -1, Down + B Aire]
Type = ChangeState
Value = 637
Triggerall = Command = "b"
Triggerall = command = "holddown"
Triggerall = StateType = A
Trigger1 = Ctrl
[State -1, Down + a ]
Type = ChangeState
Value = 240
Triggerall = Command = "a"
Triggerall = command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
[State -1, Combo B]
type = ChangeState
value = 225
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
[State -1, Down + B]
Type = ChangeState
TriggerALL = !AILevel

Value = 360
Triggerall = Command = "c"
Triggerall = command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl

;---------------------------------------------------------------------------
[State -1, Ki Blast]
type = ChangeState
value = 400
triggerall = power >= 0
triggerall = command = "c"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1,down Combo A Aereo]
type = ChangeState
value = 610
triggerall = command = "down_a"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
[State -1, Combo A Aereo]
type = ChangeState
value = 600
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
[State -1, Combo B Aereo]
type = ChangeState
value = 622
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------


