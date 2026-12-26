;===============================================================================
;-------------------------------Comandos----------------------------------------
;===============================================================================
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
Command = ~D,U
time = 10

;-| ULTIMATE |-------------------------------------------------------

[Command]
name = "ULTIMATE"
Command = ~D,DF,F,D,DF,F,a+b
time = 30

[Command]
name = "ULTIMATE2"
Command = ~D,DF,F,D,DF,F,b+c
time = 30

;-| Supers |-------------------------------------------------------

[command]
name = "SUPER1"
command = ~D,DF,F,a+b
time = 30

[command]
name = "SUPER2"
command = ~D,DF,F,b+c
time = 30

;---------------

[Command]
name = "SUPER FWD+A"
Command = ~D,DF,F,D,DF,F,a
time = 30

[Command]
name = "SUPER BACK+A"
Command = ~D,DB,B,D,DB,B,a
time = 30

[Command]
name = "SUPER FWD+B"
Command = ~D,DF,F,D,DF,F,b
time = 30

[Command]
name = "SUPER BACK+B"
Command = ~D,DB,B,D,DB,B,b
time = 30

[Command]
name = "SUPER FWD+C"
Command = ~D,DF,F,D,DF,F,c
time = 30

[Command]
name = "SUPER BACK+C"
Command = ~D,DB,B,D,DB,B,c
time = 30

;-| Specials |-------------------------------------------------------
[Command]
name = "SPECIAL 1"
Command = ~D,DF,F,a
time = 15

[Command]
name = "SPECIAL 2"
Command = ~D,DB,B,a
time = 15

[Command]
name = "SPECIAL 3"
Command = ~D,DF,F,b
time = 15

[Command]
name = "SPECIAL 4"
Command = ~D,DB,B,b
time = 15

[Command]
name = "SPECIAL 5"
Command = ~D,DF,F,c
time = 15

[Command]
name = "SPECIAL 6"
Command = ~D,DB,B,c
time = 15

[Command]
name = "SPECIAL 7"
Command = ~B,DB,D,DF,F,a
time = 30

[Command]
name = "SPECIAL 8"
Command = ~F,DF,D,DB,B,a
time = 30

[Command]
name = "SPECIAL 9"
Command = ~B,DB,D,DF,F,b
time = 30

[Command]
name = "SPECIAL 10"
Command = ~F,DF,D,DB,B,b
time = 30

[Command]
name = "SPECIAL 11"
Command = ~B,DB,D,DF,F,c
time = 30

[Command]
name = "SPECIAL 12"
Command = ~F,DF,D,DB,B,c
time = 30

[Defaults]

;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF" 	;Required (do not remove)
Command = F, F
time = 10

[Command]
name = "BB" 	;Required (do not remove)
Command = B, B
time = 10
;-| 2/3 Button Combination |-----------------------------------------------
[Command]
name = "recovery" ;Required (do not remove)
Command = x+y
time = 1

[Command]
name = "recovery"
Command = y+z
time = 1

[Command]
name = "recovery"
Command = x+z
time = 1

[Command]
name = "recovery"
Command = a+b
time = 1

[Command]
name = "recovery"
Command = b+c
time = 1

[Command]
name = "recovery"
Command = a+c
time = 1
;-| Dir + Button |---------------------------------------------------------
[Command]
name = "back_x"
Command = /$B,x
time = 1

[Command]
name = "back_y"
Command = /$B,y
time = 1

[Command]
name = "back_z"
Command = /$B,z
time = 1

[Command]
name = "down_x"
Command = /$D,x
time = 1

[Command]
name = "down_y"
Command = /$D,y
time = 1

[Command]
name = "down_z"
Command = /$D,z
time = 1

[Command]
name = "fwd_x"
Command = /$F,x
time = 1

[Command]
name = "fwd_y"
Command = /$F,y
time = 1

[Command]
name = "fwd_z"
Command = /$F,z
time = 1

