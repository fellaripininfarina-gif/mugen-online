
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
command.time = 30

; Default value for the "buffer.time" parameter of a Command. Minimum 1,
; maximum 30.
command.buffer.time = 1

;-| Super Motions |--------------------------------------------------------
[command]
name = "Super Jump"
command = ~D,U
time = 10

;-| Special Motions |------------------------------------------------------
[command]
name = "Especial 5"
command = ~D,B,c
time = 15

[command]
name = "Especial 3"
command = ~D,B,b
time = 15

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


[Statedef -1]


;===========================================================================
;===========================================================================
;===========================================================================
[State -1, Super]
type = ChangeState
triggerall = !ailevel
value = 3000
triggerall = power >= 3000
triggerall = command = "x"
trigger1 = (statetype = s) && ctrl
;---------------------------------------------------------------------------
[State -1, Especial 1]
type = ChangeState
triggerall = !ailevel
value = 1050
triggerall = NumHelper(1091) < 1
triggerall = power >= 1000
triggerall = command = "Especial 2"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = numhelper(206)
trigger3 = time > 14 && helper(206), movecontact
trigger4 = numhelper(208)
trigger4 = helper(208), movecontact
trigger5 = numhelper(211)
trigger5 = helper(211), movecontact
trigger6 = numhelper(213)
trigger6 = helper(213), movecontact
trigger7 = numhelper(1202)
trigger7 = helper(1202), movecontact
;---------------------------------------------------------------------------
[State -1, Especial 2]
type = ChangeState
triggerall = !ailevel
value = 1000
triggerall = NumHelper(1002) < 1
triggerall = power >= 1000
triggerall = command = "Especial 1"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = numhelper(206)
trigger3 = time > 14 && helper(206), movecontact
trigger4 = numhelper(208)
trigger4 = helper(208), movecontact
trigger5 = numhelper(211)
trigger5 = helper(211), movecontact
trigger6 = numhelper(213)
trigger6 = helper(213), movecontact
trigger7 = numhelper(1202)
trigger7 = helper(1202), movecontact
;---------------------------------------------------------------------------
[State -1, Especial 3]
type = ChangeState
triggerall = !ailevel
value = 1100
triggerall = NumHelper(1102) < 1
triggerall = power >= 1000
triggerall = command = "Especial 3"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = numhelper(206)
trigger3 = time > 14 && helper(206), movecontact
trigger4 = numhelper(208)
trigger4 = helper(208), movecontact
trigger5 = numhelper(211)
trigger5 = helper(211), movecontact
trigger6 = numhelper(213)
trigger6 = helper(213), movecontact
trigger7 = numhelper(1202)
trigger7 = helper(1202), movecontact
;---------------------------------------------------------------------------
[State -1, Especial 4]
type = ChangeState
triggerall = !ailevel
value = 1150
triggerall = NumHelper(1152) < 1
triggerall = power >= 1000
triggerall = command = "Especial 4"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = numhelper(206)
trigger3 = time > 14 && helper(206), movecontact
trigger4 = numhelper(208)
trigger4 = helper(208), movecontact
trigger5 = numhelper(211)
trigger5 = helper(211), movecontact
trigger6 = numhelper(213)
trigger6 = helper(213), movecontact
trigger7 = numhelper(1202)
trigger7 = helper(1202), movecontact
;===========================================================================
[State -1, Especial 5]
type = ChangeState
triggerall = !ailevel
value = 1200
triggerall = NumHelper(1202) < 1
triggerall = power >= 1000
triggerall = command = "Especial 5"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = numhelper(206)
trigger3 = time > 14 && helper(206), movecontact
trigger4 = numhelper(208)
trigger4 = helper(208), movecontact
trigger5 = numhelper(211)
trigger5 = helper(211), movecontact
trigger6 = numhelper(213)
trigger6 = helper(213), movecontact
trigger7 = numhelper(1202)
trigger7 = helper(1202), movecontact
;===========================================================================
[State -1, Especial 6]
type = ChangeState
triggerall = !ailevel
value = 1250
triggerall = NumHelper(1255) < 1
triggerall = power >= 1000
triggerall = command = "Especial 6"
trigger1 = (statetype = s) && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = numhelper(206)
trigger3 = time > 14 && helper(206), movecontact
trigger4 = numhelper(208)
trigger4 = helper(208), movecontact
trigger5 = numhelper(211)
trigger5 = helper(211), movecontact
trigger6 = numhelper(213)
trigger6 = helper(213), movecontact
trigger7 = numhelper(1202)
trigger7 = helper(1202), movecontact
trigger8 = numhelper(225)
trigger8 = helper(225), movecontact
;---------------------------------------------------------------------------
; Super Jump
[State -1, Super Jump]
type = ChangeState
triggerall = !ailevel
value = 80
triggerall = command = "Super Jump"
trigger1 = (statetype != A) && (ctrl)
;---------------------------------------------------------------------------
; Run Fwd
[State -1, Correr]
type = ChangeState
triggerall = !ailevel
value = 100
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
; Run Back
[State -1, Para atras]
type = ChangeState
triggerall = !ailevel
value = 105
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl
;-----------------------------------------------------------------------------
[State -1, AirDash Adelante]
type = ChangeState
triggerall = !ailevel
value = 110
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = ctrl
;-----------------------------------------------------------------------------
[State -1, AirDash Atras]
type = ChangeState
triggerall = !ailevel
value = 112
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Carga]
type = ChangeState
triggerall = !ailevel
Triggerall = power < 3000
value = 195
triggerall = command = "s"
Trigger1 = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
[State -1, Golpe De Fuego A]
type = ChangeState
triggerall = !ailevel
value = 200
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
[State -1, Explosiones]
type = ChangeState
triggerall = !ailevel
value = 210
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Pistola]
type = ChangeState
triggerall = !ailevel
value = 220
triggerall = command = "c"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Golpe Bajo]
type = ChangeState
triggerall = !ailevel
value = 400
triggerall = command = "a"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
trigger2 = numhelper(206)
trigger2 = time > 14 && helper(206), movecontact
trigger3 = numhelper(213)
trigger3 = (helper(213), movecontact)

