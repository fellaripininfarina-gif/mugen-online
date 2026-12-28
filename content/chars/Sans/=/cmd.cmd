[command]
name = "Super Jump"
command = ~D,U
time = 15

[command]
name = "SUPER_1"
command = ~D,F,a+b
time = 20

[command]
name = "SUPER_1"
command = ~D,B,a+b
time = 20

[command]
name = "SUPER_2"
command = ~D,F,b+c
time = 20



[command]
name = "SUPER_2"
command = ~D,B,b+c
time = 20

[Command]
name="SUPER_3"
command=~D,F,a+c
time=20

[Command]
name="SUPER_3"
command=~D,B,a+c
time=20
;-| Special Button |--------------------------------------------------------------
[Command]
name = "special_1"
command = ~D,F,a
time = 19
[Command]
name = "special_2"
command = ~D,B,a
time = 19
[Command]
name = "special_3"
command = ~D,F,b
time = 19


[Command]
name = "special_4"
command = ~D,B,b
time = 19


[Command]
name = "special_5"
command =~D,F,c
time =19

[Command]
name = "special_6"
command =~D,B,c
time =19
[command]
name = "ultimate"
command = x
time = 120
[command]
name = "ff"
command = F, F
time = 10
[command]
name = "bb"
command = B, B
time = 10


[command]
name = "FF"
command = F, F
time = 10
[command]
name = "BB"
command = B, B
time = 10

[command]
name = "recovery"
command = x+y
time = 1
[command]
name = "recovery"
command = y+z
time = 1
[command]
name = "recovery"
command = x+z
time = 1
[command]
name = "recovery"
command = a+b
time = 1
[command]
name = "recovery"
command = b+c
time = 1
[command]
name = "recovery"
command = a+c
time = 1
[command]
name = "back_x"
command = /$B, x
time = 1
[command]
name = "back_y"
command = /$B, y
time = 1
[command]
name = "back_z"
command = /$B, z
time = 1
[command]
name = "down_x"
command = /$D, x
time = 1
[command]
name = "down_y"
command = /$D, y
time = 1
[command]
name = "down_z"
command = /$D, z
time = 1
[command]
name = "fwd_x"
command = /$F, x
time = 1
[command]
name = "fwd_y"
command = /$F, y
time = 1
[command]
name = "fwd_z"
command = /$F, z
time = 1
[command]
name = "up_x"
command = /$U, x
time = 1
[command]
name = "up_y"
command = /$U, y
time = 1
[command]
name = "up_z"
command = /$U, z
time = 1
[command]
name = "back_a"
command = /$B, a
time = 1
[command]
name = "back_b"
command = /$B, b
time = 1
[command]
name = "back_c"
command = /$B, c
time = 1
[command]
name = "down_a"
command = /$D, a
time = 1
[command]
name = "down_b"
command = /$D, b
time = 1
[command]
name = "down_c"
command = /$D, c
time = 1
[command]
name = "fwd_a"
command = /$F, a
time = 1
[command]
name = "fwd_b"
command = /$F, b
time = 1
[command]
name = "fwd_c"
command = /$F, c
time = 1
[command]
name = "up_a"
command = /$U, a
time = 1
[command]
name = "up_b"
command = /$U, b
time = 1
[command]
name = "up_c"
command = /$U, c
time = 1
[command]
name = "a"
command = a
time = 1
[command]
name = "b"
command = b
time = 1
[command]
name = "c"
command = c
time = 1
[command]
name = "x"
command = x
time = 1
[command]
name = "y"
command = y
time = 1
[command]
name = "z"
command = z
time = 1
[command]
name = "s"
command = s
time = 1
[command]
name = "fwd"
command = $F
time = 1
[command]
name = "downfwd"
command = $DF
time = 1
[command]
name = "down"
command = $D
time = 1
[command]
name = "downback"
command = $DB
time = 1
[command]
name = "back"
command = $B
time = 1
[command]
name = "upback"
command = $UB
time = 1
[command]
name = "up"
command = $U
time = 1
[command]
name = "upfwd"
command = $UF
time = 1
[command]
name = "hold_x"
command = /x
time = 1
[command]
name = "hold_y"
command = /y
time = 1
[command]
name = "hold_z"
command = /z
time = 1
[command]
name = "hold_a"
command = /a
time = 1
[command]
name = "hold_b"
command = /b
time = 1
[command]
name = "hold_c"
command = /c
time = 1
[command]
name = "hold_s"
command = /s
time = 1
[command]
name = "holdfwd"
command = /$F
time = 1
[command]
name = "holddownfwd"
command = /$DF
time = 1
[command]
name = "holddown"
command = /$D
time = 1
[command]
name = "holddownback"
command = /$DB
time = 1
[command]
name = "holdback"
command = /$B
time = 1
[command]
name = "holdupback"
command = /$UB
time = 1
[command]
name = "holdup"
command = /$U
time = 1
[command]
name = "holdupfwd"
command = /$UF
time = 1