[Command]
name = "up_x"
Command = /$U,x
time = 1

[Command]
name = "up_y"
Command = /$U,y
time = 1

[Command]
name = "up_z"
Command = /$U,z
time = 1

[Command]
name = "back_a"
Command = /$B,a
time = 1

[Command]
name = "back_b"
Command = /$B,b
time = 1

[Command]
name = "back_c"
Command = /$B,c
time = 1

[Command]
name = "down_a"
Command = /$D,a
time = 1

[Command]
name = "down_b"
Command = /$D,b
time = 1

[Command]
name = "down_c"
Command = /$D,c
time = 1

[Command]
name = "fwd_a"
Command = /$F,a
time = 1

[Command]
name = "fwd_b"
Command = /$F,b
time = 1

[Command]
name = "fwd_c"
Command = /$F,c
time = 1

[Command]
name = "up_a"
Command = /$U,a
time = 1

[Command]
name = "up_b"
Command = /$U,b
time = 1

[Command]
name = "up_c"
Command = /$U,c
time = 1
;-| Single Button |---------------------------------------------------------
[Command]
name = "a"
Command = a
time = 1

[Command]
name = "b"
Command = b
time = 1

[Command]
name = "c"
Command = c
time = 1

[Command]
name = "x"
Command = x
time = 1

[Command]
name = "y"
Command = y
time = 1

[Command]
name = "z"
Command = z
time = 1

[Command]
name = "s"
Command = s
time = 1
;-| Single Dir |------------------------------------------------------------
[Command]
name = "fwd" ;Required (do not remove)
Command = $F
time = 1

[Command]
name = "downfwd"
Command = $DF
time = 1

[Command]
name = "down" ;Required (do not remove)
Command = $D
time = 1

[Command]
name = "downback"
Command = $DB
time = 1

[Command]
name = "back" ;Required (do not remove)
Command = $B
time = 1

[Command]
name = "upback"
Command = $UB
time = 1

[Command]
name = "up" ;Required (do not remove)
Command = $U
time = 1

[Command]
name = "upfwd"
Command = $UF
time = 1
;-| Hold Button |--------------------------------------------------------------
[Command]
name = "hold_x"
Command = /x
time = 1

[Command]
name = "hold_y"
Command = /y
time = 1

[Command]
name = "hold_z"
Command = /z
time = 1

[Command]
name = "hold_a"
Command = /a
time = 1

[Command]
name = "hold_b"
Command = /b
time = 1

[Command]
name = "hold_c"
Command = /c
time = 1

[Command]
name = "hold_s"
Command = /s
time = 1
;-| Hold Dir |--------------------------------------------------------------
[Command]
name = "holdfwd" ;Required (do not remove)
Command = /$F
time = 1

[Command]
name = "holddownfwd"
Command = /$DF
time = 1

[Command]
name = "holddown" ;Required (do not remove)
Command = /$D
time = 1

[Command]
name = "holddownback"
Command = /$DB
time = 1

[Command]
name = "holdback" ;Required (do not remove)
Command = /$B
time = 1

[Command]
name = "holdupback"
Command = /$UB
time = 1

[Command]
name = "holdup" ;Required (do not remove)
Command = /$U
time = 1

[Command]
name = "holdupfwd"
Command = /$UF
time = 1
;---------- Comandos de la Inteligencia Artificial-----------------
; Comandos activadores
[Command]
name = "AI Prueba"
Command = y+z ; con el botï¿½n A+B activamos la AI
time = 1

