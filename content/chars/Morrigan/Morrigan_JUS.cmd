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

[Command]
name = "Super Jump"
command = ~D,U
time = 10

;-| Default Values |-------------------------------------------------------
[Defaults]
; Default value for the "time" parameter of a Command. Minimum 1.
command.time = 30

; Default value for the "buffer.time" parameter of a Command. Minimum 1,
; maximum 30.
command.buffer.time = 1

;-| Super Motions |--------------------------------------------------------

[command]
name = "shadow clon"
command = x
time = 30

[command]
name = "eternal slumber"
command = a, b, B, c, x
time = 55


[command]
name = "eternal slumber"
command = ~a, ~b, ~B, ~c, ~x
time = 55

[command]
name = "Silhouette Blade"
command = D,D,a
time = 30

[command]
name = "soul eraser"
command = D,x
time = 30


[command]
name = "Astral vision"
command = ~D,D,b
time = 30

;-| Special Motions |------------------------------------------------------
[command]
name = "Shadow Wave A"
command = D, a
time = 30

[command]
name = "Shadow Wave A connect"
command = ~D,F, a
time = 60

[command]
name = "Shadow Wave C"
command = y
time = 30

[command]
name = "Shadow Wave C connect"
command =  ~D,F, y
time = 60


[command]
name = "Shadow Wave EX"
command = ~D, D, a+c
time = 15

[command]
name = "SOUL FIST 1"
command = a
time = 20

[command]
name = "SOUL FIST UP"
command = D,F,c
time = 20


[command]
name = "SOUL FIST 2"
command = D,DF,F,a
time = 30

[command]
name = "SOUL FIST 2 up"
command = D,DF,F,b
time = 30

[command]
name = "bat cannon"
command = D,F,b
time = 15

[command]
name = "Star Action"
command = D,B,a
time = 15

[command]
name = "electricidad"
command = D,B,b
time = 15

[command]
name = "cohetes"
command = D,F,c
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

;SOUL FIST EX
[State -1, SOUL FIST EX]
type = ChangeState
value = 1000
triggerall = ailevel = 0
Triggerall = power >= 500
Triggerall = numhelper(1010) = 0
Triggerall = numhelper(1026) = 0
triggerall = command = "SOUL FIST 2"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger2 = moveContact
trigger3 = stateno = 210 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger3 = moveContact
trigger4 = stateno = 215 && animElemTime(4) >= 0 && AnimElemTime(5) < 0
trigger4 = moveContact
trigger5 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger5 = moveContact
trigger6 = stateno = 240 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger6 = moveContact
trigger7 = stateno = 250 && AnimElemTime(6) < 0
trigger7 = moveContact
trigger8 = stateno = 300
trigger8 = moveContact
trigger9 = stateno = 310
trigger9 = moveContact
trigger10 = stateno = 320
trigger10 = moveContact
trigger11 = stateno = 400
trigger11 = moveContact
trigger12 = stateno = 410
trigger12 = moveContact
trigger13 = stateno = 420
trigger13 = moveContact
trigger14 = stateno = 232 && AnimElemTime(3) < 0
trigger14 = moveContact
ignorehitpause = 1




;SOUL FIST AIR
[State -1, SOUL FIST EX AIR]
type = ChangeState
value = 1040
triggerall = ailevel = 0
Triggerall = power >= 500
Triggerall = numhelper(1045) = 0
Triggerall = numhelper(1047) = 0
triggerall = command = "SOUL FIST 2"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600 && animElemTime(2) >= 0 && AnimElemTime(5) < 0
trigger2 = moveContact
trigger3 = stateno = 610 && animElemTime(2) >= 0 && AnimElemTime(4) < 0
trigger3 = moveContact
trigger4 = stateno = 620 && animElemTime(2) >= 0 && AnimElemTime(4) < 0
trigger4 = moveContact
trigger5 = stateno = 621 && numexplod(6000) > 0
trigger5 = moveContact
trigger6 = stateno = 625 && animElemTime(1) >= 0 && AnimElemTime(5) < 0
trigger6 = moveContact
trigger7 = stateno = 231 && AnimElemTime(3) < 0
trigger7 = moveContact
ignorehitpause = 1