;---------------------------------------------------------------------------
[State -1, Golpe Pistola Bajo]
type = ChangeState
triggerall = !ailevel
value = 420
triggerall = command = "c"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1, Gole De Fuego Aereo A ]
type = ChangeState
triggerall = !ailevel
value = 600
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
[State -1, Explosiones Aereas]
type = ChangeState
triggerall = !ailevel
value = 610
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = numhelper(601)
trigger2 = helper(601), movecontact
trigger3 = numhelper(603)
trigger3 = helper(603), movecontact
;---------------------------------------------------------------------------
[State -1, Pistola Aerea]
type = ChangeState
triggerall = !ailevel
value = 620
triggerall = command = "c"
trigger1 = statetype = A
trigger1 = ctrl



;=======================================AI==================================
[State -1]
Type=Assertspecial
Triggerall=StateNo!=[120,160]
Trigger1=ailevel
flag=noairguard
flag2=nocrouchguard
flag3=nostandguard

[State -1,]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy
triggerall = alive && stateno = 5050
triggerall = vel Y > 0.0
triggerall = canrecover
trigger1 = random < ((220)*(AIlevel ** 2 / 64.0))
value = 5200

[State -1,]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy
triggerall = alive && stateno = 5050
triggerall = canrecover
trigger1 = random < ((180)*(AIlevel ** 2 / 64.0))
value = 5210