[Command]
name = "AI desactivado"
Command = b+c ; Con el boton B+C desactivamos la AI
time = 1
;---------------------------------------------------------------------------
[Statedef -1]
;===========================================================================
;---------------------------Basic-----------------------------------------
;---------------------------------------------------------------------------
; Run Forwards
[State -1, Run Forwards]
type = ChangeState
TriggerALL = AiLevel = 0
triggerall = Stateno != 60
triggerall = Stateno != 70
value = 60
trigger1 = Command = "FF"
trigger1 = StateType != A
trigger1 = Ctrl
;---------------------------------------------------------------------------
; Run Backwards
[State -1, Run Backwards]
type = ChangeState
TriggerALL = AiLevel = 0
triggerall = Stateno != 60
triggerall = Stateno != 70
value = 70
trigger1 = Command = "BB"
trigger1 = StateType != A
trigger1 = Ctrl
;---------------------------------------------------------------------------
; Run Forwards (Aire)
[State -1, Run Forwards (Aire)]
type = ChangeState
TriggerALL = Var(2) > 0
TriggerALL = AiLevel = 0
TriggerAll = NumExplod(64) = 0
triggerall = Stateno != 64
triggerall = Stateno != 74
value = 64
triggerall = Command = "holdfwd"
triggerall = Command = "s"
trigger1 = StateType = A
trigger1 = Ctrl
;---------------------------------------------------------------------------
; Run Backwards (Aire)
[State -1, Run Backwards (Aire)]
type = ChangeState
TriggerALL = Var(2) > 0
TriggerALL = AiLevel = 0
TriggerAll = NumExplod(64) = 0
triggerall = Stateno != 64
triggerall = Stateno != 74
value = 74
triggerall = Command = "holdback"
triggerall = Command = "s"
trigger1 = StateType = A
trigger1 = Ctrl
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
Type = ChangeState
TriggerALL = AiLevel = 0
Value = 80
Trigger1 = Command = "Super Jump"
Trigger1 = StateType = S
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Wall Jump Back
[State -1, Wall Jump Back]
type = ChangeState
TriggerALL = AiLevel = 0
TriggerAll = NumExplod(92) = 0
triggerall = Pos y < -30
value = 90
triggerall = Command = "back"
triggerall = Command = "holdup"
triggerall = BackedgeBodyDist < 15
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Wall Jump Fwd
[State -1, Wall Jump Fwd]
type = ChangeState
TriggerALL = AiLevel = 0
TriggerAll = NumExplod(95) = 0
triggerall = Pos y < -30
value = 93
triggerall = Command = "fwd"
triggerall = Command = "holdup"
triggerall = FrontedgeBodyDist < 15
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Air Dash Forward
[State -1, Air Dash Forward]
type = ChangeState
TriggerALL = AiLevel = 0 && NumExplod(110) < 2
triggerall = Stateno != 110
triggerall = Stateno != 115
value = 110
trigger1 = Command = "FF"
trigger1 = StateType = A
trigger1 = Ctrl
;---------------------------------------------------------------------------
; Air Dash Backwards
[State -1, Air Dash Backwards]
type = ChangeState
TriggerALL = AiLevel = 0 && NumExplod(110) < 2
triggerall = Stateno != 110
triggerall = Stateno != 115
value = 115
trigger1 = Command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
;===========================================================================
;ULTIMATE:
;===========================================================================
;---------------------------------------------------------------------------
; 7 page muda
[State -1, 7 page muda]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Triggerall = Power >= 3000
Value = 3000
Triggerall = Command = "x" || Command = "ULTIMATE"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = NumHelper(7900) > 0
;===========================================================================
; GOLDEN EXPERIENCE REQUIEM
;===========================================================================
;===========================================================================
;ULTIMATE:
;===========================================================================
;---------------------------------------------------------------------------
; you're not going anywhere.
[State -1, you're not going anywhere.]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Triggerall = Power >= 3000
Value = 3100
Triggerall = Command = "x"|| Command = "ULTIMATE"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = NumHelper(7900) > 0
;===========================================================================
;SUPERS:
;===========================================================================
; You will never reach the truth!
[State -1, You will never reach the truth!]
type = ChangeState
TriggerALL = !AILevel
TriggerAll = NumHelper(22638) = 0
TriggerALL = Var(2) = 1
Triggerall = Power >= 2000
value = 22600
TriggerALL = Command = "SUPER1"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = NumHelper(7900) > 0
;===========================================================================
;SKILL:
;===========================================================================
;---------------------------------------------------------------------------
; WRYYYYY!
[State -1, WRYYYYY!]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Triggerall = Power >= 500
Value = 1000
Triggerall = Command = "SPECIAL 1"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = NumHelper(7900) > 0

; WRYYYYY! (Aire)
[State -1, WRYYYYY! (Aire)]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Triggerall = Power >= 500
Value = 1005
Triggerall = Command = "SPECIAL 1"
Triggerall = StateType = A
Trigger1 = Ctrl
Trigger2 = NumHelper(7900) > 0
;---------------------------------------------------------------------------
; Spring Forth
[State -1, Spring Forth]
type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
TriggerAll = NumHelper(1130) = 0
Triggerall = Power >= 500
Value = 1100
Triggerall = Command = "SPECIAL 2"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = NumHelper(7900) > 0
;---------------------------------------------------------------------------
; Gold Experience
[State -1,Gold Experience]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Triggerall = Power >= 1000
Value = 1200
Triggerall = Command = "SPECIAL 3"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = NumHelper(7900) > 0
;---------------------------------------------------------------------------
; Now This is a Part of Me!
[State -1, Now This is a Part of Me!]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
TriggerAll = Life < LifeMax
TriggerAll = NumHelper(1329) = 0
TriggerAll = NumHelper(22638) = 0
TriggerAll = NumHelper(22329) = 0
Triggerall = Power >= 1000
Value = 1300
Triggerall = Command = "SPECIAL 4"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = NumHelper(7900) > 0
;---------------------------------------------------------------------------
; Useless, Useless, Useless!
[State -1, Useless, Useless, Useless!]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Triggerall = Power >= 1500
Value = 1400
Triggerall = Command = "SPECIAL 5"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = NumHelper(7900) > 0
;---------------------------------------------------------------------------
; True Path
[State -1, True Path]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Triggerall = Power >= 1500
Value = 1500
Triggerall = Command = "SPECIAL 6"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = MoveHit && NumHelper(7900) > 0
Trigger3 = NumHelper(1950)
Trigger3 = Helper(1950),MoveHit && NumHelper(7900) > 0
;===========================================================================
; GOLDEN EXPERIENCE REQUIEM
;===========================================================================
;===========================================================================
;SKILL:
;===========================================================================
;---------------------------------------------------------------------------
; Requiem Rush
[State -1, Requiem Rush]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Triggerall = Power >= 500
Value = 22000
Triggerall = Command = "SPECIAL 1"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = NumHelper(7900) > 0

; Requiem Rush(Aire)
[State -1, Requiem Rush (Aire)]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Triggerall = Power >= 500
Value = 22005
Triggerall = Command = "SPECIAL 1"
Triggerall = StateType = A
Trigger1 = Ctrl
Trigger2 = NumHelper(7900) > 0
;---------------------------------------------------------------------------
; Spring Forth
[State -1, Spring Forth]
type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
TriggerAll = NumHelper(22130) = 0
Triggerall = Power >= 500
Value = 22100
Triggerall = Command = "SPECIAL 2"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = NumHelper(7900) > 0
;---------------------------------------------------------------------------
; Can you Escape Destrction?
[State -1,Can you Escape Destrction?]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
TriggerAll = NumHelper(22240) = 0
TriggerAll = NumHelper(22241) = 0
Triggerall = Power >= 1000
Value = 22200
Triggerall = Command = "SPECIAL 3"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = NumHelper(7900) > 0

; Can you Escape Destrction? (Aire)
[State -1,Can you Escape Destrction? (Aire)]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
TriggerAll = NumHelper(22240) = 0
TriggerAll = NumHelper(22241) = 0
Triggerall = Power >= 1000
Value = 22205
Triggerall = Command = "SPECIAL 3"
Triggerall = StateType = A
Trigger1 = Ctrl
Trigger2 = NumHelper(7900) > 0
;---------------------------------------------------------------------------
; Now This is a Part of Me!
[State -1, Now This is a Part of Me!]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
TriggerAll = Life < LifeMax
TriggerAll = NumHelper(1329) = 0
TriggerAll = NumHelper(22638) = 0
TriggerAll = NumHelper(22329) = 0
Triggerall = Power >= 1000
Value = 22300
Triggerall = Command = "SPECIAL 4"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = NumHelper(7900) > 0
;---------------------------------------------------------------------------
; Useless, Useless, Useless!
[State -1, Useless, Useless, Useless!]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Triggerall = Power >= 1500
Value = 22400
Triggerall = Command = "SPECIAL 5"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = NumHelper(7900) > 0
;---------------------------------------------------------------------------
; A path opens on dark plains!
[State -1, A path opens on dark plains!]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Triggerall = Power >= 1500
Value = 22500
Triggerall = Command = "SPECIAL 6"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = MoveHit && NumHelper(7900) > 0
Trigger3 = NumHelper(22950)
Trigger3 = Helper(22950),MoveHit && NumHelper(7900) > 0

; A path opens on dark plains! (Aire)
[State -1, A path opens on dark plains!]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Triggerall = Power >= 1500
Value = 22505
Triggerall = Command = "SPECIAL 6"
Triggerall = StateType = A
Trigger1 = Ctrl
Trigger2 = MoveHit && NumHelper(7900) > 0
Trigger3 = NumHelper(22950)
Trigger3 = Helper(22950),MoveHit && NumHelper(7900) > 0
;===========================================================================
;-----------------------------------BASE----------------------------------------
;--------------------------------------------------------------------------------
; Giorno Transform - Golden Experience Requiem
[State -1, Giorno Transform - Golden Experience Requiem]
type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
TriggerAll = NumHelper(12860)=0
TriggerAll = NumHelper(12861) = 0
Triggerall = Power >= 1500
value = 800
Triggerall = Command = "y"
Triggerall = statetype != A
Trigger1 = Ctrl
;===========================================================================
; CODING FOR ALL VAR	
;===========================================================================
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
Type = ChangeState
TriggerALL = !AILevel
TriggerAll = Power < 3000
Value = 500+Var(11)
Triggerall = Command = "s"
Triggerall = Command != "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; Dogde
;---------------------------------------------------------------------------
[State -1, Dogde]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(41) >= 125
Value = 760+Var(11)
Triggerall = Command = "z"
Triggerall = Command != "a"
Triggerall = Command != "holdfwd"
Triggerall = Command != "holdback"
Triggerall = Command != "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Dogde - Fordward
[State -1, Dogde - Fordward]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(41) >= 125
Value = 765+Var(11)
Triggerall = Command = "z"
Triggerall = Command = "holdfwd"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Dogde - Backward (In Guard)
[State -1, Dogde - Backward (In Guard)]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(41) >= 300
Triggerall = Power >= 500
Value = 768+Var(11)
Triggerall = Command = "z"
Triggerall = Command != "a"
Triggerall = Command = "holdback"
Trigger1 = Stateno = [150,151]
;---------------------------------------------------------------------------
; Dogde - Backward
[State -1, Dogde - Backward]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(41) >= 125
Value = 767+Var(11)
Triggerall = Command = "z"
Triggerall = Command = "holdback"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Dogde (Air)
[State -1, Dogde (Air)]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(41) >= 125
Value = 770+Var(11)
Triggerall = Command = "z"
Triggerall = Command != "a"
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Dogde - Down Counter
;---------------------------------------------------------------------------
[State -1, Dogde - Down Counter]
Type = ChangeState
TriggerALL = !AILevel
TriggerAll = NumExplod(749)=0
TriggerALL = Var(41) >= 250
Value = 775+Var(11)
Triggerall = Command = "z"
Triggerall = Command != "a"
Triggerall = Command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = (Stateno = [150,153]) && Var(41) >= 400
;---------------------------------------------------------------------------
; Push Block (Stand)
;---------------------------------------------------------------------------
[State -1, Push Block (Stand)]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(41) >= 250
Triggerall = Stateno != 11
Value = 780+Var(11)
Triggerall = Command = "z" && Command = "a"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = (Stateno = [150,151]) &&  Var(41) >= 300
;---------------------------------------------------------------------------
; Push Block (Crouching)
[State -1, Push Block (Crouching)]
Type = ChangeState
TriggerALL = !AILevel
TriggerAll = Var(41) >= 250
Triggerall = Stateno = 11
Value = 782+Var(11)
Triggerall = Command = "z" && Command = "a"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = (Stateno = [152,153]) && Var(41) >= 300
;---------------------------------------------------------------------------
; Push Block (Air)
[State -1, Push Block (Air)]
Type = ChangeState
TriggerALL = !AILevel
TriggerAll = Var(41) >= 250
Value = 784+Var(11)
Triggerall = Command = "z" && Command = "a"
Triggerall = StateType = A
Trigger1 = Ctrl
Trigger2 = Stateno = 154 && Var(41) >= 400
Trigger3 = Stateno = 155 && Time <= 10 && Var(41) >= 400
;---------------------------------------------------------------------------
; Break the Deadlock
;---------------------------------------------------------------------------
[State -1, Break the Deadlock]
Type = ChangeState
TriggerALL = !AILevel
TriggerAll = Var(41) >= 500
TriggerAll =  (EnemyNear,HitDefAttr != SCA,HA,HT,HP,NT,ST) && (RoundState = 2)
Triggerall = (Stateno=[5000,5300])
Value = 790+Var(11)
Triggerall = Command = "z"
Triggerall = Command = "b"
Trigger1 = (MoveType = H) 
;---------------------------------------------------------------------------
; String Reset
;---------------------------------------------------------------------------
[State -1, String Reset]
Type = ChangeState
TriggerALL = !AILevel
TriggerAll = Var(41) >= 400
Triggerall = (Var(35) = 0)
Value = 795+Var(11)
Triggerall = Command = "z"
Triggerall = Command = "holddown"
Triggerall = StateType != A
Trigger1 = NumHelper(7900) > 0
;---------------------------------------------------------------------------
;===========================================================================
;--------------------------------NORMAL ATTACKS---------------------------
;--------------------------------------------------------------------------------------------------
;---------------------------------------------------------------------------
; BASE FORM
;---------------------------------------------------------------------------
; Taunt
[State -1, V0 | Taunt]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Value = 530
Triggerall = Command = "s"
Triggerall = Command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Down + B + C
[State -1, Down + B + C]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Triggerall = NumHelper(399) = 0
Triggerall = Power >= 350
Value = 390
Triggerall = Command = "b" && Command = "c"
Triggerall = Command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; A + B
[State -1, A + B]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Value = 270
Triggerall = Command = "a" && Command = "b"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; B + C
[State -1, B + C]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
TriggerAll = NumHelper(381) = 0
TriggerAll = NumHelper(399) = 0
Triggerall = Power >= 450
Value = 370
Triggerall = Command = "b" && Command = "c"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; A + C
[State -1, A + C]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Triggerall = Power >= 250
Value = 470
Triggerall = Command = "a" && Command = "c"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Back + C
[State -1,Back + C]
type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
value = 440
Triggerall = Command = "c"
Triggerall = Command = "holdback"
Triggerall = StateType != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Down + A
[State -1,Down + A]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Value = 260
Triggerall = Command = "a"
Triggerall = Command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Down + B
[State -1, Down + B]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Value = 360
Triggerall = Command = "b"
Triggerall = command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Down + C
[State -1,Down + C]
type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
value = 460
Triggerall = Command = "c"
Triggerall = Command = "holddown"
Triggerall = StateType != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A
[State -1, A]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Value = 200
Triggerall = Command = "a"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; B
[State -1, B]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Value = 300
Triggerall = Command = "b"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Value = 400
Triggerall = Command = "c"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; A + C Aire
[State -1, A + C Aire]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Triggerall = Power >= 250
Value = 690
Triggerall = Command = "a" && Command = "c"
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Down + A Aire
[State -1, Down + A Aire]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Value = 615
Triggerall = Command = "a"
Triggerall = command = "holddown"
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Down + B Aire
[State -1, Down + B Aire]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Value = 645
Triggerall = Command = "b"
Triggerall = command = "holddown"
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Down + C Aire
[State -1,Down + C Aire]
type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
value = 665
triggerall = Command = "c"
triggerall = Command = "holddown"
Triggerall = StateType = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Value = 600
Triggerall = Command = "a"
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; B Aire
[State -1, B Aire]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Value = 620
Triggerall = Command = "b"
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 0
Value = 650
Triggerall = Command = "c"
Triggerall = StateType = A
Trigger1 = Ctrl
;===========================================================================
; GOLDEN EXPERIENCE REQUIEM
;===========================================================================
;===========================================================================
;--------------------------------NORMAL ATTACKS---------------------------
;--------------------------------------------------------------------------------------------------
;---------------------------------------------------------------------------
; Taunt
[State -1, V1 | Taunt]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Value = 12530
Triggerall = Command = "s"
Triggerall = Command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Down + B + C
[State -1, Down + B + C]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Triggerall = NumHelper(12399) = 0
Triggerall = Power >= 350
Value = 12390
Triggerall = Command = "b" && Command = "c"
Triggerall = Command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; A + B
[State -1, A + B]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Value = 12270
Triggerall = Command = "a" && Command = "b"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; B + C
[State -1, B + C]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
TriggerAll = NumHelper(12381) = 0
TriggerAll = NumHelper(12399) = 0
Triggerall = Power >= 450
Value = 12370
Triggerall = Command = "b" && Command = "c"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; A + C
[State -1, A + C]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Triggerall = Power >= 250
Value = 12470
Triggerall = Command = "a" && Command = "c"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Back + C
[State -1,Back + C]
type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
value = 12440
Triggerall = Command = "c"
Triggerall = Command = "holdback"
Triggerall = StateType != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Down + A
[State -1,Down + A]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Value = 12260
Triggerall = Command = "a"
Triggerall = Command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Down + B
[State -1, Down + B]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Value = 12360
Triggerall = Command = "b"
Triggerall = command = "holddown"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Down + C
[State -1,Down + C]
type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
value = 12460
Triggerall = Command = "c"
Triggerall = Command = "holddown"
Triggerall = StateType != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A
[State -1, A]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Value = 12200
Triggerall = Command = "a"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; B
[State -1, B]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Value = 12300
Triggerall = Command = "b"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; C
[State -1, C]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Value = 12400
Triggerall = Command = "c"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; A + C Aire
[State -1, A + C Aire]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Triggerall = Power >= 250
Value = 12690
Triggerall = Command = "a" && Command = "c"
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Down + A Aire
[State -1, Down + A Aire]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Value = 12615
Triggerall = Command = "a"
Triggerall = command = "holddown"
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Down + B Aire
[State -1, Down + B Aire]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Value = 12645
Triggerall = Command = "b"
Triggerall = command = "holddown"
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Down + C Aire
[State -1,Down + C Aire]
type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
value = 12665
triggerall = Command = "c"
triggerall = Command = "holddown"
Triggerall = StateType = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; A Aire
[State -1, A Aire]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Value = 12600
Triggerall = Command = "a"
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; B Aire
[State -1, B Aire]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Value = 12620
Triggerall = Command = "b"
Triggerall = StateType = A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
Type = ChangeState
TriggerALL = !AILevel
TriggerALL = Var(2) = 1
Value = 12650
Triggerall = Command = "c"
Triggerall = StateType = A
Trigger1 = Ctrl