;SOUL FIST EX
[State -1, SOUL FIST EX]
type = ChangeState
value = 1030
triggerall = ailevel = 0
Triggerall = power >= 500
Triggerall = numhelper(1035) = 0
Triggerall = numhelper(1037) = 0
triggerall = command = "SOUL FIST 2 up"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger2 = moveContact
trigger3 = stateno = 210 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger3 = moveContact
trigger4 = stateno = 215 && animElemTime(4) >= 0 && AnimElemTime(5) < 0
trigger4 = moveContact
trigger5 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger5 = moveContact
trigger6 = stateno = 240 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger6 = moveContact
trigger7 = stateno = 250 && AnimElemTime(6) < 0
trigger7 = moveContact
trigger8 = stateno = 300
trigger8 = moveContact
trigger9 = stateno = 310
trigger9 = moveContact
trigger10 = stateno = 320
trigger10 = moveContact
trigger11 = stateno = 400
trigger11 = moveContact
trigger12 = stateno = 410
trigger12 = moveContact
trigger13 = stateno = 420
trigger13 = moveContact
trigger14 = stateno = 232 && AnimElemTime(3) < 0
trigger14 = moveContact
ignorehitpause = 1



;SOUL FIST EX air 2
[State -1, SOUL FIST EX air 2]
type = ChangeState
value = 1050
triggerall = ailevel = 0
Triggerall = power >= 500
Triggerall = numhelper(1055) = 0
Triggerall = numhelper(1057) = 0
triggerall = command = "SOUL FIST 2 up"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600 && animElemTime(2) >= 0 && AnimElemTime(5) < 0
trigger2 = moveContact
trigger3 = stateno = 610 && animElemTime(2) >= 0 && AnimElemTime(4) < 0
trigger3 = moveContact
trigger4 = stateno = 620 && animElemTime(2) >= 0 && AnimElemTime(4) < 0
trigger4 = moveContact
trigger5 = stateno = 621 && numexplod(6000) > 0
trigger5 = moveContact
trigger6 = stateno = 625 && animElemTime(1) >= 0 && AnimElemTime(5) < 0
trigger6 = moveContact
trigger7 = stateno = 231
trigger7 = moveContact
ignorehitpause = 1

;Silhouette Blade
[State -1, Silhouette Blade]
type = ChangeState
value = 1100
triggerall = ailevel = 0
Triggerall = power >= 1200
triggerall = numhelper(1110) = 0
triggerall = command = "Silhouette Blade"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger2 = moveContact
trigger3 = stateno = 210 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger3 = moveContact
trigger4 = stateno = 215 && animElemTime(4) >= 0 && AnimElemTime(5) < 0
trigger4 = moveContact
trigger5 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger5 = moveContact
trigger6 = stateno = 240 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger6 = moveContact
trigger7 = stateno = 250 && AnimElemTime(6) < 0
trigger7 = moveContact
trigger8 = stateno = 300
trigger8 = moveContact
trigger9 = stateno = 310
trigger9 = moveContact
trigger10 = stateno = 320
trigger10 = moveContact
trigger11 = stateno = 400
trigger11 = moveContact
trigger12 = stateno = 410
trigger12 = moveContact
trigger13 = stateno = 420
trigger13 = moveContact
trigger14 = stateno = 232 && AnimElemTime(3) < 0
trigger14 = moveContact
ignorehitpause = 1


;corchetes
[State -1, corchetes]
type = ChangeState
value = 1200
triggerall = ailevel = 0
Triggerall = power >= 1000
triggerall = command = "cohetes"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger2 = moveContact
trigger3 = stateno = 210 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger3 = moveContact
trigger4 = stateno = 215 && animElemTime(4) >= 0 && AnimElemTime(5) < 0
trigger4 = moveContact
trigger5 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger5 = moveContact
trigger6 = stateno = 240 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger6 = moveContact
trigger7 = stateno = 250 && AnimElemTime(6) < 0
trigger7 = moveContact
trigger8 = stateno = 300
trigger8 = moveContact
trigger9 = stateno = 310
trigger9 = moveContact
trigger10 = stateno = 320
trigger10 = moveContact
trigger11 = stateno = 400
trigger11 = moveContact
trigger12 = stateno = 410
trigger12 = moveContact
trigger13 = stateno = 420
trigger13 = moveContact
trigger14 = stateno = 232 && AnimElemTime(3) < 0
trigger14 = moveContact
ignorehitpause = 1