[State -1,] 
type = explod
triggerall = ailevel
triggerall = ctrl
triggerall = stateno != [40,52]
triggerall = statetype = S || statetype = C
triggerall = numexplod(33330001) = 0
trigger1 = PlayerIdExist(helper(33333333),var(3)) 
trigger1 = PlayerID(helper(33333333),var(3)), pos y > -60 
trigger1 = PlayerID(helper(33333333),var(3)), vel x != 0.0 
trigger1 = cond(numhelper(33333333),helper(33333333), cond(1, var(20) := 1, 0), 0) 
trigger1 = PlayerID(helper(33333333),var(3)), p2bodydist x > 0
trigger1 = cond(helper(33333333),numexplod((helper(33333333),var(20)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(20)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger1 = ceil(((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) / PlayerID(helper(33333333),var(3)), vel x ) = floor(abs(cond(var(20)=1,-11,const(velocity.jump.y))) / const(movement.yaccel))
anim = helper(33333333), anim 
ID = 33330001
 
[State -1, ] 
type = varset
trigger1 = numexplod(33330001) = 1
sysvar(1) = 1
 
[State -1, ] 
type = removeexplod
triggerall = numexplod(33330001) = 1
trigger1 = prevstateno = 40
trigger2 = movetype = H
ID = 33330001
ignorehitpause = 1

[State -1, Jump]
type = changestate
triggerall = AILevel && numenemy && roundstate = 2
triggerall = statetype != A && (ctrl || stateno = 20)
trigger1 = enemynear(var(59)),statetype = A && (p2bodydist x = [0,cond((enemynear(var(59)), vel x >= 1 || enemynear(var(59)), vel x <= -1),75,100)]) && (p2dist y = [-140,cond(enemynear(var(59)),vel y > 0.5,-85,cond(enemynear(var(59)), vel y < -0.5,-20,0))])
trigger1 = random < ((15+55*(ailevel < 5))*(AILevel ** 2 / 64.0))
trigger2 = numexplod(33330001) = 1
trigger2 = sysvar(1) = 1 && ailevel > 4
trigger2 = random < ((666)*(AILevel ** 2 / 64.0))
trigger3 = PlayerIDExist(helper(33333333),var(3))
trigger3 = PlayerID(helper(33333333),var(3)), p2bodydist x > 0
trigger3 = PlayerID(helper(33333333),var(3)), pos y > -52
trigger3 = PlayerID(helper(33333333),var(3)), vel x != 0.0
trigger3 = cond(numhelper(33333333),helper(33333333), cond(1, var(20) := 2, 0), 0)
trigger3 = cond(helper(33333333),numexplod((helper(33333333),var(20)*100000000)+PlayerID(helper(33333333),var(3)),stateno) = 0, 1, helper(33333333),numexplod((helper(33333333),var(20)*100000000)+abs(floor(PlayerID(helper(33333333),var(3)),vel x))) = 0)
trigger3 = ceil(((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) / PlayerID(helper(33333333),var(3)), vel x ) = floor(abs(cond(var(20)=1,-11,const(velocity.jump.y))) / const(movement.yaccel))
trigger3 = random < ((245+55*(life<=lifemax/2))*(AILevel ** 2 / 64.0))
trigger3 = ailevel > 3
trigger4 = enemynear(var(59)),movetype = A && (p2bodydist x = [110,180])
trigger4 = random < ((190+50*(life<=lifemax/2))*(AILevel ** 2 / 64.0))
trigger4 = ailevel > 3
value = 40

[State -1, Walk]
type = ChangeState
triggerall = ailevel && roundstate = 2 && numenemy && (ctrl) && frontedgebodydist > 10 && statetype !=A && !inguarddist && anim != 5 && stateno != [100,112]
trigger1 = (enemynear(var(59)), p2bodydist x > 48 || ((enemynear(var(59)), movetype = A) && p2bodydist x < 100))
trigger1 = random < ((64+40*(prevstateno = 1201)+20*(enemynear(var(59)),movetype = I)+325*((enemynear(var(59)), statetype = A && !var(46) && (var(45) < 15) && enemynear(var(59)),movetype = H)))*(AILevel ** 2 / 64.0))
value = 20

[State -1, Ultimate action]
type = ChangeState
triggerall = power >= 3000 && !var(46) && (var(45) < 11) && statetype != A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1)
triggerall = ailevel > 3 && roundstate = 2 && numenemy && !inguarddist && frontedgebodydist > 35
triggerall = cond((enemynear(var(59)),stateno = 5120),(enemynear(var(59)),animtime = [-16,-21]),cond(ailevel>5,(enemynear(var(59)),statetype != L),1))
trigger1 = (ctrl || stateno = 20)
trigger1 = p2bodydist x = [35,(108+((floor((enemynear(var(59)),vel x)*(21)))))]
trigger1 = p2bodydist y = [-86-((enemynear(var(59)), movetype = H)*floor(21*(enemynear(var(59)),Vel Y)+(21*(21+1)/2)*fvar(20))),(0-45*(enemynear(var(59)), movetype = H && enemynear(var(59)), statetype = A))-((enemynear(var(59)), movetype = H)*floor(21*(enemynear(var(59)),Vel Y)+(21*(21+1)/2)*fvar(20)))]
trigger1 = random < ((7+35*(ailevel < 7)-5*(enemynear(var(59)),ctrl)+100*(enemynear(var(59)),stateno = 5120)+200*(enemynear(var(59)),movetype = H && enemynear(var(59)),statetype = A))*(AILevel ** 2 / 64.0))
trigger2 = var(40) && stateno != [1000,3000]
trigger2 = random < ((250+200*(enemynear(var(59)), life < 490)+(roundno*4)+(matchno*3)+125*(life/lifemax/2))*(AILevel ** 2 / 64.0))
trigger3 = var(40) && ailevel <= 5 
trigger3 = random < ((250+(roundno*4)+50*(life/lifemax/2)+(matchno*3))*(AILevel ** 2 / 64.0))
trigger4 = numhelper(213-2*(ailevel<6)) && random < ((280+200*(enemynear(var(59)), life < 490)+(roundno*4)+(matchno*3)+125*(life/lifemax/2))*(AILevel ** 2 / 64.0)) && stateno != [1000,3000]
trigger4 = (helper(213-2*(ailevel<6)),movehit = [1,4])
value = 3000

[state -1, ]
type = changestate
value = 1200
triggerall = power >=1000 && !var(46) && (var(45) < 14) && statetype != A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1)
triggerall = ailevel > 2 && roundstate = 2 && numenemy && !inguarddist && frontedgebodydist > 0
triggerall = (enemynear(var(59)),stateno!=[5200,5210])&&(enemynear(var(59)),stateno!=[120,155]) && cond((enemynear(var(59)),stateno = 5120),(enemynear(var(59)),animtime > -(13)),cond(enemynear(var(59)),statetype = L, enemynear(var(59)),backedgebodydist < 10 && frontedgebodydist < 35,1))
trigger1 = (ctrl || stateno = 20) || var(40) && stateno != [1000,3000]
trigger1 = p2bodydist x = [1,(81+((floor((enemynear(var(59)),vel x)*((13))))))]
trigger1 = p2bodydist y = [-(55+20*(p2bodydist x >= 50))-(enemynear(var(59)), movetype = H)*floor((13)*(enemynear(var(59)),Vel Y)+((13)*((13)+1)/2)*fvar(20)),0-(enemynear(var(59)), movetype = H)*floor((13)*(enemynear(var(59)),Vel Y)+((13)*((13)+1)/2)*fvar(20))]
trigger1 = random < ((50+35*(ailevel < 7)-50*(enemynear(var(59)),ctrl||enemynear(var(59)),movetype = I)+120*(prevstateno !=1201&&enemynear(var(59)),statetype = L && enemynear(var(59)),backedgebodydist < 10 && frontedgebodydist < 35)+30*(p2bodydist x <52)+250*(var(40))+150*(enemynear(var(59)),statetype = A&&enemynear(var(59)),movetype = H))*(AILevel ** 2 / 64.0))
trigger2 = numhelper(213-2*(ailevel<6)) && random < ((200+(var(45)*3))*(AILevel ** 2 / 64.0)) && stateno != [1000,3000]
trigger2 = (helper(213-2*(ailevel<6)),movehit = [1,4]) && ailevel > 2

[state -2, ]
type = changestate
value = 1150
triggerall = power >=1000 && !var(46) && (var(45) < 14) && statetype != A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1)
triggerall = ailevel && roundstate = 2 && numenemy && !inguarddist && frontedgebodydist > 0
triggerall = (enemynear(var(59)),stateno!=[120,155]) && cond((enemynear(var(59)),stateno = 5120),(enemynear(var(59)),animtime > -4),enemynear(var(59)),statetype != L)
trigger1 = (ctrl || stateno = 20) || var(40) && stateno != [1000,3000]
trigger1 = p2bodydist x = [0,(69+((floor((enemynear(var(59)),vel x)*(4)))))]
trigger1 = p2bodydist y = [-65-(enemynear(var(59)), movetype = H)*floor(4*(enemynear(var(59)),Vel Y)+(4*(4+1)/2)*fvar(20)),0-(enemynear(var(59)), movetype = H)*floor((4)*(enemynear(var(59)),Vel Y)+(4*(4+1)/2)*fvar(20))]
trigger1 = random < ((50+64*(numtarget(1200))+35*(ailevel < 7)-45*(enemynear(var(59)),ctrl||enemynear(var(59)),movetype = I)+250*(var(40))+150*(enemynear(var(59)),statetype = A&&enemynear(var(59)),movetype = H))*(AILevel ** 2 / 64.0))
trigger2 = numhelper(213-2*(ailevel<6)) && random < ((300-150*(ailevel > 6)+(var(45)*3))*(AILevel ** 2 / 64.0)) && stateno != [1000,3000]
trigger2 = (helper(213-2*(ailevel<6)),movehit = [1,4]) && p2bodydist x < 70 && ailevel > 2

[state -1, ]
type = changestate
value = 1250
triggerall = !NumHelper(1255) && power >=1000 && !var(46) && (var(45) < 14) && statetype != A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1)
triggerall = ailevel > 2 && roundstate = 2 && numenemy && !inguarddist && frontedgebodydist > 18
triggerall = (enemynear(var(59)),stateno!=[120,155]) && cond((enemynear(var(59)),stateno = 5120),(enemynear(var(59)),animtime > -(11+floor((p2bodydist x / 12)))),(enemynear(var(59)),statetype != L))
trigger1 = (ctrl || stateno = 20) || var(40) && stateno != [1000,3000]
trigger1 = p2bodydist x = [30-8*(numtarget(1200))+70*(enemynear(var(59)),ctrl),(555+((floor((enemynear(var(59)),vel x)*((11+floor((p2bodydist x / 12))))))))]
trigger1 = p2bodydist y = [-48-(enemynear(var(59)), movetype = H)*floor((11+floor((p2bodydist x / 12)))*(enemynear(var(59)),Vel Y)+((11+floor((p2bodydist x / 12)))*((11+floor((p2bodydist x / 12)))+1)/2)*fvar(20)),(0-29*(enemynear(var(59)),statetype = A))-(enemynear(var(59)), movetype = H)*floor((11+floor((p2bodydist x / 12)))*(enemynear(var(59)),Vel Y)+((11+floor((p2bodydist x / 12)))*((11+floor((p2bodydist x / 12)))+1)/2)*fvar(20))]
trigger1 = random < ((50+35*(ailevel < 7)-80*(enemynear(var(59)),ctrl||enemynear(var(59)),movetype = I)+50*(prevstateno = 1001)+250*(var(40))+200*(enemynear(var(59)),statetype = A&&enemynear(var(59)),movetype = H))*(AILevel ** 2 / 64.0))
trigger2 = ailevel > 6 && time > 6 && stateno = 221-1*(ailevel<6) && numtarget && random < ((300)*(AILevel ** 2 / 64.0)) && stateno != [1000,3000]

[state -1,]
type = changestate
value = 1000
triggerall = power >=1000 && !var(46) && (var(45) < 14) && statetype != A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1)
triggerall = ailevel && roundstate = 2 && numenemy && cond(enemynear(var(59)), statetype != A,!inguarddist,1) && frontedgebodydist > 64
triggerall = (enemynear(var(59)),stateno!=[5200,5210])&&(enemynear(var(59)),stateno!=[120,155]) && cond((enemynear(var(59)),stateno = 5120),(enemynear(var(59)),animtime > -7),(enemynear(var(59)),statetype != L))
trigger1 = (ctrl || stateno = 20) || var(40) && stateno != [1000,3000]
trigger1 = !numhelper(1002) && !numtarget(1200) && prevstateno != 1201
trigger1 = p2bodydist x = [5,(222+((floor((enemynear(var(59)),vel x)*(7)))))]
trigger1 = p2bodydist y = [-82-floor(7*(enemynear(var(59)),Vel Y)+(7*(7+1)/2)*fvar(20)),0-floor(7*(enemynear(var(59)),Vel Y)+(7*(7+1)/2)*fvar(20))]
trigger1 = random < ((50-50*(numtarget(1200))+35*(ailevel < 7)-80*(enemynear(var(59)),ctrl||enemynear(var(59)),movetype = I)-30*(frontedgebodydist < 60)+5*(p2bodydist x < 160)+250*(var(40))+5*(p2bodydist x < 100)+5*(p2bodydist x < 51)+50*(enemynear(var(59)),statetype = A&&enemynear(var(59)),movetype = H))*(AILevel ** 2 / 64.0))
trigger2 = numhelper(401)&& random < ((299)*(AILevel ** 2 / 64.0)) && stateno != [1000,3000]
trigger2 = (helper(401), movehit = [1,4]) && ailevel > 1

