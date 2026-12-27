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
;   time = time (optional)
;   buffer.time = time (optional)
;
; - some_name
;   A name to give that command. You'll use this name to refer to
;   that command in the state entry, as well as the CNS. It is case-
;   sensitive (QCB_a is NOT the same as Qcb_a or QCB_A).
;
; - command
;   list of buttons or directions, separated by commas. Each of these
;   buttons or directions is referred to as a "symbol".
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
;   greater-than (>) - means there must be no other keys pressed or released
;                      between the previous and the current symbol.
;          egs. command = a, >~a   ;press a and release it without having hit
;                                  ;or released any other keys in between
;   You can combine the symbols:
;     eg. command = ~30$D, a+b     ;hold D, DB or DF for 30 ticks, release,
;                                  ;then press a and b together
;
;   Note: Successive direction symbols are always expanded in a manner similar
;         to this example:
;           command = F, F
;         is expanded when MUGEN reads it, to become equivalent to:
;           command = F, >~F, >F
;
;   It is recommended that for most "motion" commads, eg. quarter-circle-fwd,
;   you start off with a "release direction". This makes the command easier
;   to do.
;
; - time (optional)
;   Time allowed to do the command, given in game-ticks. The default
;   value for this is set in the [Defaults] section below. A typical
;   value is 15.
;
; - buffer.time (optional)
;   Time that the command will be buffered for. If the command is done
;   successfully, then it will be valid for this time. The simplest
;   case is to set this to 1. That means that the command is valid
;   only in the same tick it is performed. With a higher value, such
;   as 3 or 4, you can get a "looser" feel to the command. The result
;   is that combos can become easier to do because you can perform
;   the command early. Attacks just as you regain control (eg. from
;   getting up) also become easier to do. The side effect of this is
;   that the command is continuously asserted, so it will seem as if
;   you had performed the move rapidly in succession during the valid
;   time. To understand this, try setting buffer.time to 30 and hit
;   a fast attack, such as KFM's light punch.
;   The default value for this is set in the [Defaults] section below.
;   This parameter does not affect hold-only commands (eg. /F). It
;   will be assumed to be 1 for those commands.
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
command.time = 12

; Default value for the "buffer.time" parameter of a Command. Minimum 1,
; maximum 30.
command.buffer.time = 4

;-| Super Motions |--------------------------------------------------------
;The following two have the same name, but different motion.
;Either one will be detected by a "command = TripleKFPalm" trigger.
;Time is set to 20 (instead of default of 15) to make the move
;easier to do.
[Command]
name = "Arc_Drive"
command = x
time = 30
buffer.time = 8
;-| Special Motions |------------------------------------------------------
[Command]
name = "QCF_A"
command = ~D, DF, F, a
time = 16
buffer.time = 8

[Command]
name = "QCF_B"
command = ~D, DF, F, b
time = 16
buffer.time = 8

[Command]
name = "QCF_C"
command = ~D, DF, F, c
time = 16
buffer.time = 8

[Command]
name = "QCB_A"
command = ~D, DB, B, a
time = 16
buffer.time = 8

[Command]
name = "QCB_B"
command = ~D, DB, B, b
time = 16
buffer.time = 8

[Command]
name = "QCB_C"
command = ~D, DB, B, c
time = 16
buffer.time = 8

[Command]
name = "DD_A"
command = ~D, D, a
time = 16
buffer.time = 8

[Command]
name = "DD_B"
command = ~D, D, b
time = 16
buffer.time = 8

[Command]
name = "DD_C"
command = ~D, D, c
time = 16
buffer.time = 8

;---------------------------------------------------------------------------
;Charge_Down_Up
[Command]
name = "HighJump"
command = ~$D, UF
time = 10
buffer.time = 2

[Command]
name = "BackJump"
command = ~$D, UB
time = 10
buffer.time = 2

[Command]
name = "NeutralJump"
command = ~$D, U
time = 10
buffer.time = 2

;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF"     ;Required (do not remove)
command = F, F
time = 12
buffer.time = 4

[Command]
name = "BB"     ;Required (do not remove)
command = B, B
time = 12
buffer.time = 4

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
name = "holdz"
command = /z
time = 1

[Command]
name = "holdstart"
command = /s
time = 1

;-| CPU |--------------------------------------------------------------
; Note that if you make any changes to the basic one-button or recovery
; commands, you'll need to make the same changes to their matching commands here
; and/or in the XOR VarSet controller.  That includes things like, for example:
;  * changing the recovery command to use a different combination of buttons.
;  * renaming the b button command as "d", or the start button command as "s".
;  * switching the button names around, e.g. so button y triggers "a" and button a triggers "y".
;  * having more than one way to trigger the same command name.
; If you understand how the XOR method works, the proper changes should be obvious.
; If you don't understand it, then simply disable the lines in the XOR VarSet
; controller that correspond to the commands you've altered.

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
; and add to the XOR VarSet controller's triggers accordingly.

; And of course, if you've run out of unique command labels (Mugen allows
; 128), you can remove as many of these as you want.  You'll of course need
; to modify the XOR VarSet controller's triggers accordingly, but Mugen
; will let you know if you forget to do so. :)