;cohetes air
[State -1, cohetes air]
type = ChangeState
value = 1250
triggerall = ailevel = 0
Triggerall = power >= 1000
triggerall = command = "cohetes"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600 && animElemTime(2) >= 0 && AnimElemTime(5) < 0
trigger2 = moveContact
trigger3 = stateno = 610 && animElemTime(2) >= 0 && AnimElemTime(4) < 0
trigger3 = moveContact
trigger4 = stateno = 620 && animElemTime(2) >= 0 && AnimElemTime(4) < 0
trigger4 = moveContact
trigger5 = stateno = 621 && numexplod(6000) > 0
trigger5 = moveContact
trigger6 = stateno = 625 && animElemTime(1) >= 0 && AnimElemTime(5) < 0
trigger6 = moveContact
trigger7 = stateno = 231
trigger7 = moveContact
ignorehitpause = 1


;Star Action
[State -1, Star Action]
type = ChangeState
value = 1300
triggerall = ailevel = 0
Triggerall = power >= 1000
triggerall = command = "Star Action"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger2 = moveContact
trigger3 = stateno = 210 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger3 = moveContact
trigger4 = stateno = 215 && animElemTime(4) >= 0 && AnimElemTime(5) < 0
trigger4 = moveContact
trigger5 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger5 = moveContact
trigger6 = stateno = 240 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger6 = moveContact
trigger7 = stateno = 250 && AnimElemTime(6) < 0
trigger7 = moveContact
trigger8 = stateno = 300
trigger8 = moveContact
trigger9 = stateno = 310
trigger9 = moveContact
trigger10 = stateno = 320
trigger10 = moveContact
trigger11 = stateno = 400
trigger11 = moveContact
trigger12 = stateno = 410
trigger12 = moveContact
trigger13 = stateno = 420
trigger13 = moveContact
trigger14 = stateno = 232 && AnimElemTime(3) < 0
trigger14 = moveContact
ignorehitpause = 1

;Star Action air
[State -1, Star Action air]
type = ChangeState
value = 1350
triggerall = ailevel = 0
Triggerall = power >= 1000
triggerall = command = "Star Action"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600 && animElemTime(2) >= 0 && AnimElemTime(5) < 0
trigger2 = moveContact
trigger3 = stateno = 610 && animElemTime(2) >= 0 && AnimElemTime(4) < 0
trigger3 = moveContact
trigger4 = stateno = 620 && animElemTime(2) >= 0 && AnimElemTime(4) < 0
trigger4 = moveContact
trigger5 = stateno = 621 && numexplod(6000) > 0
trigger5 = moveContact
trigger6 = stateno = 625 && animElemTime(1) >= 0 && AnimElemTime(5) < 0
trigger6 = moveContact
trigger7 = stateno = 231
trigger7 = moveContact
ignorehitpause = 1

;electricidad
[State -1, electricidad]
type = ChangeState
value = 1400
triggerall = ailevel = 0
Triggerall = power >= 500
triggerall = command = "electricidad"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger2 = moveContact
trigger3 = stateno = 210 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger3 = moveContact
trigger4 = stateno = 215 && animElemTime(4) >= 0 && AnimElemTime(5) < 0
trigger4 = moveContact
trigger5 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger5 = moveContact
trigger6 = stateno = 240 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger6 = moveContact
trigger7 = stateno = 250 && AnimElemTime(6) < 0
trigger7 = moveContact
trigger8 = stateno = 300
trigger8 = moveContact
trigger9 = stateno = 310
trigger9 = moveContact
trigger10 = stateno = 320
trigger10 = moveContact
trigger11 = stateno = 400
trigger11 = moveContact
trigger12 = stateno = 410
trigger12 = moveContact
trigger13 = stateno = 420
trigger13 = moveContact
trigger14 = stateno = 232 && AnimElemTime(3) < 0
trigger14 = moveContact
ignorehitpause = 1