[state -1, ]
type = changestate
value = 1100
triggerall = power >=1000 && !var(46) && (var(45) < 14) && statetype != A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1)
triggerall = ailevel && roundstate = 2 && numenemy && !inguarddist && frontedgebodydist > 15
triggerall = (enemynear(var(59)),stateno!=[120,155]) && cond((enemynear(var(59)),stateno = 5120),(enemynear(var(59)),animtime > -(10+3*(p2bodydist x > 135 && p2bodydist x < 215))),(enemynear(var(59)),statetype != L))
trigger1 = (ctrl || stateno = 20) || var(40) && stateno != [1000,3000]
trigger1 = p2bodydist x = [15,((130+128*(enemynear(var(59)),statetype != L))+((floor((enemynear(var(59)),vel x)*(10)))))]
trigger1 = p2bodydist y = [-96-floor((10+3*(p2bodydist x > 135 && p2bodydist x < 215))*(enemynear(var(59)),Vel Y)+((10+3*(p2bodydist x > 135 && p2bodydist x < 215))*((10+3*(p2bodydist x > 135 && p2bodydist x < 215))+1)/2)*fvar(20)),0-floor((10+3*(p2bodydist x > 135 && p2bodydist x < 215))*(enemynear(var(59)),Vel Y)+((10+3*(p2bodydist x > 135 && p2bodydist x < 215))*((10+3*(p2bodydist x > 135 && p2bodydist x < 215))+1)/2)*fvar(20))]
trigger1 = random < ((50+35*(ailevel < 7)-90*(enemynear(var(59)),ctrl||enemynear(var(59)),movetype = I)+42*(prevstateno = 1001)+10*(p2bodydist x < 133)+250*(var(40))+10*(p2bodydist x < 215)+88*(enemynear(var(59)),statetype = A&&enemynear(var(59)),movetype = H))*(AILevel ** 2 / 64.0))
trigger1 = cond(p2bodydist x > 180 && enemynear(var(59)), vel x < -3.0,0,1)

