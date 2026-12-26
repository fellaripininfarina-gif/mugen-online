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
command = ~D,U
time = 10

[command]
name = "SPECIAL 6" ;"6025"
command = ~D,DB,B,c
time = 15

[command]
name = "SPECIAL 5";"6020"
command = ~D,DF,F,c
time = 15

[command]
name = "SPECIAL 4";"6015"
command = ~D,DB,B,b
time = 15

[command]
name = "SPECIAL 3";"6010"
command = ~D,DF,F,b
time = 15

[command]
name = "SPECIAL 2";"6005"
command = ~D,DB,B,a
time = 15

;-| Default Values |-------------------------------------------------------
[command]
name = "SPECIAL 1";"6000"
command = ~D,DF,F,a
time = 15

;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF"     ;Required (do not remove)
command = F, F
time = 20

[Command]
name = "BB"     ;Required (do not remove)
command = B, B
time = 20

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
[Statedef -1]

[State -1,930]
type = ChangeState
triggerall = power>=200
value = 930
triggerall = command = "a"
;trigger1 = Movetype = H
trigger1 = stateno = [150,155] ;[120,155];stateno = 150 || stateno = 152
;===================================================
; Super Jump
[State -1, Super Jump]
type = ChangeState
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl
;===================================================
[State 290, Run + A or B]
type = ChangeState
trigger1 = command = "a"
trigger2 = command = "b"
triggerall = stateno = 100
triggerall = statetype = S
value = 290

;---------------------------------------------------------------------------
;6029 (this is basically a second version of 6025 but aerial). Not in use.
;[State -1, 6029]
;type = ChangeState
;value = 6029
;triggerall = command = "6029"
;triggerall = power >= 2000
;trigger1 = (statetype = a) && ctrl
;trigger2 = stateno = 600 && movecontact
;trigger3 = stateno = 610 && movecontact
;trigger4 = stateno = 630 && movecontact
;===============================================================================
;Ultimate 1
[State -1, Ultimate Blast]
type = ChangeState
value = 6030
triggerall = command = "x" ;"6030"
triggerall = power >= 3000
trigger1 = (statetype != A) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 201 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 211 && movecontact
trigger6 = stateno = 212 && movecontact
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 231 && movecontact
trigger9 = stateno = 240 && movecontact
;===============================================================================
;Ultimate 2
[State -1, Ultimate Ship]
type = null
value = 3000
;triggerall = power >= 99999
triggerall = var(25) = 0
triggerall = numhelper(3001) = 0
triggerall = numhelper(3002) = 0
triggerall = command = "y" ;"6030"
triggerall = statetype != A 
triggerall = power >= 300000000
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 201 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 211 && movecontact
trigger6 = stateno = 212 && movecontact
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 231 && movecontact
trigger9 = stateno = 240 && movecontact
;===================================================================================
;Air Low Range Blast
[State -1, Air Low Range Blast]
type = ChangeState
value = 6025
triggerall = command = "SPECIAL 6" ;"6025"
triggerall = power >= 1000
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 201 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 211 && movecontact
trigger6 = stateno = 212 && movecontact
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 231 && movecontact
trigger9 = stateno = 240 && movecontact
;======================================================================
;Multistrike
[State -1, Multistrike]
type = ChangeState
value = 6020
triggerall = command = "SPECIAL 2" ;"6020"
triggerall = power >= 1000
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 201 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 211 && movecontact
trigger6 = stateno = 212 && movecontact
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 231 && movecontact
trigger9 = stateno = 240 && movecontact
;==========================================================
;Low Range Blast
[State -1, Low Range Blast]
type = ChangeState
value = 6015
triggerall = command = "SPECIAL 4";"6015"
triggerall = power >= 1000
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 201 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 211 && movecontact
trigger6 = stateno = 212 && movecontact
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 231 && movecontact
trigger9 = stateno = 240 && movecontact

;==============================================================
;Multi Ki Blast
[State -1, Multi Ki Blast]
type = ChangeState
value = 6010
triggerall = command = "SPECIAL 5";"6010"
triggerall = power >= 1000
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 201 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 211 && movecontact
trigger6 = stateno = 212 && movecontact
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 231 && movecontact
trigger9 = stateno = 240 && movecontact

;=====================================================================
;Headbutt
[State -1, Headbutt]
type = ChangeState
value = 6005
triggerall = command = "SPECIAL 1";"6005"
triggerall = power >= 1000
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 201 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 211 && movecontact
trigger6 = stateno = 212 && movecontact
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 231 && movecontact
trigger9 = stateno = 240 && movecontact
;==================================================================
;Multi Death Beam
[State -1, Multi Death Beam]
type = ChangeState
value = 6000
triggerall = command = "SPECIAL 3";"6000"
triggerall = power >= 1000
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 201 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 211 && movecontact
trigger6 = stateno = 212 && movecontact
trigger7 = stateno = 230 && movecontact
trigger8 = stateno = 231 && movecontact
trigger9 = stateno = 240 && movecontact

;===========================================================================
;---------------------------------------------------------------------------

;===========================================================================
;---------------------------------------------------------------------------
; Run Fwd
[State -1, Run Fwd]
type = ChangeState
value = 100
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl
; Run Fwd Air
[State -1, Run Fwd]
type = ChangeState
value = 65;100
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Run Back
[State -1, Run Back]
type = ChangeState
value = 105
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl
; Run Back Air
[State -1, Run Back]
type = ChangeState
value = 70
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
;===========================================================================
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
value = 500;195
triggerall = Power < 3000
triggerall = command = "hold_s"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
;A - 1
[State -1, A - 1]
type = ChangeState
value = 230
triggerall = command = "a"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
;Crouch + A
[State -1, Crouch + A]
type = ChangeState
value = 280
triggerall = command = "a"
trigger1 = statetype = C
trigger1 = ctrl
;---------------------------------------------------------------------------
;B - 1
[State -1, B - 1]
type = ChangeState
value = 200
triggerall = command = "b"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
;Crouch + B
[State -1, Crouch + B]
type = ChangeState
value = 282
triggerall = command = "b"
trigger1 = statetype = C
trigger1 = ctrl
;---------------------------------------------------------------------------
;y - Strong punch
[State -1, B - 1]
type = ChangeState
value = 212
triggerall = command = "y"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
;C - Ki Blast
[State -1, Ki Blast]
type = ChangeState
value = 250
triggerall = command = "c"
triggerall = statetype = S;C
trigger1 = ctrl
;---------------------------------------------------------------------------
;Crouch + C Dual Ki Blast
[State -1, Ki Blast]
type = ChangeState
value = 400
triggerall = power >= 300
triggerall = command = "c"
triggerall = numhelper(405) = 0
triggerall = statetype = C
trigger1 = ctrl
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
; Jump Light Kick
[State -1, Jump Light Kick]
type = ChangeState
value = 630
triggerall = command = "a"
triggerall = stateno != 241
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
;=========================================================================
;Ki Blast Air - C Aire
[State -1, Ki Blast Air]
type = ChangeState
value = 620
;triggerall = power >= 200
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;=========================================================================
;Taunt
[State -1, Taunt]
type = ChangeState
value = 800
;triggerall = power >= 99999
triggerall = command = "s"
triggerall = command = "holddown"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Super Dash
[State -1, Super Dash]
type = ChangeState
value = 750
triggerall = power >= 200
triggerall = command = "z"
trigger1 = ctrl
;trigger2 = numhelper(900) > 0