;X-Buster
[State -1, X-Buster]
type = ChangeState
value = 1500
triggerall = ailevel = 0
triggerall = power >= 4000
triggerall = command = "soul eraser"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger2 = moveContact
trigger3 = stateno = 210 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger3 = moveContact
trigger4 = stateno = 215 && animElemTime(4) >= 0 && AnimElemTime(5) < 0
trigger4 = moveContact
trigger5 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger5 = moveContact
trigger6 = stateno = 240 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger6 = moveContact
trigger7 = stateno = 250 && AnimElemTime(6) < 0
trigger7 = moveContact
trigger8 = stateno = 300
trigger8 = moveContact
trigger9 = stateno = 310
trigger9 = moveContact
trigger10 = stateno = 320
trigger10 = moveContact
trigger11 = stateno = 400
trigger11 = moveContact
trigger12 = stateno = 410
trigger12 = moveContact
trigger13 = stateno = 420
trigger13 = moveContact
trigger14 = stateno = 232 && AnimElemTime(3) < 0
trigger14 = moveContact
ignorehitpause = 1

;shadow clon
[State -1, shadow clon]
type = ChangeState
value = 3000
Triggerall = power >= 4000
triggerall = numhelper(3005) = 0
triggerall = command = "shadow clon"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger2 = moveContact
trigger3 = stateno = 210 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger3 = moveContact
trigger4 = stateno = 215 && animElemTime(4) >= 0 && AnimElemTime(5) < 0
trigger4 = moveContact
trigger5 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger5 = moveContact
trigger6 = stateno = 240 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger6 = moveContact
trigger7 = stateno = 250 && AnimElemTime(6) < 0
trigger7 = moveContact
trigger8 = stateno = 300
trigger8 = moveContact
trigger9 = stateno = 310
trigger9 = moveContact
trigger10 = stateno = 320
trigger10 = moveContact
trigger11 = stateno = 400
trigger11 = moveContact
trigger12 = stateno = 410
trigger12 = moveContact
trigger13 = stateno = 420
trigger13 = moveContact
trigger14 = stateno = 232 && AnimElemTime(3) < 0
trigger14 = moveContact
ignorehitpause = 1

;shadow clon
[State -1, shadow clon air]
type = ChangeState
value = 3100
Triggerall = power >= 1500
triggerall = numhelper(3005) = 0
triggerall = command = "shadow clon"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600 && animElemTime(2) >= 0 && AnimElemTime(5) < 0
trigger2 = moveContact
trigger3 = stateno = 610 && animElemTime(2) >= 0 && AnimElemTime(4) < 0
trigger3 = moveContact
trigger4 = stateno = 620 && animElemTime(2) >= 0 && AnimElemTime(4) < 0
trigger4 = moveContact
trigger5 = stateno = 621 && numexplod(6000) > 0
trigger5 = moveContact
trigger6 = stateno = 625 && animElemTime(1) >= 0 && AnimElemTime(5) < 0
trigger6 = moveContact
trigger7 = stateno = 626 && animElemTime(2) >= 0 && AnimElemTime(5) < 0
trigger7 = moveContact
trigger8 = stateno = 60
trigger8 = stateno = 70
trigger9 = stateno = 231
trigger9 = moveContact
ignorehitpause = 1


;bat cannon
[State -1, bat cannon]
type = ChangeState
value = 1450
Triggerall = power >= 500
triggerall = command = "bat cannon"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger2 = moveContact
trigger3 = stateno = 210 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger3 = moveContact
trigger4 = stateno = 215 && animElemTime(4) >= 0 && AnimElemTime(5) < 0
trigger4 = moveContact
trigger5 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger5 = moveContact
trigger6 = stateno = 240 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger6 = moveContact
trigger7 = stateno = 250 && AnimElemTime(6) < 0
trigger7 = moveContact
trigger8 = stateno = 300
trigger8 = moveContact
trigger9 = stateno = 310
trigger9 = moveContact
trigger10 = stateno = 320
trigger10 = moveContact
trigger11 = stateno = 400
trigger11 = moveContact
trigger12 = stateno = 410
trigger12 = moveContact
trigger13 = stateno = 420
trigger13 = moveContact
trigger14 = stateno = 232 && AnimElemTime(3) < 0
trigger14 = moveContact
ignorehitpause = 1