[statedef -1]

[State -1, Super Jump]
type = ChangeState
trigger1 = (command = "Super Jump") && (statetype = S) && (ctrl) && (roundstate = 2) && (!ailevel)
value = 80
; Run Fwd
[State -1, Run Fwd]
type = ChangeState
triggerall=var(2)=0
value = 116
triggerall = command = "BB"
Triggerall = StateType= A
Trigger1 = Ctrl

; Run Fwd
[State -1, Run Fwd]
type = ChangeState
triggerall=var(2)=0
value = 115
triggerall = command = "FF"
Triggerall = StateType= A
Trigger1 = Ctrl
; Run Fwd
[State -1, Run Fwd]
type = ChangeState
triggerall=var(2)=0
value = 100
triggerall = command = "FF"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; Run Back
[State -1, Run Back]
type = ChangeState
triggerall=var(2)=0
value = 105
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl
;SUPER

;===========================================================================
;===========================================================================
;SUPERS:
;======================= 
[State -1, Super1]
Type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 2000
Value = 2000
Triggerall = Command = "SUPER_1"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(7900) > 0

[State -1, Super2]
Type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 2000
Value = 2500
Triggerall = Command = "SUPER_2"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(7900) > 0


[State -1, Dramatic Finish]
Type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 2500
Value = 3500
Triggerall = Command = "SUPER_3"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(7900) > 0


;===========================================================================
;===========================================================================
;SKILL:
;===========================================================================
;---------------------------------------------------------------------------
; SPECIAL 1 : BLASTER BEATDOWN
[State -1, Blaster]
Type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1000
Value = 1000
Triggerall = Command = "special_1"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(7900) > 0


; SPECIAL 1 : BLASTER BEATDOWN
[State -1, Blaster]
Type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1000
Value = 1050
Triggerall = Command = "special_1"
Triggerall = StateType = A
Trigger1 = Ctrl
Trigger2 = numhelper(7900) > 0

;===========================================================================
;---------------------------------------------------------------------------
;===========================================================================
;---------------------------------------------------------------------------
; SPECIAL 2 : Bone Shower
[State -1, Bone]
Type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1000
Value = 1100
Triggerall = Command = "special_2"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(7900) > 0

;---------------------------------------------------------------------------
; SPECIAL 2 : BONE BARRAGE Air
[State -1, SORRY BUT IM ALL BONES]
Type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1200
Value = 1150
Triggerall = Command = "special_4"||Command="special_2"
Triggerall = StateType = A
Trigger1 = Ctrl
Trigger2 = numhelper(7900) > 0

;---------------------------------------------------------------------------
; SPECIAL 3 : Blaster Air
[State -1, Air Blaster]
Type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1100
Value = 1290
Triggerall = Command = "special_3"
Triggerall = StateType = A
Trigger1 = Ctrl
Trigger2 = numhelper(7900) > 0
;===========================================================================
;===========================================================================
;---------------------------------------------------------------------------
; SPECIAL 3 : Dodge counter
[State -1, Blue]
Type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1100
Value = 1200
Triggerall = Command = "special_3"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(7900) > 0
;===========================================================================
;---------------------------------------------------------------------------
; SPECIAL 4 : BONE BARRAGE
[State -1, SORRY BUT IM ALL BONES]
Type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1200
Value = 1300
Triggerall = Command = "special_4"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(7900) > 0
;===========================================================================
;---------------------------------------------------------------------------
; SPECIAL 5 : Blaster Level 2
[State -1, Blaster]
Type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1300
Value = 1400
Triggerall = Command = "special_5"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(7900) > 0
;===========================================================================
;---------------------------------------------------------------------------
; SPECIAL 6 : HERE GOES NOTHING 
[State -1, Blue]
Type = ChangeState
triggerall = var(2) = 0
Triggerall = power >= 1300
Value = 1500
Triggerall = Command = "special_6"
Triggerall = StateType != A
Trigger1 = Ctrl
Trigger2 = numhelper(7900) > 0
;===========================================================================
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
Triggerall = power < 5000
value = 500
triggerall = command = "s"
Trigger1 = statetype != A
triggerall = !ailevel
trigger1 = ctrl




