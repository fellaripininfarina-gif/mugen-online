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
name = "holdc"
command = /c
time = 1

[Command]
name = "buster charging"
command = /a
time= 22

[Command]
name = "Sougenmu"
command = ~z
time= 12

[Command]
name = "Super Jump"
command = ~D,U
time = 10
;-| Supers |-------------------------------------------------------

[command]
name = "SUPER1"
command = ~D,DF,F,a+b
time = 30
[command]
name = "SUPER2"
command = ~D,DF,F,b+c
time = 30
[command]
name = "SUPER3"
command = x
time = 30

;-| Specials |-------------------------------------------------------
[command]
name = "SPECIAL 1"
command = ~D,DF,F,a
time = 15

[command]
name = "SPECIAL 2"
command = ~D,DB,B,a
time = 15

[command]
name = "SPECIAL 3"
command = ~D,DF,F,b
time = 15

[command]
name = "SPECIAL 4"
command = ~D,DB,B,b
time = 15

[command]
name = "SPECIAL 5"
command = ~D,DF,F,c
time = 15

[command]
name = "SPECIAL 6"
command = ~D,DB,B,c
time = 15

[command]
name = "SPECIAL 7"
command = ~B,DB,D,DF,F,a
time = 30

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
;===========================================================================
;---------------------------Basicos-----------------------------------------
[State -1, Double Jump]
type = ChangeState
triggerall = !ailevel
triggerall = var(15) = 0
value = 45
Triggerall = statetype = A
trigger1 = stateno != 80
trigger1 = command = "up"
trigger1 = ctrl
; Correr Adelante
[State -1, Correr Adelante]
type = ChangeState
triggerall = !ailevel
triggerall = var(5) = 0
triggerall = stateno != 60
triggerall = stateno != 65
triggerall = stateno != 70
value = cond(pos y >= 0,60,65)
trigger1 = command = "FF"
trigger1 = ctrl
;---------------------------------------------------------------------------
; Correr Atras
[State -1, Correr Atras]
type = ChangeState
triggerall = !ailevel
triggerall = var(5) = 0
triggerall = stateno != 70
triggerall = stateno != 75
value = cond(pos y >= 0,70,75)
trigger1 = command = "BB"
trigger1 = ctrl
;===========================================================================
;SUPERS:
;===========================================================================
; Genmu-Zero
[State -1, Genmu-Zero]
type = ChangeState
triggerall = !ailevel
Triggerall = power >= 2000
value = 3000
Triggerall = command = "SUPER1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = movecontact

[State -1, Dark Hold]
type = ChangeState
triggerall = !ailevel
value = 4000
Triggerall = statetype != A
triggerall = command="SUPER2"
triggerall = power >= 3000
trigger1 = ctrl
trigger2 = movecontact

[State -1, Dark Hold]
type = ChangeState
triggerall = !ailevel
value = 4500
triggerall = var(2) = 1
Triggerall = statetype != A
triggerall = command="SUPER3"
triggerall = power >= 3000
trigger1 = ctrl
trigger2 = movecontact
;===========================================================================
;SPECIALS:
;===========================================================================
;Messenkou
[State -1, Messenkou]
type = ChangeState
triggerall = !ailevel
Triggerall = power >= 500
value = 1000
triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
[State -1, Spark Bomb]
type = ChangeState
triggerall = !ailevel
triggerall = var(36) = 0
triggerall = numhelper(1350) = 0
Triggerall = power >= 1000
value = 1300
triggerall = command = "SPECIAL 4"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;===========================================================================
; Raijinshou
[State -1, Raijinshou] ; thanks to n-64 Mario
type = ChangeState
triggerall = !ailevel
value = 1500
triggerall = power >= 1500
triggerall = command = "SPECIAL 6"
trigger1 = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;--------------------------------------------------------------------------
[State -1, Hadangeki Slash]
type = ChangeState
triggerall = !ailevel
triggerall = var(2) = 0
Triggerall = power >= 500
triggerall = numhelper(1425) = 0
value = 1400
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
[State -1, Hadangeki Slash]
type = ChangeState
triggerall = !ailevel
triggerall = var(2) = 1
Triggerall = power >= 500
triggerall = numhelper(1625) = 0
value = 1600
triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------

[State -1, Raijingeki]
type = ChangeState
triggerall = !ailevel
triggerall = var(35) = 0
Triggerall = power >= 1000
value = 1100
triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0
;---------------------------------------------------------------------------
[State -1, Z-Saber Combo]
type = ChangeState
triggerall = !ailevel
Triggerall = power >= 1000
value = 1200
triggerall = command = "SPECIAL 3"
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
;--------------------------------Sub Specials---------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; A+B
[State -1, Messenkou Smash]
type = ChangeState
triggerall = !ailevel
value = 850
triggerall = power >= 500
triggerall = command = "a"
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;===========================================================================
;--------------------------------Ataques Normales---------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; Low A
[State -1, Low A]
type = ChangeState
triggerall = !ailevel
value = 215
triggerall = command = "a"
Triggerall = statetype = C
trigger1 = ctrl

; A
[State -1, A]
type = ChangeState
triggerall = !ailevel
value = 200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Launcher B
[State -1, Launcher B]
type = ChangeState
triggerall = !ailevel
value = 315
triggerall = command = "b"
Triggerall = statetype = C
trigger1 = ctrl
; B
[State -1, B]
type = ChangeState
triggerall = !ailevel
value = 300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Charged Shot]
type = ChangeState
triggerall = !ailevel
value = 415
triggerall = power >= 250
triggerall = command = "c"
Triggerall = statetype =c
trigger1 = ctrl

; C 
[State -1, A Aire]
type = ChangeState
triggerall = !ailevel
value = 400
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Power Charge
[State -1, Power Charge]
type = ChangeState
triggerall = !ailevel
Triggerall = power < 4000
value = 500
triggerall = command = "hold_s"
Triggerall = statetype != A
trigger1 = ctrl

; Black Zero
[State -1, Black Zero]
type = ChangeState
triggerall = !ailevel
value = 8000
triggerall = var(2) = 0 
trigger1= command = "s"
trigger1 = statetype = c
trigger1 = ctrl
;---------------------------------------------------------------------------
; Down + A Aire 
[State -1, A Aire]
type = ChangeState
triggerall = !ailevel
value = 602
triggerall = command = "a"
triggerall = command = "holddown"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = numhelper(700) > 0


; A Aire
[State -1, A Aire]
type = ChangeState
triggerall = !ailevel
value = 600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Down + B Aire 
[State -1, B Aire]
type = ChangeState
triggerall = !ailevel
value = 611
triggerall = command = "b"
triggerall = command = "holddown"
Triggerall = statetype = A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

; B Aire 
[State -1, B Aire]
type = ChangeState
triggerall = !ailevel
value = 610
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
; C Aire
[State -1, C Aire]
type = ChangeState
triggerall = !ailevel
value = 620
triggerall = command = "c"
Triggerall = statetype = A
trigger1 = ctrl
;--------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
triggerall = !ailevel
value = 80
trigger1 = command = "Super Jump"
trigger1 = statetype = S
trigger1 = ctrl

