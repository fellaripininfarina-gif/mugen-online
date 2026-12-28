;-| Specials |-------------------------------------------------------
[Command]
name = "SPECIAL 2"
command = ~D, DB, B, a
time = 20

[Command]
name = "SPECIAL 1"
command = ~D, DF, F, a
time = 20

[command]
name = "SPECIAL 5"
command = ~D,DF,F,c
time = 20

[command]
name = "SPECIAL 6"
command = ~D,DB,B,c
time = 20

[command]
name = "SPECIAL 4"
command = ~D,DB,B,b
time = 20

[command]
name = "SPECIAL 3"
command = ~D,DF,F,b
time = 20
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

[Command]
name = "start"
command = s
time = 1

[Command]
name = "up" ;Required (do not remove)
command = $U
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
name = "holddowna";Required (do not remove)
command = /$D,a
time = 1

[Command]
name = "holddownb";Required (do not remove)
command = /$D,b
time = 1

[Command]
name = "holddownc";Required (do not remove)
command = /$D,c
time = 1

;-| Hold Button |----------------------------------------------------------
; Please define Anim 74140108 in your AIR file if AND ONLY IF you place these
; 7 Hold Button commands immediately after the 11 Single Button and Hold Dir
; commands at the very top of your CMD list, as demonstrated here.
; In this version of the AI code, these commands are only used by the XOR
; method, and thus are optional.  But there remains a possibility that a
; future version of the helper method might be helped by having these
; commands placed here, and Anim 74140108 would then be used to indicate
; that a partner character has a compatible CMD.

[Command]
name = "holda"
command = /a
time = 1

[Command]
name = "holdb"
command = /b
time = 1

[Command]
name = "holdc"
command = /c
time = 1

[Command]
name = "holdx"
command = /x
time = 1

[Command]
name = "holdy"
command = /y
time = 1

[Command]
name = "hold_z"
command = /z
time = 1

[Command]
name = "hold_s"
command = /s
time = 1


[Command]
name = "holdstart"
command = /s
time = 1

[Defaults]
[Command]
name = "a2"
command = a
time = 1

[Command]
name = "b2"
command = b
time = 1

[Command]
name = "c2"
command = c
time = 1

[Command]
name = "x2"
command = x
time = 1

[Command]
name = "y2"
command = y
time = 1

[Command]
name = "z2"
command = z
time = 1

[Command]
name = "start2"
command = s
time = 1

[Command]
name = "holdfwd2"
command = /$F
time = 1

[Command]
name = "holdback2"
command = /$B
time = 1

[Command]
name = "holdup2"
command = /$U
time = 1

[Command]
name = "holddown2"
command = /$D
time = 1

[Command]
name = "holda2"
command = /a
time = 1

[Command]
name = "holdb2"
command = /b
time = 1

[Command]
name = "holdc2"
command = /c
time = 1

[Command]
name = "holdx2"
command = /x
time = 1

[Command]
name = "holdy2"
command = /y
time = 1

[Command]
name = "holdz2"
command = /z
time = 1

[Command]
name = "holdstart2"
command = /s
time = 1

[Command]
name = "recovery2"
command = x+y
time = 1

; Here add matching commands for any moves that must never be used randomly
; by the computer, such as suicide moves and super moves, and add the pairs
; to the XOR VarSet controller in State -3.

; If you're desperate to make sure that the AI always gets turned on as soon
; as possible, you can add more equivalents for your own commands here too,
; and add to the XOR VarSet controller's triggers accordingly.  You should
; use button-only commands before using any commands with directional
; components, as the latter apparently doesn't work in Linux Mugen 2002.04.14.

; And of course, if you've run out of unique command labels (Mugen allows
; 128), you can remove as many of these as you want.  You'll of course need
; to modify the XOR VarSet controller's triggers accordingly, but Mugen
; will let you know if you forget to do so. :)