;Astral vision
[State -1, Astral vision]
type = ChangeState
value = 1600
Triggerall = power >= 1500
triggerall = numhelper(1610) = 0
triggerall = command = "Astral vision"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger2 = moveContact
trigger3 = stateno = 210 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger3 = moveContact
trigger4 = stateno = 215 && animElemTime(4) >= 0 && AnimElemTime(5) < 0
trigger4 = moveContact
trigger5 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger5 = moveContact
trigger6 = stateno = 240 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger6 = moveContact
trigger7 = stateno = 250 && AnimElemTime(6) < 0
trigger7 = moveContact
trigger8 = stateno = 300
trigger8 = moveContact
trigger9 = stateno = 310
trigger9 = moveContact
trigger10 = stateno = 320
trigger10 = moveContact
trigger11 = stateno = 400
trigger11 = moveContact
trigger12 = stateno = 410
trigger12 = moveContact
trigger13 = stateno = 420
trigger13 = moveContact
trigger14 = stateno = 232 && AnimElemTime(3) < 0
trigger14 = moveContact
ignorehitpause = 1
;===========================================================================
;---------------------------------------------------------------------------
;===========================================================================
; Super Jump
[State -1, Super Jump]
type = ChangeState
value = 90
triggerall = ailevel = 0
trigger1 = command = "Super Jump"
trigger1 = ctrl
trigger1 = statetype != A
trigger2 = (stateno = 320) && (movehit) && (command = "holdup")

[State -1, super jump End]
type = ChangeState
triggerall = ailevel = 0
triggerall = prevstateno = 90
triggerall = pos y <= -20
trigger1 = time > 12 && command = "up"
value = 45


[State -3,veladd]
type = Veladd
triggerall = ailevel = 0
triggerall = command = "holdfwd"
triggerall = prevstateno = 90 ; the superjumo state
trigger1 = stateno = 50; jump state
x = .05 ; maybe you need to modify these value

[State state-3,veladd]
type = Veladd
triggerall = ailevel = 0
triggerall = command = "holdback"
triggerall = prevstateno = 90
trigger1 = stateno = 50
x = -.05
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = ailevel = 0
triggerall = stateno != 100
triggerall = stateno != 110
value = 100
trigger1 = command = "FF"
trigger1 = (statetype = s) && ctrl
;--------------------------------------------------------------------------
[State -1, Correr adelante Aereo]
type = ChangeState
triggerall = ailevel = 0
triggerall = stateno != 70
triggerall = stateno != 60
value = 60
trigger1 = command = "FF"
trigger1 = (statetype = A) && ctrl
;===========================================================================
;---------------------------------------------------------------------------
; Correr atras aereo
[State -1, Correr atras Aereo]
type = ChangeState
triggerall = ailevel = 0
triggerall = stateno != 60
triggerall = stateno != 70
value = 70
trigger1 = command = "BB"
trigger1 = (statetype = A) && ctrl
;---------------------------------------------------------------------------

;-------------------------------------------------------------------------------
; Correr Atras 1
[State -1, Correr Atras]
type = ChangeState
triggerall = ailevel = 0
triggerall = stateno != 100
triggerall = stateno != 110
value = 110
trigger1 = command = "BB"
trigger1 = (statetype = s) && ctrl



;-------------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
Triggerall = power < 4000
value = 195
triggerall = ailevel = 0
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl




;-------------------------------------------------------------------------------
; shadow wave EX
[State -1, shadow wave ESPECIAL]
type = ChangeState
value = 484
triggerall = ailevel = 0
Triggerall = power >= 1000
triggerall = command =  "Shadow Wave EX"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger2 = moveContact
trigger3 = stateno = 210 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger3 = moveContact
trigger4 = stateno = 215 && animElemTime(4) >= 0 && AnimElemTime(5) < 0
trigger4 = moveContact
trigger5 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger5 = moveContact
trigger6 = stateno = 240 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger6 = moveContact
trigger7 = stateno = 250 && AnimElemTime(6) < 0
trigger7 = moveContact
trigger8 = stateno = 300
trigger8 = moveContact
trigger9 = stateno = 310
trigger9 = moveContact
trigger10 = stateno = 320
trigger10 = moveContact
trigger11 = stateno = 400
trigger11 = moveContact
trigger12 = stateno = 410
trigger12 = moveContact
trigger13 = stateno = 420
trigger13 = moveContact
trigger14 = stateno = 232 && AnimElemTime(3) < 0
trigger14 = moveContact
ignorehitpause = 1