;-----------------------•ûŒü‚¿‚å‚¢‚¨‚µ@‚·‚®ƒŒƒo[‚Í‚È‚·‚Á‚Ä“®ì
[Command]
name = "Fr"
command = $F
time = 1

[Command]
name = "Ba"
command = $B
time = 1

[Command]
name = "UP"
command = $U
time = 10
buffer.time = 12

[Command]
name = "Do"
command = $D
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
name = "HoldB"
command = /$b
time = 1

[Command]
name = "HoldC"
command = /$c
time = 1

[Command]
name = "HoldS"
command = /$s
time = 1
;-| Recovery Dir |--------------------------------------------------------------
[Command]
name = "ReF"
command = $F
time = 1
buffer.time=6

[Command]
name = "ReB"
command = $B
time = 1
buffer.time=6

[Command]
name = "ReU"
command = $U
time = 1
buffer.time=6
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
;Run Fwd
[State -1, Run Fwd]
type = ChangeState
value = 100
TriggerAll = !ailevel
triggerall = statetype !=A
triggerall = ctrl
triggerall = stateno!=100
triggerall = stateno!=40
trigger1 = command = "FF"
trigger1 = p2bodydist x>=0 && anim!=5
trigger2 = command = "BB"
trigger2 = p2bodydist x>=0 && anim=5

;---------------------------------------------------------------------------
;Run Back
[State -1, Run Back]
type = ChangeState
value = 105
TriggerAll = !ailevel
triggerall = statetype !=A
triggerall = ctrl
triggerall = stateno!=105
triggerall = stateno!=40
trigger1 = command = "BB"
trigger1 = p2bodydist x>=0 && anim!=5
trigger2 = command = "FF"
trigger2 = p2bodydist x>=0 && anim=5
;---------------------------------------------------------------------------
;Air Dash Fwd
[State -1, Air Dash Fwd]
type = ChangeState
value = 111
TriggerAll = !ailevel
triggerall = var(30)!=0
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = ctrl
trigger1 = stateno!=105
;---------------------------------------------------------------------------
;Air Dash Back
[State -1, Air Dash Back]
type = ChangeState
value = 116
TriggerAll = !ailevel
triggerall = var(30)!=0
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
trigger1 = stateno != 105
;---------------------------------------------------------------------------
;Combo Jump AIR
[State -1, Combo Jump AIR]
type = ChangeState
TriggerAll = !ailevel
triggerall = command       = "UP"  || command       = "holdup"
triggerall = statetype    = A
triggerall = stateno != [850,880]
triggerall = stateno != 292
trigger1 = movecontact
trigger1 = var(5)=0
trigger1 = fvar(30)=1
value = 45
;---------------------------------------------------------------------------
;High Jump
[State -1, High Jump]
type = ChangeState
value = 60
TriggerAll = !ailevel
triggerall = command       = "HighJump"
triggerall = statetype    != A
trigger1   = ctrl
trigger2   = stateno       = 100
trigger2   = animelemtime(3) >= 0
;trigger3   = movehit>1
;trigger3 = fvar(30)=1
ignorehitpause=1
;---------------------------------------------------------------------------
;Back Jump
[State -1, Back Jump]
type = ChangeState
value = 65
TriggerAll = !ailevel
triggerall = command       = "BackJump"
triggerall = statetype    != A
trigger1   = ctrl
trigger2   = stateno       = 100
trigger2   = animelemtime(3) >= 0
;trigger3   = movehit>1
;trigger3 = fvar(30)=1
ignorehitpause=1
;---------------------------------------------------------------------------
;Neutral Super Jump
[State -1, Neutral Super Jump]
type = ChangeState
TriggerAll = !ailevel
value = 70
triggerall = command       = "NeutralJump"
triggerall = statetype    != A
trigger1   = ctrl
;trigger2   = movehit>1
;trigger2 = fvar(30)=1
ignorehitpause=1
;---------------------------------------------------------------------------
;Combo Jump
[State -1, Combo Jump]
type = ChangeState
value = 40
triggerall = stateno!=[800,890]
TriggerAll = !ailevel
;triggerall = enemy,statetype=A && enemy,movetype=H
triggerall = command       = "UP"  || command       = "holdup"
triggerall = statetype    != A
trigger1   = movehit>1
trigger1 = fvar(30)=1
ignorehitpause=1
;===========================================================================
;Recovery
[State -1,Recovery]
type = ChangeState
value = 5220
triggerall = alive ;&& !ailevel
triggerall = command       = "ReF" || command = "ReB" || command = "ReU"
triggerall = canrecover
trigger1   = stateno       = 5100
trigger1   = time          = [0,3]
;===========================================================================
;Taunt
[State -1, Taunt]
type = ChangeState
value = 195
triggerall = command = "start"
trigger1 = statetype = S && !ailevel
trigger1 = ctrl
;---------------------------------------------------------------------------
;Heat
[State -1, Heat]
type = ChangeState
value = 1500
TriggerAll = !ailevel
triggerall = command = "y"
triggerall = command != "holdfwd" && command != "holdback"
triggerall = command != "holddown"
triggerall = statetype = S
triggerall = ctrl
trigger1 = var(35)=3
trigger2 = power>=1000
trigger2 = var(35)=0
;---------------------------------------------------------------------------
;Dodge
[State -1, Dodge]
type = ChangeState
TriggerAll = !ailevel
value = 990
triggerall = command = "y"
;triggerall = command != "holdfwd" && command != "holdback"
triggerall = command = "holddown"
triggerall = statetype = C
trigger1 = ctrl
;---------------------------------------------------------------------------
;Throw
[State -1, Throw]
type = ChangeState
TriggerAll = !ailevel
value = 800
triggerall = command = "y"
triggerall = command != "holddown"
triggerall = statetype != A
triggerall = ctrl
trigger1 = command = "holdfwd" || command = "holdback"
trigger2 = (command != "holdfwd" && command != "holdback") && power < 1000
;---------------------------------------------------------------------------
;Air Throw
[State -1, Air Throw]
type = ChangeState
TriggerAll = !ailevel
value = 850
triggerall = stateno!=[850,890]
triggerall = command = "y"
triggerall = enemynear(0),p2bodydist x< 25
triggerall = enemynear(0),statetype = A
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = movehit
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;Recovery
[State -1,Recovery]
type = ChangeState
value = 5220
triggerall = alive ;&& !ailevel
triggerall = command       = "ReF" || command = "ReB" || command = "ReU"
triggerall = canrecover
trigger1   = stateno       = 5100
trigger1   = time          = [0,3]
;===========================================================================
;Arc Drive: Santoryu Ougi - Santen Sekai
[State -1, AD: Santen Sekai]
type = ChangeState
value = 700
triggerall = command = "Arc_Drive"
triggerall = statetype != A && !ailevel
triggerall = var(35)=1 || var(35)=3
trigger1 = ctrl
trigger2 = movecontact>3
trigger2 = fvar(30)=1
;===========================================================================
;Another Arc Drive: Asura Ichibugin
[State -1, AAD: Asura Ichibugin]
type = ChangeState
value = 1100
triggerall = command = "Arc_Drive"
triggerall = statetype != A && !ailevel
triggerall = var(35)=2
trigger1 = ctrl
trigger2 = movecontact>3
trigger2 = fvar(30)=1
;===========================================================================
;Last Arc: Ittoryu Yai - Shishi Son Son
[State -1, Shishi Son Son]
type = ChangeState
value = 900
triggerall = command = "z" && !ailevel
triggerall = statetype != A
triggerall = var(35)=2
trigger1 = ctrl
;===========================================================================
;SP Combo EX
[State -1, SP Combo, EX EDGE]
type = ChangeState
value = 420
triggerall = command = "QCF_C"
triggerall = statetype != A && !ailevel
triggerall = (power>=1000 && var(35)=0) || var(35)>0
trigger1 = ctrl
trigger2 = movecontact>3
trigger2 = fvar(30)=1
;===========================================================================
;SP Combo A
[State -1, SP Combo, Type A]
type = ChangeState
value = 400
triggerall = command = "QCF_A"
triggerall = statetype != A && !ailevel
trigger1 = ctrl
trigger2 = movecontact
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;SP Combo B
[State -1, SP Combo, Type B]
type = ChangeState
value = 410
triggerall = command = "QCF_B"
triggerall = statetype != A && !ailevel
trigger1 = ctrl
trigger2 = movecontact
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;SP Combo C
[State -1, SP Combo, Type C]
type = ChangeState
value = 410
triggerall = command = "QCF_C"
triggerall = statetype != A && !ailevel
triggerall = power < 1000
trigger1 = ctrl
trigger2 = movecontact
trigger2 = fvar(30)=1

;---------------------------------------------------------------------------
;Nigorila, Type A
[State -1, Nigorila, Type A]
type = ChangeState
value = 1200
triggerall = command = "QCF_A"
triggerall = statetype = A && !ailevel
trigger1 = ctrl
trigger2 = movecontact
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;Nigorila, Type B
[State -1, Nigorila, Type B]
type = ChangeState
value = 1210
triggerall = command = "QCF_B"
triggerall = statetype = A && !ailevel
trigger1 = ctrl
trigger2 = movecontact
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;Nigorila, Type C
[State -1, Nigorila, Type B]
type = ChangeState
value = 1220
triggerall = command = "QCF_C"
triggerall = statetype = A && !ailevel
trigger1 = ctrl
trigger2 = movecontact
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;Falling Combo EX
[State -1, Falling Combo, EX EDGE]
type = ChangeState
value = 640
triggerall = command = "QCB_C"
triggerall = statetype = A && !ailevel
triggerall = pos y < -10
triggerall = (power>=1000 && var(35)=0) || var(35)>0
trigger1 = ctrl
trigger2 = movecontact>3
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;Falling Combo A
[State -1, Falling Combo, Type A]
type = ChangeState
value = 600
triggerall = command = "QCB_A"
triggerall = statetype = A && !ailevel
triggerall = pos y < -10
trigger1 = ctrl
trigger2 = movecontact
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;Falling Combo B
[State -1, Falling Combo, Type B]
type = ChangeState
value = 620
triggerall = command = "QCB_B"
triggerall = statetype = A && !ailevel
triggerall = pos y < -10
trigger1 = ctrl
trigger2 = movecontact
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;Falling Combo C
[State -1, Falling Combo, Type C]
type = ChangeState
value = 620
triggerall = command = "QCB_C"
triggerall = statetype = A && !ailevel
triggerall = power < 1000
triggerall = pos y < -10
trigger1 = ctrl
trigger2 = movecontact
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;Onigiri EX
[State -1, Onigiri, EX EDGE]
type = ChangeState
value = 520
triggerall = command = "QCB_C"
triggerall = statetype != A && !ailevel
triggerall = (power>=1000 && var(35)=0) || var(35)>0
trigger1 = ctrl
trigger2 = movecontact>3
trigger2 = fvar(30)=1
;===========================================================================
;Onigiri A
[State -1, Onigiri, Type A]
type = ChangeState
value = 500
triggerall = command = "QCB_A"
triggerall = statetype != A && !ailevel
trigger1 = ctrl
trigger2 = movecontact
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;Onigiri B
[State -1, Onigiri, Type B]
type = ChangeState
value = 510
triggerall = command = "QCB_B"
triggerall = statetype != A && !ailevel
trigger1 = ctrl
trigger2 = movecontact
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;Onigiri C
[State -1, Onigiri, Type C]
type = ChangeState
value = 510
triggerall = command = "QCB_C"
triggerall = statetype != A && !ailevel
triggerall = power < 1000
trigger1 = ctrl
trigger2 = movecontact
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;Tatsumaki EX
[State -1, Tatsumaki, EX EDGE]
type = ChangeState
value = 1020
triggerall = command = "DD_C"
triggerall = statetype != A && !ailevel
triggerall = (power>=1000 && var(35)=0) || var(35)>0
triggerall = fvar(30)=1
trigger1 = ctrl
trigger2 = movecontact>3
;===========================================================================
;Tatsumaki A
[State -1, Tatsumaki, Type A]
type = ChangeState
value = 1000
triggerall = command = "DD_A"
triggerall = statetype != A && !ailevel
triggerall = fvar(30)=1
trigger1 = ctrl
trigger2 = movecontact
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;Tatsumaki B
[State -1, Tatsumaki, Type B]
type = ChangeState
value = 1010
triggerall = command = "DD_B"
triggerall = statetype != A && !ailevel
triggerall = fvar(30)=1
trigger1 = ctrl
trigger2 = movecontact
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;Tatsumaki C
[State -1, Tatsumaki, Type C]
type = ChangeState
value = 1010
triggerall = command = "DD_C"
triggerall = statetype != A && !ailevel
triggerall = power < 1000
triggerall = fvar(30)=1
trigger1 = ctrl
trigger2 = movecontact
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;A
[State -1, A]
type = ChangeState
value = 200
triggerall = command = "a" && !ailevel
triggerall = command != "holddown"
triggerall = statetype != A
triggerall = fvar(30)=1
trigger1 = ctrl
trigger1 = fvar(20)=1
trigger2 = stateno = 200
trigger2 = time > 5
trigger3 = stateno = 210
trigger3 = time > 6
trigger4 = movecontact>3
trigger4 = fvar(30)=1
;---------------------------------------------------------------------------
;Crouch A
[State -1, Crouch A]
type = ChangeState
value = 210
triggerall = command = "a" && !ailevel
triggerall = command = "holddown"
triggerall = statetype != A
triggerall = fvar(30)=1
trigger1 = ctrl
trigger1 = fvar(21)=1
trigger2 = stateno = 210
trigger2 = time > 60
trigger3 = stateno = 200
trigger3 = time > 5
trigger4 = movecontact>3
trigger4 = fvar(30)=1
trigger4 = stateno!=210
;---------------------------------------------------------------------------
;Jump A
[State -1, Jump A]
type = ChangeState
value = 220
triggerall = stateno!=[800,890]
triggerall = command = "a" && !ailevel
triggerall = statetype = A
trigger1 = ctrl
trigger2 = movecontact>3
trigger2 = stateno!=220
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;B
[State -1, B]
type = ChangeState
value = 230
triggerall = command = "b" && !ailevel
triggerall = command != "holddown"
triggerall = statetype != A
triggerall = fvar(23)=1
trigger1 = ctrl
trigger2 = movecontact>3
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;B Part 2
[State -1, B Part 2]
type = ChangeState
value = 231
triggerall = command = "b" && !ailevel
triggerall = command != "holddown"
trigger1 = stateno = 230
trigger1 = movecontact>3
;---------------------------------------------------------------------------
;Crouch B
[State -1, Crouch B]
type = ChangeState
value = 240
triggerall = command = "b" && !ailevel
triggerall = command = "holddown"
triggerall = statetype != A
triggerall = fvar(24)=1
trigger1 = ctrl
trigger2 = movecontact>3
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;Jump B
[State -1, Jump B]
type = ChangeState
value = 250
triggerall = stateno!=[800,890]
triggerall = command = "b" && !ailevel
triggerall = statetype = A
trigger1 = ctrl
trigger2 = movecontact>3
trigger2 = stateno!=250
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;Fwd+C
[State -1, Fwd+C]
type = ChangeState
value = 310
triggerall = command = "c" && !ailevel
triggerall = command = "holdfwd"
triggerall = command != "holdback"
triggerall = command != "holddown"
triggerall = statetype != A
triggerall = fvar(31)=1
trigger1 = ctrl
trigger2 = movecontact>3
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;C
[State -1, C]
type = ChangeState
value = 260
triggerall = command = "c" && !ailevel
triggerall = command != "holdback"
triggerall = command != "holddown"
triggerall = statetype != A
triggerall = fvar(26)=1
trigger1 = ctrl
trigger2 = movecontact>3
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;Crouch C
[State -1, Crouch C]
type = ChangeState
value = 270
triggerall = command = "c" && !ailevel
triggerall = command != "holdback"
triggerall = command = "holddown"
triggerall = statetype != A
triggerall = fvar(27)=1
trigger1 = ctrl
trigger2 = movecontact>3
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;Back C - Upper Slash
[State -1, Back C - Upper Slash]
type = ChangeState
value = 280
triggerall = command = "c" && !ailevel
triggerall = command = "holdback"
triggerall = statetype != A
triggerall = fvar(28)=1
trigger1 = ctrl
trigger2 = movecontact>3
trigger2 = fvar(30)=1
;---------------------------------------------------------------------------
;Jump C
[State -1, Jump C]
type = ChangeState
value = 290
triggerall = stateno!=[800,890]
triggerall =  command = "c" && !ailevel
triggerall = statetype = A
;triggerall = fvar(29)
trigger1 = ctrl
trigger2 = movecontact>3
trigger2 = stateno!=[290,292]
trigger2 = fvar(30)=1

;=================================================AI=AI=AI=AI===========================================

[State -1, AI Heat]
type = ChangeState
value = 1500
triggerall = (var(35)=3 || power>=1000 && var(35)=0 && random < (300+350*(power>1999)))
triggerall = statetype != L && statetype != A && cond(p2bodydist x > 100,!inguarddist,1)
triggerall = ailevel > 3 && roundstate = 2 && numenemy && enemynear(var(59)),ctrl=0
triggerall = (ctrl || stateno = 21) && alive
trigger1 = abs(p2bodydist x) >= 0+(enemynear(var(59)),vel x * 6) || (enemynear(var(59)), movetype = H && !enemynear(var(59)),canrecover) || (enemynear(var(59)),statetype = L && enemynear(var(59)), stateno < 5120)
trigger1 = random < ((18+(random%51)+32*(life<lifemax*0.5 && ailevel > 6)+15*(enemynear(var(59)), statetype = L && enemynear(var(59)),stateno < 5120)+5*(!(enemynear(var(59)),ctrl)&& enemynear(var(59)),movetype !=A)+(7*roundno)+(4*matchno)+10*(life<=lifemax/2)+20*(life<=lifemax/3))*(AILevel ** 2 / 64.0))

[State -1, AI 40]
type = ChangeState
triggerall = AIlevel
triggerall = Numenemy && RoundState = 2
triggerall = StateType != A
triggerall = alive
triggerall = !(StateNo = 40 || StateNo = 45)
triggerall = !(StateNo = 52 || PrevStateNo = 52)
trigger1 = stateno = 280 && random < 777
trigger1 = movehit = [1,6]
value = 40
ctrl = 1

[State -1, AI 200]
type = ChangeState
value = 200
ctrl = 0
triggerall = ailevel && roundstate = 2 && numenemy && alive && fvar(30)=1 ;&& !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = ((moveguarded = [1,2])||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -3),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 5 * fvar(7)),p2bodydist x) = [-5,21]
triggerall = P2Dist y + (fvar(8) * 5 + 0.5*(fvar(9) * 5 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-19,-29),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21) && fvar(20) = 1
trigger1 = random < ((150+900*(stateno = 990 || prevstateno = 990)+35*(life<lifemax/2)+35*(life<lifemax/3)+64*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+256*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(20) = 1
trigger2 = enemynear(var(59)),time+5< helper(161616),var(8)
trigger2 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(20) = 1
trigger3 = enemynear(var(59)),time+5< helper(161616),var(9)
trigger3 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(20) = 1
trigger4 = enemynear(var(59)),time+5< helper(161616),var(10)
trigger4 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(20) = 1
trigger5 = enemynear(var(59)),time+5< helper(161616),var(11)
trigger5 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(20) = 1
trigger6 = enemynear(var(59)),time+5< helper(161616),var(12)
trigger6 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(20) = 1
trigger7 = enemynear(var(59)),time+5< helper(161616),var(13)
trigger7 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(20) = 1
trigger8 = enemynear(var(59)),time+5< helper(161616),var(14)
trigger8 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(20) = 1
trigger9 = enemynear(var(59)),time+5< helper(161616),var(22)
trigger9 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(20) = 1
trigger10 = enemynear(var(59)),time+5< helper(161616),var(23)
trigger10 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(20) = 1
trigger11 = enemynear(var(59)),time+5< helper(161616),var(24)
trigger11 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(20) = 1
trigger12 = enemynear(var(59)),time+5< helper(161616),var(25)
trigger12 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(20) = 1
trigger13 = enemynear(var(59)),time+5< helper(161616),var(26)
trigger13 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(20) = 1
trigger14 = enemynear(var(59)),time+5< helper(161616),var(27)
trigger14 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(20) = 1
trigger15 = enemynear(var(59)),time+5< helper(161616),var(28)
trigger15 = random < ((520+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = stateno = 200 && prevstateno != 200 && time > 5 || stateno = 210 && time > 6 || fvar(30)=1 && movecontact > 1
trigger16 = ((moveguarded = [1,2])|| (movehit = [1,4])) && stateno != 280 && fvar(20) = 1
trigger16 = random < ((444+(roundno*10)+(matchno*7)+100*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 210]
type = ChangeState
value = 210
ctrl = 0
triggerall = ailevel && roundstate = 2 && numenemy && alive && fvar(30)=1 ;&& !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = ((moveguarded = [1,2])||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -3),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 5 * fvar(7)),p2bodydist x) = [-5,40]
triggerall = P2Dist y + (fvar(8) * 5 + 0.5*(fvar(9) * 5 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-23,-38),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21) & fvar(21) = 1
trigger1 = random < ((100+900*(stateno = 990 || prevstateno = 990)+35*(life<lifemax/2)+35*(life<lifemax/3)+64*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+256*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(21) = 1
trigger2 = enemynear(var(59)),time+5< helper(161616),var(8)
trigger2 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(21) = 1
trigger3 = enemynear(var(59)),time+5< helper(161616),var(9)
trigger3 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(21) = 1
trigger4 = enemynear(var(59)),time+5< helper(161616),var(10)
trigger4 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(21) = 1
trigger5 = enemynear(var(59)),time+5< helper(161616),var(11)
trigger5 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(21) = 1
trigger6 = enemynear(var(59)),time+5< helper(161616),var(12)
trigger6 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(21) = 1
trigger7 = enemynear(var(59)),time+5< helper(161616),var(13)
trigger7 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(21) = 1
trigger8 = enemynear(var(59)),time+5< helper(161616),var(14)
trigger8 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(21) = 1
trigger9 = enemynear(var(59)),time+5< helper(161616),var(22)
trigger9 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(21) = 1
trigger10 = enemynear(var(59)),time+5< helper(161616),var(23)
trigger10 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(21) = 1
trigger11 = enemynear(var(59)),time+5< helper(161616),var(24)
trigger11 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(21) = 1
trigger12 = enemynear(var(59)),time+5< helper(161616),var(25)
trigger12 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(21) = 1
trigger13 = enemynear(var(59)),time+5< helper(161616),var(26)
trigger13 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(21) = 1
trigger14 = enemynear(var(59)),time+5< helper(161616),var(27)
trigger14 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(21) = 1
trigger15 = enemynear(var(59)),time+5< helper(161616),var(28)
trigger15 = random < ((520+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = stateno = 200 && time > 5 || stateno = 210 && prevstateno != 210 && time > 5 || fvar(30)=1 && movecontact > 1 && stateno != 210
trigger16 = ((moveguarded = [1,2])|| (movehit = [1,4])) && stateno != 280 && fvar(21) = 1
trigger16 = random < ((444+(roundno*10)+(matchno*7)+100*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 240]
type = ChangeState
value = 240
triggerall = ailevel && roundstate = 2 && numenemy && alive && fvar(24) = 1 ;&& !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = ((moveguarded = [1,2])||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -8),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 11 * fvar(7)),p2bodydist x) = [-5,60]
triggerall = P2Dist y + (fvar(8) * 11 + 0.5*(fvar(9) * 11 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-17,-32),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21)
trigger1 = random < ((100+900*(stateno = 990 || prevstateno = 990)+35*(life<lifemax/2)+35*(life<lifemax/3)+64*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+100*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger2 = enemynear(var(59)),time+11< helper(161616),var(8)
trigger2 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger3 = enemynear(var(59)),time+11< helper(161616),var(9)
trigger3 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger4 = enemynear(var(59)),time+11< helper(161616),var(10)
trigger4 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger5 = enemynear(var(59)),time+11< helper(161616),var(11)
trigger5 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger6 = enemynear(var(59)),time+11< helper(161616),var(12)
trigger6 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger7 = enemynear(var(59)),time+11< helper(161616),var(13)
trigger7 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger8 = enemynear(var(59)),time+11< helper(161616),var(14)
trigger8 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger9 = enemynear(var(59)),time+11< helper(161616),var(22)
trigger9 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger10 = enemynear(var(59)),time+11< helper(161616),var(23)
trigger10 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger11 = enemynear(var(59)),time+11< helper(161616),var(24)
trigger11 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger12 = enemynear(var(59)),time+11< helper(161616),var(25)
trigger12 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger13 = enemynear(var(59)),time+11< helper(161616),var(26)
trigger13 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger14 = enemynear(var(59)),time+11< helper(161616),var(27)
trigger14 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger15 = enemynear(var(59)),time+11< helper(161616),var(28)
trigger15 = random < ((520+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = stateno = 200 && time > 8 || stateno = 230 && time > 7 || stateno = 210 && time > 5 || stateno = 231 && time > 5 || fvar(30)=1 && movecontact > 1
trigger16 = ((moveguarded = [1,2])|| (movehit = [1,4])) && stateno != 280
trigger16 = random < ((444+(roundno*10)+(matchno*7)+100*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 230]
type = ChangeState
value = 230
triggerall = ailevel && roundstate = 2 && numenemy && alive && fvar(23)=1 ;&& !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = ((moveguarded = [1,2])||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -6),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 8 * fvar(7)),p2bodydist x) = [-5,70]
triggerall = P2Dist y + (fvar(8) * 8 + 0.5*(fvar(9) * 8 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-19,-29),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21) && fvar(23) = 1
trigger1 = random < ((100+35*(life<lifemax/2)+35*(life<lifemax/3)+64*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+100*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(23) = 1
trigger2 = enemynear(var(59)),time+8< helper(161616),var(8)
trigger2 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(23) = 1
trigger3 = enemynear(var(59)),time+8< helper(161616),var(9)
trigger3 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(23) = 1
trigger4 = enemynear(var(59)),time+8< helper(161616),var(10)
trigger4 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(23) = 1
trigger5 = enemynear(var(59)),time+8< helper(161616),var(11)
trigger5 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(23) = 1
trigger6 = enemynear(var(59)),time+8< helper(161616),var(12)
trigger6 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(23) = 1
trigger7 = enemynear(var(59)),time+8< helper(161616),var(13)
trigger7 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(23) = 1
trigger8 = enemynear(var(59)),time+8< helper(161616),var(14)
trigger8 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(23) = 1
trigger9 = enemynear(var(59)),time+8< helper(161616),var(22)
trigger9 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(23) = 1
trigger10 = enemynear(var(59)),time+8< helper(161616),var(23)
trigger10 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(23) = 1
trigger11 = enemynear(var(59)),time+8< helper(161616),var(24)
trigger11 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(23) = 1
trigger12 = enemynear(var(59)),time+8< helper(161616),var(25)
trigger12 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(23) = 1
trigger13 = enemynear(var(59)),time+8< helper(161616),var(26)
trigger13 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(23) = 1
trigger14 = enemynear(var(59)),time+8< helper(161616),var(27)
trigger14 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) && fvar(23) = 1
trigger15 = enemynear(var(59)),time+8< helper(161616),var(28)
trigger15 = random < ((520+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = stateno = 200 && time > 5 || stateno = 210 && time > 5 || fvar(30)=1 && movecontact > 1
trigger16 = ((moveguarded = [1,2])|| (movehit = [1,4])) && stateno != 280 && fvar(23) = 1
trigger16 = random < ((444+(roundno*10)+(matchno*7)+100*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 231]
type = ChangeState
value = 231
triggerall = ailevel && roundstate = 2 && numenemy && alive ;&& !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = ((moveguarded = [1,2])||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -3),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 5 * fvar(7)),p2bodydist x) = [-5,57]
triggerall = P2Dist y + (fvar(8) * 5 + 0.5*(fvar(9) * 5 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-42,-48),cond(enemynear(var(59)),StateType = C,0,0)]
;trigger1 = (!inguarddist||facing = enemynear(var(59)),facing)
trigger1 = stateno = 230 && time > 5 ;|| stateno = 210 && time > 5 || fvar(30)=1 && movecontact > 1
trigger1 = ((moveguarded = [1,2])|| (movehit = [1,4])) && stateno != 280
trigger1 = random < ((444+(roundno*10)+(matchno*7)+100*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 260]
type = ChangeState
value = 260
triggerall = ailevel && roundstate = 2 && numenemy && alive&& fvar(26) = 1 ;&& !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = ((moveguarded = [1,2])||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -11),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 13 * fvar(7)),p2bodydist x) = [-5,43]
triggerall = P2Dist y + (fvar(8) * 13 + 0.5*(fvar(9) * 13 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-59,-66),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21)
trigger1 = random < ((30+5*(life<lifemax/2)+15*(life<lifemax/3)+20*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+80*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger2 = enemynear(var(59)),time+13< helper(161616),var(8)
trigger2 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger3 = enemynear(var(59)),time+13< helper(161616),var(9)
trigger3 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger4 = enemynear(var(59)),time+13< helper(161616),var(10)
trigger4 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger5 = enemynear(var(59)),time+13< helper(161616),var(11)
trigger5 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger6 = enemynear(var(59)),time+13< helper(161616),var(12)
trigger6 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger7 = enemynear(var(59)),time+13< helper(161616),var(13)
trigger7 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger8 = enemynear(var(59)),time+13< helper(161616),var(14)
trigger8 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger9 = enemynear(var(59)),time+13< helper(161616),var(22)
trigger9 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger10 = enemynear(var(59)),time+13< helper(161616),var(23)
trigger10 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger11 = enemynear(var(59)),time+13< helper(161616),var(24)
trigger11 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger12 = enemynear(var(59)),time+13< helper(161616),var(25)
trigger12 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger13 = enemynear(var(59)),time+13< helper(161616),var(26)
trigger13 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger14 = enemynear(var(59)),time+13< helper(161616),var(27)
trigger14 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger15 = enemynear(var(59)),time+13< helper(161616),var(28)
trigger15 = random < ((520+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = stateno = 200 && time > 8 || stateno = 240 && time > 10|| stateno = 230 && time > 7 || stateno = 210 && time > 5 || fvar(30)=1 && movecontact > 1
trigger16 = ((moveguarded = [1,2]) || (movehit = [1,4]))
trigger16 = random < ((444+(roundno*10)+(matchno*7)+100*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 270]
type = ChangeState
value = 270
triggerall = ailevel && roundstate = 2 && numenemy && alive&& fvar(27) = 1 ;&& !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = ((moveguarded = [1,2])||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -15),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 18 * fvar(7)),p2bodydist x) = [-5+90*(enemynear(var(59)),movetype != H),128]
triggerall = P2Dist y + (fvar(8) * 18 + 0.5*(fvar(9) * 18 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-37,-41),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21)
trigger1 = random < ((30+5*(life<lifemax/2)+15*(life<lifemax/3)+20*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+80*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = stateno = 200 && time > 8 || stateno = 240 && time > 10|| stateno = 230 && time > 7 || stateno = 210 && time > 5 || (stateno = [261,262]) && time > 3 || fvar(30)=1 && movecontact > 1
trigger2 = ((moveguarded = [1,2]) || (movehit = [1,4]))
trigger2 = random < ((444+(roundno*10)+(matchno*7)+100*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 280]
type = ChangeState
value = 280
triggerall = ailevel && roundstate = 2 && numenemy && alive&& fvar(28) = 1 ;&& !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = ((moveguarded = [1,2])||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -13),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 15 * fvar(7)),p2bodydist x) = [-5,69]
triggerall = P2Dist y + (fvar(8) * 15 + 0.5*(fvar(9) * 15 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-35,-41),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21)
trigger1 = random < ((30+5*(life<lifemax/2)+15*(life<lifemax/3)+20*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+80*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = stateno = 200 && time > 8 || stateno = 270 && time > 17 || (stateno = [261,262]) && time > 3 || stateno = 240 && time > 10|| stateno = 230 && time > 7 || stateno = 210 && time > 5 || fvar(30)=1 && movecontact > 1
trigger2 = ((moveguarded = [1,2]) || (movehit = [1,4]))
trigger2 = random < ((444+(roundno*10)+(matchno*7)+100*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 220]
type = ChangeState
value = 220
ctrl = 0
TriggerAll = !IsHelper && numhelper(999999)&& stateno!=[800,890] ;&& (EnemyNear(var(59)),stateno != [5842,5844]) && (EnemyNear(var(59)),stateno != [6215,6217])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1); && !EnemyNear(var(59)),ctrl
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = ailevel && roundstate = 2 && numenemy && (vel y > -6||enemynear(var(59)),statetype = A)
triggerall = statetype = A && (enemynear(var(59)),statetype !=L) && alive
triggerall = ((moveguarded = [1,2])||enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && (fvar(30)=1 && movecontact > 1 && stateno != 220||ctrl)
triggerall = (P2Bodydist x - 5 *fvar(7)) = [-8,33]
triggerall = P2Dist y + (fvar(8) * 5 + 0.5*(fvar(9) * 5 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-40,-44),cond(enemynear(var(59)),statetype =C ||enemynear(var(59)),statetype =A && enemynear(var(59)),movetype =H|| enemynear(var(59)),movetype = I&& enemynear(var(59)),const(size.head.pos.y) > -30,10,18)]
trigger1 = random < ((290+200*(movehit>0)+50*(sysvar(0)!=0||sysvar(0)>0)+(roundno*4)+(matchno*4)+120*(enemynear(var(59)),statetype = A)+165*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger1 = (!inguarddist ||facing = enemynear(var(59)),facing)
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno;&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger2 = enemynear(var(59)),time+5< helper(161616),var(8)
trigger2 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+5< helper(161616),var(9)
trigger3 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+5< helper(161616),var(10)
trigger4 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+5< helper(161616),var(11)
trigger5 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+5< helper(161616),var(12)
trigger6 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+5< helper(161616),var(13)
trigger7 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+5< helper(161616),var(14)
trigger8 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+5< helper(161616),var(22)
trigger9 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+5< helper(161616),var(23)
trigger10 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+5< helper(161616),var(24)
trigger11 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+5< helper(161616),var(25)
trigger12 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+5< helper(161616),var(26)
trigger13 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+5< helper(161616),var(27)
trigger14 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+5< helper(161616),var(28)
trigger15 = random < ((520+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 250]
type = ChangeState
value = 250
ctrl = 0
TriggerAll = !IsHelper && numhelper(999999)&& stateno!=[800,890] ;&& (EnemyNear(var(59)),stateno != [5842,5844]) && (EnemyNear(var(59)),stateno != [6215,6217])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1); && !EnemyNear(var(59)),ctrl
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = ailevel && roundstate = 2 && numenemy && (vel y > -6||enemynear(var(59)),statetype = A)
triggerall = statetype = A && (enemynear(var(59)),statetype !=L) && alive
triggerall = ((moveguarded = [1,2])||enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && (fvar(30)=1 && movecontact > 1 && stateno !=250||ctrl)
triggerall = (P2Bodydist x - 10 *fvar(7)) = [-8,28]
triggerall = P2Dist y + (fvar(8) * 10 + 0.5*(fvar(9) * 10 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-50,-58),cond(enemynear(var(59)),statetype =C ||enemynear(var(59)),statetype =A && enemynear(var(59)),movetype =H|| enemynear(var(59)),movetype = I&& enemynear(var(59)),const(size.head.pos.y) > -30,24,37)]
trigger1 = random < ((180+200*(movehit>0)+50*(sysvar(0)!=0||sysvar(0)>0)+(roundno*4)+(matchno*4)+100*(enemynear(var(59)),statetype = A)+152*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger1 = (!inguarddist ||facing = enemynear(var(59)),facing)
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno;&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger2 = enemynear(var(59)),time+10< helper(161616),var(8)
trigger2 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+10< helper(161616),var(9)
trigger3 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+10< helper(161616),var(10)
trigger4 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+10< helper(161616),var(11)
trigger5 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+10< helper(161616),var(12)
trigger6 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+10< helper(161616),var(13)
trigger7 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+10< helper(161616),var(14)
trigger8 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+10< helper(161616),var(22)
trigger9 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+10< helper(161616),var(23)
trigger10 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+10< helper(161616),var(24)
trigger11 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+10< helper(161616),var(25)
trigger12 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+10< helper(161616),var(26)
trigger13 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+10< helper(161616),var(27)
trigger14 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+10< helper(161616),var(28)
trigger15 = random < ((520+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 290]
type = ChangeState
value = 290
ctrl = 0
TriggerAll = !IsHelper && numhelper(999999)&& stateno!=[800,890] ;&& (EnemyNear(var(59)),stateno != [5842,5844]) && (EnemyNear(var(59)),stateno != [6215,6217])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1); && !EnemyNear(var(59)),ctrl
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = ailevel && roundstate = 2 && numenemy && (vel y > -6||enemynear(var(59)),statetype = A)
triggerall = statetype = A && (enemynear(var(59)),statetype !=L) && alive
triggerall = ((moveguarded = [1,2])||enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && (fvar(30)=1 && movecontact > 1 && (stateno != [290,292])||ctrl)
triggerall = (P2Bodydist x - 10 *fvar(7)) = [-30,30]
triggerall = P2Dist y = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-57,-65),cond(enemynear(var(59)),statetype =C ||enemynear(var(59)),statetype =A && enemynear(var(59)),movetype =H|| enemynear(var(59)),movetype = I&& enemynear(var(59)),const(size.head.pos.y) > -30,25,35)]
trigger1 = random < ((150+200*(movehit>0)+50*(sysvar(0)!=0||sysvar(0)>0)+(roundno*4)+(matchno*4)+100*(enemynear(var(59)),statetype = A)+152*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger1 = (!inguarddist ||facing = enemynear(var(59)),facing)
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno;&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger2 = enemynear(var(59)),time+10< helper(161616),var(8)
trigger2 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+10< helper(161616),var(9)
trigger3 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+10< helper(161616),var(10)
trigger4 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+10< helper(161616),var(11)
trigger5 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+10< helper(161616),var(12)
trigger6 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+10< helper(161616),var(13)
trigger7 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+10< helper(161616),var(14)
trigger8 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+10< helper(161616),var(22)
trigger9 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+10< helper(161616),var(23)
trigger10 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+10< helper(161616),var(24)
trigger11 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+10< helper(161616),var(25)
trigger12 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+10< helper(161616),var(26)
trigger13 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+10< helper(161616),var(27)
trigger14 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+10< helper(161616),var(28)
trigger15 = random < ((520+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 310]
type = ChangeState
value = 310
triggerall = ailevel && roundstate = 2 && numenemy && alive && fvar(31) = 1 ;&& !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = ((moveguarded = [1,2])||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -11),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 13 * fvar(7)),p2bodydist x) = [-5,59]
triggerall = P2Dist y + (fvar(8) * 13 + 0.5*(fvar(9) * 13 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-50,-60),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21)
trigger1 = random < ((42+5*(life<lifemax/2)+15*(life<lifemax/3)+20*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+80*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = stateno = 200 && time > 8 || stateno = 270 && time > 17 || (stateno = [261,262]) && time > 3 || stateno = 240 && time > 10|| stateno = 230 && time > 7 || stateno = 210 && time > 5 || fvar(30)=1 && movecontact > 1
trigger2 = ((moveguarded = [1,2]) || (movehit = [1,4]))
trigger2 = random < ((300+(roundno*10)+(matchno*7)+100*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI Throw]
type = ChangeState
value = 800
triggerall = ailevel && roundstate = 2 && numenemy && alive ;&& !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A && enemynear(var(59)),statetype != A
triggerall = cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -7),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 9 * fvar(7)),p2bodydist x) = [-8,15]
triggerall = P2Dist y + (fvar(8) * 9 + 0.5*(fvar(9) * 9 ** 2)) = [-8,cond(enemynear(var(59)),StateType = C,0,5)]
trigger1 = (!inguarddist||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21) 
trigger1 = random < ((80+100*(movehit)+900*(stateno = 990 || prevstateno = 990)+491*(moveguarded||enemynear(var(59)),stateno=[120,155])+10*(life<lifemax/2)+10*(life<lifemax/3)+10*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+80*(enemynear(var(59)),statetype = A))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger2 = enemynear(var(59)),time+9< helper(161616),var(8)
trigger2 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger3 = enemynear(var(59)),time+9< helper(161616),var(9)
trigger3 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger4 = enemynear(var(59)),time+9< helper(161616),var(10)
trigger4 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger5 = enemynear(var(59)),time+9< helper(161616),var(11)
trigger5 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger6 = enemynear(var(59)),time+9< helper(161616),var(12)
trigger6 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger7 = enemynear(var(59)),time+9< helper(161616),var(13)
trigger7 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger8 = enemynear(var(59)),time+9< helper(161616),var(14)
trigger8 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger9 = enemynear(var(59)),time+9< helper(161616),var(22)
trigger9 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger10 = enemynear(var(59)),time+9< helper(161616),var(23)
trigger10 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger11 = enemynear(var(59)),time+9< helper(161616),var(24)
trigger11 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger12 = enemynear(var(59)),time+9< helper(161616),var(25)
trigger12 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger13 = enemynear(var(59)),time+9< helper(161616),var(26)
trigger13 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger14 = enemynear(var(59)),time+9< helper(161616),var(27)
trigger14 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger15 = enemynear(var(59)),time+9< helper(161616),var(28)
trigger15 = random < ((521+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI Run Air]
type = ChangeState
triggerall = ailevel && !var(30) && (stateno != [60,70]) && roundstate = 2 && numenemy && alive && (ctrl) && frontedgebodydist > 70 && statetype = A && (enemynear(var(59)), backedgebodydist > 20||enemynear(var(59)),statetype = A) && stateno != [100,111]
trigger1 = ((p2bodydist x = [40,140+5*(sysvar(0)=1)]) && abs(p2dist y) <80||(!enemynear(var(59)),ctrl && enemynear(var(59)),statetype !=A && (p2bodydist x = [77,131]) && p2dist y = [61,99])) && (!inguarddist && enemynear(var(59)),movetype != A || p2dist y > 64) && enemynear(var(59)),statetype != L && facing != enemynear(var(59)), facing
trigger1 = random < ((99+235*(!enemynear(var(59)),ctrl && enemynear(var(59)),statetype !=A && (p2bodydist x = [77,131]) && p2dist y = [61,99])+(roundno*5)+(matchno*3)+199*((enemynear(var(59)), statetype = A && (p2dist y = [-90,50]) && enemynear(var(59)),movetype = H)))*(AIlevel ** 2 / 64.0))
value = 111

[State -1, AI Run back]
type = ChangeState
triggerall = ailevel && (stateno != 105) && (stateno != [60,75]) && roundstate = 2 && numenemy && alive&& statetype != A && (ctrl || StateNo = 21) && !(p2bodydist x < 200 && statetype != A && enemynear(var(59)),movetype = A && (enemynear(var(59)), pos y < -50))
trigger1 = enemynear(var(59)),movetype = A && backedgebodydist > 55 && (enemynear(var(59)), statetype != A && statetype != A) && p2bodydist x = [10,100]
trigger1 = random < ((59+(roundno*4)+250*(inguarddist)+(matchno*2)+299*(enemynear(var(59)),hitdefattr = SCA,AT))*(AILevel ** 2 / 64.0))
trigger2 = (enemynear(var(59)),statetype = L) && p2bodydist x < 100 && backedgebodydist > 100
trigger2 = random < ((0)*(AILevel ** 2 / 64.0)) && power < 1000 && enemynear(var(59)),stateno < 5120
trigger3 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+1 < helper(161616),var(8)
trigger3 = random < ((508+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+1 < helper(161616),var(9)
trigger4 = random < ((509+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+1 < helper(161616),var(10)
trigger5 = random < ((516+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+1 < helper(161616),var(11)
trigger6 = random < ((505+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+1 < helper(161616),var(12)
trigger7 = random < ((510+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+1 < helper(161616),var(13)
trigger8 = random < ((520+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+1 < helper(161616),var(14)
trigger9 = random < ((506+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+1 < helper(161616),var(22)
trigger10 = random < ((530+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+1 < helper(161616),var(23)
trigger11 = random < ((520+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+1 < helper(161616),var(24)
trigger12 = random < ((508+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+1 < helper(161616),var(25)
trigger13 = random < ((505+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+1 < helper(161616),var(26)
trigger14 = random < ((520+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+1 < helper(161616),var(27)
trigger15 = random < ((510+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger16 = enemynear(var(59)),time+1 < helper(161616),var(28)
trigger16 = random < ((512+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger17 = PlayerIdExist(helper(33333333),var(3)) && (ctrl|| stateno = 21);'&& p2bodydist x > 90
trigger17 = PlayerID(helper(33333333),var(3)), pos y > -60
trigger17 = PlayerID(helper(33333333),var(3)), vel x > 8.5
trigger17 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 1, 0), 0)
trigger17 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger17 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) = [0,2]
trigger17 = random < ((555+(random%245)+189*(backedgebodydist < 20)+65*(life<=lifemax/2)+100*(ailevel>6)+(roundno*5)+(matchno*5))*(AILevel ** 2 / 64.0))
value = 105

[State -1, AI Run Ground]
type = ChangeState
triggerall = ailevel && (stateno != [100,116]) && (stateno != [60,70]) && roundstate = 2 && numenemy && alive && (ctrl || StateNo = 21) && frontedgebodydist > 55 && statetype != A;&& (enemynear(var(59)),stateno != [3098,3099])
trigger1 = (p2bodydist x >= (150+90*!(enemynear(var(59)),movetype = H && (enemynear(var(59)),stateno != [5200,5210]) && enemynear(var(59)),stateno != [120,155]))) && (!inguarddist && enemynear(var(59)),movetype != A) && enemynear(var(59)),ctrl=0 && enemynear(var(59)),statetype != L 
trigger1 = random < ((50+(roundno*4)+(matchno*2)+5*(p2bodydist x > 250)+9*(life<lifemax/2)+499*((enemynear(var(59)), statetype = A && p2bodydist x > 100 && enemynear(var(59)),movetype = H)))*(AILevel ** 2 / 64.0))
trigger2 = p2bodydist x < 200 && statetype != A && enemynear(var(59)),movetype = A && (enemynear(var(59)), pos y < -50)
trigger2 = random < ((270+(roundno*4)+(matchno*2)+50*(life<lifemax/2)+50*(life<lifemax/3))*(AILevel ** 2 / 64.0)) && facing != enemynear(var(59)),facing
value = 100

[State -1, AI 900]
type = ChangeState
TriggerAll = !IsHelper && numhelper(999999) && var(35)=2
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = (enemynear(var(59)),stateno != [5200,5210]) && alive ;&& (enemynear(var(59)),stateno != [3098,3099])
triggerall = facing != enemynear(var(59)),facing && statetype != A && (enemynear(var(59)), hitdefattr = SCA,NA,NT)
triggerall = ailevel > 2 && roundstate = 2 && numenemy && enemynear(var(59)),movetype = A
triggerall = cond((enemynear(var(59)),stateno = 5120),(enemynear(var(59)),animtime >= 0),(enemynear(var(59)),statetype != L))
triggerall = (ctrl || stateno = 21)
triggerall = p2bodydist x = [-10,60]
triggerall = p2bodydist y = [-80,10]
trigger1 = random < ((50+30*(enemynear(var(59)),stateno < 1000)+59*(enemynear(var(59)),stateno >= 1000)+25*(life<=lifemax/3)-99*(PlayerIDExist(helper(33333333),var(3)))+(roundno*3)+(matchno*3)-30*(ailevel < 5)+25*(life<=lifemax/2)+500*(inguarddist&&enemynear(var(59)),movetype = A))*(AILevel ** 2 / 64.0))
trigger1 = enemynear(var(59)),movetype != I
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = 900

[State -1, AI 700]
type = ChangeState
value = 700
ctrl = 0
triggerall = ailevel && roundstate = 2 && numenemy && alive && (var(35)=1 || var(35)=3) && !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = (EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -(9+floor((p2bodydist x / 10)))),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - (9+floor((p2bodydist x / 10))) * fvar(7)),p2bodydist x) = [5,300]
triggerall = P2Dist y + (fvar(8) * (9+floor((p2bodydist x / 10))) + 0.5*(fvar(9) * (9+floor((p2bodydist x / 10))) ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-36,-42),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (1||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21)
trigger1 = random < ((5+10*(frontedgebodydist < 25)+5*(life<lifemax/2)+10*(life<lifemax/3)+10*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+50*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger2 = enemynear(var(59)),time+(9+floor((p2bodydist x / 10)))< helper(161616),var(8)
trigger2 = random < ((100+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger3 = enemynear(var(59)),time+(9+floor((p2bodydist x / 10)))< helper(161616),var(9)
trigger3 = random < ((100+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger4 = enemynear(var(59)),time+(9+floor((p2bodydist x / 10)))< helper(161616),var(10)
trigger4 = random < ((100+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger5 = enemynear(var(59)),time+(9+floor((p2bodydist x / 10)))< helper(161616),var(11)
trigger5 = random < ((100+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger6 = enemynear(var(59)),time+(9+floor((p2bodydist x / 10)))< helper(161616),var(12)
trigger6 = random < ((100+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger7 = enemynear(var(59)),time+(9+floor((p2bodydist x / 10)))< helper(161616),var(13)
trigger7 = random < ((100+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger8 = enemynear(var(59)),time+(9+floor((p2bodydist x / 10)))< helper(161616),var(14)
trigger8 = random < ((100+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger9 = enemynear(var(59)),time+(9+floor((p2bodydist x / 10)))< helper(161616),var(22)
trigger9 = random < ((100+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger10 = enemynear(var(59)),time+(9+floor((p2bodydist x / 10)))< helper(161616),var(23)
trigger10 = random < ((100+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger11 = enemynear(var(59)),time+(9+floor((p2bodydist x / 10)))< helper(161616),var(24)
trigger11 = random < ((100+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger12 = enemynear(var(59)),time+(9+floor((p2bodydist x / 10)))< helper(161616),var(25)
trigger12 = random < ((100+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger13 = enemynear(var(59)),time+(9+floor((p2bodydist x / 10)))< helper(161616),var(26)
trigger13 = random < ((100+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger14 = enemynear(var(59)),time+(9+floor((p2bodydist x / 10)))< helper(161616),var(27)
trigger14 = random < ((100+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger15 = enemynear(var(59)),time+(9+floor((p2bodydist x / 10)))< helper(161616),var(28)
trigger15 = random < ((120+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = fvar(30)=1 && movecontact > 1 && random < 300 || stateno = 270 && time > 30 || stateno = 261 && time > 8
trigger16 = ((moveguarded = [1,2])|| (movehit = [1,4])) && stateno != 280 && var(40) > 5
trigger16 = random < ((100+(var(40)*25)+(roundno*10)+(matchno*7)+100*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI AAD: Asura Ichibugin]
type = ChangeState
value = 1100
triggerall = ailevel && roundstate = 2 && numenemy && alive && var(35) = 2 && !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = (EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -(6+floor((p2bodydist x / 11)))),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - (6+floor((p2bodydist x / 11))) * fvar(7)),p2bodydist x) = [-5,300]
triggerall = P2Dist y + (fvar(8) * (6+floor((p2bodydist x / 11))) + 0.5*(fvar(9) * (6+floor((p2bodydist x / 11))) ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-46,-48),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (1||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21)
trigger1 = random < ((15+10*(life<lifemax/2)+20*(life<lifemax/3)+15*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+90*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger2 = enemynear(var(59)),time+(6+floor((p2bodydist x / 11)))< helper(161616),var(8)
trigger2 = random < ((150+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger3 = enemynear(var(59)),time+(6+floor((p2bodydist x / 11)))< helper(161616),var(9)
trigger3 = random < ((150+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger4 = enemynear(var(59)),time+(6+floor((p2bodydist x / 11)))< helper(161616),var(10)
trigger4 = random < ((150+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger5 = enemynear(var(59)),time+(6+floor((p2bodydist x / 11)))< helper(161616),var(11)
trigger5 = random < ((150+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger6 = enemynear(var(59)),time+(6+floor((p2bodydist x / 11)))< helper(161616),var(12)
trigger6 = random < ((150+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger7 = enemynear(var(59)),time+(6+floor((p2bodydist x / 11)))< helper(161616),var(13)
trigger7 = random < ((150+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger8 = enemynear(var(59)),time+(6+floor((p2bodydist x / 11)))< helper(161616),var(14)
trigger8 = random < ((150+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger9 = enemynear(var(59)),time+(6+floor((p2bodydist x / 11)))< helper(161616),var(22)
trigger9 = random < ((150+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger10 = enemynear(var(59)),time+(6+floor((p2bodydist x / 11)))< helper(161616),var(23)
trigger10 = random < ((150+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger11 = enemynear(var(59)),time+(6+floor((p2bodydist x / 11)))< helper(161616),var(24)
trigger11 = random < ((150+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger12 = enemynear(var(59)),time+(6+floor((p2bodydist x / 11)))< helper(161616),var(25)
trigger12 = random < ((150+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger13 = enemynear(var(59)),time+(6+floor((p2bodydist x / 11)))< helper(161616),var(26)
trigger13 = random < ((150+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger14 = enemynear(var(59)),time+(6+floor((p2bodydist x / 11)))< helper(161616),var(27)
trigger14 = random < ((150+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21)
trigger15 = enemynear(var(59)),time+(6+floor((p2bodydist x / 11)))< helper(161616),var(28)
trigger15 = random < ((170+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = fvar(30)=1 && movecontact > 1 && random < 399 || stateno = 270 && time > 30 || stateno = 261 && time > 8
trigger16 = ((moveguarded = [1,2])|| (movehit = [1,4])) && stateno != 280 && var(40) > 5
trigger16 = random < ((150+(var(40)*25)+(roundno*10)+(matchno*7)+100*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI Guard]
type = ChangeState
triggerall = !(enemynear(var(59)),hitdefattr = SCA,AT,ST,NT) && inguarddist
triggerall = ailevel && roundstate = 2 && numenemy && alive
triggerall = (ctrl || StateNo = 21 || (Anim = 5120 && AnimTime >= -1)) && (stateno != [120, 155])
trigger1 = random<((cond(((enemynear(var(59)),stateno = [200,999]) && enemynear(var(59)),movetype = A), 500, cond((enemynear(var(59)),stateno=[1000,3000]), 780, 900))+(roundno*4)+(matchno*2)+62*(life<lifemax<2)+50*(life<lifemax/3)+(random%100)+64*(life<lifemax/4)-250*(ailevel < 5)+50*(ailevel>6)+666*(prevstateno = [5120,5299])) * (AIlevel ** 2 / 64.0))
trigger1 = !(p2bodydist x < 200 && statetype != A && enemynear(var(59)),movetype = A && (enemynear(var(59)), pos y < -50))
value = 120

[State -1, AI 1020]
type = ChangeState
value = 1020
ctrl = 0
triggerall = ailevel && roundstate = 2 && numenemy && alive && !EnemyNear(var(59)),ctrl && ((power>=1000 && var(35)=0) || var(35)>0)
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = ((moveguarded = [1,2])||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime = [-10,-9]),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 11 * fvar(7)),p2bodydist x) = [-33,33]
triggerall = P2Dist y + (fvar(8) * 11 + 0.5*(fvar(9) * 11 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-180,-190),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21) 
trigger1 = random < ((10+15*(life<lifemax/2)+25*(life<lifemax/3)+10*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+90*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger2 = enemynear(var(59)),time+11< helper(161616),var(8)
trigger2 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger3 = enemynear(var(59)),time+11< helper(161616),var(9)
trigger3 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger4 = enemynear(var(59)),time+11< helper(161616),var(10)
trigger4 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger5 = enemynear(var(59)),time+11< helper(161616),var(11)
trigger5 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger6 = enemynear(var(59)),time+11< helper(161616),var(12)
trigger6 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger7 = enemynear(var(59)),time+11< helper(161616),var(13)
trigger7 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger8 = enemynear(var(59)),time+11< helper(161616),var(14)
trigger8 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger9 = enemynear(var(59)),time+11< helper(161616),var(22)
trigger9 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger10 = enemynear(var(59)),time+11< helper(161616),var(23)
trigger10 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger11 = enemynear(var(59)),time+11< helper(161616),var(24)
trigger11 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger12 = enemynear(var(59)),time+11< helper(161616),var(25)
trigger12 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger13 = enemynear(var(59)),time+11< helper(161616),var(26)
trigger13 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger14 = enemynear(var(59)),time+11< helper(161616),var(27)
trigger14 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger15 = enemynear(var(59)),time+11< helper(161616),var(28)
trigger15 = random < ((520+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = fvar(30)=1 && var(40) > 5;&& movecontact > 3;||stateno = 200 && prevstateno != 200 && time > 5 || stateno = 210 && time > 6
trigger16 = ((moveguarded = [1,2])|| (movehit = [1,4]))
trigger16 = random < ((100+(var(40)*25)+(roundno*10)+(matchno*7)+50*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 1010]
type = ChangeState
value = 1010
ctrl = 0
triggerall = ailevel && roundstate = 2 && numenemy && alive && !EnemyNear(var(59)),ctrl && fvar(30)=1
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = ((moveguarded = [1,2])||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime = [-30,-28]),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 31 * fvar(7)),p2bodydist x) = [-23,23]
triggerall = P2Dist y + (fvar(8) * 31 + 0.5*(fvar(9) * 31 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-180,-190),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist || p2dist y < -120||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21) 
trigger1 = random < ((5+15*(life<lifemax/2)+25*(life<lifemax/3)+10*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+90*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = fvar(30)=1 && var(40) > 5;&& movecontact > 3;||stateno = 200 && prevstateno != 200 && time > 5 || stateno = 210 && time > 6
trigger2 = ((moveguarded = [1,2])|| (movehit = [1,4]))
trigger2 = random < ((100+(var(40)*25)+(roundno*10)+(matchno*7)+50*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 1000]
type = ChangeState
value = 1000
ctrl = 0
triggerall = ailevel && roundstate = 2 && numenemy && alive && !EnemyNear(var(59)),ctrl && fvar(30)=1
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = ((moveguarded = [1,2])||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime = [-10,-9]),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 23 * fvar(7)),p2bodydist x) = [-23,23]
triggerall = P2Dist y + (fvar(8) * 23 + 0.5*(fvar(9) * 23 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-180,-190),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist || p2dist y < -120||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21) 
trigger1 = random < ((5+15*(life<lifemax/2)+25*(life<lifemax/3)+10*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+90*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger2 = enemynear(var(59)),time+23< helper(161616),var(8)
trigger2 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger3 = enemynear(var(59)),time+23< helper(161616),var(9)
trigger3 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger4 = enemynear(var(59)),time+23< helper(161616),var(10)
trigger4 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger5 = enemynear(var(59)),time+23< helper(161616),var(11)
trigger5 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger6 = enemynear(var(59)),time+23< helper(161616),var(12)
trigger6 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger7 = enemynear(var(59)),time+23< helper(161616),var(13)
trigger7 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger8 = enemynear(var(59)),time+23< helper(161616),var(14)
trigger8 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger9 = enemynear(var(59)),time+23< helper(161616),var(22)
trigger9 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger10 = enemynear(var(59)),time+23< helper(161616),var(23)
trigger10 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger11 = enemynear(var(59)),time+23< helper(161616),var(24)
trigger11 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger12 = enemynear(var(59)),time+23< helper(161616),var(25)
trigger12 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger13 = enemynear(var(59)),time+23< helper(161616),var(26)
trigger13 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger14 = enemynear(var(59)),time+23< helper(161616),var(27)
trigger14 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger15 = enemynear(var(59)),time+23< helper(161616),var(28)
trigger15 = random < ((520+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = fvar(30)=1 && var(40) > 5 ;&& movecontact > 3;||stateno = 200 && prevstateno != 200 && time > 5 || stateno = 210 && time > 6
trigger16 = ((moveguarded = [1,2])|| (movehit = [1,4]))
trigger16 = random < ((100+(var(40)*25)+(roundno*10)+(matchno*7)+50*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 410]
type = ChangeState
value = 410
ctrl = 0
triggerall = ailevel && roundstate = 2 && numenemy && alive && !EnemyNear(var(59)),ctrl && frontedgebodydist > 29
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = ((moveguarded = [1,2])||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -18),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 19 * fvar(7)),p2bodydist x) = [2,53]
triggerall = P2Dist y + (fvar(8) * 19 + 0.5*(fvar(9) * 19 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-38,-41),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21) 
trigger1 = random < ((10+5*(life<lifemax/2)+10*(life<lifemax/3)+10*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+190*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = fvar(30)=1 && var(40) > 5 ;&& movecontact > 3;||stateno = 200 && prevstateno != 200 && time > 5 || stateno = 210 && time > 6
trigger2 = ((moveguarded = [1,2])|| (movehit = [1,4])) && stateno != 280
trigger2 = random < ((100+(var(40)*25)+(roundno*10)+(matchno*7)+50*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 400]
type = ChangeState
value = 400
ctrl = 0
triggerall = ailevel && roundstate = 2 && numenemy && alive && !EnemyNear(var(59)),ctrl && frontedgebodydist > 29
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = ((moveguarded = [1,2])||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -10),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 11 * fvar(7)),p2bodydist x) = [2,53]
triggerall = P2Dist y + (fvar(8) * 11 + 0.5*(fvar(9) * 11 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-38,-41),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21) 
trigger1 = random < ((5+10*(life<lifemax/2)+10*(life<lifemax/3)+10*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+190*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger2 = enemynear(var(59)),time+11< helper(161616),var(8)
trigger2 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger3 = enemynear(var(59)),time+11< helper(161616),var(9)
trigger3 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger4 = enemynear(var(59)),time+11< helper(161616),var(10)
trigger4 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger5 = enemynear(var(59)),time+11< helper(161616),var(11)
trigger5 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger6 = enemynear(var(59)),time+11< helper(161616),var(12)
trigger6 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger7 = enemynear(var(59)),time+11< helper(161616),var(13)
trigger7 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger8 = enemynear(var(59)),time+11< helper(161616),var(14)
trigger8 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger9 = enemynear(var(59)),time+11< helper(161616),var(22)
trigger9 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger10 = enemynear(var(59)),time+11< helper(161616),var(23)
trigger10 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger11 = enemynear(var(59)),time+11< helper(161616),var(24)
trigger11 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger12 = enemynear(var(59)),time+11< helper(161616),var(25)
trigger12 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger13 = enemynear(var(59)),time+11< helper(161616),var(26)
trigger13 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger14 = enemynear(var(59)),time+11< helper(161616),var(27)
trigger14 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger15 = enemynear(var(59)),time+11< helper(161616),var(28)
trigger15 = random < ((520+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = fvar(30)=1 && var(40) > 5 ;&& movecontact > 3;||stateno = 200 && prevstateno != 200 && time > 5 || stateno = 210 && time > 6
trigger16 = ((moveguarded = [1,2])|| (movehit = [1,4])) && stateno != 280
trigger16 = random < ((100+(var(40)*25)+(roundno*10)+(matchno*7)+50*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 420]
type = ChangeState
value = 420
ctrl = 0
triggerall = ailevel && roundstate = 2 && numenemy && frontedgebodydist > 29 && alive && !EnemyNear(var(59)),ctrl && ((power>=1000 && var(35)=0) || var(35)>0)
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = ((moveguarded = [1,2])||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -10),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 8 * fvar(7)),p2bodydist x) = [2,53]
triggerall = P2Dist y + (fvar(8) * 8 + 0.5*(fvar(9) * 8 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-38,-41),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21) 
trigger1 = random < ((5+15*(life<lifemax/2)+25*(life<lifemax/3)+10*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+190*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger2 = enemynear(var(59)),time+8< helper(161616),var(8)
trigger2 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger3 = enemynear(var(59)),time+8< helper(161616),var(9)
trigger3 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger4 = enemynear(var(59)),time+8< helper(161616),var(10)
trigger4 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger5 = enemynear(var(59)),time+8< helper(161616),var(11)
trigger5 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger6 = enemynear(var(59)),time+8< helper(161616),var(12)
trigger6 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger7 = enemynear(var(59)),time+8< helper(161616),var(13)
trigger7 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger8 = enemynear(var(59)),time+8< helper(161616),var(14)
trigger8 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger9 = enemynear(var(59)),time+8< helper(161616),var(22)
trigger9 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger10 = enemynear(var(59)),time+8< helper(161616),var(23)
trigger10 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger11 = enemynear(var(59)),time+8< helper(161616),var(24)
trigger11 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger12 = enemynear(var(59)),time+8< helper(161616),var(25)
trigger12 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger13 = enemynear(var(59)),time+8< helper(161616),var(26)
trigger13 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger14 = enemynear(var(59)),time+8< helper(161616),var(27)
trigger14 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21) 
trigger15 = enemynear(var(59)),time+8< helper(161616),var(28)
trigger15 = random < ((520+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = fvar(30)=1 && var(40) > 5;||stateno = 200 && prevstateno != 200 && time > 5 || stateno = 210 && time > 6
trigger16 = ((moveguarded = [1,2])|| (movehit = [1,4])) && stateno != 280
trigger16 = random < ((100+(var(40)*25)+(roundno*10)+(matchno*7)+50*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 520]
type = ChangeState
value = 520
ctrl = 0
triggerall = ailevel && roundstate = 2 && numenemy && alive && !EnemyNear(var(59)),ctrl && ((power>=1000 && var(35)=0) || var(35)>0)
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = ((moveguarded = [1,2])||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -15),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 16 * fvar(7)),p2bodydist x) = [-5,270]
triggerall = P2Dist y + (fvar(8) * 16 + 0.5*(fvar(9) * 16 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-70,-75),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (1||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21) 
trigger1 = random < ((10+15*(life<lifemax/2)+25*(life<lifemax/3)+10*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+190*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = fvar(30)=1 && var(40) > 5 ;&& movecontact > 3;||stateno = 200 && prevstateno != 200 && time > 5 || stateno = 210 && time > 6
trigger2 = ((moveguarded = [1,2])|| (movehit = [1,4])) && stateno != 280
trigger2 = random < ((100+(roundno*10)+(matchno*7)+50*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 510]
type = ChangeState
value = 510
ctrl = 0
triggerall = ailevel && roundstate = 2 && numenemy && alive && !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = ((moveguarded = [1,2])||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -22),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 23 * fvar(7)),p2bodydist x) = [0+100*(enemynear(var(59)),movetype != H || enemynear(var(59)),ctrl),195]
triggerall = P2Dist y + (fvar(8) * 23 + 0.5*(fvar(9) * 23 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-27,-35),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21) 
trigger1 = random < ((5+5*(life<lifemax/2)+10*(life<lifemax/3)+10*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+100*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = fvar(30)=1 ;&& movecontact > 3;||stateno = 200 && prevstateno != 200 && time > 5 || stateno = 210 && time > 6
trigger2 = ((moveguarded = [1,2])|| (movehit = [1,4])) && stateno != 280
trigger2 = random < ((100+(var(40)*25)+(roundno*10)+(matchno*7)+50*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI 500]
type = ChangeState
value = 500
ctrl = 0
triggerall = ailevel && roundstate = 2 && numenemy && alive && !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A &&enemynear(var(59)),statetype != A
triggerall = ((moveguarded = [1,2])||EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -10),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 39 * fvar(7)),p2bodydist x) = [15+80*(enemynear(var(59)),movetype != H || enemynear(var(59)),ctrl),145]
triggerall = P2Dist y + (fvar(8) * 39 + 0.5*(fvar(9) * 39 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype != A,-5,-5),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21) 
trigger1 = random < ((5+5*(life<lifemax/2)+10*(life<lifemax/3)+10*(!EnemyNear(var(59)),ctrl)+(roundno*4)+(matchno*2)+100*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = fvar(30)=1 && var(40) > 5 ;&& movecontact > 3;||stateno = 200 && prevstateno != 200 && time > 5 || stateno = 210 && time > 6
trigger2 = ((moveguarded = [1,2])|| (movehit = [1,4])) && stateno != 280
trigger2 = random < ((100+(var(40)*25)+(roundno*10)+(matchno*7)+50*(ailevel > 6)+80*(life<lifemax/2)+120*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI Air Jump]
type = ChangeState
triggerall = Ailevel && (stateno != [120,155])&& statetype = A && roundstate = 2 && numenemy && alive && (ctrl) && (pos y < -30)
triggerall = Random < ((100+200*(inguarddist)+89*(Backedgebodydist < 15 && pos y < -40)+(roundno*4)+(matchno*10))*(AIlevel ** 2 / 64.0)); && facing != enemynear(var(59)),facing
trigger1 = Enemynear(var(59)),ctrl = 0 && enemynear(var(59)), vel x > 5.0
trigger2 = Enemynear(var(59)),movetype = A && enemynear(var(59)),pos y > -30
trigger3 = Enemynear(var(59)),movetype != A && enemynear(var(59)),pos y < -70
trigger4 = Backedgebodydist < 15 && pos y < -40
;trigger5 = stateno = 250 && movehit && time > 12 && random < 505
value = 45

[State -1, AI Falling Combo, EX EDGE]
type = ChangeState
value = 640
triggerall = (power>=1000 && var(35)=0) || var(35)>0
TriggerAll = !IsHelper && numhelper(999999)&& stateno!=[800,890] ;&& (EnemyNear(var(59)),stateno != [5842,5844]) && (EnemyNear(var(59)),stateno != [6215,6217])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1) && !EnemyNear(var(59)),ctrl
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = ailevel && roundstate = 2 && numenemy && (vel y > -6||enemynear(var(59)),statetype = A) && pos y < -10
triggerall = statetype = A && (enemynear(var(59)),statetype !=L) && alive
triggerall = (enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && (fvar(30)=1 && movehit > 0 ||ctrl)
;triggerall = (P2Bodydist x - 5 *fvar(7)) = [-8,33]
;triggerall = P2Dist y + (fvar(8) * 5 + 0.5*(fvar(9) * 5 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-40,-44),cond(enemynear(var(59)),statetype =C ||enemynear(var(59)),statetype =A && enemynear(var(59)),movetype =H|| enemynear(var(59)),movetype = I&& enemynear(var(59)),const(size.head.pos.y) > -30,10,18)]
triggerall = (p2dist y < 140&&p2bodydist x = [0,150])&&(p2bodydist x/p2bodydist y = [0.36,1.89])
trigger1 = random < ((190+299*(movehit>0)+65*(sysvar(0)!=0||sysvar(0)>0)+(roundno*5)+(matchno*5)+199*(enemynear(var(59)),statetype != A)+165*(p2dist y > 40&&enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger1 = (1||facing = enemynear(var(59)),facing)

[State -1, AI Falling Combo, Type A]
type = ChangeState
value = 600
TriggerAll = !IsHelper && numhelper(999999)&& stateno!=[800,890] ;&& (EnemyNear(var(59)),stateno != [5842,5844]) && (EnemyNear(var(59)),stateno != [6215,6217])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1) && !EnemyNear(var(59)),ctrl
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = ailevel && roundstate = 2 && numenemy && (vel y > -6||enemynear(var(59)),statetype = A) && pos y < -29
triggerall = statetype = A && (enemynear(var(59)),statetype !=L) && alive
triggerall = (enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && (fvar(30)=1 && movehit > 0 ||ctrl)
;triggerall = (P2Bodydist x - 5 *fvar(7)) = [-8,33]
;triggerall = P2Dist y + (fvar(8) * 5 + 0.5*(fvar(9) * 5 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-40,-44),cond(enemynear(var(59)),statetype =C ||enemynear(var(59)),statetype =A && enemynear(var(59)),movetype =H|| enemynear(var(59)),movetype = I&& enemynear(var(59)),const(size.head.pos.y) > -30,10,18)]
triggerall = (p2dist y < 140&&p2bodydist x = [0,130])&&(p2bodydist x/p2bodydist y = [0.36,1.82])
trigger1 = random < ((50+250*(movehit>0)+50*(sysvar(0)!=0||sysvar(0)>0)+(roundno*4)+(matchno*4)+150*(enemynear(var(59)),statetype != A)+165*(p2dist y > 40&&enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger1 = (!inguarddist ||facing = enemynear(var(59)),facing)

[State -1, AI Falling Combo, Type B]
type = ChangeState
value = 620
TriggerAll = !IsHelper && numhelper(999999)&& stateno!=[800,890] ;&& (EnemyNear(var(59)),stateno != [5842,5844]) && (EnemyNear(var(59)),stateno != [6215,6217])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1) && !EnemyNear(var(59)),ctrl
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = ailevel && roundstate = 2 && numenemy && (vel y > -6||enemynear(var(59)),statetype = A) && pos y < -10
triggerall = statetype = A && (enemynear(var(59)),statetype !=L) && alive
triggerall = (enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && (fvar(30)=1 && movehit > 0 ||ctrl)
;triggerall = (P2Bodydist x - 5 *fvar(7)) = [-8,33]
;triggerall = P2Dist y + (fvar(8) * 5 + 0.5*(fvar(9) * 5 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-40,-44),cond(enemynear(var(59)),statetype =C ||enemynear(var(59)),statetype =A && enemynear(var(59)),movetype =H|| enemynear(var(59)),movetype = I&& enemynear(var(59)),const(size.head.pos.y) > -30,10,18)]
triggerall = (p2dist y < 140&&p2bodydist x = [0,129])&&(p2bodydist x/p2bodydist y = [0.36,1.84])
trigger1 = random < ((180+290*(movehit>0)+60*(sysvar(0)!=0||sysvar(0)>0)+(roundno*4)+(matchno*4)+199*(enemynear(var(59)),statetype != A)+165*(p2dist y > 40&&enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger1 = (!inguarddist ||facing = enemynear(var(59)),facing)


[State -1, AI Nigorila, Type A]
type = ChangeState
value = 1200
TriggerAll = !IsHelper && numhelper(999999)&& stateno!=[800,890] ;&& (EnemyNear(var(59)),stateno != [5842,5844]) && (EnemyNear(var(59)),stateno != [6215,6217])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1) && !EnemyNear(var(59)),ctrl
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = ailevel && roundstate = 2 && numenemy && (vel y > -6||enemynear(var(59)),statetype = A)
triggerall = statetype = A && (enemynear(var(59)),statetype !=L) && alive
triggerall = ((moveguarded = [1,2])||enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && (fvar(30)=1 && movehit> 0&& movehit< 5 && var(40) > 1||ctrl)
triggerall = (P2Bodydist x - 19 *fvar(7)) = [-30,44]
triggerall = P2Dist y = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-50,-60),cond(enemynear(var(59)),statetype =C ||enemynear(var(59)),statetype =A && enemynear(var(59)),movetype =H|| enemynear(var(59)),movetype = I&& enemynear(var(59)),const(size.head.pos.y) > -30,31,60)]
trigger1 = random < ((100+257*(movehit>0)+50*(sysvar(0)!=0||sysvar(0)>0)+(roundno*4)+(matchno*4)+100*(enemynear(var(59)),statetype = A)+152*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger1 = (!inguarddist ||facing = enemynear(var(59)),facing)

[State -1, AI Nigorila, Type B]
type = ChangeState
value = 1210
TriggerAll = !IsHelper && numhelper(999999)&& stateno!=[800,890] ;&& (EnemyNear(var(59)),stateno != [5842,5844]) && (EnemyNear(var(59)),stateno != [6215,6217])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1) && !EnemyNear(var(59)),ctrl
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = ailevel && roundstate = 2 && numenemy && (vel y > -6||enemynear(var(59)),statetype = A)
triggerall = statetype = A && (enemynear(var(59)),statetype !=L) && alive
triggerall = ((moveguarded = [1,2])||enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && (fvar(30)=1 && movehit> 0 && movehit< 5&& var(40) > 1||ctrl)
triggerall = (P2Bodydist x - 11 *fvar(7)) = [-30,44]
triggerall = P2Dist y = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-50,-60),cond(enemynear(var(59)),statetype =C ||enemynear(var(59)),statetype =A && enemynear(var(59)),movetype =H|| enemynear(var(59)),movetype = I&& enemynear(var(59)),const(size.head.pos.y) > -30,31,60)]
trigger1 = random < ((50+257*(movehit>0)+50*(sysvar(0)!=0||sysvar(0)>0)+(roundno*4)+(matchno*4)+150*(enemynear(var(59)),statetype = A)+199*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger1 = (!inguarddist ||facing = enemynear(var(59)),facing)

[State -1, AI Nigorila, Type B]
type = ChangeState
value = 1220
TriggerAll = !IsHelper && numhelper(999999)&& stateno!=[800,890] ;&& (EnemyNear(var(59)),stateno != [5842,5844]) && (EnemyNear(var(59)),stateno != [6215,6217])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1) && !EnemyNear(var(59)),ctrl
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = ailevel && roundstate = 2 && numenemy && (vel y > -6||enemynear(var(59)),statetype = A)
triggerall = statetype = A && (enemynear(var(59)),statetype !=L) && alive
triggerall = ((moveguarded = [1,2])||enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && (fvar(30)=1 && movehit> 0&& movehit< 5 && var(40) > 2||ctrl)
triggerall = (P2Bodydist x - 2 *fvar(7)) = [-30,44]
triggerall = P2Dist y = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-50,-60),cond(enemynear(var(59)),statetype =C ||enemynear(var(59)),statetype =A && enemynear(var(59)),movetype =H|| enemynear(var(59)),movetype = I&& enemynear(var(59)),const(size.head.pos.y) > -30,31,60)]
trigger1 = random < ((50+100*(movehit>0)+30*(sysvar(0)!=0||sysvar(0)>0)+(roundno*4)+(matchno*4)+100*(enemynear(var(59)),statetype = A)+199*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger1 = (1||facing = enemynear(var(59)),facing)

[State -1, AI Air Dash Back]
type = ChangeState
triggerall = ailevel && !var(30) && (stateno != [100,116]) && pos y < -40 && roundstate = 2 && numenemy && alive && (ctrl) && statetype = A && backedgebodydist > 99 && stateno != [60,70]
trigger1 = (p2bodydist x = [20,100]) && (((inguarddist || enemynear(var(59)),movetype = A) && p2dist y = [-60,60]) || enemynear(var(59)),statetype != L)
trigger1 = random < ((35+(roundno*4)+(matchno*2)+310*(inguarddist))*(AIlevel ** 2 / 64.0))
value = 116

[State -1, AI Air Throw]
type = ChangeState
value = 850
ctrl = 0
TriggerAll = !IsHelper && numhelper(999999)&& stateno!=[800,890] ;&& (EnemyNear(var(59)),stateno != [5842,5844]) && (EnemyNear(var(59)),stateno != [6215,6217])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1); && !EnemyNear(var(59)),ctrl
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = ailevel && roundstate = 2 && numenemy && (vel y > -6||enemynear(var(59)),statetype = A)
triggerall = statetype = A && enemynear(var(59)),statetype = A && (enemynear(var(59)),statetype !=L) && alive
triggerall = ((moveguarded = [1,2])||1)&&(enemynear(var(59)),stateno != [5200,5210]) && (fvar(30)=1 && movehit && random <= 975||ctrl)
triggerall = (P2Bodydist x - 7 *fvar(7)) = [-10,19]
triggerall = P2Dist y + (fvar(8) * 7 + 0.5*(fvar(9) * 7 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-40,-44),cond(enemynear(var(59)),statetype =C ||enemynear(var(59)),statetype =A && enemynear(var(59)),movetype =H|| enemynear(var(59)),movetype = I&& enemynear(var(59)),const(size.head.pos.y) > -30,10,18)]
trigger1 = random < ((150+100*(movehit)+393*(moveguarded||enemynear(var(59)),stateno = [120,155])+59*(sysvar(0)!=0||sysvar(0)>0)+(roundno*4)+(matchno*4)+160*(enemynear(var(59)),statetype = A)+165*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A))*(AIlevel ** 2 / 64.0))
trigger1 = (!inguarddist ||facing = enemynear(var(59)),facing)
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno;&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger2 = enemynear(var(59)),time+7< helper(161616),var(8)
trigger2 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+7< helper(161616),var(9)
trigger3 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+7< helper(161616),var(10)
trigger4 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+7< helper(161616),var(11)
trigger5 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+7< helper(161616),var(12)
trigger6 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+7< helper(161616),var(13)
trigger7 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+7< helper(161616),var(14)
trigger8 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+7< helper(161616),var(22)
trigger9 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+7< helper(161616),var(23)
trigger10 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+7< helper(161616),var(24)
trigger11 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+7< helper(161616),var(25)
trigger12 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+7< helper(161616),var(26)
trigger13 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+7< helper(161616),var(27)
trigger14 = random < ((555+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+7< helper(161616),var(28)
trigger15 = random < ((520+(roundno*8)+(matchno*6)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI Walk]
Type = ChangeState
triggerall = AIlevel && alive && (!inguarddist) && stateno != [100,116]
triggerall = NumEnemy && Anim != 5 && StateType != A && stateno != [60,70]
triggerall = Roundstate = 2
triggerall = StateNo != 40
trigger1 = Ctrl || stateno = 20
trigger1 = P2Bodydist x > 21
trigger1 = Random < ((75+900*(StateNo = 20 || StateNo = 40)+125*((enemynear(var(59)), statetype = A && enemynear(var(59)),movetype = H))) * (AIlevel ** 2 / 64.0))
trigger1 = var(17) := -1
trigger2 = Ctrl && StateType != A
trigger2 = P2Bodydist x < 100 && P2StateType != A && P2StateNo = 5120 && random < 55
trigger2 = var(17) := -3
trigger3 = StateNo = 20
value = 21

[State -1, AI Dodge]
type = ChangeState
triggerall = cond(authorname = "GamerXP",enemynear(var(59)),stateno != 990,1)
triggerall = (ctrl || stateno = 21) && (enemynear(var(59)),movetype = A) && ailevel > 3 && statetype != A && roundstate = 2 && numenemy && alive && (cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 1 * fvar(7)),p2bodydist x) = [-10,80]) &&(enemynear(var(59)),stateno != [5200,5210]) && (enemynear(var(59)),statetype !=L)
Triggerall = facing != enemynear(var(59)),facing && p2dist y = [-60,10]
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
trigger1 = random < ((100+50*(p2bodydist x < 50)+150*(ailevel > 6)+90*(!enemynear(var(59)),ctrl)+(roundno*4)+(matchno*3))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+1 < helper(161616),var(8)
trigger2 = random < ((300+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+1 < helper(161616),var(9)
trigger3 = random < ((300+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+1 < helper(161616),var(10)
trigger4 = random < ((300+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+1 < helper(161616),var(11)
trigger5 = random < ((300+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+1 < helper(161616),var(12)
trigger6 = random < ((300+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+1 < helper(161616),var(13)
trigger7 = random < ((300+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+1 < helper(161616),var(14)
trigger8 = random < ((300+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+1 < helper(161616),var(22)
trigger9 = random < ((300+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+1 < helper(161616),var(23)
trigger10 = random < ((300+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+1 < helper(161616),var(24)
trigger11 = random < ((300+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+1 < helper(161616),var(25)
trigger12 = random < ((300+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time < helper(161616),var(26)
trigger13 = random < ((300+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+1 < helper(161616),var(27)
trigger14 = random < ((300+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+1 < helper(161616),var(28)
trigger15 = random < ((300+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = PlayerIdExist(helper(33333333),var(3)) && (ctrl|| stateno = 21);&& p2bodydist x > 90
trigger16 = PlayerID(helper(33333333),var(3)), pos y > -60
trigger16 = PlayerID(helper(33333333),var(3)), vel x > 0.0
trigger16 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 2, 0), 0)
trigger16 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger16 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) = [0,3]
trigger16 = random < ((200+(random%200)+65*(life<=lifemax/2)+100*(ailevel>6)+(roundno*7)+(matchno*5))*(AILevel ** 2 / 64.0))
value = 990

[State -1, AI 5220]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy
triggerall = canrecover && random < 250
triggerall = alive
trigger1 = stateno = 5100
trigger1 = time = [0,3]
value = 5220

[State -1, AI POSE ON HIM!]
type = ChangeState
triggerall = alive && !inguarddist && random < 100+105*(enemynear(var(59)),life < 100 && roundstate = 2) ;&& frontedgebodydist > 89
triggerall = ailevel > 3 && (roundstate = 2||win) && (enemynear(var(59)),teammode = single || win)
Triggerall = statetype != A && prevstateno != 195 && abs(p2bodydist x > 130)
trigger1 = ctrl
trigger1 = enemynear(var(59)),life < 100||(p2bodydist x >= (150)+(enemynear(var(59)), vel x * 12)||win) && ((enemynear(var(59)),stateno = 5101 && enemynear(var(59)),time < 4||enemynear(var(59)),stateno = 5150 && time < 5||enemynear(var(59)),statetype = L&&enemynear(var(59)), stateno < 5120 && enemynear(var(59)), time < 4))
trigger1 = random < ((50+50*(enemynear(var(59)),statetype = L)+50*(enemynear(var(59)),life < 100 && roundstate = 2)+75*(roundstate > 2)+77*(win)+177*(Life>enemynear(var(59)),life))*(AILevel ** 2 / 64.0))
value = 195