;-| Super Motions |--------------------------------------------------------

;-| Special Motions |------------------------------------------------------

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

;==================================================================================
;======| RELACIONADO À AI - AI RELATED |===========================================
;==================================================================================

; The main purpose of having these next two controllers here at the top of
; StateDef -1 is to make sure the AI helper never changes to a different state,
; but they also improve efficiency by preventing Mugen from wasting time
; processing the entire State -1 for the helper.
[State -1, AI Helper Check]
type = ChangeState
trigger1 = IsHelper(9741)
value = 9741

[State -1, AI Helper Check 2]
type = ChangeState
trigger1 = IsHelper(9742)
value = 9742

; This is generally the best place to put most of your AI directives.  For
; example, this controller would only be executed when the CPU is in control:
;
; [State -1, Haha!]
; type = ChangeState
; trigger1 = var(0) ; (Or use "var(59)>0" if you've chosen not to
;                   ; use the Simplifier variable/controller.)
; trigger1 = ctrl
; trigger1 = (StateType = S)
; trigger1 = (MoveType = I)
; trigger1 = (P2MoveType = H)
; trigger1 = (NumEnemy = 1)
; trigger1 = (Enemy,GetHitVar(HitTime) > 60)
; trigger1 = (PrevStateNo != 195)
; trigger1 = (Random < 99)
; value = 195

; And of course, most human-only command-based ChangeStates also belong
; in State -1.  For example, this move would only be performable by a human:
;
; [State -1, Death Before Dishonor]
; type = ChangeState
; trigger1 = (command = "suicide")
; trigger1 = !var(0) ; (Or use "var(59)<1" if you've chosen not to
;                    ; use the Simplifier variable/controller.)
; trigger1 = ctrl
; trigger1 = (StateType != A)
; trigger1 = (MoveType = I)
; value = {suicide state number}

;==================================================================================
;==================================================================================
;==================================================================================


;===========================================================================
;---------------------------------------------------------------------------

;===========================================================================
;---------------------------------------------------------------------------


;---------------------------------------------------------------------------


;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
[Statedef -1]
;-----------------------------------------------------------------------------


;Life Healing
[State -1]
type = ChangeState
value = 200000
triggerall = life < lifemax
triggerall = power > 12
trigger1 = command = "z"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;Fullmode
[State -1]
type = ChangeState
value = 100000
triggerall = var(10)=0
triggerall = power >= 3000
trigger1 = command = "y"
triggerall =  statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

;Vase mode
[State -1]
type = ChangeState
value = 100002
triggerall = var(10)=1
triggerall = numhelper(3600) = 0
triggerall = power >= 3000
trigger1 = command = "y"
triggerall =  statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

; Super Attack
[State -1, Sword Rampage]
type = ChangeState
triggerall = var(10)=0
Triggerall = power >= 3000
value = 3100
triggerall = command = "x"
trigger1 = statetype != A
trigger1 = ctrl
trigger2 = movehit && (stateno = 200 || Stateno = 210 || Stateno = 220)
trigger3 = movehit && (stateno = 300 || Stateno = 310 || Stateno = 320)
trigger4 = movehit && (stateno = 400 || Stateno = 410)

;Ultimate Attack
[State -1, Sword Rampage]
type = ChangeState
triggerall = var(10)=1
Triggerall = power >= 3000
value = 4500
triggerall = command = "x"
trigger1 = statetype != A
trigger1 = ctrl
[State -1, SPECIAL 1]
type = ChangeState
triggerall = var(10)=0
Triggerall = power >= 1500
value = 1000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, SPECIAL 1]
type = ChangeState
triggerall = var(10)=1
Triggerall = power >= 1000
value = 100600
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
[State -1, SPECIAL 2]
type = ChangeState
triggerall = var(10)=1
Triggerall = power >= 1000
value = 100700
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