; shadow wave A
[State -1, shadow wave A]
type = ChangeState
value = 280
triggerall = ailevel = 0
triggerall = command = "Shadow Wave A"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger2 = moveContact
trigger3 = stateno = 210 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger3 = moveContact
trigger4 = stateno = 215 && animElemTime(4) >= 0 && AnimElemTime(5) < 0
trigger4 = moveContact
trigger5 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger5 = moveContact
trigger6 = stateno = 240 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger6 = moveContact
trigger7 = stateno = 300
trigger7 = moveContact
trigger8 = stateno = 320
trigger8 = moveContact
trigger9 = stateno = 400
trigger9 = moveContact
trigger10 = stateno = 410
trigger10 = moveContact
ignorehitpause = 1


[State -1, shadow wave A air]
type = ChangeState
value = 280
triggerall = ailevel = 0
triggerall = command = "Shadow Wave A"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 60
trigger3 = stateno = 70
trigger4 = stateno = 621 && numexplod(6000) > 0
trigger4 = moveContact
ignorehitpause = 1


; shadow wave C
[State -1, shadow wave C]
type = ChangeState
value = 380
triggerall = ailevel = 0
triggerall = command = "Shadow Wave C"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger2 = moveContact
trigger3 = stateno = 210 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger3 = moveContact
trigger4 = stateno = 215 && animElemTime(4) >= 0 && AnimElemTime(5) < 0
trigger4 = moveContact
trigger5 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger5 = moveContact
trigger6 = stateno = 240 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger6 = moveContact
trigger7 = stateno = 300
trigger7 = moveContact
trigger8 = stateno = 320
trigger8 = moveContact
trigger9 = stateno = 400
trigger9 = moveContact
trigger10 = stateno = 410
trigger10 = moveContact
ignorehitpause = 1

[State -1, shadow wave C air]
type = ChangeState
value = 380
triggerall = ailevel = 0
triggerall = command = "Shadow Wave C"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 60
trigger3 = stateno = 70
trigger4 = stateno = 621 && numexplod(6000) > 0
trigger4 = moveContact
ignorehitpause = 1



;---------------------------------------------------------------------------
;SOUL FIST 1
[State -1, SOUL FIST 1]
type = ChangeState
value = 629
triggerall = ailevel = 0
triggerall = command = "SOUL FIST 1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger2 = moveContact
trigger3 = stateno = 210 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger3 = moveContact
trigger4 = stateno = 215 && animElemTime(4) >= 0 && AnimElemTime(5) < 0
trigger4 = moveContact
trigger5 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger5 = moveContact
trigger6 = stateno = 240 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger6 = moveContact
trigger7 = stateno = 250 && AnimElemTime(6) < 0
trigger7 = moveContact
trigger8 = stateno = 300
trigger8 = moveContact
trigger9 = stateno = 310
trigger9 = moveContact
trigger10 = stateno = 320
trigger10 = moveContact
trigger11 = stateno = 400
trigger11 = moveContact
trigger12 = stateno = 410
trigger12 = moveContact
trigger13 = stateno = 420
trigger13 = moveContact
ignorehitpause = 1


;SOUL FIST UP
[State -1, SOUL FIST UP]
type = ChangeState
value = 660
triggerall = ailevel = 0
triggerall = command = "SOUL FIST UP"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger2 = moveContact
trigger3 = stateno = 210 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger3 = moveContact
trigger4 = stateno = 215 && animElemTime(4) >= 0 && AnimElemTime(5) < 0
trigger4 = moveContact
trigger5 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger5 = moveContact
trigger6 = stateno = 240 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger6 = moveContact
trigger7 = stateno = 250 && AnimElemTime(6) < 0
trigger7 = moveContact
trigger8 = stateno = 300
trigger8 = moveContact
trigger9 = stateno = 310
trigger9 = moveContact
trigger10 = stateno = 320
trigger10 = moveContact
trigger11 = stateno = 400
trigger11 = moveContact
trigger12 = stateno = 410
trigger12 = moveContact
trigger13 = stateno = 420
trigger13 = moveContact
ignorehitpause = 1