[state -2,]
type = changestate
value = 1050
triggerall = power >=1000 && !var(46) && (var(45) < 14) && statetype != A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1)
triggerall = ailevel && roundstate = 2 && numenemy && cond(enemynear(var(59)), statetype != A,!inguarddist,1)
triggerall = (enemynear(var(59)),stateno!=[5200,5210])&&(enemynear(var(59)),stateno!=[120,155]) && cond((enemynear(var(59)),stateno = 5120),(enemynear(var(59)),animtime > -4),(enemynear(var(59)),statetype != L))
trigger1 = (ctrl || stateno = 20) || var(40) && stateno != [1000,3000]
trigger1 = cond(enemynear(var(59)),ctrl||enemynear(var(59)),movetype = I, p2bodydist x > 80, 1) && p2bodydist y = [-222-floor(4*(enemynear(var(59)),Vel Y)+(4*(4+1)/2)*fvar(20)),0-floor(4*(enemynear(var(59)),Vel Y)+(4*(4+1)/2)*fvar(20))]
trigger1 = random < ((50+35*(ailevel < 7)-50*(enemynear(var(59)),ctrl||enemynear(var(59)),movetype = I)+250*(var(40))+135*(enemynear(var(59)),statetype = A&&enemynear(var(59)),movetype = H))*(AILevel ** 2 / 64.0))
trigger1 = enemynear(var(59)),statetype = A&&enemynear(var(59)),movetype = H || ailevel < 6 || enemynear(var(59)), movetype = A && enemynear(var(59)), hitdefattr = SCA, HA,HT,SA

