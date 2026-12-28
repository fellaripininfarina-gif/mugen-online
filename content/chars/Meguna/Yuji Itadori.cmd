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

;-| Supers |-------------------------------------------------------

[command]
name = "SUPER1"
command = ~D,x
time = 30

;-| Specials |-------------------------------------------------------
[command]
name = "SPECIAL 1"
command =~D, DF, F, a
time = 15

[command]
name = "SPECIAL 2"
command = ~D, DB, B, a
time = 15

[command]
name = "SPECIAL 3"
command = ~D, DF, F, b
time = 15

[command]
name = "SPECIAL 4"
command = ~D, DB, B, b
time = 15

[command]
name = "SPECIAL 5"
command = ~D, DF, F, c
time = 15

[command]
name = "SPECIAL 6"
command = ~D, DB, B, c
time = 15

[command]
name = "SPECIAL 7"
command = ~B,DB,D,DF,F,a
time = 30

[State 0, Explod]
type = Explod
trigger1 = time=0
anim = 1811
ID = 1810
pos = 3*const(size.xscale),-33*const(size.yscale)
postype = p1  ;p2,front,back,left,right
facing = 1
vfacing = 1
bindtime = -1
removetime = -1
pausemovetime = 0
scale = const(size.xscale)+(var(56)*.02),const(size.yscale)+(var(56)*.05)
sprpriority = 4
ontop = 0
ownpal = 1
removeongethit = 1
ignorehitpause = 1

[command]
name = "SPECIAL 8"
command = ~F,DF,D,DB,B,a
time = 30

[command]
name = "SPECIAL 9"
command = ~B,DB,D,DF,F,b
time = 30

[command]
name = "SPECIAL 10"
command = ~F,DF,D,DB,B,b
time = 30

[command]
name = "SPECIAL 11"
command = ~B,DB,D,DF,F,c
time = 30

[command]
name = "SPECIAL 12"
command = ~F,DF,D,DB,B,c
time = 30

[command]
name = "SPECIAL 13"
command = ~D, DF, F,s
time = 15

[command]
name = "SPECIAL 14"
command = ~D, DB, B,s
time = 15


[command]
name = "SPECIAL 15"
command = ~D, D, a
time = 10

[command]
name = "SPECIAL 18"
command = ~D, D, b
time = 10

[command]
name = "SPECIAL 16"
command = ~D, DB, B,z
time = 15

[command]
name = "SPECIAL 17"
command = ~D, DF, F,z
time = 15
[Defaults]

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
name = "down_s"
command = /$D,s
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
;   --- Uno simul System [Type-S] Command definitions ---

[Command]
name = "aHsoNn"
command = x+z
Time = 25

[Command]
name = "sheoun"
command = a+c
Time = 25

[Command]
name = "palit"
command = a+b
Time = 2

[Command]
name = "turtleuno"
command = b+c
Time = 2

;---------- Comandos de la Inteligencia Artificial-----------------
; Comandos activadores
[Command]
name = "AI Prueba"
command = y+z ; con el botón A+B activamos la AI
time = 1

[Command]
name = "AI desactivado"
command = b+c ; Con el boton B+C desactivamos la AI
time = 1
;---------------------------------------------------------------------------
[Statedef -1]


; ------ Uno simul System [Type-S] END LINE -------
;===========================================================================
;---------------------------Basicos-----------------------------------------
;---------------------------------------------------------------------------

; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = 60+var(11)
Triggerall = statetype != A
trigger1 = command = "fwd_y"
trigger1 = ctrl
triggerall = ailevel = 0 

; Correr Adelante air
[State -1, Correr Adelante]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = 10060
Triggerall = statetype = A
Triggerall = var(11) = 10000
trigger1 = command = "fwd_y"
trigger1 = ctrl
triggerall = ailevel = 0 

; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = 70+var(11)
trigger1 = command = "back_y"
trigger1 = ctrl
triggerall = ailevel = 0 

[State -1, Hadou number 31 Shakahou]
type = ChangeState
value = 112000
triggerall = command = "down_y"
Triggerall = var(11) = 10000
Triggerall = !var(56) && power >=1500
triggerall = numhelper(3600) = 0
triggerall = ailevel = 0 
trigger1 = ctrl && statetype != A