[State -1, SOUL FIST air]
type = ChangeState
value = 680
triggerall = ailevel = 0
triggerall = command = "SOUL FIST 1"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600 && animElemTime(2) >= 0 && AnimElemTime(5) < 0
trigger2 = moveContact
trigger3 = stateno = 610 && animElemTime(2) >= 0 && AnimElemTime(4) < 0
trigger3 = moveContact
trigger4 = stateno = 620 && animElemTime(2) >= 0 && AnimElemTime(4) < 0
trigger4 = moveContact
trigger5 = stateno = 621 && numexplod(6000) > 0
trigger5 = moveContact
trigger6 = stateno = 625 && animElemTime(1) >= 0 && AnimElemTime(5) < 0
trigger6 = moveContact
trigger7 = stateno = 626 && animElemTime(2) >= 0 && AnimElemTime(5) < 0
trigger7 = moveContact
trigger8 = stateno = 60
trigger9 = stateno = 70
ignorehitpause = 1

[State -1, SOUL FIST air]
type = ChangeState
value = 693
triggerall = ailevel = 0
triggerall = command = "SOUL FIST UP"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600 && animElemTime(2) >= 0 && AnimElemTime(5) < 0
trigger2 = moveContact
trigger3 = stateno = 610 && animElemTime(2) >= 0 && AnimElemTime(4) < 0
trigger3 = moveContact
trigger4 = stateno = 620 && animElemTime(2) >= 0 && AnimElemTime(4) < 0
trigger4 = moveContact
trigger5 = stateno = 621 && numexplod(6000) > 0
trigger5 = moveContact
trigger6 = stateno = 625 && animElemTime(1) >= 0 && AnimElemTime(5) < 0
trigger6 = moveContact
trigger7 = stateno = 626 && animElemTime(2) >= 0 && AnimElemTime(5) < 0
trigger7 = moveContact
trigger8 = stateno = 60
trigger9 = stateno = 70
ignorehitpause = 1

;---------------------------------------------------------------------------
; diagonal c
[State -1, diagonal c]
type = ChangeState
value = 420
triggerall = ailevel = 0
triggerall = command = "a"
triggerall = command = "holdfwd"
triggerall = command = "holddown"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger2 = moveContact
trigger3 = stateno = 210 && animElemTime(2) >= 0 && AnimElemTime(3) < 0
trigger3 = moveContact
trigger4 = stateno = 215 && animElemTime(4) >= 0 && AnimElemTime(5) < 0
trigger4 = moveContact
trigger5 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger5 = moveContact
trigger6 = stateno = 240 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger6 = moveContact
trigger7 = stateno = 250 && AnimElemTime(6) < 0
trigger7 = moveContact
trigger8 = stateno = 300
trigger8 = moveContact
;---------------------------------------------------------
;----------------------------------------------------------------------------

;---------------------------------------------------------------------------
; Combo 1-2
[State -1, patada baja]
type = ChangeState
value = 240
triggerall = ailevel = 0
triggerall = command = "down_b"
Triggerall = statetype = C
trigger1 = ctrl
trigger2 = stateno = 210 && time < 6
trigger2 = movecontact
;---------------------------------------------------------------------------
; Combo 1-2
[State -1, Combo 1-1]
type = ChangeState
value = 210
triggerall = ailevel = 0
triggerall = command = "down_a"
Triggerall = statetype = C
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Combo 15]
type = ChangeState
value = 215
triggerall = ailevel = 0
triggerall = command = "holdfwd"
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl


;---------------------------------------------------------------------------
; Combo 1-1
[State -1, Combo 1-1]
type = ChangeState
value = 200
triggerall = ailevel = 0
triggerall = command = "a"
triggerall = command != "holddown"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------

;---------------------------------------------------------------------------