[state -1, downa 4]
type = changestate
value = 400
triggerall = !var(46) && (var(45) < 15) && statetype != A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1)
triggerall = ailevel > 1 && roundstate = 2 && numenemy && cond(enemynear(var(59)), hitdefattr = SCA, NA, NP, NT, !inguarddist, 1)
triggerall = (enemynear(var(59)),stateno!=[5200,5210])&&(enemynear(var(59)),stateno!=[120,155]) && cond((enemynear(var(59)),stateno = 5120),(enemynear(var(59)),animtime > -4),(enemynear(var(59)),statetype != L))
trigger1 = (ctrl || stateno = 20 || ((stateno = [120,131]) && movetype != H)) || cond((power>=powermax),var(40),0) && stateno != [1000,3000]
trigger1 = p2bodydist x = [-2,(41+((floor((enemynear(var(59)),vel x)*(4)))))]
trigger1 = p2bodydist y = [-68-floor(4*(enemynear(var(59)),Vel Y)+(4*(4+1)/2)*fvar(20)),0-floor(4*(enemynear(var(59)),Vel Y)+(4*(4+1)/2)*fvar(20))]
trigger1 = random < ((15+155*(enemynear(var(59)),movetype = H && enemynear(var(59)),statetype = A)+333*(power>=powermax))*(AILevel ** 2 / 64.0))
trigger2 = numhelper(213-2*(ailevel<6)) && random < ((350+150*(power>=1000))*(AILevel ** 2 / 64.0)) && stateno != 400 && p2bodydist x < 42 && stateno != [1000,3000]
trigger2 = (helper(213-2*(ailevel<6)), movehit = [1,4]) && p2bodydist x > -1

[state -1, a 1]
type = changestate
value = 200
triggerall = !var(46) && (var(45) < 15) && statetype != A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1)
triggerall = ailevel && roundstate = 2 && numenemy && cond(enemynear(var(59)), hitdefattr = SCA, NA, NP, NT, !inguarddist, 1)
triggerall = (enemynear(var(59)),stateno!=[120,155]) && cond((enemynear(var(59)),stateno = 5120),(enemynear(var(59)),animtime > -7),(enemynear(var(59)),statetype != L))
trigger1 = (ctrl || stateno = 20 || ((stateno = [120,131]) && movetype != H))
trigger1 = p2bodydist x = [-10,(19+((floor((enemynear(var(59)),vel x)*(7)))))]
trigger1 = p2bodydist y = [-39-floor(7*(enemynear(var(59)),Vel Y)+(7*(7+1)/2)*fvar(20)),0-floor(7*(enemynear(var(59)),Vel Y)+(7*(7+1)/2)*fvar(20))]
trigger1 = random < ((320+150*(enemynear(var(59)),statetype = A && enemynear(var(59)),movetype = H))*(AILevel ** 2 / 64.0))

[state -1,b 2]
type = changestate
value = 210
triggerall = !var(46) && (var(45) < 15) && statetype != A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1)
triggerall = ailevel && roundstate = 2 && numenemy && cond(enemynear(var(59)), hitdefattr = SCA, NA, NP, NT, !inguarddist, 1)
triggerall = (enemynear(var(59)),stateno!=[120,155]) && cond((enemynear(var(59)),stateno = 5120),(enemynear(var(59)),animtime > -4),(enemynear(var(59)),statetype != L))
trigger1 = (ctrl || stateno = 20) || ((stateno = [120,131]) && movetype != H)
trigger1 = p2bodydist x = [0,(48+((floor((enemynear(var(59)),vel x)*(4)))))]
trigger1 = p2bodydist y = [-50-floor(4*(enemynear(var(59)),Vel Y)+(4*(4+1)/2)*fvar(20)),0-floor(4*(enemynear(var(59)),Vel Y)+(4*(4+1)/2)*fvar(20))]
trigger1 = random < ((220+150*(enemynear(var(59)),statetype = A && enemynear(var(59)),movetype = H))*(AILevel ** 2 / 64.0))