;====================================================AI=========================================
[State -1, AI A]
type = ChangeState
value = 200
triggerall = ailevel && roundstate = 2 && numenemy && alive ;&& !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -8),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 10 * fvar(7)),p2bodydist x) = [-5,53]
triggerall = P2Dist y + (fvar(8) * 10 + 0.5*(fvar(9) * 10 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-28,-39),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||stateno = 60||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger1 = random < ((150+35*(life<lifemax/2)+35*(life<lifemax/3)+64*(prevstateno = [600,620])+64*(!EnemyNear(var(59)),ctrl)+(roundno*2)+(matchno*1)+155*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger2 = enemynear(var(59)),time+11< helper(161616),var(8)
trigger2 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger3 = enemynear(var(59)),time+11< helper(161616),var(9)
trigger3 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger4 = enemynear(var(59)),time+11< helper(161616),var(10)
trigger4 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger5 = enemynear(var(59)),time+11< helper(161616),var(11)
trigger5 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger6 = enemynear(var(59)),time+11< helper(161616),var(12)
trigger6 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger7 = enemynear(var(59)),time+11< helper(161616),var(13)
trigger7 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger8 = enemynear(var(59)),time+11< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger9 = enemynear(var(59)),time+11< helper(161616),var(22)
trigger9 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger10 = enemynear(var(59)),time+11< helper(161616),var(23)
trigger10 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger11 = enemynear(var(59)),time+11< helper(161616),var(24)
trigger11 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger12 = enemynear(var(59)),time+11< helper(161616),var(25)
trigger12 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger13 = enemynear(var(59)),time+11< helper(161616),var(26)
trigger13 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger14 = enemynear(var(59)),time+11< helper(161616),var(27)
trigger14 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger15 = enemynear(var(59)),time+11< helper(161616),var(28)
trigger15 = random < ((520+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI Down-A]
type = ChangeState
value = 215
triggerall = ailevel && roundstate = 2 && numenemy && alive ;&& !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -5),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 7 * fvar(7)),p2bodydist x) = [-5,57]
triggerall = P2Dist y + (fvar(8) * 7 + 0.5*(fvar(9) * 7 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-40,-48),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||stateno = 60||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger1 = random < ((100+35*(life<lifemax/2)+35*(life<lifemax/3)+64*(prevstateno = [600,620])+64*(!EnemyNear(var(59)),ctrl)+(roundno*2)+(matchno*1)+140*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger2 = enemynear(var(59)),time+8< helper(161616),var(8)
trigger2 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger3 = enemynear(var(59)),time+8< helper(161616),var(9)
trigger3 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger4 = enemynear(var(59)),time+8< helper(161616),var(10)
trigger4 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger5 = enemynear(var(59)),time+8< helper(161616),var(11)
trigger5 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger6 = enemynear(var(59)),time+8< helper(161616),var(12)
trigger6 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger7 = enemynear(var(59)),time+8< helper(161616),var(13)
trigger7 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger8 = enemynear(var(59)),time+8< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger9 = enemynear(var(59)),time+8< helper(161616),var(22)
trigger9 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger10 = enemynear(var(59)),time+8< helper(161616),var(23)
trigger10 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger11 = enemynear(var(59)),time+8< helper(161616),var(24)
trigger11 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger12 = enemynear(var(59)),time+8< helper(161616),var(25)
trigger12 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger13 = enemynear(var(59)),time+8< helper(161616),var(26)
trigger13 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger14 = enemynear(var(59)),time+8< helper(161616),var(27)
trigger14 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger15 = enemynear(var(59)),time+8< helper(161616),var(28)
trigger15 = random < ((520+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI B]
type = ChangeState
value = 300
triggerall = ailevel && roundstate = 2 && numenemy && alive ;&& !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -6),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 8 * fvar(7)),p2bodydist x) = [-20,33]
triggerall = P2Dist y + (fvar(8) * 8 + 0.5*(fvar(9) * 8 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-27,-30),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||stateno = 60||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger1 = random < ((125+35*(life<lifemax/2)+250*(p2dist x < 0)+35*(life<lifemax/3)+64*(prevstateno = [600,620])+65*(!EnemyNear(var(59)),ctrl)+(roundno*2)+(matchno*1)+140*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger2 = enemynear(var(59)),time+9< helper(161616),var(8)
trigger2 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger3 = enemynear(var(59)),time+9< helper(161616),var(9)
trigger3 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger4 = enemynear(var(59)),time+9< helper(161616),var(10)
trigger4 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger5 = enemynear(var(59)),time+9< helper(161616),var(11)
trigger5 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger6 = enemynear(var(59)),time+9< helper(161616),var(12)
trigger6 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger7 = enemynear(var(59)),time+9< helper(161616),var(13)
trigger7 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger8 = enemynear(var(59)),time+9< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger9 = enemynear(var(59)),time+9< helper(161616),var(22)
trigger9 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger10 = enemynear(var(59)),time+9< helper(161616),var(23)
trigger10 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger11 = enemynear(var(59)),time+9< helper(161616),var(24)
trigger11 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger12 = enemynear(var(59)),time+9< helper(161616),var(25)
trigger12 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger13 = enemynear(var(59)),time+9< helper(161616),var(26)
trigger13 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger14 = enemynear(var(59)),time+9< helper(161616),var(27)
trigger14 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger15 = enemynear(var(59)),time+9< helper(161616),var(28)
trigger15 = random < ((520+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI Down-B]
Type = ChangeState
Value = 315
Triggerall = AILevel && RoundState = 2 && NumEnemy && AlivE ;&& !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -10),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 12 * fvar(7)),p2bodydist x) = [-5,76]
triggerall = P2Dist y + (fvar(8) * 12 + 0.5*(fvar(9) * 12 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-45,-71),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||enemynear(var(59)),statetype =A && enemynear(var(59)),vel x>=0.0||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger1 = random < ((50+5*(life<lifemax/2)+15*(life<lifemax/3)+64*(prevstateno = [600,620])+24*(!EnemyNear(var(59)),ctrl)+(roundno*2)+(matchno*1)+60*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger2 = enemynear(var(59)),time+13< helper(161616),var(8)
trigger2 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger3 = enemynear(var(59)),time+13< helper(161616),var(9)
trigger3 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger4 = enemynear(var(59)),time+13< helper(161616),var(10)
trigger4 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger5 = enemynear(var(59)),time+13< helper(161616),var(11)
trigger5 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger6 = enemynear(var(59)),time+13< helper(161616),var(12)
trigger6 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger7 = enemynear(var(59)),time+13< helper(161616),var(13)
trigger7 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger8 = enemynear(var(59)),time+13< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger9 = enemynear(var(59)),time+13< helper(161616),var(22)
trigger9 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger10 = enemynear(var(59)),time+13< helper(161616),var(23)
trigger10 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger11 = enemynear(var(59)),time+13< helper(161616),var(24)
trigger11 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger12 = enemynear(var(59)),time+13< helper(161616),var(25)
trigger12 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger13 = enemynear(var(59)),time+13< helper(161616),var(26)
trigger13 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger14 = enemynear(var(59)),time+13< helper(161616),var(27)
trigger14 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger15 = enemynear(var(59)),time+13< helper(161616),var(28)
trigger15 = random < ((521+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI C]
type = ChangeState
value = 400
triggerall = ailevel && roundstate = 2 && numenemy && alive ;&& !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -8),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 8 * fvar(7)),p2bodydist x) = [-5,50]
triggerall = P2Dist y + (fvar(8) * 8 + 0.5*(fvar(9) * 8 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-35,-50),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||stateno = 60||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger1 = random < ((150+35*(life<lifemax/2)+35*(life<lifemax/3)+64*(prevstateno = [600,620])+64*(!EnemyNear(var(59)),ctrl)+(roundno*2)+(matchno*1)+155*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger2 = enemynear(var(59)),time+9< helper(161616),var(8)
trigger2 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger3 = enemynear(var(59)),time+9< helper(161616),var(9)
trigger3 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger4 = enemynear(var(59)),time+9< helper(161616),var(10)
trigger4 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger5 = enemynear(var(59)),time+9< helper(161616),var(11)
trigger5 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger6 = enemynear(var(59)),time+9< helper(161616),var(12)
trigger6 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger7 = enemynear(var(59)),time+9< helper(161616),var(13)
trigger7 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger8 = enemynear(var(59)),time+9< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger9 = enemynear(var(59)),time+9< helper(161616),var(22)
trigger9 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger10 = enemynear(var(59)),time+9< helper(161616),var(23)
trigger10 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger11 = enemynear(var(59)),time+9< helper(161616),var(24)
trigger11 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger12 = enemynear(var(59)),time+9< helper(161616),var(25)
trigger12 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger13 = enemynear(var(59)),time+9< helper(161616),var(26)
trigger13 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger14 = enemynear(var(59)),time+9< helper(161616),var(27)
trigger14 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger15 = enemynear(var(59)),time+9< helper(161616),var(28)
trigger15 = random < ((520+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI Down-C (KI BURASTO?)]
type = ChangeState
value = 415
triggerall = ailevel && roundstate = 2 ;&& (EnemyNear(var(59)),stateno != [8453,8466])&& (EnemyNear(var(59)),stateno != [30591,30592])&& (EnemyNear(var(59)),stateno != 30391)&& (EnemyNear(var(59)),stateno != 1505)
triggerall = (statetype != A) && numenemy && alive && power >= 250
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -(7+floor((p2bodydist x / 6)))),(EnemyNear(var(59)),statetype != L))
triggerall = (ctrl || stateno = 501 || stateno = 21 || stateno = 60 && time > 2 && random < 200)
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 7 * fvar(7)),p2bodydist x) = [(30+99*(EnemyNear(var(59)), movetype != H|| EnemyNear(var(59)), ctrl || inguarddist)),300]
triggerall = P2Dist y + (fvar(8) * (7+floor((p2bodydist x / 6))) + 0.5*(fvar(9) * (7+floor((p2bodydist x / 6))) ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-40,-42),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||facing = enemynear(var(59)),facing)
trigger1 = random < ((8+40*(EnemyNear(var(59)),life < 100)+15*(!EnemyNear(var(59)),ctrl)+(roundno*5)+(matchno*4)+225*(p2bodydist x > 150&&enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger2 = enemynear(var(59)),time+(7+floor((p2bodydist x / 6)))+1 < helper(161616),var(8)
trigger2 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+(7+floor((p2bodydist x / 6)))+1 < helper(161616),var(9)
trigger3 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+(7+floor((p2bodydist x / 6)))+1 < helper(161616),var(10)
trigger4 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+(7+floor((p2bodydist x / 6)))+1 < helper(161616),var(11)
trigger5 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+(7+floor((p2bodydist x / 6)))+1 < helper(161616),var(12)
trigger6 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+(7+floor((p2bodydist x / 6)))+1 < helper(161616),var(13)
trigger7 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+(7+floor((p2bodydist x / 6)))+1 < helper(161616),var(14)
trigger8 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+(7+floor((p2bodydist x / 6)))+1 < helper(161616),var(22)
trigger9 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+(7+floor((p2bodydist x / 6)))+1 < helper(161616),var(23)
trigger10 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+(7+floor((p2bodydist x / 6)))+1 < helper(161616),var(24)
trigger11 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+(7+floor((p2bodydist x / 6)))+1 < helper(161616),var(25)
trigger12 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+(7+floor((p2bodydist x / 6)))+1 < helper(161616),var(26)
trigger13 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+(7+floor((p2bodydist x / 6)))+1 < helper(161616),var(27)
trigger14 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+(7+floor((p2bodydist x / 6)))+1 < helper(161616),var(28)
trigger15 = random < ((500+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = PlayerIdExist(helper(33333333),var(3)) && (ctrl || stateno = 501|| stateno = 21) && p2bodydist x > 90
trigger16 = PlayerID(helper(33333333),var(3)), pos y > -60
trigger16 = PlayerID(helper(33333333),var(3)), vel x != 0.0 && numhelper(20000) < 3
trigger16 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 1, 0), 0)
trigger16 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger16 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) >= 10
trigger16 = random < ((300+(random%15)+60*(life<=lifemax/2)+(roundno*4)+(matchno*6))*(AILevel ** 2 / 64.0))

[State -1, AI Air jump]
type = ChangeState
triggerall = var(15) = 0
triggerall = Ailevel && (stateno != [120,155])&& statetype = A && roundstate = 2 && numenemy && alive && (ctrl) && (pos y < -30)
triggerall = Random < ((100+200*(inguarddist)+89*(Backedgebodydist < 15 && pos y < -40)+(roundno*4)+(matchno*10))*(AIlevel ** 2 / 64.0)); && facing != enemynear(var(59)),facing
trigger1 = Enemynear(var(59)),ctrl = 0 && enemynear(var(59)), vel x > 5.0
trigger2 = Enemynear(var(59)),movetype = A && enemynear(var(59)),pos y > -30
trigger3 = Enemynear(var(59)),movetype != A && enemynear(var(59)),pos y < -70
trigger4 = Backedgebodydist < 15 && pos y < -40
value = 45

[State -1, AI A-Air]
type = changestate
value = 600
TriggerAll = !IsHelper && numhelper(999999) ;&& (EnemyNear(var(59)),stateno != [5842,5844]) && (EnemyNear(var(59)),stateno != [6215,6217])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1); && !EnemyNear(var(59)),ctrl
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = ailevel && roundstate = 2 && numenemy && (vel y > -7||enemynear(var(59)),statetype = A)
triggerall = statetype = A && (enemynear(var(59)),statetype !=L) && alive
triggerall = (enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && (stateno = 1000 && movehit && (time = [8+ailevel,17])||ctrl||(stateno = 65||stateno = 75) && time > 2)
triggerall = (P2Bodydist x - 9 *fvar(7)) = [-8,47]
triggerall = P2Dist y + (fvar(8) * 9 + 0.5*(fvar(9) * 9 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-22,-40),cond(enemynear(var(59)),statetype =C ||enemynear(var(59)),statetype =A && enemynear(var(59)),movetype =H|| enemynear(var(59)),movetype = I&& enemynear(var(59)),const(size.head.pos.y) > -30,27,37)]
trigger1 = random < ((290+150*(stateno = 1000 && movehit && (time = [8+ailevel,17]))+50*(sysvar(0)!=0||sysvar(0)>0)+(roundno*4)+(matchno*4)+120*(enemynear(var(59)),statetype = A)+165*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger1 = (!inguarddist ||facing = enemynear(var(59)),facing)
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno;&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger2 = enemynear(var(59)),time+9+1< helper(161616),var(8)
trigger2 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+9+1< helper(161616),var(9)
trigger3 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+9+1< helper(161616),var(10)
trigger4 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+9+1< helper(161616),var(11)
trigger5 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+9+1< helper(161616),var(12)
trigger6 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+9+1< helper(161616),var(13)
trigger7 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+9+1< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+9+1< helper(161616),var(22)
trigger9 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+9+1< helper(161616),var(23)
trigger10 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+9+1< helper(161616),var(24)
trigger11 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+9+1< helper(161616),var(25)
trigger12 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+9+1< helper(161616),var(26)
trigger13 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+9+1< helper(161616),var(27)
trigger14 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+9+1< helper(161616),var(28)
trigger15 = random < ((520+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI B-Air]
type = changestate
value = 610
TriggerAll = !IsHelper && numhelper(999999) ;&& (EnemyNear(var(59)),stateno != [5842,5844]) && (EnemyNear(var(59)),stateno != [6215,6217])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1); && !EnemyNear(var(59)),ctrl
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = ailevel && roundstate = 2 && numenemy && (vel y > -7||enemynear(var(59)),statetype = A)
triggerall = statetype = A && (enemynear(var(59)),statetype !=L) && alive
triggerall = (enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && (stateno = 1000 && movehit && (time = [8+ailevel,17])||ctrl||(stateno = 65||stateno = 75) && time > 2)
triggerall = (P2Bodydist x - 8 *fvar(7)) = [-6,51]
triggerall = P2Dist y + (fvar(8) * 8 + 0.5*(fvar(9) * 8 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-21,-25),cond(enemynear(var(59)),statetype =C ||enemynear(var(59)),statetype =A && enemynear(var(59)),movetype =H|| enemynear(var(59)),movetype = I&& enemynear(var(59)),const(size.head.pos.y) > -30,34,48)]
trigger1 = random < ((200+100*(stateno = 1000 && movehit && (time = [8+ailevel,17]))-150*(prevstateno = 40 || prevstateno = 315 || prevstateno = 45)+50*(sysvar(0)>0)+(roundno*4)+(matchno*4)+100*(enemynear(var(59)),statetype = A)+150*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger1 = (!inguarddist ||facing = enemynear(var(59)),facing)
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno;&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger2 = enemynear(var(59)),time+9< helper(161616),var(8)
trigger2 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+9< helper(161616),var(9)
trigger3 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+9< helper(161616),var(10)
trigger4 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+9< helper(161616),var(11)
trigger5 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+9< helper(161616),var(12)
trigger6 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+9< helper(161616),var(13)
trigger7 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+9< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+9< helper(161616),var(22)
trigger9 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+9< helper(161616),var(23)
trigger10 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+9< helper(161616),var(24)
trigger11 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+9< helper(161616),var(25)
trigger12 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+9< helper(161616),var(26)
trigger13 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+9< helper(161616),var(27)
trigger14 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+9< helper(161616),var(28)
trigger15 = random < ((520+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI C-Air]
type = changestate
value = 620
TriggerAll = !IsHelper && numhelper(999999) ;&& (EnemyNear(var(59)),stateno != [5842,5844]) && (EnemyNear(var(59)),stateno != [6215,6217])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1); && !EnemyNear(var(59)),ctrl
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = ailevel && roundstate = 2 && numenemy && (vel y > -7||enemynear(var(59)),statetype = A)
triggerall = statetype = A && (enemynear(var(59)),statetype !=L) && alive
triggerall = (enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && (ctrl||(stateno = 65||stateno = 75) && time > 2)
triggerall = (P2Bodydist x - 8 *fvar(7)) = [-9,54]
triggerall = P2Dist y + (fvar(8) * 8 + 0.5*(fvar(9) * 8 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-23,-57),cond(enemynear(var(59)),statetype =C ||enemynear(var(59)),statetype =A && enemynear(var(59)),movetype =H|| enemynear(var(59)),movetype = I&& enemynear(var(59)),const(size.head.pos.y) > -30,34,48)]
trigger1 = random < ((125-150*(prevstateno = 40 || prevstateno = 315  || prevstateno = 45)+50*(sysvar(0)>0)+(roundno*4)+(matchno*4)+100*(enemynear(var(59)),statetype = A)+150*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger1 = (!inguarddist ||facing = enemynear(var(59)),facing)
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno;&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger2 = enemynear(var(59)),time+9< helper(161616),var(8)
trigger2 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+9< helper(161616),var(9)
trigger3 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+9< helper(161616),var(10)
trigger4 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+9< helper(161616),var(11)
trigger5 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+9< helper(161616),var(12)
trigger6 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+9< helper(161616),var(13)
trigger7 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+9< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+9< helper(161616),var(22)
trigger9 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+9< helper(161616),var(23)
trigger10 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+9< helper(161616),var(24)
trigger11 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+9< helper(161616),var(25)
trigger12 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+9< helper(161616),var(26)
trigger13 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+9< helper(161616),var(27)
trigger14 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+9< helper(161616),var(28)
trigger15 = random < ((520+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI Down-B-Air]
type = changestate
value = 611
TriggerAll = !IsHelper && numhelper(999999) ;&& (EnemyNear(var(59)),stateno != [5842,5844]) && (EnemyNear(var(59)),stateno != [6215,6217])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1); && !EnemyNear(var(59)),ctrl
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = ailevel && roundstate = 2 && numenemy && (vel y > -7||enemynear(var(59)),statetype = A)
triggerall = statetype = A && (enemynear(var(59)),statetype !=L) && alive
triggerall = (enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && ((stateno != 611 && (stateno = [615,620]) && (movehit = [1,4]))||ctrl||(stateno = 65||stateno = 75) && time > 2)
triggerall = stateno = 620 && movehit||(P2Bodydist x - 8 *fvar(7)) = [-6,51]
triggerall = stateno = 620 && movehit||P2Dist y + (fvar(8) * 8 + 0.5*(fvar(9) * 8 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-31,-60),cond(enemynear(var(59)),statetype =C ||enemynear(var(59)),statetype =A && enemynear(var(59)),movetype =H|| enemynear(var(59)),movetype = I&& enemynear(var(59)),const(size.head.pos.y) > -30,28,39)]
trigger1 = random < ((50-150*(prevstateno = 40 || prevstateno = 315  || prevstateno = 45)+359*(stateno = 620 && movehit&& (var(15) = 0||random <100))+55*(sysvar(0)=0)+(roundno*4)+(matchno*4)+50*(enemynear(var(59)),statetype = A)+50*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger1 = (!inguarddist ||facing = enemynear(var(59)),facing)
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno;&& (ctrl || stateno = 21 || stateno = 501  || stateno = 60 && time >2)
trigger2 = enemynear(var(59)),time+9< helper(161616),var(8)
trigger2 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+9< helper(161616),var(9)
trigger3 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+9< helper(161616),var(10)
trigger4 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+9< helper(161616),var(11)
trigger5 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+9< helper(161616),var(12)
trigger6 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+9< helper(161616),var(13)
trigger7 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+9< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+9< helper(161616),var(22)
trigger9 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+9< helper(161616),var(23)
trigger10 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+9< helper(161616),var(24)
trigger11 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+9< helper(161616),var(25)
trigger12 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+9< helper(161616),var(26)
trigger13 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+9< helper(161616),var(27)
trigger14 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+9< helper(161616),var(28)
trigger15 = random < ((520+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI Down-A Air]
type = ChangeState
TriggerAll = !IsHelper && numhelper(999999) ;&& (EnemyNear(var(59)),stateno != [5842,5844]) && (EnemyNear(var(59)),stateno != [6215,6217])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1); && !EnemyNear(var(59)),ctrl
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = ailevel && roundstate = 2 && numenemy && (vel y > -7||enemynear(var(59)),statetype = A)
triggerall = statetype = A && alive
triggerall = (enemynear(var(59)),stateno!=[120,155])&&(enemynear(var(59)),stateno != [5200,5210]) && (((stateno = [615,620]) && (movehit = [1,4])) || ctrl||(stateno = 65||stateno = 75) && time > 2)
triggerall = stateno = 620 && movehit && var(15)!= 0||(p2dist y < 140&&p2bodydist x = [0,125])&&(p2bodydist x/p2bodydist y = [0.29,2.0])
trigger1 = random < ((150+533*(stateno = 620 && movehit && var(15)!= 0)+(roundno*5)+(matchno*4)+99*(enemynear(var(59)),statetype = A)+199*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger1 = (!inguarddist ||facing = enemynear(var(59)),facing)
value = 602

[State -1, AI Run Air]
type = ChangeState
triggerall = ailevel && !var(5) && (stateno != [60,70]) && roundstate = 2 && numenemy && alive && (ctrl) && frontedgebodydist > 70 && statetype = A && (enemynear(var(59)), backedgebodydist > 20||enemynear(var(59)),statetype = A) && stateno != [100,105]
trigger1 = ((p2bodydist x = [70,130+5*(sysvar(0)=1)]) && abs(p2dist y) <80||(!enemynear(var(59)),ctrl && enemynear(var(59)),statetype !=A && (p2bodydist x = [77,105]) && p2dist y = [65,90])) && (!inguarddist && enemynear(var(59)),movetype != A || p2dist y > 64) && enemynear(var(59)),statetype != L && facing != enemynear(var(59)), facing
trigger1 = random < ((99+190*(!enemynear(var(59)),ctrl && enemynear(var(59)),statetype !=A && (p2bodydist x = [77,105]) && p2dist y = [65,90])+(roundno*4)+(matchno*2)+195*((enemynear(var(59)), statetype = A && (p2dist y = [-90,50]) && enemynear(var(59)),movetype = H)))*(AIlevel ** 2 / 64.0))
value = 65

[State -1, AI Dark Hold 2]
type = ChangeState
value = 4500
triggerall = var(2) = 1
Triggerall = AILevel && RoundState = 2 && NumEnemy && AlivE && !EnemyNear(var(59)),ctrl && power >= 3000
TriggerAll = !IsHelper && var(40) < 22 && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -5),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 6 * fvar(7)),p2bodydist x) = [-5,46]
triggerall = P2Dist y + (fvar(8) * 6 + 0.5*(fvar(9) * 6 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-82,-87),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||enemynear(var(59)),statetype =A||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21 || stateno = 501)
trigger1 = Random < ((20+15*(life<lifemax/2)+25*(life<lifemax/3)+45*(prevstateno = [600,620])+60*(!EnemyNear(var(59)),ctrl && (enemynear(var(59)),animtime = [-12,-6]))+(roundno*3)+(matchno*2)+120*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger2 = enemynear(var(59)),time+6+1< helper(161616),var(8)
trigger2 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger3 = enemynear(var(59)),time+6+1< helper(161616),var(9)
trigger3 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger4 = enemynear(var(59)),time+6+1< helper(161616),var(10)
trigger4 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger5 = enemynear(var(59)),time+6+1< helper(161616),var(11)
trigger5 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger6 = enemynear(var(59)),time+6+1< helper(161616),var(12)
trigger6 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger7 = enemynear(var(59)),time+6+1< helper(161616),var(13)
trigger7 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger8 = enemynear(var(59)),time+6+1< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger9 = enemynear(var(59)),time+6+1< helper(161616),var(22)
trigger9 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger10 = enemynear(var(59)),time+6+1< helper(161616),var(23)
trigger10 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger11 = enemynear(var(59)),time+6+1< helper(161616),var(24)
trigger11 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger12 = enemynear(var(59)),time+6+1< helper(161616),var(25)
trigger12 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger13 = enemynear(var(59)),time+6+1< helper(161616),var(26)
trigger13 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger14 = enemynear(var(59)),time+6+1< helper(161616),var(27)
trigger14 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger15 = enemynear(var(59)),time+6+1< helper(161616),var(28)
trigger15 = Random < ((521+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = (stateno = [200,415]) && !inguarddist&& (var(40) = [(20-ailevel),22]) && (movehit = [1,4])
trigger16 = Random < ((410+(roundno*6)+(matchno*5)+50*(ailevel > 6)+32*(life<lifemax/2)+50*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI Dark Hold]
type = ChangeState
value = 4000
Triggerall = AILevel && RoundState = 2 && NumEnemy && AlivE && !EnemyNear(var(59)),ctrl && power >= 3000
TriggerAll = !IsHelper && var(40) < 22 && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -20),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 21 * fvar(7)),p2bodydist x) = [-5,158]
triggerall = P2Dist y + (fvar(8) * 21 + 0.5*(fvar(9) * 21 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-52,-69),cond(enemynear(var(59)),StateType = A,-15,0)]
trigger1 = (!inguarddist||enemynear(var(59)),statetype =A||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21 || stateno = 501)
trigger1 = Random < ((25+10*(life<lifemax/2)+20*(life<lifemax/3)+40*(prevstateno = [600,620])+100*(!EnemyNear(var(59)),ctrl && (enemynear(var(59)),animtime = [-30,-18]))+(roundno*3)+(matchno*2)+229*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger2 = enemynear(var(59)),time+21+1< helper(161616),var(8)
trigger2 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger3 = enemynear(var(59)),time+21+1< helper(161616),var(9)
trigger3 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger4 = enemynear(var(59)),time+21+1< helper(161616),var(10)
trigger4 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger5 = enemynear(var(59)),time+21+1< helper(161616),var(11)
trigger5 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger6 = enemynear(var(59)),time+21+1< helper(161616),var(12)
trigger6 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger7 = enemynear(var(59)),time+21+1< helper(161616),var(13)
trigger7 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger8 = enemynear(var(59)),time+21+1< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger9 = enemynear(var(59)),time+21+1< helper(161616),var(22)
trigger9 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger10 = enemynear(var(59)),time+21+1< helper(161616),var(23)
trigger10 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger11 = enemynear(var(59)),time+21+1< helper(161616),var(24)
trigger11 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger12 = enemynear(var(59)),time+21+1< helper(161616),var(25)
trigger12 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger13 = enemynear(var(59)),time+21+1< helper(161616),var(26)
trigger13 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger14 = enemynear(var(59)),time+21+1< helper(161616),var(27)
trigger14 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger15 = enemynear(var(59)),time+21+1< helper(161616),var(28)
trigger15 = Random < ((521+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = (stateno = [200,415]) && !inguarddist&& (var(40) = [(20-ailevel),22]) && (movehit = [1,4])
trigger16 = Random < ((450+(roundno*6)+(matchno*5)+50*(ailevel > 6)+32*(life<lifemax/2)+50*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI Pillar]
type = ChangeState
Triggerall = AILevel && frontedgebodydist > 10 && RoundState = 2 && NumEnemy && AlivE && !EnemyNear(var(59)),ctrl && power >= 2000
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -5),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 9 * fvar(7)),p2bodydist x) = [-3,90]
triggerall = P2Dist y + (fvar(8) * 9 + 0.5*(fvar(9) * 9 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-82,-87),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||enemynear(var(59)),statetype =A||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21 || stateno = 501)
trigger1 = Random < ((10+12*(life<lifemax/2)+20*(life<lifemax/3)+20*(prevstateno = [600,620])+30*(!EnemyNear(var(59)),ctrl && (enemynear(var(59)),animtime = [-17,-9]))+(roundno*3)+(matchno*2)+90*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger2 = enemynear(var(59)),time+9+1< helper(161616),var(8)
trigger2 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger3 = enemynear(var(59)),time+9+1< helper(161616),var(9)
trigger3 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger4 = enemynear(var(59)),time+9+1< helper(161616),var(10)
trigger4 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger5 = enemynear(var(59)),time+9+1< helper(161616),var(11)
trigger5 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger6 = enemynear(var(59)),time+9+1< helper(161616),var(12)
trigger6 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger7 = enemynear(var(59)),time+9+1< helper(161616),var(13)
trigger7 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger8 = enemynear(var(59)),time+9+1< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger9 = enemynear(var(59)),time+9+1< helper(161616),var(22)
trigger9 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger10 = enemynear(var(59)),time+9+1< helper(161616),var(23)
trigger10 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger11 = enemynear(var(59)),time+9+1< helper(161616),var(24)
trigger11 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger12 = enemynear(var(59)),time+9+1< helper(161616),var(25)
trigger12 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger13 = enemynear(var(59)),time+9+1< helper(161616),var(26)
trigger13 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger14 = enemynear(var(59)),time+9+1< helper(161616),var(27)
trigger14 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger15 = enemynear(var(59)),time+9+1< helper(161616),var(28)
trigger15 = Random < ((521+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = (stateno = [200,415]) && !inguarddist&& (var(40) = [(20-ailevel),22]) && (movehit = [1,4])
trigger16 = Random < ((425+(roundno*6)+(matchno*5)+50*(ailevel > 6)+32*(life<lifemax/2)+50*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = 3000

[State -1, AI Combo Ground Smash]
type = ChangeState
triggerall = power >= 1500
Triggerall = AILevel && RoundState = 2 && NumEnemy && AlivE && !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && var(40) < 21 && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -27),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 27 * fvar(7)),p2bodydist x) = [(70+19*(EnemyNear(var(59)), movetype != H|| EnemyNear(var(59)), ctrl || inguarddist)),90]
triggerall = P2Dist y + (fvar(8) * 27 + 0.5*(fvar(9) * 27 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-35,-42),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||enemynear(var(59)),statetype =A||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21 || stateno = 501)
trigger1 = Random < ((10+50*(enemynear(var(59)),backedgebodydist< 25)+6*(life<lifemax/2)+8*(life<lifemax/3)+5*(prevstateno = [600,620])+76*(!EnemyNear(var(59)),ctrl && EnemyNear(var(59)),backedgebodydist < 30 && (enemynear(var(59)),animtime = [-35,-25]))+(roundno*3)+(matchno*2)+199*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = (stateno = [200,415]) && !inguarddist&& (var(40) = [(20-ailevel),22]) && (movehit = [1,4])
trigger2 = Random < ((320+(roundno*6)+(matchno*5)+50*(ailevel > 6)+32*(life<lifemax/2)+50*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = 1500

[State -1, AI Electrify!]
type = ChangeState
Triggerall = AILevel && RoundState = 2 && !var(35) && NumEnemy && AlivE && !EnemyNear(var(59)),ctrl && power >= 1000
TriggerAll = !IsHelper && var(40) < 22 && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -16),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 17 * fvar(7)),p2bodydist x) = [(-5+25*(enemynear(var(59)),statetype=A)),105]
triggerall = P2Dist y + (fvar(8) * 17 + 0.5*(fvar(9) * 17 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-31,-34),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||enemynear(var(59)),statetype =A||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21 || stateno = 501)
trigger1 = Random < ((8+5*(life<lifemax/2)+5*(life<lifemax/3)+25*(prevstateno = [600,620])+60*(!EnemyNear(var(59)),ctrl && (enemynear(var(59)),animtime = [-20,-15]))+(roundno*3)+(matchno*2)+100*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger2 = enemynear(var(59)),time+17+1< helper(161616),var(8)
trigger2 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger3 = enemynear(var(59)),time+17+1< helper(161616),var(9)
trigger3 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger4 = enemynear(var(59)),time+17+1< helper(161616),var(10)
trigger4 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger5 = enemynear(var(59)),time+17+1< helper(161616),var(11)
trigger5 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger6 = enemynear(var(59)),time+17+1< helper(161616),var(12)
trigger6 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger7 = enemynear(var(59)),time+17+1< helper(161616),var(13)
trigger7 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger8 = enemynear(var(59)),time+17+1< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger9 = enemynear(var(59)),time+17+1< helper(161616),var(22)
trigger9 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger10 = enemynear(var(59)),time+17+1< helper(161616),var(23)
trigger10 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger11 = enemynear(var(59)),time+17+1< helper(161616),var(24)
trigger11 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger12 = enemynear(var(59)),time+17+1< helper(161616),var(25)
trigger12 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger13 = enemynear(var(59)),time+17+1< helper(161616),var(26)
trigger13 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger14 = enemynear(var(59)),time+17+1< helper(161616),var(27)
trigger14 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger15 = enemynear(var(59)),time+17+1< helper(161616),var(28)
trigger15 = Random < ((521+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = (stateno = [200,415]) && !inguarddist&& (var(40) = [(20-ailevel),22]) && (movehit = [1,4])
trigger16 = Random < ((300+(roundno*6)+(matchno*5)+50*(ailevel > 6)+32*(life<lifemax/2)+50*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = 1100

[State -1, AI A Bomb]
type = ChangeState
Triggerall = AILevel && !var(36) && !numhelper(1350) && RoundState = 2 && NumEnemy && AlivE && !EnemyNear(var(59)),ctrl && power >= 1000
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -(5+floor((p2bodydist x / 3)))),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - (10+floor((p2bodydist x / 3))) * fvar(7)),p2bodydist x) = [-5,68]
triggerall = P2Dist y + (fvar(8) * (10+floor((p2bodydist x / 3))) + 0.5*(fvar(9) * (10+floor((p2bodydist x / 3))) ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-39,-42),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||enemynear(var(59)),statetype =A||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21 || stateno = 501)
trigger1 = Random < ((30+6*(life<lifemax/2)+8*(life<lifemax/3)+4*(prevstateno = [600,620])+40*(!EnemyNear(var(59)),ctrl && (enemynear(var(59)),animtime = [-20,-10]))+(roundno*2)+(matchno*1)+164*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger2 = enemynear(var(59)),time+(10+floor((p2bodydist x / 3)))+1< helper(161616),var(8)
trigger2 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger3 = enemynear(var(59)),time+(10+floor((p2bodydist x / 3)))+1< helper(161616),var(9)
trigger3 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger4 = enemynear(var(59)),time+(10+floor((p2bodydist x / 3)))+1< helper(161616),var(10)
trigger4 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger5 = enemynear(var(59)),time+(10+floor((p2bodydist x / 3)))+1< helper(161616),var(11)
trigger5 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger6 = enemynear(var(59)),time+(10+floor((p2bodydist x / 3)))+1< helper(161616),var(12)
trigger6 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger7 = enemynear(var(59)),time+(10+floor((p2bodydist x / 3)))+1< helper(161616),var(13)
trigger7 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger8 = enemynear(var(59)),time+(10+floor((p2bodydist x / 3)))+1< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger9 = enemynear(var(59)),time+(10+floor((p2bodydist x / 3)))+1< helper(161616),var(22)
trigger9 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger10 = enemynear(var(59)),time+(10+floor((p2bodydist x / 3)))+1< helper(161616),var(23)
trigger10 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger11 = enemynear(var(59)),time+(10+floor((p2bodydist x / 3)))+1< helper(161616),var(24)
trigger11 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger12 = enemynear(var(59)),time+(10+floor((p2bodydist x / 3)))+1< helper(161616),var(25)
trigger12 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger13 = enemynear(var(59)),time+(10+floor((p2bodydist x / 3)))+1< helper(161616),var(26)
trigger13 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger14 = enemynear(var(59)),time+(10+floor((p2bodydist x / 3)))+1< helper(161616),var(27)
trigger14 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger15 = enemynear(var(59)),time+(10+floor((p2bodydist x / 3)))+1< helper(161616),var(28)
trigger15 = Random < ((525+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = (stateno = [200,415]) && !inguarddist&& (var(40) = [(20-ailevel),22]) && (movehit = [1,4])
trigger16 = Random < ((355+(roundno*6)+(matchno*5)+50*(ailevel > 6)+32*(life<lifemax/2)+50*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = 1300

[State -1, AI Combo-Wombo]
type = ChangeState
Triggerall = AILevel && RoundState = 2 && NumEnemy && AlivE && !EnemyNear(var(59)),ctrl && power >= 500
TriggerAll = !IsHelper && var(40) < 20 && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -21),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 22 * fvar(7)),p2bodydist x) = [71,115]
triggerall = P2Dist y + (fvar(8) * 22 + 0.5*(fvar(9) * 22 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-29,-34),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||enemynear(var(59)),statetype =A||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21 || stateno = 501)
trigger1 = Random < ((25+9*(life<lifemax/2)+9*(life<lifemax/3)+29*(prevstateno = [600,620])+65*(!EnemyNear(var(59)),ctrl && (enemynear(var(59)),animtime = [-20,-15]))+(roundno*3)+(matchno*2)+139*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger2 = enemynear(var(59)),time+22+1< helper(161616),var(8)
trigger2 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger3 = enemynear(var(59)),time+22+1< helper(161616),var(9)
trigger3 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger4 = enemynear(var(59)),time+22+1< helper(161616),var(10)
trigger4 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger5 = enemynear(var(59)),time+22+1< helper(161616),var(11)
trigger5 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger6 = enemynear(var(59)),time+22+1< helper(161616),var(12)
trigger6 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger7 = enemynear(var(59)),time+22+1< helper(161616),var(13)
trigger7 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger8 = enemynear(var(59)),time+22+1< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger9 = enemynear(var(59)),time+22+1< helper(161616),var(22)
trigger9 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger10 = enemynear(var(59)),time+22+1< helper(161616),var(23)
trigger10 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger11 = enemynear(var(59)),time+22+1< helper(161616),var(24)
trigger11 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger12 = enemynear(var(59)),time+22+1< helper(161616),var(25)
trigger12 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger13 = enemynear(var(59)),time+22+1< helper(161616),var(26)
trigger13 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger14 = enemynear(var(59)),time+22+1< helper(161616),var(27)
trigger14 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger15 = enemynear(var(59)),time+22+1< helper(161616),var(28)
trigger15 = Random < ((521+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = (stateno = [200,415]) && !inguarddist&& (var(40) = [(19-ailevel),22]) && (movehit = [1,4])
trigger16 = Random < ((305+(roundno*6)+(matchno*5)+50*(ailevel > 6)+32*(life<lifemax/2)+50*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = 1200

[State -1, AI Fire Sword]
type = ChangeState
Triggerall = AILevel && RoundState = 2 && NumEnemy && AlivE && !EnemyNear(var(59)),ctrl && power >= 500
TriggerAll = !IsHelper && var(40) < 22 && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -7),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 8 * fvar(7)),p2bodydist x) = [-5,46]
triggerall = P2Dist y + (fvar(8) * 8 + 0.5*(fvar(9) * 8 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-50,-70),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||enemynear(var(59)),statetype =A||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21 || stateno = 501)
trigger1 = Random < ((35+15*(life<lifemax/2)+25*(life<lifemax/3)+50*(prevstateno = [600,620])+99*(!EnemyNear(var(59)),ctrl && (enemynear(var(59)),animtime = [-12,-8]))+(roundno*3)+(matchno*2)+100*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger2 = enemynear(var(59)),time+8+1< helper(161616),var(8)
trigger2 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger3 = enemynear(var(59)),time+8+1< helper(161616),var(9)
trigger3 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger4 = enemynear(var(59)),time+8+1< helper(161616),var(10)
trigger4 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger5 = enemynear(var(59)),time+8+1< helper(161616),var(11)
trigger5 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger6 = enemynear(var(59)),time+8+1< helper(161616),var(12)
trigger6 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger7 = enemynear(var(59)),time+8+1< helper(161616),var(13)
trigger7 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger8 = enemynear(var(59)),time+8+1< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger9 = enemynear(var(59)),time+8+1< helper(161616),var(22)
trigger9 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger10 = enemynear(var(59)),time+8+1< helper(161616),var(23)
trigger10 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger11 = enemynear(var(59)),time+8+1< helper(161616),var(24)
trigger11 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger12 = enemynear(var(59)),time+8+1< helper(161616),var(25)
trigger12 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger13 = enemynear(var(59)),time+8+1< helper(161616),var(26)
trigger13 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger14 = enemynear(var(59)),time+8+1< helper(161616),var(27)
trigger14 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger15 = enemynear(var(59)),time+8+1< helper(161616),var(28)
trigger15 = Random < ((521+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = (stateno = [200,415]) && !inguarddist&& (var(40) = [(20-ailevel),22]) && (movehit = [1,4])
trigger16 = Random < ((352+(roundno*6)+(matchno*5)+50*(ailevel > 6)+32*(life<lifemax/2)+50*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = 1000

[State -1, AI Run back]
type = ChangeState
triggerall = !var(5)
triggerall = ailevel && (stateno != [100,105]) && (stateno != [60,75]) && roundstate = 2 && numenemy && alive&& statetype != A && (ctrl || stateno = 501 || StateNo = 21) && !(p2bodydist x < 200 && statetype != A && enemynear(var(59)),movetype = A && (enemynear(var(59)), pos y < -50))
trigger1 = enemynear(var(59)),movetype = A && backedgebodydist > 55 && (enemynear(var(59)), statetype != A && statetype != A) && p2bodydist x = [10,100]
trigger1 = random < ((59+(roundno*4)+(matchno*2)+299*(enemynear(var(59)),hitdefattr = SCA,AT))*(AILevel ** 2 / 64.0))
trigger2 = (enemynear(var(59)),statetype = L) && p2bodydist x < 100 && backedgebodydist > 100
trigger2 = random < ((50)*(AILevel ** 2 / 64.0)) && power < 1000 && enemynear(var(59)),stateno < 5120
trigger3 = helper(161616),var(1) = enemynear(var(59)),stateno
trigger3 = enemynear(var(59)),time+1 < helper(161616),var(8)
trigger3 = random < ((508+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(2) = enemynear(var(59)),stateno
trigger4 = enemynear(var(59)),time+1 < helper(161616),var(9)
trigger4 = random < ((509+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(3) = enemynear(var(59)),stateno
trigger5 = enemynear(var(59)),time+1 < helper(161616),var(10)
trigger5 = random < ((516+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(4) = enemynear(var(59)),stateno
trigger6 = enemynear(var(59)),time+1 < helper(161616),var(11)
trigger6 = random < ((505+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(5) = enemynear(var(59)),stateno
trigger7 = enemynear(var(59)),time+1 < helper(161616),var(12)
trigger7 = random < ((510+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(6) = enemynear(var(59)),stateno
trigger8 = enemynear(var(59)),time+1 < helper(161616),var(13)
trigger8 = random < ((520+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(7) = enemynear(var(59)),stateno
trigger9 = enemynear(var(59)),time+1 < helper(161616),var(14)
trigger9 = random < ((506+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(15) = enemynear(var(59)),stateno
trigger10 = enemynear(var(59)),time+1 < helper(161616),var(22)
trigger10 = random < ((530+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(16) = enemynear(var(59)),stateno
trigger11 = enemynear(var(59)),time+1 < helper(161616),var(23)
trigger11 = random < ((520+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(17) = enemynear(var(59)),stateno
trigger12 = enemynear(var(59)),time+1 < helper(161616),var(24)
trigger12 = random < ((508+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(18) = enemynear(var(59)),stateno
trigger13 = enemynear(var(59)),time+1 < helper(161616),var(25)
trigger13 = random < ((505+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(19) = enemynear(var(59)),stateno
trigger14 = enemynear(var(59)),time+1 < helper(161616),var(26)
trigger14 = random < ((520+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(20) = enemynear(var(59)),stateno
trigger15 = enemynear(var(59)),time+1 < helper(161616),var(27)
trigger15 = random < ((510+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = helper(161616),var(21) = enemynear(var(59)),stateno
trigger16 = enemynear(var(59)),time+1 < helper(161616),var(28)
trigger16 = random < ((512+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger17 = PlayerIdExist(helper(33333333),var(3)) && (ctrl || stateno = 501|| stateno = 21);'&& p2bodydist x > 90
trigger17 = PlayerID(helper(33333333),var(3)), pos y > -60
trigger17 = PlayerID(helper(33333333),var(3)), vel x > 7.5
trigger17 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 2, 0), 0)
trigger17 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger17 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) = [0,3]
trigger17 = random < ((555+(random%200)+89*(backedgebodydist < 20)+65*(life<=lifemax/2)+100*(ailevel>6)+(roundno*5)+(matchno*5))*(AILevel ** 2 / 64.0))
value = 70

[State -1, AI Getsuga Transform]
type = ChangeState
value = 1600
triggerall = var(2) = 1
Triggerall = AILevel && RoundState = 2 && NumEnemy && AlivE && !EnemyNear(var(59)),ctrl && !numhelper(1625) && power >= 500
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -(7+floor((p2bodydist x / 12)))),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - (7+floor((p2bodydist x / 12))) * fvar(7)),p2bodydist x) = [(40+50*(EnemyNear(var(59)), movetype != H|| EnemyNear(var(59)), ctrl || inguarddist)),300]
triggerall = P2Dist y + (fvar(8) * (7+floor((p2bodydist x / 12))) + 0.5*(fvar(9) * (7+floor((p2bodydist x / 12))) ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-50,-57),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||enemynear(var(59)),statetype =A||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21 || stateno = 501)
trigger1 = Random < ((1+35*(enemynear(var(59)),life<enemynear(var(59)),lifemax/4)+3*(life<lifemax/2)+5*(life<lifemax/3)+3*(prevstateno = [600,620])+5*(!EnemyNear(var(59)),ctrl && (enemynear(var(59)),animtime = [-18,-10]))+(roundno*2)+(matchno*1)+99*(p2bodydist x > 124&&enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger2 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(8)
trigger2 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger3 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(9)
trigger3 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger4 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(10)
trigger4 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger5 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(11)
trigger5 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger6 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(12)
trigger6 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger7 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(13)
trigger7 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger8 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger9 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(22)
trigger9 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger10 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(23)
trigger10 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger11 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(24)
trigger11 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger12 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(25)
trigger12 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger13 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(26)
trigger13 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger14 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(27)
trigger14 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger15 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(28)
trigger15 = Random < ((525+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = PlayerIdExist(helper(33333333),var(3)) && (ctrl || stateno = 501|| stateno = 21) && p2bodydist x >= 40
trigger16 = PlayerID(helper(33333333),var(3)), pos y > -60
trigger16 = PlayerID(helper(33333333),var(3)), vel x != 0.0
trigger16 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 3, 0), 0)
trigger16 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger16 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) >= 8
trigger16 = random < ((325+(random%119)+75*(life<=lifemax/2)+(roundno*4)+(matchno*6))*(AILevel ** 2 / 64.0))
trigger17 = (stateno = [200,415]) && !inguarddist&& (var(40) = [(20-ailevel),22]) && (movehit = [1,4])
trigger17 = Random < ((330+(roundno*6)+(matchno*5)+50*(ailevel > 6)+32*(life<lifemax/2)+50*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI Getsuga]
type = ChangeState
Triggerall = AILevel && !var(2) && RoundState = 2 && NumEnemy && AlivE && !EnemyNear(var(59)),ctrl && !numhelper(1425) && power >= 500
TriggerAll = !IsHelper && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -(7+floor((p2bodydist x / 12)))),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - (7+floor((p2bodydist x / 12))) * fvar(7)),p2bodydist x) = [(40+50*(EnemyNear(var(59)), movetype != H|| EnemyNear(var(59)), ctrl || inguarddist)),300]
triggerall = P2Dist y + (fvar(8) * (7+floor((p2bodydist x / 12))) + 0.5*(fvar(9) * (7+floor((p2bodydist x / 12))) ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-50,-57),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||enemynear(var(59)),statetype =A||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21 || stateno = 501)
trigger1 = Random < ((1+35*(enemynear(var(59)),life<enemynear(var(59)),lifemax/4)+3*(life<lifemax/2)+5*(life<lifemax/3)+3*(prevstateno = [600,620])+5*(!EnemyNear(var(59)),ctrl && (enemynear(var(59)),animtime = [-18,-10]))+(roundno*2)+(matchno*1)+99*(p2bodydist x > 124&&enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger2 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(8)
trigger2 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger3 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(9)
trigger3 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger4 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(10)
trigger4 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger5 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(11)
trigger5 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger6 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(12)
trigger6 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger7 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(13)
trigger7 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger8 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger9 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(22)
trigger9 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger10 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(23)
trigger10 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger11 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(24)
trigger11 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger12 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(25)
trigger12 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger13 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(26)
trigger13 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger14 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(27)
trigger14 = Random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger15 = enemynear(var(59)),time+(7+floor((p2bodydist x / 12)))+1< helper(161616),var(28)
trigger15 = Random < ((525+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = PlayerIdExist(helper(33333333),var(3)) && (ctrl || stateno = 501|| stateno = 21) && p2bodydist x >= 40
trigger16 = PlayerID(helper(33333333),var(3)), pos y > -60
trigger16 = PlayerID(helper(33333333),var(3)), vel x != 0.0
trigger16 = cond(numhelper(33333333),helper(33333333), cond(1, var(22) := 3, 0), 0)
trigger16 = cond(helper(33333333),numexplod((helper(33333333),var(22)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(22)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger16 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) >= 8
trigger16 = random < ((325+(random%99)+75*(life<=lifemax/2)+(roundno*4)+(matchno*6))*(AILevel ** 2 / 64.0))
trigger17 = (stateno = [200,415]) && !inguarddist&& (var(40) = [(20-ailevel),22]) && (movehit = [1,4])
trigger17 = Random < ((320+(roundno*6)+(matchno*5)+50*(ailevel > 6)+32*(life<lifemax/2)+50*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
value = 1400

[State -1, AI Guard]
type = ChangeState
triggerall = !(enemynear(var(59)),hitdefattr = SCA,AT,ST,NT) && inguarddist
triggerall = ailevel && roundstate = 2 && numenemy && alive
triggerall = (ctrl || StateNo = 21|| stateno = 501 || (Anim = 5120 && AnimTime >= -1)) && (stateno != [120, 155])
trigger1 = random<((cond(((enemynear(var(59)),stateno = [200,999]) && enemynear(var(59)),movetype = A), 500, cond((enemynear(var(59)),stateno=[1000,3000]), 780, 900))+(roundno*4)+(matchno*2)+62*(life<lifemax<2)+50*(life<lifemax/3)+(random%100)+64*(life<lifemax/4)-250*(ailevel < 5)+50*(ailevel>6)+666*(prevstateno = [5120,5299])) * (AIlevel ** 2 / 64.0))
trigger1 = !(p2bodydist x < 200 && statetype != A && enemynear(var(59)),movetype = A && (enemynear(var(59)), pos y < -50))
value = 120

[State -1, AI Goraundo Smashu]
type = ChangeState
value = 850
triggerall = frontedgebodydist <= 26 && power >= 500
triggerall = ailevel && roundstate = 2 && numenemy && alive ;&& !EnemyNear(var(59)),ctrl
TriggerAll = !IsHelper && var(40) < 22 && numhelper(999999);&& (EnemyNear(var(59)),stateno != [8250,8269]) && (EnemyNear(var(59)),stateno != [1015,1018])
Triggerall = cond(helper(999999),var(0) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(0),1)
Triggerall = cond(helper(999999),var(1) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(1),1)
Triggerall = cond(helper(999999),var(2) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(2),1)
Triggerall = cond(helper(999999),var(3) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(3),1)
Triggerall = cond(helper(999999),var(4) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(4),1)
Triggerall = cond(helper(999999),var(5) !=0,EnemyNear(var(59)),StateNo != helper(999999),var(5),1)
triggerall = statetype != A
triggerall = (EnemyNear(var(59)),stateno!=[120,155])&&(EnemyNear(var(59)),stateno != [5200,5210])&& cond((EnemyNear(var(59)),stateno = 5120),(EnemyNear(var(59)),animtime > -11),EnemyNear(var(59)),statetype != L)
triggerall = cond(enemynear(var(59)),ctrl=0,(P2Bodydist x - 12 * fvar(7)),p2bodydist x) = [-40,42]
triggerall = P2Dist y + (fvar(8) * 12 + 0.5*(fvar(9) * 12 ** 2)) = [cond(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A,-49,-63),cond(enemynear(var(59)),StateType = C,0,0)]
trigger1 = (!inguarddist||facing = enemynear(var(59)),facing) && (ctrl || stateno = 21 || stateno = 501)
trigger1 = random < ((200+15*(life<lifemax/2)+15*(life<lifemax/3)+34*(prevstateno = [600,620])+34*(!EnemyNear(var(59)),ctrl)+(roundno*2)+(matchno*1)+100*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A&&(EnemyNear(var(59)),stateno!=[120,155])))*(AIlevel ** 2 / 64.0))
trigger2 = helper(161616),var(1) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501 )
trigger2 = enemynear(var(59)),time+12< helper(161616),var(8)
trigger2 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger3 = helper(161616),var(2) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501 )
trigger3 = enemynear(var(59)),time+12< helper(161616),var(9)
trigger3 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger4 = helper(161616),var(3) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501 )
trigger4 = enemynear(var(59)),time+12< helper(161616),var(10)
trigger4 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger5 = helper(161616),var(4) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501 )
trigger5 = enemynear(var(59)),time+12< helper(161616),var(11)
trigger5 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger6 = helper(161616),var(5) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501 )
trigger6 = enemynear(var(59)),time+12< helper(161616),var(12)
trigger6 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger7 = helper(161616),var(6) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501 )
trigger7 = enemynear(var(59)),time+12< helper(161616),var(13)
trigger7 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger8 = helper(161616),var(7) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501 )
trigger8 = enemynear(var(59)),time+12< helper(161616),var(14)
trigger8 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger9 = helper(161616),var(15) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501 )
trigger9 = enemynear(var(59)),time+12< helper(161616),var(22)
trigger9 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger10 = helper(161616),var(16) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501 )
trigger10 = enemynear(var(59)),time+12< helper(161616),var(23)
trigger10 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger11 = helper(161616),var(17) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger11 = enemynear(var(59)),time+12< helper(161616),var(24)
trigger11 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger12 = helper(161616),var(18) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger12 = enemynear(var(59)),time+12< helper(161616),var(25)
trigger12 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger13 = helper(161616),var(19) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501) 
trigger13 = enemynear(var(59)),time+12< helper(161616),var(26)
trigger13 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger14 = helper(161616),var(20) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger14 = enemynear(var(59)),time+12< helper(161616),var(27)
trigger14 = random < ((555+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger15 = helper(161616),var(21) = enemynear(var(59)),stateno&& (ctrl || stateno = 21 || stateno = 501)
trigger15 = enemynear(var(59)),time+12< helper(161616),var(28)
trigger15 = random < ((520+(roundno*6)+(matchno*5)+64*(ailevel > 6)+64*(life<lifemax/2)+64*(life<lifemax/3))*(AIlevel ** 2 / 64.0))
trigger16 = (stateno = [200,415]) && !inguarddist&& (var(40) = [(20-ailevel),22]) && (movehit = [1,4])
trigger16 = Random < ((200+(roundno*6)+(matchno*5)-40*(ailevel > 6)+12*(life<lifemax/2)+20*(life<lifemax/3))*(AIlevel ** 2 / 64.0))

[State -1, AI Black Zero]
type = ChangeState
value = 8000
;triggerall = 0 ;power >= ???
triggerall = !var(2) && statetype != L && statetype != A && !inguarddist
triggerall = ailevel > 3 && roundstate = 2 && numenemy && enemynear(var(59)),ctrl=0
triggerall = (ctrl || stateno = 21) && alive && (cond(ailevel>=8,life<lifemax*0.75,life<=lifemax*0.5) || ailevel > 5 && random < 15)
trigger1 = abs(p2bodydist x) >= 100+(enemynear(var(59)),vel x * 5) || (enemynear(var(59)), movetype = H && !enemynear(var(59)),canrecover) || (enemynear(var(59)),statetype = L && enemynear(var(59)), stateno < 5120)
trigger1 = random < ((5+96*(life<lifemax*0.5 && ailevel > 6)+20*(enemynear(var(59)), statetype = L && enemynear(var(59)),stateno < 5120)+5*(!(enemynear(var(59)),ctrl)&& enemynear(var(59)),movetype !=A)+(7*roundno)+(4*matchno)+35*(life<=lifemax/2)+99*(life<=lifemax/3))*(AILevel ** 2 / 64.0))

[State -1, AI Power Charge]
type = ChangeState
triggerall = (!inguarddist && enemynear(var(59)),movetype != A) && statetype !=A
triggerall = power < const(data.power) && ailevel && roundstate = 2 && numenemy && alive ;&& statetype !=A
trigger1 = ctrl || StateNo = 21
trigger1 = p2bodydist x >= 150+enemynear(var(59)),vel x
trigger1 = random < ((cond(Power<(PowerMax/3.0),35,25)+(roundno*2)+(matchno*1)+200*(enemynear(var(59)),movetype = I && enemynear(var(59)), vel x = 0.0)+64*((enemynear(var(59)),stateno = [5100,5110]) && p2bodydist x > 100)) *(AIlevel ** 2 / 64.0))
value = 500

[State -1, AI Run Ground]
type = ChangeState
triggerall = ailevel && (stateno != [100,105]) && (stateno != [60,70]) && roundstate = 2 && numenemy && alive && (ctrl || stateno = 501 || StateNo = 21) && frontedgebodydist > 55 && statetype != A && p2bodydist x < 300 ;&& (enemynear(var(59)),stateno != [3098,3099])
trigger1 = (p2bodydist x >= (75+50*!(enemynear(var(59)),movetype = H && (enemynear(var(59)),stateno != [5200,5210]) && enemynear(var(59)),stateno != [120,155]))) && (!inguarddist && enemynear(var(59)),movetype != A) && enemynear(var(59)),ctrl=0 && enemynear(var(59)),statetype != L 
trigger1 = random < ((50+(roundno*4)+(matchno*2)+5*(p2bodydist x > 250)+9*(life<lifemax/2)+499*((enemynear(var(59)), statetype = A && p2bodydist x > 100 && enemynear(var(59)),movetype = H)))*(AILevel ** 2 / 64.0))
trigger2 = p2bodydist x < 200 && statetype != A && enemynear(var(59)),movetype = A && (enemynear(var(59)), pos y < -50)
trigger2 = random < ((270+(roundno*4)+(matchno*2)+50*(life<lifemax/2)+50*(life<lifemax/3))*(AILevel ** 2 / 64.0)) && facing != enemynear(var(59)),facing
value = 60

[State -1, AI Walk]
Type = ChangeState
triggerall = AIlevel && alive && (!inguarddist)
triggerall = NumEnemy && Anim != 5 && StateType != A
triggerall = Roundstate = 2
triggerall = StateNo != 40
trigger1 = Ctrl || stateno = 20
trigger1 = P2Bodydist x > 53
trigger1 = Random < ((75+900*(StateNo = 20 || StateNo = 40)+125*((enemynear(var(59)), statetype = A && enemynear(var(59)),movetype = H))) * (AIlevel ** 2 / 64.0))
trigger1 = var(17) := -1
trigger2 = Ctrl && StateType != A
trigger2 = P2Bodydist x < 100 && P2StateType != A && P2StateNo = 5120 && random < 55
trigger2 = var(17) := -3
trigger3 = StateNo = 20
value = 21

[State -1, AI Air Dash Back]
type = ChangeState
triggerall = ailevel && (stateno != [60,75]) && pos y < -40 && roundstate = 2 && numenemy && alive && (ctrl) && statetype = A && backedgebodydist > 99 && stateno != [100,105]
trigger1 = (p2bodydist x = [20,100]) && (((inguarddist || enemynear(var(59)),movetype = A) && p2dist y = [-50,50]) || enemynear(var(59)),statetype != L)
trigger1 = random < ((35+(roundno*4)+(matchno*2)+310*(inguarddist))*(AIlevel ** 2 / 64.0))
value = 75