;---------------------------------------------------------------------------
; Combo 2-1
[State -1, Combo 2-1]
type = ChangeState
value = 230
triggerall = ailevel = 0
triggerall = command = "holdfwd"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger2 = moveContact
;---------------------------------------------------------------------------
; Combo 2-1
[State -1, Combo 2-1]
type = ChangeState
value = 220
triggerall = ailevel = 0
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 210 && AnimElemTime(3) < 0
trigger2 = movecontact
trigger3 = stateno = 215 && time < 8.5
trigger3 = movecontact
trigger4 = stateno = 400 && AnimElemTime(6) < 0
trigger4 = movecontact
;----------------------------------------------------------------------
; abajo c
[State -1, abajo c]
type = ChangeState
value = 320
triggerall = command = "down_c"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger2 = movecontact
trigger3 = stateno = 240 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger3 = movecontact
;----------------------------------------------------------------------
; ascuas
[State -1, ascuas]
type = ChangeState
value = 310
triggerall = ailevel = 0
triggerall = command = "holdfwd"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 220 && animElemTime(3) >= 0 && AnimElemTime(4) < 0
trigger2 = movecontact
;---------------------------------------------------------------------------
; Handgun
[State -1, Handgun]
type = ChangeState
value = 300
triggerall = ailevel = 0
triggerall = command = "c"
Triggerall = statetype = S
trigger1 = ctrl
trigger2 = stateno = 240 && AnimElemTime(4) < 0
trigger2 = movecontact
trigger3 = stateno = 200 && AnimElemTime(4) < 0
trigger3 = movecontact
trigger4 = stateno = 210 && AnimElemTime(3) < 0
trigger4 = movecontact
trigger5 = stateno = 400 && AnimElemTime(6) < 0
trigger5 = movecontact
;---------------------------------------------------------------------------
; Air Combo 1-1
[State -1, Air Combo 1-1]
type = ChangeState
value = 600
triggerall = ailevel = 0
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 60 && pos y != 0
trigger3 = stateno = 70 && pos y != 0

;---------------------------------------------------------------------------
; Air Combo 2-1
[State -1, Air Combo 1-2]
type = ChangeState
value = 610
triggerall = ailevel = 0
triggerall = command = "b"
triggerall = command != "holdback"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600 && animelemtime(2) >= 0 && animelemtime(5) < 0
trigger2 = movecontact
trigger3 = stateno = 60 && pos y != 0
trigger4 = stateno = 70 && pos y != 0
;---------------------------------------------------------------------------
; Air Combo 3-1
[State -1, Air Combo 2-1]
type = ChangeState
value = 620
triggerall = ailevel = 0
triggerall = command = "c"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600 && animelemtime(2) >= 0 && animelemtime(5) < 0
trigger2 = movecontact
trigger3 = stateno = 610 && animelemtime(3) >= 0 && animelemtime(4) < 0
trigger3 = movecontact
trigger4 = stateno = 60 && pos y != 0
trigger5 = stateno = 70 && pos y != 0
;---------------------------------------------------------------------------
; air diagonal c
[State -1, Air diagonal c]
type = ChangeState
value = 621
triggerall = ailevel = 0
triggerall = command = "b"
triggerall = command = "holdback"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600 && animelemtime(2) >= 0 && animelemtime(5) < 0
trigger2 = movecontact
trigger3 = stateno = 610 && animelemtime(3) >= 0 && animelemtime(4) < 0
trigger3 = movecontact
trigger4 = stateno = 60 && pos y != 0
trigger5 = stateno = 70 && pos y != 0
;---------------------------------------------------------------------------
; Air Combo 1-1
[State -1, Air x]
type = ChangeState
value = 625
triggerall = ailevel = 0
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600 && animelemtime(2) >= 0 && animelemtime(5) < 0
trigger2 = movecontact
trigger3 = stateno = 610 && animelemtime(3) >= 0 && animelemtime(4) < 0
trigger3 = movecontact
trigger4 = stateno = 60 && pos y != 0
trigger5 = stateno = 70 && pos y != 0

; Air Combo 1-1
[State -1, Air x]
type = ChangeState
value = 626
triggerall = ailevel = 0
triggerall = command = "a"
triggerall = command = "holddown"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600 && animelemtime(2) >= 0 && animelemtime(5) < 0
trigger2 = movecontact
trigger3 = stateno = 610 && animelemtime(3) >= 0 && animelemtime(4) < 0
trigger3 = movecontact
trigger4 = stateno = 60 && pos y != 0
trigger5 = stateno = 70 && pos y != 0