[State -1, SPECIAL 3]
type = ChangeState
triggerall = var(10)=1
Triggerall = power >= 1000
value = 100800
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
[State -1, SPECIAL 2]
type = ChangeState
triggerall = var(10)=0
Triggerall = power >= 1000
value = 1100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
[State -1, SPECIAL 3]
type = ChangeState
triggerall = var(10)=0
triggerall = numhelper(1201) = 0 
Triggerall = power >= 1500
value = 1200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

[State -1, SPECIAL 4]
type = ChangeState
triggerall = var(10)=1
Triggerall = power >= 1500
triggerall = numhelper(100901) = 0
value = 100900
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0


;---------------------------------------------------------------------------
[State -1, SPECIAL 4]
type = ChangeState
triggerall = var(10)=0
Triggerall = power >= 1500
value = 1300
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
[State -1, SPECIAL 5]
type = ChangeState
triggerall = var(10)=0
triggerall = numhelper(1450) = 0
Triggerall = power >= 1000
value = 1400
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

;---------------------------------------------------------------------------
[State -1, SPECIAL 5]
type = ChangeState
triggerall = var(10)=1
triggerall = numhelper(101010) = 0
Triggerall = power >= 2000
value = 101000
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0



;---------------------------------------------------------------------------
[State -1, SPECIAL 6]
type = ChangeState
triggerall = var(10)=0
Triggerall = power >= 2000
triggerall = var(2) = 0
value = 1500
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

[State -1, SPECIAL 6]
type = ChangeState
triggerall = var(10)=1
Triggerall = power >= 2500
triggerall = var(19) = 0
value = 101100
triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0


;---------------------------------------------------------------------------
; Skill 7
[State -1, Skill 7]
type = ChangeState
triggerall = var(10)=0
triggerall = power >= 250
value = 360
triggerall = command = "holddown" && command = "b"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; Skill 8
[State -1, Skill 8]
type = ChangeState
triggerall = var(10)=0
triggerall = power >= 500
value =250
triggerall = command = "holddown" && command = "a"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

; A-down Snake
[State -1, Skill 7]
type = ChangeState
triggerall = var(10)=1
value = 100380
triggerall = command = "holddown" && command = "a"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
; B-down Snake
[State -1, Skill 8]
type = ChangeState
triggerall = var(10)=1
triggerall = power >= 250
value =100390
triggerall = command = "holddown" && command = "b"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

; C-down Snake
[State -1, Skill 8]
type = ChangeState
triggerall = var(10)=1
value =100395
triggerall = command = "holddown" && command = "c"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0


; Run Fwd
[State -1, Run Fwd]
type = ChangeState
triggerall = var(10)=0
value = 60
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Run Back
[State -1, Run Back]
type = ChangeState
triggerall = var(10)=0
value = 70
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl


;---------------------------------------------------------------------------
; Air Dash Forward
[State -1, Air Dash Forward]
type = ChangeState
triggerall = var(10)=0
triggerall = pos y < 0
value = 110
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Air Dash Backwards
[State -1, Air Dash Backwards]
type = ChangeState
triggerall = var(10)=0
triggerall = pos y < 0
value = 115
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl

; Run Fwd
[State -1, Run Fwd]
type = ChangeState
triggerall = stateno != 100022
triggerall = stateno != 100021
triggerall = var(10)=1
value = 100021
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
; Run Back
[State -1, Run Back]
triggerall = var(10)=1
triggerall = stateno != 100022
triggerall = stateno != 100021
type = ChangeState
value = 100022
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl


;---------------------------------------------------------------------------
; Air Dash Forward
[State -1, Air Dash Forward]
triggerall = var(10)=1
triggerall = stateno != 100023
triggerall = stateno != 100024
type = ChangeState
triggerall = pos y < 0
value = 100023
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = ctrl
ctrl = 1
;---------------------------------------------------------------------------
; Air Dash Backwards
[State -1, Air Dash Backwards]
triggerall = var(10)=1
triggerall = stateno != 100023
triggerall = stateno != 100024
type = ChangeState
triggerall = pos y < 0
value = 100024
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
ctrl = 1



