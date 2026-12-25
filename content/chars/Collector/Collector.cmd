[Defaults]
; time???????????????????????????1???
command.time = 15

; buffer.time?????1~30?????????
; ???1???
command.buffer.time = 2
;-| Specials |-------------------------------------------------------
[command]
name = "SPECIAL 1"
command = ~D,F,x
time = 15

[command]
name = "SPECIAL 2"
command = ~D,B,x
time = 15

[command]
name = "SPECIAL 3"
command = ~D,F,y
time = 15

[command]
name = "SPECIAL 4"
command = ~D,B,y
time = 15

[command]
name = "SPECIAL 5"
command = ~D,F,z
time = 15

[command]
name = "SPECIAL 6"
command = ~D,B,z
time = 15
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
[Command]
name = "s"
command = s
time = 1

[Command]
name = "fwd"
command = $F
time = 1
[Command]
name = "back"
command = $B
time = 1
[Command]
name = "up"
command = $U
time = 1
[Command]
name = "down"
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
name = "holds"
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
 

;==================================================================================
;======| RELACIONADO ? AI - AI RELATED |===========================================
;==================================================================================
[statedef -1]
  

[State -1, Power Charge]
type = ChangeState
triggerall = var(35) = 0 && var(40) = 0
triggerall = power < 3000|| var(48) < 5
value = 540
trigger1 = command = "holds"
trigger1 = statetype != A && pos Y = 0 && !ailevel
triggerall = ctrl && stateno = [0,30]

trigger2 = pos Y = 0 && statetype != A && (random > 940 - (p2stateno = 540)*400) && p2movetype != A
trigger2 = p2bodydist X > 300 || p2stateno = 540
trigger2 = ailevel;power < 400 + (p2statetype = L || (p2stateno = [5100,5110]))*400
trigger2 = numhelper(33333333) = 1
trigger2 = !PlayerIdExist(helper(33333333),var(3)) ;enemy projectile exists
;-----------------------

[State -1, Counter]
type = ChangeState
triggerall = command = "a"
triggerall = stateno != 421
triggerall = !ailevel    && pos Y = 0
trigger1 = ctrl  || stateno = 422  && time > 5 ||  (stateno = [100,102]) ||  var(19) = 1;. || (stateno != 300 &&  (stateno = [ 200,210]) && pos Y  = 0 && ((enemy,movereversed || movereversed)) && time > 5)
value = 421


[State -1, AI Counter]
type = ChangeState
value = 421
;------------   
trigger1 = var(40) > 0
triggerall = ailevel && var(35) = 0
triggerall = RoundState = 2 && p2movetype = A && pos Y = 0 && stateno != 421 && enemy,fvar(39) > 0
triggerall = ctrl  || stateno = 422  && time > 5 ||  (stateno = 100) 
trigger1 = p2bodydist X = [-30,(enemy,fvar(39) + var(45))]
trigger1 = p2bodydist Y >= -70 || p2stateno = 204

trigger2 = numhelper(33333333) = 1
trigger2 = PlayerIdExist(helper(33333333),var(3)) ;enemy projectile exists
trigger2 = PlayerID(helper(33333333),var(3)), pos y > -100 || PlayerID(helper(33333333),var(3)), vel y > 0 ; Avoid attempt to reflect projectiles that are to high. 100 = char height or reflector height, unless the enemy projectile is moving downwards.
trigger2 = PlayerID(helper(33333333),var(3)), vel x != 0 ; Avoid "Division by Zero" debug overflow
trigger2 = ailevel && random < 200 && enemynear, movetype = A;p2bodydist X = [0,enemy,fvar(39) + var(45)]
trigger2 = enemynear,pos X - pos X = [-20,70]