[state -1,downc 2]
type = changestate
value = 420
triggerall = !var(46) && (var(45) < 15) && statetype != A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1)
triggerall = ailevel && roundstate = 2 && numenemy && cond(enemynear(var(59)), hitdefattr = SCA, NA, NP, NT, !inguarddist, 1)
triggerall = (enemynear(var(59)),stateno!=[120,155]) && cond((enemynear(var(59)),stateno = 5120),(enemynear(var(59)),animtime > -7),(enemynear(var(59)),statetype != L))
trigger1 = (ctrl || stateno = 20) || ((stateno = [120,131]) && movetype != H)
trigger1 = p2bodydist x = [-9,(30+((floor((enemynear(var(59)),vel x)*(7)))))]
trigger1 = p2bodydist y = [-50-floor(7*(enemynear(var(59)),Vel Y)+(7*(7+1)/2)*fvar(20)),0-floor(7*(enemynear(var(59)),Vel Y)+(7*(7+1)/2)*fvar(20))]
trigger1 = random < ((55+80*(enemynear(var(59)),statetype = A&&enemynear(var(59)),movetype = H))*(AILevel ** 2 / 64.0))

[state -1,c 2]
type = changestate
value = 220
triggerall = !var(46) && (var(45) < 15) && statetype != A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1)
triggerall = ailevel && roundstate = 2 && numenemy && frontedgebodydist > 25
triggerall = cond((enemynear(var(59)),stateno = 5120),(enemynear(var(59)),animtime > -(7+floor((p2bodydist x / 12)))),(enemynear(var(59)),statetype != L))
triggerall = (ctrl || stateno = 20) 
trigger1 = p2bodydist x = [20,(500+((floor((enemynear(var(59)),vel x)*((7+floor((p2bodydist x / 12))))))))]
trigger1 = p2bodydist y = [-51-(enemynear(var(59)), movetype = H)*floor((7+floor((p2bodydist x / 12)))*(enemynear(var(59)),Vel Y)+((7+floor((p2bodydist x / 12)))*((7+floor((p2bodydist x / 12)))+1)/2)*fvar(20)),0-(enemynear(var(59)), movetype = H)*floor((7+floor((p2bodydist x / 12)))*(enemynear(var(59)),Vel Y)+((7+floor((p2bodydist x / 12)))*((7+floor((p2bodydist x / 12)))+1)/2)*fvar(20))]
trigger1 = random < ((5+45*(numtarget(1200))+55*(enemynear(var(59)),movetype = A && hitdefattr = SC,HA,SA,AT,AP)+55*(var(45)>=ailevel)+145*(enemynear(var(59)),statetype = A && enemynear(var(59)),movetype = H))*(AILevel ** 2 / 64.0))
trigger1 = (enemynear(var(59)),const(size.head.pos.y) <= -40 || enemynear(var(59)),statetype = A)
trigger2 = PlayerIdExist(helper(33333333),var(3)) && p2bodydist x > 99
trigger2 = PlayerID(helper(33333333),var(3)), pos y > -52
trigger2 = PlayerID(helper(33333333),var(3)), vel x != 0.0
trigger2 = (((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x) >= 7
trigger2 = random < ((190+(matchno*2)+(roundno*2)+55*(life<=lifemax/2))*(AILevel ** 2 / 64.0))

[State -1, A Aire]
type = ChangeState
triggerall = !var(46) && (var(45) < 15) && statetype = A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1)
triggerall = ailevel && roundstate = 2 && numenemy && cond(enemynear(var(59)), hitdefattr = SCA, NA, NP, NT, !inguarddist, 1)
triggerall = (enemynear(var(59)),stateno!=[120,155]) && (enemynear(var(59)),statetype != L) && (enemynear(var(59)),stateno!=[5200,5210])
trigger1 = (ctrl)
trigger1 = p2bodydist x = [-30,(29+((floor((enemynear(var(59)),vel x)*(4)))))]
trigger1 = p2bodydist y = [-30,55]
trigger1 = random < ((315+155*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A))*(AILevel ** 2 / 64.0))
value = 600

[State -1, B Aire]
type = ChangeState
triggerall = !var(46) && (var(45) < 15) && statetype = A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1)
triggerall = ailevel && roundstate = 2 && numenemy && cond(enemynear(var(59)), hitdefattr = SCA, NA, NP, NT, !inguarddist, 1)
triggerall = (enemynear(var(59)),stateno!=[120,155]) && (enemynear(var(59)),statetype != L) && (enemynear(var(59)),stateno!=[5200,5210])
trigger1 = (ctrl)
trigger1 = p2bodydist x = [30,(57+((floor((enemynear(var(59)),vel x)*(4)))))]
trigger1 = p2bodydist y = [-48,41]
trigger1 = random < ((300+150*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A))*(AILevel ** 2 / 64.0))
value = 610