;---------------------------------------------------------------------------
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
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;===========================================================================

; A
[State -1, A-sNAKE]
type = ChangeState
triggerall = var(10)=1
value = 100100
triggerall = command = "a"
triggerall = command != "holddown"
Triggerall = statetype != A
trigger1 = ctrl


; B
[State -1, B-sNAKE]
type = ChangeState
triggerall = var(10)=1
value = 100200
triggerall = command = "b"
triggerall = command != "holddown"
Triggerall = statetype != A
trigger1 = ctrl

; C-Snake
[State -1, C-1-Snake]
type = ChangeState
triggerall = var(10)=1
triggerall = numhelper(100301) = 0
triggerall = power >= 500
value = 100300
triggerall = command = "c"
triggerall = command != "holddown"
Triggerall = statetype != A
trigger1 = ctrl

; C-Snake
[State -1, C-1-Snake]
type = ChangeState
triggerall = var(10)=1
triggerall = numhelper(100301) = 1
triggerall = numhelper(100306) = 0
triggerall = power >= 750
value = 100305
triggerall = command = "c"
triggerall = command != "holddown"
Triggerall = statetype != A
trigger1 = ctrl
[State -1, C-1-Snake]
type = ChangeState
triggerall = var(10)=1
triggerall = numhelper(100301) = 1
triggerall = numhelper(100306) = 1
triggerall = numhelper(100316) = 0
triggerall = power >= 500
value = 100315
triggerall = command = "c"
triggerall = command != "holddown"
Triggerall = statetype != A
trigger1 = ctrl
; A
[State -1, A]
type = ChangeState
triggerall = var(10)=0
value = 200
triggerall = command = "a"
triggerall = command != "holddown"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; B
[State -1, B]
type = ChangeState
triggerall = var(10)=0
value = 300
triggerall = command = "b"
triggerall = command != "holddown"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C
[State -1, C-1]
type = ChangeState
triggerall = var(10)=0
triggerall = numhelper(401) = 0
triggerall = numhelper(406) = 0
triggerall = power >= 250
value = 400
triggerall = command = "c"
triggerall = command != "holddown"
Triggerall = statetype != A
trigger1 = ctrl

; C
[State -1, C-2]
type = ChangeState
triggerall = var(10)=0
triggerall = numhelper(401) = 1
triggerall = numhelper(406) = 0
triggerall = numhelper(409) = 0
triggerall = power >= 250
value = 405
triggerall = command = "c"
triggerall = command != "holddown"
Triggerall = statetype != A
trigger1 = ctrl

; C
[State -1, C-2]
type = ChangeState
triggerall = var(10)=0
triggerall = numhelper(421) = 0
triggerall = power >= 250
value = 420
triggerall = command = "c"
triggerall = command != "holddown"
Triggerall = statetype != A
trigger1 = ctrl

; C
[State -1, C-2]
triggerall = var(10)=0
type = ChangeState
triggerall = numhelper(421) = 1
triggerall = command != "holddown"
value = 424
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl

; B Aire
[State -1, B Aire]
type = ChangeState
triggerall = var(10)=1
value = 100370
triggerall = stateno != 100023||stateno != 100024
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl

; C Aire
[State -1, C Aire]
triggerall = var(10)=1
type = ChangeState
value = 100375
triggerall = stateno != 100023||stateno != 100024
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl


;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
type = ChangeState
triggerall = power>= 100
value = 270
triggerall = stateno != 110||stateno != 115
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl


;---------------------------------------------------------------------------
; B Aire
[State -1, B Aire]
type = ChangeState
value = 370
triggerall = stateno != 110||stateno != 115
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
value = 470
triggerall = stateno != 110||stateno != 115
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