[State 0, Guard]
type = ChangeState
trigger2 = var(40) > 0
triggerall = abs(enemynear,pos X - pos X) = [0,70]
triggerall = ailevel && roundstate = 2 && var(35) = 0 && pos Y = 0 &&(stateno != [120,150])
triggerall = ctrl && enemynear,movetype = A ||  animtime >= -9 && (enemynear,movetype = A) && p2statetype != L && movetype = I || stateno = 5001 && time > 10
trigger1 = numhelper(33333333) = 1
trigger1 = PlayerIdExist(helper(33333333),var(3)) ;enemy projectile exists
trigger1 = PlayerID(helper(33333333),var(3)), pos y > -100 || PlayerID(helper(33333333),var(3)), vel y > 0 ; Avoid attempt to reflect projectiles that are to high. 100 = char height or reflector height, unless the enemy projectile is moving downwards.
trigger1 = PlayerID(helper(33333333),var(3)), vel x != 0 ; Avoid "Division by Zero" debug overflow
trigger1 = ceil((((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x)) = [0,16] ; 16 = the time it takes to start and land the hop.

value = 131;ifelse(statetype = A,132,130)
;===========================================================================
;---------------------------------------------------------------------------
; Run Fwd
[State -1, Run Fwd]
type = ChangeState
value = 100+(pos Y < 0)*10
trigger1 = command = "FF"
trigger1 = ctrl || stateno = 100  && time > 4
triggerall = !ailevel

;---------------------------------------------------------------------------
; Run Back
[State -1, Run Back]
type = ChangeState
value = 105+(pos Y < 0)*6
trigger1 = command = "BB"
trigger1 = ctrl
triggerall = !ailevel
;===========================================================================
 [State -1, Alt spd move]
type = selfState
triggerall = var(35) = 0 && stateno != 219
triggerall = stateno != 101
triggerall = stateno = 151 && time > 9 || (stateno = 360) && time > 9 || (stateno = 202 && pos Y = 0 && movehit) || stateno = 206 && movehit
triggerall = pos Y = 0 
trigger1 = !ailevel && command = "FF"
trigger2 = ailevel && stateno != 202;&& (p2stateno = [360,380]) || ailevel && p2stateno = 34101
trigger2 = random = [100,120 + (enemy,life < (enemy,lifemax/2)) * 100 - (life < lifemax/2) * 200 + (power > enemy,power) * 120]
value = 101



[State -1, Diag Back Dash]
type = selfState 
triggerall = stateno = 50|| stateno = 67 || stateno = [105,119]
triggerall = alive && !ailevel && stateno != 114 && command = "a" 
trigger1 = ctrl 
value = 114


[State -1, AI - Diag Back Dash]
type = selfState
triggerall = ailevel && var(35) = 0
triggerall = stateno = 50 || stateno = 67 || stateno = [105,119] 
triggerall = pos Y < -30 && ctrl
triggerall = alive && stateno != 114 && random < 150 + (p2movetype = A)*100
trigger1 = (p2movetype = A && enemy,pos Y < 0) || p2movetype = A && p2bodydist X < -20 
trigger2 = (enemy,vel X >= 7) && p2bodydist Y < 0 && p2movetype = A
trigger3 = random < 50 && p2bodydist X < -10
trigger4 = random < 20
value = 114;cond(command = "holdback",114,115) 
 

[State -1, Jar drop]
type = ChangeState
value = 215

triggerall = var(40) = 0
triggerall = var(35) = 0 && pos Y = 0 && power >= 1500 && stateno != 215 && ctrl
trigger2 = ailevel && random = [950,999]
trigger1 = !ailevel && command = "SPECIAL 1"; && command = "holddown" && command = "holdfwd"


[State -1, nail throw]
type = ChangeState
value = 207
triggerall = var(35) = 0 && pos Y = 0  
trigger1 = command = "SPECIAL 2"
Triggerall = statetype != A
triggerall = ctrl || movehit && (stateno = [201,215]) || (stateno = [100,101])|| stateno = [110,111] 

trigger2 = p2bodydist X >= 160 && enemy,vel X < 0
trigger2 = random = [520,620 + (p2stateno = 111|| p2stateno = 105)*60]
trigger2 = ailevel && enemy,movetype != A



[State -1, Shadow tornado]
type = ChangeState
value = 205
triggerall = var(35) = 0
triggerall = var(40) = 0
trigger1 = !ailevel && command = "SPECIAL 3"
Triggerall = statetype != A 
triggerall = pos Y = 0 
triggerall = ctrl || (stateno = [100,101]) || movehit && stateno = [200,212] ;|| var(19) = 1 && var(1) = 0;((enemy,var(18) = 1) && (stateno != [300,422]) &&  ((stateno = [ 200,201]) || (stateno = [204,210])) && pos Y  = 0 && ((enemy,movereversed || movereversed)) && time > 5)
trigger2 = ailevel && random = [765,820 + (p2bodydist Y <= -40 && enemy,vel Y > -4)*90]
trigger2 = p2movetype != A && p2bodydist X = [0,150 + (Vel X * 3)] 
trigger2 = stateno != [209,210]

triggerall = stateno != 205

[State -1, Shadow catch]
type = ChangeState
value = 206
triggerall = var(35) = 0
triggerall = var(40) = 0
trigger1 = !ailevel && command = "SPECIAL 4"
Triggerall = statetype != A
triggerall = pos Y = 0 
triggerall = ctrl || (stateno = [100,101]) || movehit && stateno = [202,212] ;|| var(19) = 1 && var(1) = 0;((enemy,var(18) = 1) && (stateno != [300,422]) &&  ((stateno = [ 200,201]) || (stateno = [204,210])) && pos Y  = 0 && ((enemy,movereversed || movereversed)) && time > 5)
trigger2 = ailevel && random = [465,520 + (p2bodydist Y >= -30)*50+ (p2stateno = 105 || enemy,vel X < -5)*100]
trigger2 = p2movetype != A && p2bodydist X = [180,350 + (Vel X * 3) + (p2stateno = 105 || enemy,vel X < -5)*100] 
trigger2 = stateno != [209,210]
 

triggerall = stateno != 206


[State -1, DOWN ATTACk]
type = ChangeState
value = 204;cond(var(1) = 1,231,204)
triggerall = var(40) = 0
triggerall = var(35) = 0  
trigger1 =  !ailevel && command = "x"   && command = "holddown"  
triggerall = statetype = A && pos Y < 0 
triggerall = ctrl || stateno = 201 && movehit|| stateno = 219 && movehit|| stateno = 217 && movehit || stateno = [110,115]
trigger2 =  (p2bodydist X = [-50,50])  && p2bodydist Y = [-10,50]
trigger2 = ailevel && random <340 
  

[State -1, Air Fierce DOWN]
type = ChangeState
value = 214
triggerall = var(35) = 0
triggerall = var(40) = 0
trigger1 = !ailevel &&  command = "y" && command = "holddown"  
triggerall = (pos Y < -30 && ctrl) || stateno = 55 || stateno = 205 && time > 8 && pos Y < -40 || stateno = [423,424]
trigger2 =  (p2bodydist X = [-55,55])   && p2bodydist Y <= -30
trigger2 = pos Y <= -60 || stateno = 55  || stateno = [423,424]
trigger2 = ailevel
 
 
triggerall = stateno != 214
 
    
[State -1, Air Fierce DIAG]
type = ChangeState
value = 212
triggerall = var(35) = 0
triggerall = var(40) = 0
trigger1 =  !ailevel &&  command = "y"   && command != "holddown"  
triggerall = (pos Y < -20 && ctrl) || stateno = 55 && time > 8 || stateno = 204 && movehit|| stateno = 205 && time > 8 && pos Y < -40 || stateno = [423,424]
trigger2 =  (p2bodydist X = [140,240]) || stateno =260 && (p2bodydist X = [-80,-230])
trigger2 = pos Y <= -60 || stateno = 260 
trigger2 = ailevel
 
triggerall = stateno != 212


[State -1, Swup]
type = ChangeState
value = 202
triggerall = var(35) = 0 && stateno != 202
triggerall = var(40) = 0
trigger1 =  !ailevel &&  command = "y" && command = "holddown"
triggerall = pos Y = 0 || statetype = S
triggerall = ctrl || (stateno = [100,101]) || (stateno = [201,209]) && movehit  ||  var(19) = 1 || stateno = 210 && hitcount > 8 && random < 30 ;|| ((enemy,var(18) = 1) && (stateno != [300,422]) &&  ((stateno = [ 200,201]) || (stateno = [204,210])) && pos Y  = 0 && ((enemy,movereversed || movereversed)) && time > 5)
trigger2 = ailevel && random = [100,140 + (p2statetype = L)*70 + vel X*3 + ((enemy,vel X < -3) && p2movetype != A)*35]
trigger2 = (p2bodydist X  = [50, 120 + (Vel X * 5)]) || vel X > 8 && time > 4 && stateno = [100,101] 
trigger2 = p2bodydist Y = [-20,20]
trigger3 = ailevel && enemy,var(18) = 1 && random < 80 

; Stand Light Punch
[State -1, Stand Light Punch]
type = ChangeState
value = 200
triggerall = var(35) = 0
trigger2 = var(40) = 0
trigger1 =  !ailevel && command = "x"
triggerall = ctrl || (stateno = [100,101])|| stateno = [110,111]
trigger2 = ailevel && random = [0,120 - (p2statetype = L)*100]
trigger2 =  p2bodydist X  = [0, 110 + (Vel X * 3)]
trigger2 = p2bodydist Y = [-20,20]

trigger3 = ailevel && enemy,var(18) = 1 && random < 180
trigger3 =  p2bodydist X  = [0, 90 + (Vel X * 3)] 






[State -1, Dark hand]
type = ChangeState
value = 211
triggerall = var(35) = 0 && pos Y = 0  
trigger1 = command = "SPECIAL 5"
Triggerall = statetype != A
triggerall = ctrl || movehit && (stateno = [201,215]) || (stateno = [100,101])|| stateno = [110,111] 

trigger2 = p2bodydist X >= 160 && enemy,vel X < 0
trigger2 = random = [520,620 + (p2stateno = 111|| p2stateno = 105)*60]
trigger2 = ailevel && enemy,movetype != A



[State -1, Shadow dive]
type = ChangeState
value = 217
triggerall = var(35) = 0   && power > 300 && stateno != 211
trigger1 = command = "z"
triggerall = ctrl || movehit && (stateno = [201,215]) || (stateno = [100,101])|| stateno = [110,111] 

trigger2 = p2bodydist X >= 100 && enemy,vel X < 0
trigger2 = random = [720,820]
trigger2 = ailevel && enemy,movetype != A

[State -1, Stand Medium Slash]
type = ChangeState
value = 210
trigger2 = var(40) = 0
triggerall = var(35) = 0
trigger1 =  !ailevel &&  command = "y"  
triggerall = pos Y = 0 || statetype = S
triggerall = ctrl || (stateno = [100,101]) || (stateno = [200,205]) && movehit  || var(19) = 1;((enemy,var(18) = 1) && (stateno != [300,422]) &&  ((stateno = [ 200,201]) || (stateno = [204,210])) && pos Y  = 0 && ((enemy,movereversed || movereversed)) && time > 5)
trigger2 = ailevel && random = [65,150]
trigger2 = p2movetype != A && p2bodydist Y >= -30 &&  p2bodydist X = [0,120 + (Vel X * 3)] 

trigger3 = ailevel && enemy,var(18) = 1 && random < 80
trigger3 = p2bodydist X < 110 + (Vel X * 3)

triggerall = stateno != 210


[State -1,AI RUN]
type = ChangeState
triggerall = var(35) = 0
value = 100 + (pos Y < 0)*10
triggerall = p2movetype != A  || random < 200
triggerall = RoundState = 2 && P2statetype != L && (Enemy,Hitfall = 0) && Enemy,Numproj = 0
triggerall = ailevel && random = [100,200+(p2movetype = I || (enemy,vel X < 0))*150]
triggerall = ctrl || stateno = 151 && time > 5
triggerall = stateno != [100,111]
trigger1 = stateno != [100,106]
triggerall = (p2bodydist x = [170,800]) ;&& random < (ailevel * 100)
triggerall = p2bodydist X != [0,90] 

[State -1,AI BACK]
type = ChangeState
triggerall = var(35) = 0
value = 105+ (pos Y < 0) *6
;------------
triggerall = p2movetype != H && p2bodydist X != [120,500]
triggerall = stateno != [100,115];105;[101,106]
triggerall = backedgebodydist >= 70 && ctrl
trigger1 = p2bodydist X <= 100 && p2movetype = A
trigger2 = enemy,vel X >= 9 && p2movetype = A
trigger3 = p2stateno = 100 && p2bodydist X <= 100
trigger4 = p2bodydist X <= 80 && p2stateno = [200,225]
trigger5 = p2bodydist Y < 0 && p2bodydist X <= 70 && p2stateno = [600,645]
trigger6 = p2bodydist X <= 150 && power = [150,850]
triggerall = ailevel && random = [10,40+(p2movetype = A || (enemy,vel X > 6))*110]


[State -1, AI Hop backwards to avoid enemy projectile, when possible] ;by Inktrebuchet
type = changestate
Value = cond(random < 60 && pos Y = 0,421,(105+(pos Y < 0)*6)) ;This value is based on default MUGEN common1.cns "Hop backwards" state.
triggerall = ailevel
triggerall = ctrl && var(35) = 0
triggerall = statetype = S
trigger1 = numhelper(33333333) = 1
trigger1 = PlayerIdExist(helper(33333333),var(3)) ;enemy projectile exists
trigger1 = PlayerID(helper(33333333),var(3)), pos y > -100 || PlayerID(helper(33333333),var(3)), vel y > 0 ; Avoid attempt to reflect projectiles that are to high. 100 = char height or reflector height, unless the enemy projectile is moving downwards.
trigger1 = PlayerID(helper(33333333),var(3)), vel x != 0 ; Avoid "Division by Zero" debug overflow
trigger1 = ceil((((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x)) = [0,16] ; 16 = the time it takes to start and land the hop.


[State -1, AI WALK FWD]
type = changestate
triggerall = pos Y = 0 && statetype = S
triggerall = roundstate = 2
triggerall = ailevel && var(35) = 0
triggerall = ctrl || stateno = [21,22];ailevel && roundstate = 2 && ctrl || ctrl &&  stateno = 21;[21,22]
triggerall = p2dist X >= 60+(p2movetype = A)*20-(enemy,var(43))*2
trigger1 = enemy, life < life
trigger2 = !(enemy,hitover)
trigger3 = life > enemy, life  || random < 40
value = 21

[State -1, AI WALK BACK]
type = changestate
triggerall = pos Y = 0 && statetype = S
triggerall = roundstate = 2
triggerall = ailevel && var(35) = 0
triggerall = ctrl || stateno = [21,22]
triggerall = p2bodydist X < 80;ailevel && roundstate = 2 && ctrl || ctrl &&  stateno = 21;[21,22]
trigger1 = P2stateno = [5110,5120]
;------
trigger2 = P2bodydist X = [-10,100+(enemy,var(43))]
trigger2 = p2movetype = A
;------
trigger3 = random < 200 + (life < lifemax / 2)*50
value = 22
 

[State -1, AI JUMP]
type = changestate
triggerall = pos Y = 0 && statetype = S && roundstate = 2 && stateno != [40,50]
triggerall = ailevel && var(35) = 0
triggerall = ctrl || stateno = 100 || stateno = [21,22]
triggerall = ((p2movetype = A && P2BODYDIST X <= 160) || (P2bodydist X < 160 && enemy,vel X >= 4) || (p2movetype = A && enemy,vel X>=6)) || random < 80;p2bodydist X < 80;ailevel && roundstate = 2 && ctrl || ctrl &&  stateno = 21;[21,22]
trigger2 = random < 90 + (p2movetype = A && enemy,vel X>=6)*50


trigger1 = numhelper(33333333) = 1
trigger1 = PlayerIdExist(helper(33333333),var(3)) ;enemy projectile exists
trigger1 = PlayerID(helper(33333333),var(3)), pos y > -100 || PlayerID(helper(33333333),var(3)), vel y > 0 ; Avoid attempt to reflect projectiles that are to high. 100 = char height or reflector height, unless the enemy projectile is moving downwards.
trigger1 = PlayerID(helper(33333333),var(3)), vel x != 0 ; Avoid "Division by Zero" debug overflow
trigger1 = ceil((((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) - const(size.ground.front) - PlayerID(helper(33333333),var(3)),const(size.ground.front)) / (PlayerId(helper(33333333),var(3)),vel x)) = [0,16] ; 16 = the time it takes to start and land the hop.

value = 39

;======================================================
;=======================================================
;======================================================
;=======================================================
; / / /  E N E M Y   B E H A V I O R  / / /
;======================================================
;=======================================================


[State -1, Soul Warrior 202 Counter]
type = ChangeState
value = cond(random <500,105,421)
;------------   
triggerall = var(35) = 1 && ctrl && pos Y = 0 && p2stateno = 202
trigger1 = (p2bodydist X = [0,135]) && enemy,animelemno(0) = 4
 

[State -1, Soul Warrior 217 Counter]
type = ChangeState
value = cond(random < 400,39,105)
;------------   
triggerall = p2name = "Soul Warrior"
triggerall = var(35) = 1 && ctrl && pos Y = 0 && p2stateno = 217
trigger1 = (p2bodydist X = [0,120]) && enemy,animelemno(0) = [3,4]


[State -1, Soul Warrior 211 Counter]
type = ChangeState
value = 421
;------------   
triggerall = p2name = "Soul Warrior"
triggerall = var(35) = 1 && ctrl && pos Y = 0 && p2stateno = 211
trigger1 = (p2bodydist X = [-70,70]) && enemy,animelemno(0) = [4,5]
 
[State -1, Soul Warrior 216 Counter]
type = ChangeState
value = 100
;------------   
triggerall = p2name = "Soul Warrior"
triggerall = var(35) = 1 && ctrl && pos Y = 0 && p2stateno = 216
trigger1 = p2bodydist X > 150 && enemy,animelemtime(9) >= 1;[8,9]
   
[State -1, Soul Warrior 216 Counter Attack]
type = ChangeState
value = cond(random < 500,205,206)
;------------   
triggerall = p2name = "Soul Warrior"
triggerall = var(35) = 1 && (ctrl || stateno = 100) && pos Y = 0 && p2stateno = 216
trigger1 = p2bodydist X < 200 
trigger2 = stateno = 100 && time > 10


[State -1, Soul Warrior 203 Counter]
type = ChangeState
value = cond(random < 500,421,200)
;------------   
triggerall = p2name = "Soul Warrior"
triggerall = var(35) = 1 && ctrl && pos Y = 0 && p2stateno = 203
trigger1 = (p2bodydist X = [-100,110]) && enemy,vel X > 5 && enemy,time > 5
;======================================================
;=======================================================

[State -1, Infected Hollow 210 Counter]
type = ChangeState
value = cond((p2bodydist X > 70),105,100)
;------------   
triggerall = p2name = "Infected Hollow"
triggerall = var(35) = 1 && ctrl && pos Y = 0 && p2stateno = 210 && p2bodydist X < 130
trigger1 = (p2bodydist X = [-20,55 + vel X*2]) && enemy,time > 7
trigger2 = (enemy,animelemno(0) < 4) && p2bodydist X = [55,120]

 
[State -1, Infected Hollow 202 Counter]
type = ChangeState
value = 39
;------------   
triggerall = p2name = "Infected Hollow"
triggerall = var(35) = 1 && ctrl && pos Y = 0 && p2stateno = 202 && p2bodydist X < 130
trigger1 = (p2bodydist X = [-44,121 + vel X*2]) &&  enemy,animelemtime(2) > 0 

 
[State -1, Infected Hollow 215 Counter PERTO]
type = ChangeState
value = cond(pos Y < 0,114,100)
;------------   
triggerall = p2name = "Infected Hollow"
triggerall = var(35) = 1 && ctrl && p2stateno = 215 && p2bodydist X = [0,100 + (enemy,vel X*5)]
trigger1 = (enemy,animelemno(0) = [4,6]) && p2bodydist X < 100 && enemy,animelemno(0) < 7
 
[State -1, Infected Hollow 215 Counter LONGE]
type = ChangeState
value = cond(pos Y < 0,114,421)
;------------   
triggerall = p2name = "Infected Hollow" && stateno != 100
triggerall = var(35) = 1 && ctrl && p2stateno = 215 && p2bodydist X > 130 - (enemy,vel X*3)
trigger1 = enemy,time > 22 && enemy,animelemno(0) < 7


 
  