[State 0]
type = ChangeState
triggerall = numhelper(3600) = 0
triggerall = command = "down_y"
triggerall = statetype != A
triggerall = ailevel = 0
triggerall = var(56) && power >= 3000
trigger1 = ctrl
value = 3600

[State -1, Partner Assist]
type = VarSet
triggerall = !numhelper(20001) && enemynear,stateno != [10425,10427]
var(28) = 1
triggerall = RoundState = 2
triggerall = cond(var(27) = 0,(movetype = H || ctrl),1)
triggerall = PrevStateNo != [190,199]
triggerall = StateNo != [190,199] 
triggerall = hitdefattr != SCA, HA, HP, HT
triggerAll = StateNo != [130,152]
triggerall = !(StateNo = [5000,5500]) || var(27) = 0
trigger1 = command = "y"
trigger1 = !AILevel
ignorehitpause = 1

[State 0]
type = ChangeState
triggerall = numexplod(210095) = 0
triggerall = command = "SPECIAL 15"
triggerall = statetype != A
triggerall = ailevel = 0
triggerall = power >= 1500
trigger1 = ctrl
value = 210000



[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 500
value = 397
triggerall = command = "down_z"
Triggerall = statetype != A
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
trigger1 = ctrl

[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 500
value = 11200
triggerall = command = "a" && command = "c"
Triggerall = statetype != A
Triggerall = var(11) = 10000
triggerall = !numhelper(11204)
Triggerall = var(25) = 0
triggerall = ailevel = 0 
trigger1 = ctrl

[State -1, Hadou number 31 Shakahou]
type = ChangeState
value = 1800
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
trigger1 = ctrl
trigger3 = numhelper(10922) > 0

[State -1, Hadou number 31 Shakahou]
type = ChangeState
value = 700
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
trigger1 = ctrl

; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = 60
Triggerall = statetype != A
trigger1 = command = "FF"
trigger1 = ctrl
triggerall = ailevel = 0 
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = 61
Triggerall = statetype = A
trigger1 = command = "fwd_y"
Triggerall = var(11) = 0
trigger1 = ctrl
triggerall = ailevel = 0 
;-------------------------------------------------------------------------
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = 70+var(11)
trigger1 = command = "BB"
trigger1 = ctrl
triggerall = ailevel = 0 
;---------------------------------------------------------------------------
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = 61
Triggerall = statetype = A
trigger1 = command = "fwd_y"
Triggerall = var(11) = 0
trigger1 = ctrl
triggerall = ailevel = 0 
;-------------------------------------------------------------------------
; Correr Adelante air
[State -1, Correr Adelante]
type = ChangeState
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = 10060
Triggerall = statetype = A
Triggerall = var(11) = 10000
trigger1 = command = "fwd_y"
trigger1 = ctrl
triggerall = ailevel = 0 

;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl
triggerall = ailevel = 0 
;===========================================================================
;SUPERS:




;===========================================================================
;SPECIALS:
;===========================================================================
;Knee Kick
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 500
value = 1000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
Triggerall = var(11) = 0
trigger1 = ctrl
trigger2 = numhelper(700) > 0
triggerall = ailevel = 0 

;===========================================================================
;Let's use the open space!
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 1000
value = 4600
triggerall =var(51) = 0
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
Triggerall = var(11) = 10000
trigger1 = ctrl
triggerall = ailevel = 0 


[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 500
value = 4601
triggerall = command = "SPECIAL 1"
Triggerall = statetype = A
Triggerall = var(11) = 10000
trigger1 = ctrl
triggerall = ailevel = 0 

;===========================================================================
;Leg Cleave
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 1000
value = 1560
triggerall = command = "SPECIAL 5"
Triggerall = statetype = A
Triggerall = var(11) = 10000
trigger1 = ctrl
triggerall = ailevel = 0 

;===========================================================================
;Grid Cut
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 500
value = 2530
triggerall = command = "SPECIAL 4"
Triggerall = statetype = A
Triggerall = var(11) = 10000
trigger1 = ctrl
triggerall = ailevel = 0 
;===========================================================================
;Disgraced One Wrath
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 1000
triggerall =var(51) = 0
value = 4900
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
Triggerall = var(11) = 10000
trigger1 = ctrl
triggerall = ailevel = 0 

;===========================================================================
;Punch ground
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 500
value = 11000
triggerall = command = "SPECIAL 13"
Triggerall = statetype != A
Triggerall = var(11) = 10000
trigger1 = ctrl
triggerall = ailevel = 0 

;===========================================================================
;Punch ground
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 500
value = 11000
triggerall = command = "SPECIAL 13"
Triggerall = statetype = A
Triggerall = var(11) = 10000
trigger1 = ctrl
triggerall = ailevel = 0 

;===========================================================================
;Punch ground
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 500
value = 10290
triggerall = command = "SPECIAL 14"
Triggerall = statetype != A
Triggerall = var(11) = 10000
trigger1 = ctrl
triggerall = ailevel = 0 

;===========================================================================u
;Punch ground
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 500
value = 10293
triggerall = command = "SPECIAL 14"
Triggerall = statetype = A
Triggerall = var(11) = 10000
trigger1 = ctrl
triggerall = ailevel = 0 


;===========================================================================
;Punch ground small
;[State -1, Hadou number 31 Shakahou]
;type = ChangeState
;Triggerall = power >= 1000
;value = 11002
;triggerall = command = "SPECIAL 1"
;Triggerall = statetype != A
;Triggerall = var(11) = 10000
;Triggerall = var(32) = 0
;trigger1 = ctrl
;trigger2 = numhelper(700) > 0
;triggerall = ailevel = 0 
;===========================================================================
; counter
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 500
value = 1050
;value = 1050
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
Triggerall = var(11) = 0
trigger1 = ctrl
triggerall = ailevel = 0 
;===========================================================================
; Onslaught
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 1000
triggerall =var(51) = 0
value = 41257
triggerall = command = "SPECIAL 2"
Triggerall = var(11) = 10000
Triggerall = statetype != A
trigger1 = ctrl
triggerall = ailevel = 0 

; Face Slam
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 1000
value = 4500
triggerall = command = "SPECIAL 2"
Triggerall = var(11) = 10000
Triggerall = statetype = A
trigger1 = ctrl
triggerall = ailevel = 0 
;===========================================================================
; Breaking Bridge pre work
;[State -1, Hadou number 31 Shakahou]
;type = ChangeState
;Triggerall = power >= 500
;value = 11070
;triggerall = command = "SPECIAL 2"
;Triggerall = var(11) = 10000
;Triggerall = statetype != A
;Triggerall = numexplod(7017)<=4
;trigger1 = ctrl
;trigger2 = numhelper(700) > 0
;triggerall = ailevel = 0 
;===========================================================================
; Heart dig
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 500
value = 1200
triggerall = command = "b" && command = "c"
Triggerall = statetype != A
trigger1 = ctrl
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
;===========================================================================
; Activate
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 1000
value = 1150
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
Triggerall = var(18) = 0
Triggerall = var(11) = 0
triggerall = ailevel = 0 
trigger1 = ctrl
;===========================================================================
; Dodge mode
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 500
value = 1300
triggerall = command = "a" && command = "b"
Triggerall = statetype != A
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
trigger1 = ctrl

;===========================================================================
; Dodge mode
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 1000
triggerall =var(51) = 0
value = 30200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
trigger1 = ctrl
;===========================================================================
;Wave 
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 1000
value = 1100
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
Triggerall = var(18)=0
Triggerall = var(11) = 0
trigger1 = ctrl
triggerall = ailevel = 0 
;===========================================================================
; Wave enhance
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 1000
value = 1102
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
Triggerall = var(18)=1
Triggerall = var(11) = 0
triggerall = ailevel = 0 

;===========================================================================
; World Cut Slash
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 1000
triggerall =var(51) = 0
value = 3000
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
triggerall = ailevel = 0 
Triggerall = var(11) = 10000

; Heaven's Fall
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 1000
value = 4700
triggerall = command = "SPECIAL 6"
Triggerall = statetype = A
trigger1 = ctrl
triggerall = ailevel = 0 
Triggerall = var(11) = 10000
;===========================================================================
;Headbutts
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 500
value = 1500
triggerall = command = "SPECIAL 6"
Triggerall = var(11) = 0
Triggerall = statetype != A
triggerall = ailevel = 0 
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===========================================================================
;Fire arrow
[State -1, Fuga]
type = ChangeState
Triggerall = power >= 2000
triggerall =var(51) = 0
triggerall =numhelper(40012)=0
value = 11300
triggerall = command = "SPECIAL 6"
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
Triggerall = statetype != A
trigger1 = ctrl

[State -1, Fuga: Kamino]
type = ChangeState
Triggerall = power >= 2000
triggerall =var(51) = 0
triggerall =numhelper(40012)=1
value = 41300
triggerall = command = "SPECIAL 6"
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================

;Divine Dog: Totality
[State -1, Divine Dog: Totality]
type = ChangeState
Triggerall = power >= 500
triggerall =var(51) >= 1
value = 221000
triggerall = command = "SPECIAL 1"
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
Triggerall = statetype != A
trigger1 = ctrl

;Great Rabbit Escape
[State -1, Great Rabbit Escape]
type = ChangeState
Triggerall = power >= 1000
triggerall =var(51) >= 1
value = 221300
triggerall = command = "SPECIAL 2"
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
Triggerall = statetype != A
trigger1 = ctrl

;Piercing Ox
[State -1, Piercing OX]
type = ChangeState
Triggerall = power >= 1500
triggerall =var(51) >= 1
value = 220000
triggerall = numhelper(220020) = 0
triggerall = command = "SPECIAL 6"
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
Triggerall = statetype != A
trigger1 = ctrl

;Nue
[State -1, Nue]
type = ChangeState
Triggerall = power >= 1250
triggerall =var(51) >= 1
value = 221700
triggerall = command = "SPECIAL 5"
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
Triggerall = statetype != A
trigger1 = ctrl

; Maximum Elephant: Flood
[State -1, Maximum Elephant: Flood]
type = ChangeState
Triggerall = power >= 2000
triggerall =var(51) >= 1
value = 1900
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl


; Great Serpent
[State -1, Great Serpent]
type = ChangeState
Triggerall = power >= 1500
triggerall =var(51) >= 1
value = 221800
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================

;===========================================================================

;===========================================================================
; Domain expansion
[State -1, Hadou number 31 Shakahou]
type = ChangeState
value = 40000
Triggerall = command = "x"
triggerall =numhelper(20011)=0&&numhelper(40012)=0
triggerall=helper(6900),stateno=6901
triggerall=helper(6900),stateno!=6900
Triggerall = statetype != A
Triggerall = pos y>=-5
trigger1 = ctrl
triggerall = ailevel = 0 


; Domain expansion Maximum Output
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = numhelper(40012) = 1
value = 43000
triggerall = command = "x"
Triggerall = statetype != A
triggerall =numhelper(20011)= 0
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
trigger1 = ctrl

;===========================================================================
; Black Flash
[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 1000
value = 1400
triggerall = command = "x"
Triggerall = statetype != A
Triggerall = enemy,statetype != L
Triggerall = var(11) = 0
triggerall = ailevel = 0 
trigger1 = ctrl


;===========================================================================
; 
;[State -1, Hadou number 31 Shakahou]
;type = ChangeState
;;Triggerall = power >= 1000
;value = 10410
;triggerall = command = "holddown"
;triggerall = command = "b"
;Triggerall = statetype != A
;Triggerall = var(11) = 10000
;triggerall = ailevel = 0 
;trigger1 = ctrl
[State -1, Hadou number 31 Shakahou]
type = ChangeState
;Triggerall = power >= 1000
value = 220
triggerall = command = "holddown"
triggerall = command = "a"
Triggerall = statetype != A
Triggerall = var(11) != 10000
triggerall = ailevel = 0 
trigger1 = ctrl

[State -1, Spider Web]
type = ChangeState
Triggerall = power >= 500
value = 4400
triggerall = command = "SPECIAL 16"
Triggerall = statetype != A
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
trigger1 = ctrl

[State -1, Spider Web]
type = ChangeState
Triggerall = power >= 500
value = 4300
triggerall = command = "SPECIAL 17"
Triggerall = statetype != A
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
trigger1 = ctrl

[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 250
value = 100000
triggerall = command = "z"
Triggerall = statetype != A
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
trigger1 = ctrl

;[State -1, Hadou number 31 Shakahou]
;type = ChangeState
;;Triggerall = power >= 1000
;value = 11420
;triggerall = command = "holddown"
;triggerall = command = "b"
;Triggerall = statetype != A
;Triggerall = var(11) = 10000
;triggerall = ailevel = 0 
;trigger1 = ctrl


[State -1, Hadou number 31 Shakahou]
type = ChangeState
;Triggerall = power >= 1000
value = 250
triggerall = command = "holddown"
triggerall = command = "b"
Triggerall = statetype != A
Triggerall = var(11) != 10000
triggerall = ailevel = 0 
trigger1 = ctrl

[State -1, Hadou number 31 Shakahou]
type = ChangeState
Triggerall = power >= 500
value = 640
triggerall = command = "SPECIAL 3"
Triggerall = statetype = A
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
trigger1 = ctrl



[State -1, Hadou number 31 Shakahou]
type = ChangeState
;Triggerall = power >= 750
value = 2530
triggerall = command = "holddown"
triggerall = command = "c"
Triggerall = statetype = A
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
trigger1 = ctrl
;---------------------------------------------------------------------------
; Z
[State -1, Z]
type = ChangeState
value = 664
triggerall = power > 230
triggerall = command = "z"
Triggerall = statetype != A
Triggerall = var(11) = 0
triggerall = ailevel = 0 
trigger1 = ctrl
;---------------------------------------------------------------------------
; A
[State -1, A]
type = ChangeState
value = 200+var(11)
triggerall = command = "a"
Triggerall = statetype != A
triggerall = ailevel = 0 
trigger1 = ctrl
;---------------------------------------------------------------------------
; B
[State -1, B]
type = ChangeState
value = 400+var(11)
triggerall = command = "b"
Triggerall = statetype != A
triggerall = ailevel = 0 
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
value = 220
triggerall = command = "c"
Triggerall = statetype != A
Triggerall = var(11) = 10000
triggerall = ailevel = 0 
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
Triggerall = power < 3000
value = 500
triggerall = command = "s"
triggerall = ailevel = 0 
Triggerall = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
; DOWN A Aire
[State -1, A Aire]
type = ChangeState
value = 312
triggerall = command = "down_a" 
Triggerall = statetype = A
triggerall = ailevel = 0 
trigger1 = ctrl

; A Aire
[State -1, A Aire]
type = ChangeState
value = 610
triggerall = command = "a"
Triggerall = statetype = A
triggerall = ailevel = 0 
trigger1 = ctrl

;---------------------------------------------------------------------------
; DOWN B Aire
[State -1, A Aire]
type = ChangeState
value = 650
triggerall = command = "down_b" 
Triggerall = statetype = A
triggerall = ailevel = 0 
trigger1 = ctrl

; B Aire
[State -1, B Aire]
type = ChangeState
value = 610+var(11)
triggerall = command = "b"
Triggerall = statetype = A
triggerall = ailevel = 0 
trigger1 = ctrl

;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
Triggerall = power >= 50
value = 620
triggerall = command = "c"
Triggerall = statetype = A
triggerall = ailevel = 0 
trigger1 = ctrl

;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
value = 422
triggerall = command = "c"
Triggerall = statetype != A
triggerall = ailevel = 0 
triggerall = var(11)=0
trigger1 = ctrl


[State -1, counter2]
type = ChangeState
Triggerall = power >= 500
value = 319
Triggerall = command = "z"
Triggerall = statetype = A
trigger1 = ctrl
triggerall = ailevel = 0

[statedef 99999]
type = u
anim = 6

[state 0]
type = destroyself
trigger1 = (time >= 10) || (root, time <= 5)

;-------------------------------------------------------------------------------
[Statedef 999999]
type    = S
movetype= I
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 9999
sprpriority = -1

[State 0, VarSet]
type = VarSet
trigger1 = 1
Fv = 16
value = 1

[State 200, End]
type = Destroyself
trigger1 = time = -1