;C+B
[State -1, A]
Type = ChangeState
Value = 470
triggerall = var(2) = 0
Triggerall = COMMAND="c"&&Command = "b"
Triggerall=Fvar(16)=0
Trigger1 = Ctrl

;A+C
[State -1, A]
Type = ChangeState
Value = 350
triggerall = var(2) = 0
Triggerall = COMMAND="c"&&Command = "a"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
;A+B
[State -1, A]
Type = ChangeState
Value = 250
triggerall = var(2) = 0
Triggerall = COMMAND="b"&&Command = "a"
Triggerall = StateType != A
Trigger1 = Ctrl


;---------------------------------------------------------------------------
;Dodge
[State -1, Y]
Type = ChangeState
Triggerall=power>=100
Value = 750
triggerall = var(2) = 0
Triggerall = COMMAND="y" && COMMAND="holdfwd"
Triggerall = StateType != A
Trigger1 = Ctrl

;---------------------------------------------------------------------------
;Dodge
[State -1, Y]
Type = ChangeState
Triggerall=power>=100
Value = 751
triggerall = var(2) = 0
Triggerall = COMMAND="y" && COMMAND="holdback"
Triggerall = StateType != A
Trigger1 = Ctrl

;---------------------------------------------------------------------------
;Dodge
[State -1, Y]
Type = ChangeState
Triggerall=power>=100
Value = 700
triggerall = var(2) = 0
TRIGGERALL=FVAR(6)<4
Triggerall = COMMAND="y" &&COMMAND!="holdback" && COMMAND!="holdfwd"
Triggerall = StateType != A
Trigger1 = Ctrl



;---------------------------------------------------------------------------
;Down A
[State -1, A]
Type = ChangeState
Value = 230
triggerall = var(2) = 0
Triggerall = COMMAND="holddown"&&Command = "a"
Triggerall = StateType != A
Trigger1 = Ctrl

;---------------------------------------------------------------------------
;Down b
[State -1, A]
Type = ChangeState
Value = 330
triggerall = var(2) = 0
Triggerall = COMMAND="holddown"&&Command = "b"
Triggerall = StateType != A
Trigger1 = Ctrl

;---------------------------------------------------------------------------
;Down A
[State -1, A]
Type = ChangeState
TRIGGERALL=NUMEXPLOD(430)=0
Value = 430
triggerall = var(2) = 0
Triggerall = COMMAND="holddown"&&Command = "c"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; A
[State -1, A]
Type = ChangeState
Value = 200
triggerall = var(2) = 0
Triggerall = Command = "a"
Triggerall = StateType != A
Trigger1 = Ctrl

;---------------------------------------------------------------------------
; A
[State -1, b]
Type = ChangeState
Value = 300
triggerall = var(2) = 0
Triggerall = Command = "b"
Triggerall = StateType != A
Trigger1 = Ctrl

;---------------------------------------------------------------------------
; c
[State -1, c]
Type = ChangeState
Value = 400
triggerall = var(2) = 0
Triggerall = Command = "c"
Triggerall = StateType != A
Trigger1 = Ctrl
;---------------------------------------------------------------------------
; DOWN C Air
[State -1, C Air]
Type = ChangeState
Value = 625
triggerall = var(2) = 0
Triggerall =Command = "c"&&command="holddown"
Triggerall = StateType = A
Trigger1 = Ctrl


;---------------------------------------------------------------------------
; A Air Dowm
[State -1, A Air]
Type = ChangeState
Value = 605
triggerall = var(2) = 0
Triggerall = Command = "a"&& command= "holddown"
Triggerall = StateType = A
Trigger1 = Ctrl


;---------------------------------------------------------------------------
; A Air
[State -1, A Air]
Type = ChangeState
Value = 600
triggerall = var(2) = 0
Triggerall = Command = "a"
Triggerall = StateType = A
Trigger1 = Ctrl

;---------------------------------------------------------------------------
; B Air
[State -1, B Air]
Type = ChangeState
Value = 610
triggerall = var(2) = 0
Triggerall = Command = "b"
Triggerall = StateType = A
Trigger1 = Ctrl

;---------------------------------------------------------------------------
; C Air
[State -1, C Air]
Type = ChangeState
Value = 620
triggerall = var(2) = 0
Triggerall = Command = "c"
Triggerall = StateType = A
Trigger1 = Ctrl