[State -1, c Aire]
type = ChangeState
triggerall = !var(46) && (var(45) < 15) && statetype = A && cond(var(52),(enemynear(var(59)),stateno != var(52)),1)
triggerall = ailevel && roundstate = 2 && numenemy && cond(enemynear(var(59)), hitdefattr = SCA, NA, NP, NT, !inguarddist, 1)
triggerall = (enemynear(var(59)),stateno!=[120,155]) && (enemynear(var(59)),stateno != 5120) && (enemynear(var(59)),stateno!=[5200,5210])
trigger1 = (ctrl)
trigger1 = p2bodydist x = [20,80]
trigger1 = p2bodydist y = [(70-35*(p2bodydist x <= 40)),(100-25*(p2bodydist x <= 40))]
trigger1 = random < ((180+100*(enemynear(var(59)),movetype = H&&enemynear(var(59)),statetype = A))*(AILevel ** 2 / 64.0))
value = 620

[State -1, Power Charge]
type = ChangeState
triggerall = !inguarddist && statetype != A
triggerall = power < const(data.power)
triggerall = ailevel > 1 && roundstate = 2 && numenemy
trigger1 = ctrl || stateno = 20
trigger1 = p2bodydist x >= 100
trigger1 = random < ((cond(Power<(PowerMax/3.0),70,50)+50*((enemynear(var(59)),stateno = [5100,5110]) || enemynear(var(59)),movetype != A && enemynear(var(59)), vel x = 0.0)) *(AIlevel ** 2 / 64.0))
value = 195

[State -1, Run]
type = ChangeState
triggerall = !var(5) && ailevel && roundstate = 2 && numenemy && (ctrl || stateno = 20) && frontedgebodydist > 40 && stateno != [100,110]
trigger1 = enemynear(var(59)), p2bodydist x > 100
trigger1 = random < ((64+50*(numtarget(1200))-20*(statetype = A)+333*((enemynear(var(59)), statetype = A && !var(46) && (var(45) < 15) && enemynear(var(59)),movetype = H)))*(AILevel ** 2 / 64.0))
trigger1 = cond((statetype = A && numexplod(33330001)), pos y < -60,1)
trigger2 = p2bodydist x < 150 && statetype != A && enemynear(var(59)),movetype = A && (enemynear(var(59)),statetype = A && enemynear(var(59)), pos y < -50 || enemynear(var(59)), pos y < -50)
trigger2 = random < ((125)*(AILevel ** 2 / 64.0)) && facing != enemynear(var(59)),facing
value = cond(pos y >= 0,100,110)

[State -1, Run Atras]
type = ChangeState
triggerall = !var(5) && ailevel > 1 && roundstate = 2 && numenemy && (ctrl || stateno = 20) && backedgebodydist > 50 && stateno != [105,112]
trigger1 = enemynear(var(59)),movetype = A && (enemynear(var(59)), statetype = A && statetype = A || enemynear(var(59)), statetype != A && statetype != A) && p2bodydist x = [-15,160]
trigger1 = random < ((64+30*(!enemynear(var(59)),ctrl)+185*(enemynear(var(59)),hitdefattr = SCA,AT))*(AILevel ** 2 / 64.0))
value = cond(pos y >= 0,105,112)

[State -1, Guard]
type = ChangeState
triggerall = inguarddist && !(enemynear(var(59)),hitdefattr = SCA,AT,ST,NT)
triggerall = ailevel && roundstate = 2 && numenemy && !(facing = enemynear(var(59)),facing && p2bodydist x < -10)
triggerall = (ctrl || stateno = 20|| (Anim = 5120 && AnimTime >= -1)) && (stateno != [120, 155])
trigger1 = ((cond(((EnemyNear(var(59)),stateno = [200,999]) && enemynear(var(59)),movetype = A), 550, cond((enemynear(var(59)),stateno=[1000,3000]), 600, 500))-400*(ailevel < 5)-50*(ailevel < 2)+333*(prevstateno = [5120,5299])) * (AIlevel ** 2 / 64.0))
trigger1 = enemynear(var(59)), movetype != I && enemynear(var(59)),stateno != [500,599] 
trigger1 = !(p2bodydist x < 200 && statetype != A && enemynear(var(59)),movetype = A && (enemynear(var(59)),statetype = A && enemynear(var(59)), pos y < -50 || enemynear(var(59)), pos y < -45) && facing != enemynear(var(59)),facing)
trigger1 = !(p2bodydist y > 55 || p2bodydist y < -55)
value = 120