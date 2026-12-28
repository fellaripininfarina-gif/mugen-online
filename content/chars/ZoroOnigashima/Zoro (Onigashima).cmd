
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
command.time = 15
command.buffer.time = 1


;===============================================================================
;--------------------------------- DESPERATE-HAKI-------------------------------
;===============================================================================
[command]
name = "Ashura Makyuusen"
command = D,s
time = 30
;===============================================================================
;--------------------------------- ULTIMATE-HAKI--------------------------------
;===============================================================================
[command]
name = "Daisen Sekai"
command = ~D,F,x
time = 30

[command]
name = "Daishinkan"
command = ~B,D,F,y
time = 30

;===============================================================================
;--------------------------------- SUPER --------------------------------------
;===============================================================================
[command]
name = "Rokudou no Tsuji"
command = ~D,DF,F,c
time = 30

[command]
name = "Ashura Ichibugin"
command = ~D,DB,B,c
time = 30

[command]
name = "Rengoku Onigiri"
command = ~D,DF,F,b
time = 30

[command]
name = "Kokujou Tatsumaki"
command = ~D,DB,B,b
time = 30

[command]
name = "Shi-Shishi Sonson"
command = ~D,DF,F,a
time = 30

[command]
name = "Hiryuu Kaen"
command = ~D,DB,B,a
time = 30



;===============================================================================
;---------------------------------X---------------------------------------------
;===============================================================================
[Command]
name = "Hyou Kin Dama"
command = ~D,F,y
time = 30

[command]
name = "Ushi Bari"
command = ~D,B,y
time = 30

[Command]
name = "Nigori Zake"
command = ~D,B,z
time = 30

[Command]
name = "1080 Pound Hou"
command = D,x
time = 30

[command]
name = "Ultra Tora Gari"
command = ~D,B,x 
time = 30

[command]
name = "Yasha Karasu"
command = ~B,F+x
time = 30

;===============================================================================
;---------------------------------C---------------------------------------------
;===============================================================================
[command]
name = "Dai Butsu Giri"
command = ~D,DB,B,x
time = 30

[command]
name = "Multiple Slashes"
command = /c,/x
time = 30

[command]
name = "onigiri"
command = /D,c
time = 30

[command]
name = "Tatsumaki"
command = D,y
time = 30
[command]
name = "Tatsumaki"
command = D,y
time = 30

[command]
name = "108 Pound Hou"
command = ~F,D,B,c
time = 30
[command]
name = "108 Pound Hou"
command = ~F,D,B+c
time = 30

[command]
name = "Gazami Dori"
command = ~B,F,c
time = 30
[command]
name = "Gazami Dori"
command = ~B,F+c
time = 30

;===============================================================================
;----------------------------------B--------------------------------------------
;===============================================================================
[command]
name = "Rashoumon"
command = /D,b
time = 30

[command]
name = "Nigiri Combo"
command = ~D,DF,F,z
time = 30

[command]
name = "72 Pound Hou"
command = ~F,D,B,b
time = 30

[command]
name = "Maguma"
command = y
time = 30


;===============================================================================
;----------------------------------A--------------------------------------------
;===============================================================================
[command]
name = "Shishi Sonson"
command = /D,a
time = 30

[command]
name = "Needle"
command = z
time = 30

[command]
name = "Yakkoudori"
command = D,z
time = 30

[command]
name = "360 Pound Hou"
command = ~F,D,B,a
time = 30

;-------------------------------------------------------------------------------
[Command]
name = "ashuraHit"
command = /z,/y
time = 30

;===============================================================================
;--------------------------------- BASICS --------------------------------------
;===============================================================================
;-| Comands  |-----------------------------------------------------------
[command]
name = "Super Jump"
command = $D, $U
time = 15


;-| hold |-----------------------------------------------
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
name = "hold_y"
command = /y
time = 1

[Command]
name = "hold_x"
command = /x
time = 1

[Command]
name = "hold_s"
command = /s
time = 1

[Command]
name = "hold_z"
command = /z
time = 1

;-------------------------

[Command]
name = "recovery";Required (do not remove)
command = a+b
time = 1

;-------------------------

[Command]
name = "FF"
command = F, F
time = 15

[Command]
name = "BB"
command = B, B
time = 15

[Command]
name = "UU"
command = U, U
time = 15

[Command]
name = "DD"
command = D, D
time = 15



;-| Dir + Button |---------------------------------------------------------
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
name = "down_y"
command = /$D,y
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
name = "up" ;Required (do not remove)
command = U
time = 1

[Command]
name = "holddown";Required (do not remove)
command = /$D
time = 1

[Command]
name = "down";Required (do not remove)
command = D
time = 1


;------------------------------------------------------------------------------------------------------------------------------------
; Dir
[Command]
name = "fwd"
command = F
Time = 1

[Command]
name = "back"
command = B
Time = 1

[Command]
name = "up"
command = U
Time = 1

[Command]
name = "down"
command = D
Time = 1


;------------------------------------------------------------------------------------------------------------------------------------
; Release Dir
[Command]
name = "rlsfwd"
command = ~$F
Time = 1

[Command]
name = "rlsback"
command = ~$B
Time = 1

[Command]
name = "rlsup"
command = ~$U
Time = 1

[Command]
name = "rlsdown"
command = ~$D
Time = 1


;------------------------------------------------------------------------------------------------------------------------------------
; Release Button
[Command]
name = "rlsx"
command = ~x
Time = 1

[Command]
name = "rlsy"
command = ~y
Time = 1

[Command]
name = "rlsz"
command = ~z
Time = 1

[Command]
name = "rlsa"
command = ~a
Time = 1

[Command]
name = "rlsb"
command = ~b
Time = 1

[Command]
name = "rlsc"
command = ~c
Time = 1


[Statedef -1]
;===========================================================================

;===============================================================================
;--------------------------------- DESPERATE -----------------------------------
;===============================================================================
[State -1, Ashura Makyuusen]
type = ChangeState
value = 3800
triggerall = power >= 4000 &&  command = "Ashura Makyuusen" 
triggerall = statetype != A && !AIlevel
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106  


;===============================================================================
;--------------------------------- ULTIMATE --------------------------------------
;===============================================================================
[State -1, Daisen Sekai]
type = ChangeState
value = 3000
triggerall = power >= 4000  && command = "Daisen Sekai"
triggerall = statetype != A && !AIlevel
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106  

[State -1, Daishinkan]
type = ChangeState
value = 3710
triggerall = power >= 3500 &&  command = "Daishinkan"
triggerall = !AIlevel  && statetype != A
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106 


;===============================================================================
;--------------------------------- SUPER --------------------------------------
;===============================================================================
[State -1, Rokudou no Tsuji]
type = ChangeState
value = 3510
triggerall = power >= 3000  &&  command = "Rokudou no Tsuji"
triggerall = !AIlevel  && statetype != A
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106  

[State -1, Ashura Ichibugin]
type = ChangeState
value =3100
triggerall = power >= 3000  &&  command = "Ashura Ichibugin"
triggerall = statetype != A && !AIlevel
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106

[State -1, Kokujou Tatsumaki]
type = ChangeState
value =3200
triggerall = power >= 2500  &&  command = "Kokujou Tatsumaki"
triggerall = statetype != A && !AIlevel
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106

[State -1, Rengoku Onigiri]
type = ChangeState
value =3410
triggerall = power >= 2500  &&  command = "Rengoku Onigiri"
triggerall = statetype != A && !AIlevel
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106 

[State -1, Shi-Shishi Sonson]
type = ChangeState
value =3600
triggerall = power >= 2500  &&  command = "Shi-Shishi Sonson"
triggerall = statetype != A && !AIlevel
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106  

[State -1, Hiryuu Kaen]
type = ChangeState
value = 3310
triggerall = power >= 2000 && statetype != A
triggerall =!AIlevel && command = "Hiryuu Kaen"
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106  
trigger2 = stateNo = 1000 && time>23 
trigger3 = stateNo = 1101 && time>16 



;===============================================================================
;---------------------------------SANTORYU--------------------------------------
;===============================================================================
[State -1, Multiple Slashes]
type=ChangeState
value = 285
triggerall = statetype = A && !AIlevel  && command = "Multiple Slashes"
trigger1 = ctrl || stateno = 108 || stateno = 109

[State -1, Dai Butsu Giri]
type = ChangeState
value = 1900
triggerall = power >= 1000 
triggerall = statetype != A && !AIlevel  && command = "Dai Butsu Giri" ;
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106 
trigger2 = (stateNo=2301 || stateNo=2000 || stateNo=1802 ||stateNo=1602) && movehit
trigger3 = stateNo = 1151 && time>20    

[State -1, Ushi Bari]
type = ChangeState
value = 1600
triggerall = power >= 1500
triggerall = statetype != A && !AIlevel  && command = "Ushi Bari"
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106  
trigger2= (stateNo=2301 || stateNo=2000 || stateNo=1802)&& movehit
trigger3= stateNo = 1151 && time>20 

[State -1, Hyou Kin Dama]
type = ChangeState
value = 1800
triggerall = power >= 1500
triggerall = statetype != A && !AIlevel  &&  command = "Hyou Kin Dama"
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106  
trigger2= (stateNo=2301 || stateNo=2000 || stateNo=1602)&& movehit
trigger3= stateNo = 1151 && time>20 

[State -1, Nigori Zake]
type = ChangeState
value = 1300
triggerall = power >= 1000
triggerall =   !AIlevel  && command = "Nigori Zake"   ;
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106 || stateno = 108  || stateno = 109
trigger2= (stateNo=225|| stateNo=250|| stateNo=2301 || stateNo=2200|| stateNo=2102  || stateNo=1602  || stateNo=1802 || stateNo=2000) && movehit
trigger3= stateNo = 1151 && time>20
trigger4= stateNo = 1903

[State -1, 1080 Pound Hou]
type = ChangeState
value = 2400
triggerall = power >= 2000
triggerall = statetype != A && !AIlevel  && command = "1080 Pound Hou"
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106  
trigger2= (stateNo=2301 || stateNo=2000 || stateNo=1802 ||stateNo=1602) && movehit
trigger3= stateNo = 1151 && time>20 

[State -1, Ultra Tora Gari]
type = ChangeState
value = 2300
triggerall = power >= 1000
triggerall =  statetype != A && !AIlevel  && command = "Ultra Tora Gari"   ;
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106  
trigger2= (stateNo=2000 || stateNo=1802 ||stateNo=1602) && movehit
trigger3= stateNo = 1151 && time>20 

[State -1, Tatsumaki]
type = ChangeState
value =2000
triggerall = power >= 500
triggerall = statetype != A && !AIlevel  && command = "Tatsumaki"
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106  
trigger2= (stateNo=2301 || stateNo=1802 ||stateNo=1602) && movehit
trigger3= stateNo = 1151 && time>20 

[State -1, 108 Pound Hou]
type = ChangeState
value = 1150
triggerall = power >= 1000
triggerall = statetype != A && !AIlevel  && command = "108 Pound Hou"
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106  
trigger2 = (stateNo=2301 || stateNo=2000 || stateNo=1802 ||stateNo=1602) && movehit

[State -1, Onigiri)]
type = ChangeState
value = 1700;
triggerall = power>= 1000
triggerall = statetype != A && !AIlevel  &&  command = "onigiri"
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106  
trigger2 = (stateNo=2301 || stateNo=2000 || stateNo=1802 ||stateNo=1602) && movehit
trigger3 = stateNo = 1151 && time>20 

[State -1, Yasha Karasu]
type = ChangeState
value = 2202
triggerall = statetype !=A && !AIlevel &&  command = "Yasha Karasu"
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106  
trigger2 = (stateNo=2301 || stateNo=2000 || stateNo=1802 ||stateNo=1602) && movehit
trigger3 = stateNo = 1151 && time>20

[State -1, Gazami Dori]
type = ChangeState
value = 2100
triggerall = statetype !=A && !AIlevel &&  command = "Gazami Dori"
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106 
trigger2 = (stateNo=2301 || stateNo=2000 || stateNo=1802 ||stateNo=1602) && movehit
trigger3 = stateNo = 1151 && time>20



;===============================================================================
;----------------------------------NITORYU--------------------------------------
;===============================================================================
[State -1, Nigiri Combo]
type = ChangeState
value = 1400
triggerall = power >= 1500
triggerall = statetype != A && !AIlevel   &&  command = "Nigiri Combo"
trigger1 = ctrl || (stateno = [100, 101]) || stateno = 106  
trigger2 = stateNo = 1141 && time>28 

[State -1, 72 Pound Hou]
type = ChangeState
value = 1140
triggerall = power >= 500
triggerall = statetype != A && !AIlevel  && command = "72 Pound Hou"
trigger1 = ctrl || (stateno = [100, 101]) || stateno = 106  

[State -1, Rashoumon]
type = ChangeState
value = 1500
triggerall = power >= 800
triggerall = statetype != A && !AIlevel  && command = "Rashoumon"
trigger1 = ctrl || (stateno = [100, 101]) || stateno = 106  
trigger2 = stateNo = 1141 && time>28 

[State -1, Maguma]
type = ChangeState
value = 214
triggerall = statetype !=A && !AIlevel &&  command = "Maguma"
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106 
trigger2 = stateNo = 1141 && time>28 




;===============================================================================
;----------------------------------ITTORYU--------------------------------------
;===============================================================================
[State -1,360 Pound Hou]
type = ChangeState
value = 1100
triggerall = power >= 1500 && command = "360 Pound Hou"
triggerall = statetype != A && !AIlevel
trigger1 = ctrl || (stateno = [100, 101]) || stateno = 106  
trigger2 = stateNo = 1000 && time>23 

[State -1, Shishi Sonson]
type = ChangeState
value = 1200
triggerall = power >= 500  &&  command = "Shishi Sonson"
triggerall = statetype != A && !AIlevel
trigger1 = ctrl || (stateno = [100, 101]) || stateno = 106 
trigger2 = stateNo = 1000 && time>23 
trigger3 = stateNo = 1101 && time>16 

[State -1, Yakkoudori]
type = ChangeState
value = 1000
triggerall = power >= 300 &&  command = "Yakkoudori"
triggerall = statetype != A && !AIlevel
trigger1 = ctrl || (stateno = [100, 101]) || stateno = 106  
trigger2 = stateNo = 1101 && time>16 

[State -1, Needle]
type = ChangeState
value = 205
triggerall = statetype !=A && !AIlevel &&  command = "Needle"
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106  
trigger2 = stateNo = 1000 && time>23 
trigger3 = stateNo = 1101 && time>16 



;===============================================================================
;----------------------------------MOV--------------------------------------
;===============================================================================
[State -1, Dash]
Type = ChangeState
Value = 100
triggerall = !AIlevel
Trigger1 = Command = "FF" 
Trigger1 = roundstate = 2 && StateType = S
Trigger1 = Ctrl 

[State -1, Dash Backward]
type = ChangeState
value = 105
triggerall = !AIlevel
trigger1 = command = "BB"
trigger1 = roundstate = 2 && statetype = S
trigger1 = ctrl

[State -1, Air Fwd Dash]
Type = ChangeState
Value = 108
triggerall = !AIlevel && Power >= 100
Trigger1 = Command = "FF" 
Trigger1 = roundstate = 2 && StateType = A
Trigger1 =  Ctrl

[State -1, Air Back Dash]
Type = ChangeState
Value = 109
triggerall = !AIlevel && Power >= 100
Trigger1 = Command = "BB" 
Trigger1 = roundstate = 2 && StateType = A
Trigger1 =  Ctrl

[State -1, Ashura hit]
type = ChangeState
value = 263
triggerall = p2stateno != [3000, 4999]
triggerall = var(20) = 0
triggerall = statetype != A && !AIlevel && command = "ashuraHit"
trigger1 = ctrl || (stateno = [100, 101]) || stateno = 106  

[State -1, Carga]
type = ChangeState
value = 265
triggerall = power !=powermax &&  statetype != A && !AIlevel && command = "start"
trigger1 = ctrl || (stateno = [100, 101]) || stateno = 106  



;===============================================================================
;----------------------------------BASICS--------------------------------------
;===============================================================================
[State -1, A]
type = ChangeState
value = 200
triggerall = statetype !=A && !AIlevel && command = "a"
trigger1 =  ctrl || (stateno = [100, 101]) || stateno = 106  

[State -1, B]
type = ChangeState
value =210
triggerall = statetype != A && !AIlevel && command = "b"
trigger1 = ctrl || (stateno = [100, 101]) || stateno = 106  

[State -1, C]
type = ChangeState
value = 220
triggerall = statetype != A && !AIlevel && command = "c"
trigger1 = ctrl || (stateno = [100, 101]) || stateno = 106  

[State -1, X]
type = ChangeState
value = 224
triggerall = statetype != A && !AIlevel && command = "x"
trigger1 = ctrl || (stateno = [100, 101]) || stateno = 106   
;---
[State -1, A air]
type = ChangeState
value = 230
triggerall =  statetype = A && !AIlevel && command = "a"
trigger1 =   ctrl || stateno = 108 || stateno = 109

[State -1, B air]
type = ChangeState
value = 240
triggerall = statetype = A && !AIlevel && command = "b"
trigger1 = ctrl || stateno = 108 || stateno = 109

[State -1, C air]
type = ChangeState
value = 250
triggerall =   statetype = A  &&  !AIlevel  && command = "c"
trigger1 = ctrl || stateno = 108 || stateno = 109

[State -1, Y air]
type = ChangeState
value = 270
triggerall =  var(40)=0
triggerall =   statetype = A  &&  !AIlevel  && command = "y" 
trigger1 = ctrl || stateno = 108 || stateno = 109

[State -1, Z air]
type = ChangeState
value = 280
triggerall =   statetype = A  &&  !AIlevel && command = "z"
trigger1 = ctrl || stateno = 108 || stateno = 109

[State -1, X air]
type = ChangeState
value = 255
triggerall =   statetype = A  &&  !AIlevel && command = "x" 
trigger1 = ctrl || stateno = 108 || stateno = 109




;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;===============================================================================
;--------------------------------------AI--------------------------------------
;===============================================================================
;===============================================================================
;---------------------------- Inteligencia Artificial  -------------------------
;===============================================================================
[State -1, condition AI]
type = VarSet
trigger1 = 1
var(1) = 0

[State -1, condition AI]
type = VarSet
trigger1 =  AIlevel
trigger1 =  numenemy
trigger1 =  roundstate = 2
trigger1 =  statetype !=A
trigger1 =  p2statetype !=L
var(1) = 1
; 
;-------------------------------------------------------------------------------
; IA de Defensa
[State -1, Guard]
type = ChangeState
value = 120
trigger1 = AIlevel && numenemy
trigger1 = roundstate = 2 && inguarddist
trigger1 = ctrl && (stateno != [120, 155])
trigger1 =  p2bodydist x >= 40
trigger1 = !(enemynear, hitdefattr = SCA, AT) && (enemynear, time < 120)
trigger1 = statetype != A || p2statetype = A
trigger1 = ifelse(statetype = A, ((var(3) != [1, 2]) || stateno = 5210), 1)
trigger1 = random < (ifelse((p2stateno = [200, 699]), 100, ifelse((p2stateno = [1000, 2999]), 333, 1000)) * (AIlevel **  2 / 64.0))




;===============================================================================
;--------------------------------- DESPERATE --------------------------------------
;===============================================================================
[State -1, Ashura Makyuusen]
type = ChangeState
triggerall = var(1) = 1  && power >= 4000 && life < 300  && random < (800 * (AIlevel **  2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)  && (p2bodydist x < 200) && (p2StateType !=A)
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9)
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7)
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 3800


;===============================================================================
;---------------------------------ULTIMATE--------------------------------------
;===============================================================================
[State -1, Daisen Sekai]
type = ChangeState
triggerall = var(1) = 1  && power >= 4000 && random < (250 * (AIlevel **  2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)  && (p2bodydist x < 150) && (p2StateType !=A)  
trigger2= (stateNo=200) && (movehit && time>=7)
trigger3= (stateNo=201) && (movehit && time>=6)
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9)
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12)
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30)
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25)
value = 3000
;
[State -1, Daishinkan]
type = ChangeState
triggerall = var(1) = 1  && power >= 3500  && random < (150 * (AIlevel **  2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)   &&(p2bodydist x < 100) && (p2StateType !=A)
trigger2= (stateNo=200) && (movehit && time>=7)
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12)
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30)
trigger12= (stateNo=205) && (movehit && time>=7)
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 3710



;;;===============================================================================
;;;--------------------------------- SUPER --------------------------------------
;;;===============================================================================
[State -1, Rokudou No Tsuji]
type = ChangeState
triggerall = var(1) = 1  && power >= 3000 && random <  (70 * (AIlevel **  2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)  &&(p2bodydist x < 250)&& (p2StateType !=A)   
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10)
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 3510
;;
[State -1, Ashura Ichibugin]
type = ChangeState
triggerall = var(1) = 1  && power >= 3000 && random <  (70 * (AIlevel **  2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)   &&(p2bodydist x < 250) && (p2StateType !=A)   
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9)
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 3100
;;------
;
[State -1, Kokujou Ootatsumaki]
type = ChangeState
triggerall = var(1) = 1  && power >= 2500 && random < (13 * (AIlevel **  2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)   &&(p2bodydist x < 110) && (p2StateType !=A)   
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 3200

[State -1, Rengoku Onigiri]
type = ChangeState
triggerall = power >= 2500 &&  var(1) = 1 && random <(18 * (AIlevel **  2 / 64.0))
trigger1 =(ctrl || stateno = 101 || stateno = 106)  &&(p2bodydist x < 220) && (p2StateType !=A) 
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value=3410
;

[State -1, Shi Shishi sonson]
type = ChangeState
triggerall = var(1) = 1  && power >= 2500 && random < (10 * (AIlevel **  2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)  &&(p2bodydist x < 220) && (p2StateType !=A)  
trigger2= (stateNo=200) && (movehit && time>=7)
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 3600

[State -1, Hiryuu Kaen]
type = ChangeState
triggerall = var(1) = 1  && power >= 2000 && random < (13 * (AIlevel **  2 / 64.0))
trigger1 = ctrl && (P2bodydist x <400 && P2bodydist x >150) 
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9)
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 3310




;;;;===============================================================================
;;;;---------------------------------SANTORYU--------------------------------------
;;;;===============================================================================
[State -1, Dai Butsu Giri]
type = ChangeState
triggerall = power >= 1000 &&  var(1) = 1 && random < (8 * (AIlevel ** 2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)  && (p2bodydist x =[100,300])
trigger2= (stateNo=200) && (movehit && time>=7)
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9)
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12)
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30)
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 1900
;
[State -1, 1080 Pound Hou ]
type = ChangeState
triggerall =  power >= 2000 &&  var(1) = 1 &&  random < (20 * (AIlevel ** 2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)   && ((p2bodydist x = [200,300]) ||( p2StateType=L && p2bodydist x >70))
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12)
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15)
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25)
trigger14= (stateNo=1602 || stateNo=1802)  && movehit 
value = 2400
;
[State -1, 108 Pound Hou ]
type = ChangeState
triggerall =  power >= 1000 &&  var(1) = 1 &&  random < (20 * (AIlevel ** 2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)  && ((p2bodydist x = [200,300]) ||( p2StateType=L &&p2bodydist x >70))
trigger2= (stateNo=200) && (movehit && time>=7)
trigger3= (stateNo=201) && (movehit && time>=6)
trigger4= (stateNo=202) && (movehit && time>=10)
trigger5= (stateNo=210) && (movehit && time>=9)
trigger6= (stateNo=211) && (movehit && time>=9)
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12)
trigger9= (stateNo=222) && (movehit && time>=7)
trigger10= (stateNo=223) && (movehit && time>=15)
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7)
trigger13= (stateNo=214) && (movehit && time>=25) 
trigger14= (stateNo=1602 || stateNo=1802)  && movehit 
value = 1150

[State -1, Ultra Tora Gari]
type = ChangeState
triggerall = power >= 1000 &&  var(1) = 1 &&  random < (10 * (AIlevel ** 2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)  && (p2bodydist x =[0,90]) 
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9)
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30)
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 2300

[State -1, Nigori Zake]
type = ChangeState
triggerall = power >= 1000
triggerall = AIlevel && numenemy && roundstate = 2 && random < (10 * (AIlevel ** 2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)   && (p2bodydist x =[120,240])&&(p2bodydist y = [ -50, 0])
trigger2= (stateNo=200) && (movehit && time>=7)
trigger3= (stateNo=201) && (movehit && time>=6)
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9)
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7)
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
trigger14 = (stateNo=225) && (time > 32 && movehit) 
trigger15 = (stateNo=250) && (time > 10  && movehit) 
trigger16 = (stateNo=292) && (time > 10  && movehit) 
trigger17 = (stateNo=2301) && (time > 27 && movehit) 
value = 1300

[State -1, Ushi Bari]
type = ChangeState
triggerall = power >= 1500 &&  var(1) = 1 && random < (12 * (AIlevel ** 2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)  && (p2bodydist x =[30,200]) 
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 1600

[State -1, Onigiri]
type = ChangeState
triggerall = power >= 1000 &&  var(1) = 1 && random < (30 * (AIlevel ** 2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)   &&( (p2bodydist x =[170,200]) ||( p2StateType=L && p2bodydist x >80))
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10)
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 1700

[State -1, Hyou Kin Dama]
type = ChangeState
triggerall = power >= 1500  &&  var(1) = 1 &&  random < (15 * (AIlevel ** 2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)   &&  p2bodydist x <=150
trigger2= (stateNo=200) && (movehit && time>=7)
trigger3= (stateNo=201) && (movehit && time>=6)
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9)
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25)
trigger14= (stateno = 2000) && (movehit && time=50)
value = 1800

[State -1, Tatsumaki]
type = ChangeState
triggerall = power >= 500 &&  var(1) = 1 &&  random < (15 * (AIlevel ** 2 / 64.0))
trigger1 =  (ctrl || stateno = 101 || stateno = 106)   && p2bodydist x <65  
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30)
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 2000

[State -1, Yasha Karasu]
type = ChangeState
triggerall =   var(1) = 1 && random < (3 * (AIlevel ** 2 / 64.0))
trigger1 =(ctrl || stateno = 101 || stateno = 106)   && p2bodydist x <=120  
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 2202

[State -1, Gazami Dori]
type = ChangeState
triggerall =   var(1) = 1 && random < (4 * (AIlevel ** 2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)  && p2bodydist x <=120 
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 2100


;===============================================================================
;----------------------------------NITORYU--------------------------------------
;===============================================================================
[State -1, 72 Pound Hou ]
type = ChangeState
triggerall = power >= 500 &&  var(1) = 1 && random < (20 * (AIlevel ** 2 / 64.0))
trigger1 =(ctrl || stateno = 101 || stateno = 106)  && ((p2bodydist x = [200,300]) ||( p2StateType=L &&p2bodydist x >70))
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9)
trigger8= (stateNo=220) && (movehit && time>=12)
trigger9= (stateNo=222) && (movehit && time>=7)
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 1140
;
[State -1, Nigiri Combo ]
type = ChangeState
triggerall = power >= 1500 &&  var(1) = 1 &&  random < (10 * (AIlevel ** 2 / 64.0))
trigger1 =(ctrl || stateno = 101 || stateno = 106)   && p2bodydist x <=200
trigger2= (stateNo=200) && (movehit && time>=7)
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 1400
;
[State -1, Rashoumon]
type = ChangeState
triggerall =  power >= 800 &&  var(1) = 1 &&  random < (15 * (AIlevel ** 2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)  && (p2bodydist x =[100,180])
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 1500

[State -1, Maguma]
type = ChangeState
triggerall =   var(1) = 1 && random < (8 * (AIlevel ** 2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)   && p2bodydist x <=100 
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 214



;===============================================================================
;----------------------------------ITTORYU--------------------------------------
;===============================================================================
[State -1, Yakkoudori]
type = ChangeState
triggerall = power >= 300 &&  var(1) = 1 && p2bodydist x >=130 &&  random < (18 * (AIlevel ** 2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)   
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 1000
;
[State -1, 360 Pound Hou ]
type = ChangeState
triggerall =  power >= 1500  &&  var(1) = 1 &&  random < (50 * (AIlevel ** 2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)   && ((p2bodydist x = [200,300])||( p2StateType=L && p2bodydist x >70)) 
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9)
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7)
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 1100
;
[State -1, Shishi Sonson]
type = ChangeState
triggerall =  power >= 500 &&  var(1) = 1 && random < (15 * (AIlevel ** 2 / 64.0))
trigger1 = (ctrl || stateno = 101 || stateno = 106)   && p2bodydist x <=120 
trigger2= (stateNo=200) && (movehit && time>=7)
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10)
trigger5= (stateNo=210) && (movehit && time>=9)
trigger6= (stateNo=211) && (movehit && time>=9) 
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7)
trigger10= (stateNo=223) && (movehit && time>=15)
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 1200

[State -1, Needle]
type = ChangeState
triggerall =   var(1) = 1 && random < (8 * (AIlevel ** 2 / 64.0))
trigger1 =(ctrl || stateno = 101 || stateno = 106)  && p2bodydist x <=90 
trigger2= (stateNo=200) && (movehit && time>=7) 
trigger3= (stateNo=201) && (movehit && time>=6) 
trigger4= (stateNo=202) && (movehit && time>=10) 
trigger5= (stateNo=210) && (movehit && time>=9) 
trigger6= (stateNo=211) && (movehit && time>=9)
trigger7= (stateNo=212) && (movehit && time>=9) 
trigger8= (stateNo=220) && (movehit && time>=12) 
trigger9= (stateNo=222) && (movehit && time>=7) 
trigger10= (stateNo=223) && (movehit && time>=15) 
trigger11= (stateNo=263) && (movehit && time>=30) 
trigger12= (stateNo=205) && (movehit && time>=7) 
trigger13= (stateNo=214) && (movehit && time>=25) 
value = 205

;======================



;===============================================================================
;--------------------------------- MOVEMENT ------------------------------------
;===============================================================================
[State -1, Dash Forward]
type = ChangeState
value = 100
trigger1 = AIlevel && numenemy
trigger1 = roundstate = 2 && statetype = S
trigger1 = ctrl && (stateno != [100,109])
trigger1 = (enemynear, movetype != A) && p2bodydist x >= 160 && random < (38 * (AIlevel ** 2 / 64.0))

[State -1, Dash Forward (air)]
type = ChangeState
value = 108
trigger1 = AIlevel && numenemy
trigger1 = roundstate = 2 && statetype = A
trigger1 = ctrl && (stateno != [100,109])
trigger1 = (enemynear, movetype != A) && p2bodydist x >= 160 && random < (38 * (AIlevel ** 2 / 64.0))

[State -1, Run Back]
type = ChangeState
value = 105
triggerall = AIlevel && numenemy
triggerall = roundstate = 2 && statetype = S
triggerall = ctrl && (stateno != [100,109])
trigger1 = (enemynear, movetype = A) && backedgedist >= 80 && (p2bodydist x = [80, 120]) && (enemynear, vel x)
trigger1 = random < (ifelse((enemynear, hitdefattr = SC, AT), 250, 150) * (AIlevel ** 2 / 64.0))
trigger2 = (p2bodydist x = [0, 80]) && backedgebodydist >= 80
trigger2 = enemynear, stateno = 5120 && enemynear, animtime = -3 && random < (150 * (AIlevel ** 2 / 64.0))

[State -1, Run Back (air)]
type = ChangeState
value = 109
triggerall = AIlevel && numenemy
triggerall = roundstate = 2 && statetype = A
triggerall = ctrl &&  (stateno != [100,109])
trigger1 = (enemynear, movetype = A) && backedgedist >= 80 && (p2bodydist x = [80, 120]) && (enemynear, vel x)
trigger1 = random < (ifelse((enemynear, hitdefattr = SC, AT), 250, 150) * (AIlevel ** 2 / 64.0))
trigger2 = (p2bodydist x = [0, 80]) && backedgebodydist >= 80
trigger2 = enemynear, stateno = 5120 && enemynear, animtime = -3 && random < (150 * (AIlevel ** 2 / 64.0))

[State -1, Fall Recovery]
type = changestate
value = 5210
trigger1 = AIlevel && numenemy
trigger1 = roundstate = 2 && alive
trigger1 = stateno = 5050 && canrecover
trigger1 = vel y > 0 && pos y < -20
trigger1 = random < (150 * (AIlevel ** 2 / 64.0))

[State -1, Fall Recovery]
type = changestate
value = 5200
trigger1 = AIlevel && numenemy
trigger1 = roundstate = 2 && alive
trigger1 = stateno = 5050 && gethitvar(fall.recover)
trigger1 = vel y > 0 && pos y >= -20
trigger1 = random < (250 * (AIlevel ** 2 / 64.0))

[State -1, Jump]
type = ChangeState
value = 40
trigger1 = AIlevel && numenemy
trigger1 = roundstate = 2 && statetype != A && ctrl
trigger1 = p2statetype != L
trigger1 = enemynear, movetype = A && p2bodydist x < 160 && enemynear, hitdefattr = SC, AT

[State -1, taunt]
type = ChangeState
value = 198
triggerall = AIlevel && numenemy
triggerall = statetype != A && life >= 0.5 * lifemax
triggerall = (enemynear, life) <= 0.5 * (enemynear, lifemax)
trigger1 = ctrl
trigger1 = p2dist x >= 160 && !(enemynear, ctrl)
trigger1 = (enemynear, movetype = H) && (enemynear, hitfall) && random < (100 * (AIlevel ** 2 / 64.0))

[State -1, Throw]
type = ChangeState
value =290
triggerall =  var(1) = 1
triggerall = p2statetype != A && p2statetype != L && p2movetype != H
triggerall = (p2dist x = [0, 35]) && p2dist y = 0
triggerall = p2stateno != [3000, 4999]
trigger1 = (ctrl || stateno = 101)  && random < (250 * (AIlevel ** 2 / 64.0))
trigger2 = ctrl && (p2stateno = [120, 140]) && random < (500 * (AIlevel ** 2 / 64.0))

[State -3, ashura hit]
type = ChangeState
value = 263;
triggerall = p2stateno != [3000, 4999]
triggerall =  var(1) = 1 && var(20) = 0
trigger1 =(ctrl || stateno = 101 || stateno = 106) &&  (p2bodydist x =[0,45])  &&  random < (20 * (AIlevel ** 2 / 64.0))

[State -1, Carga]
type = ChangeState
value = 195
triggerall = power !=powermax &&  statetype != A && !AIlevel && command = "start"
trigger1 = ctrl || (stateno = [100, 101]) || stateno = 106  



;===============================================================================
;--------------------------------- BASICS --------------------------------------
;===============================================================================
[State 3600,Shi-Shishi Sonson]
type=ChangeState
TriggerALL=Power>=1000
TriggerALL=AILevel=0&&Command="Shi-Shishi Sonson"
TriggerALL=StateType!=A
TriggerALL=MoveHit
Trigger1=(StateNo=[200,290])
Trigger2=(StateNo=[300,390])
Trigger3=(StateNo=[400,490])
value=3600

[State 1800,Hyou Kin Dama]
type=ChangeState
TriggerALL=Power>=1000
TriggerALL=AILevel=0&&Command="Hyou Kin Dama"
TriggerALL=StateType!=A
TriggerALL=MoveHit
Trigger1=(StateNo=[200,290])
Trigger2=(StateNo=[300,390])
Trigger3=(StateNo=[400,490])
value=1800

[State 3410,Rengoku Onigiri]
type=ChangeState
TriggerALL=Power>=1000
TriggerALL=AILevel=0&&Command="Rengoku Onigiri"
TriggerALL=StateType!=A
TriggerALL=MoveHit
Trigger1=(StateNo=[200,290])
Trigger2=(StateNo=[300,390])
Trigger3=(StateNo=[400,490])
value=3410

[State 3100,Ashura Ichibugin]
type=ChangeState
TriggerALL=Power>=1000
TriggerALL=AILevel=0&&Command="Ashura Ichibugin"
TriggerALL=StateType!=A
TriggerALL=MoveHit
Trigger1=(StateNo=[200,290])
Trigger2=(StateNo=[300,390])
Trigger3=(StateNo=[400,490])
value=3100

[State 3510,Rokudou no Tsuji]
type=ChangeState
TriggerALL=Power>=1000
TriggerALL=AILevel=0&&Command="Rokudou no Tsuji"
TriggerALL=StateType!=A
TriggerALL=MoveHit
Trigger1=(StateNo=[200,290])
Trigger2=(StateNo=[300,390])
Trigger3=(StateNo=[400,490])
value=3510

[State 3000,Daisen Sekai]
type=ChangeState
TriggerALL=Power>=1000
TriggerALL=AILevel=0&&Command="Daisen Sekai"
TriggerALL=StateType!=A
TriggerALL=MoveHit
Trigger1=(StateNo=[200,290])
Trigger2=(StateNo=[300,390])
Trigger3=(StateNo=[400,490])
value=3000

[State 3800,Ashura Makyuusen]
type=ChangeState
TriggerALL=Power>=1000
TriggerALL=AILevel=0&&Command="Ashura Makyuusen"
TriggerALL=StateType!=A
TriggerALL=MoveHit
Trigger1=(StateNo=[200,290])
Trigger2=(StateNo=[300,390])
Trigger3=(StateNo=[400,490])
value=3800

[State 1600,Ushi Bari]
type=ChangeState
TriggerALL=Power>=1000
TriggerALL=AILevel=0&&Command="Ushi Bari"
TriggerALL=StateType!=A
TriggerALL=MoveHit
Trigger1=(StateNo=[200,290])
Trigger2=(StateNo=[300,390])
Trigger3=(StateNo=[400,490])
value=1600

[State 1300,Nigori Zake]
type=ChangeState
TriggerALL=Power>=1000
TriggerALL=AILevel=0&&Command="Nigori Zake"
TriggerALL=StateType!=A
TriggerALL=MoveHit
Trigger1=(StateNo=[200,290])
Trigger2=(StateNo=[300,390])
Trigger3=(StateNo=[400,490])
value=1300

[state 0]
type=poweradd
triggerall=roundstate=2
triggerall=(stateno!=190)&&(stateno!=[1000,1700])&&(stateno!=[3000,3999])
trigger1=1
value=cond(teammode=simul,(cond((ailevel>0),cond((movetype=h),4,3),2)/2),cond((ailevel>0),cond((movetype=h),4,3),2))

[State -1, A]
type = ChangeState
value = 200
triggerall =  var(1) = 1
triggerall = (p2bodydist x = [0,30]) && (p2dist y = [-50,50]) && p2statetype != L
triggerall = (enemynear, const(size.head.pos.y) <= -40) || (enemynear, statetype = A)
trigger1 = (ctrl || (stateno = [100, 101]) || stateno = 106) && random < (600 * (AIlevel ** 2 / 64.0))
trigger2 =  (stateNo=205) && (movehit && time>=7) && random < (100 * (AIlevel ** 2 / 64.0))
trigger3 = (stateNo=214) && (movehit && time>=25) && random < (300 * (AIlevel ** 2 / 64.0))

[State -1, A-combo]
type = ChangeState
value = ifelse(random%2,201,ifelse(random%2,210,ifelse(random%2,220,ifelse(random%2,224,263))))
triggerall =  var(1) = 1 &&   stateno = 200
trigger1 = movehit && time >7 && random < (600 * (AIlevel ** 2 / 64.0))

[State -1, AA-combo]
type = ChangeState
value = ifelse(random%2,202,ifelse(random%2,210,ifelse(random%2,220,ifelse(random%2,224,263))))
triggerall =  var(1) = 1 &&   stateno = 201
trigger1 = movehit && time > 6 && random < (600 * (AIlevel ** 2 / 64.0))

[State -1, AAA-combo]
type = ChangeState
value =  ifelse(random<500,210,220) 
triggerall =  var(1) = 1 &&   stateno = 202
trigger1 = movehit && time > 10 && random < (600 * (AIlevel ** 2 / 64.0))

;;;;----------------
[State -1, B]
type = ChangeState
value = 210
triggerall =  var(1) = 1
triggerall = (p2bodydist x = [0,30]) && (p2dist y = [-50,50]) && p2statetype != L
triggerall = (enemynear, const(size.head.pos.y) <= -40) || (enemynear, statetype = A)
trigger1 = (ctrl || (stateno = [100, 101]) || stateno = 106) && random < (630 * (AIlevel ** 2 / 64.0))
trigger2 = (stateNo=214) && (movehit && time>=25) && random < (300 * (AIlevel ** 2 / 64.0))
trigger3 =  (stateNo=205) && (movehit && time>=7) && random < (100 * (AIlevel ** 2 / 64.0))

[State -1, B-combo]
type = ChangeState
value = ifelse(random%2,211,ifelse(random%2,200,ifelse(random%2,220,ifelse(random%2,224,263))))
triggerall =  var(1) = 1 && stateno = 210
trigger1 = movehit  && time > 9 && random < (630 * (AIlevel ** 2 / 64.0))

[State -1, BB-combo]
type = ChangeState
value = ifelse(random%2,212,ifelse(random%2,200,ifelse(random%2,220,ifelse(random%2,224,263))))
triggerall =  var(1) = 1 && stateno = 211
trigger1 = movehit  && time > 9 && random < (630 * (AIlevel ** 2 / 64.0))

[State -1, BBB-combo]
type = ChangeState
value = ifelse(random<500,200,220)
triggerall =  var(1) = 1 && stateno = 212
trigger1 = movehit  && time > 9 && random < (630 * (AIlevel ** 2 / 64.0))


;;;;------------
[State -1, C]
type = ChangeState
value = 220
triggerall =  var(1) = 1
triggerall = (p2bodydist x = [0,40]) && (p2dist y = [-50,50]) && p2statetype != L
triggerall = (enemynear, const(size.head.pos.y) <= -40) || (enemynear, statetype = A)
trigger1 = (ctrl || (stateno = [100, 101]) || stateno = 106) && random < (600 * (AIlevel ** 2 / 64.0))
trigger2 = (stateNo=214) && (movehit && time>=25) && random < (300 * (AIlevel ** 2 / 64.0))
trigger3 =  (stateNo=205) && (movehit && time>=7) && random < (100 * (AIlevel ** 2 / 64.0))

[State -1, C-combo]
type = ChangeState
triggerall =  var(1) = 1 && stateno = 220
trigger1 = movehit && time >= 6 && random < (680 * (AIlevel ** 2 / 64.0)) 
value = ifelse(random%2,222,ifelse(random%2,200,ifelse(random%2,210,263)))

[State -1, CC-combo]
type = ChangeState
triggerall =  var(1) = 1 && stateno = 222
trigger1 = movehit && time >= 6 && random < (680 * (AIlevel ** 2 / 64.0)) 
value = ifelse(random%2,223,ifelse(random%2,200,ifelse(random%2,210,263)))

[State -1, CCC-combo]
type = ChangeState
triggerall =  var(1) = 1 && stateno = 223
trigger1 = movehit && time >= 6 && random < (680 * (AIlevel ** 2 / 64.0)) 
value = ifelse(random<500,200,210)

[State -1, X]
type = ChangeState
triggerall =  var(1) = 1 && (stateno = 220 || stateno = 222 || stateno = 223)
trigger1 = movehit && time >= 6 && random < (350 * (AIlevel ** 2 / 64.0)) 
value = 225

;;;---------------
[State -1, A air]
type = ChangeState
value = 230
triggerall = AIlevel && numenemy && roundstate = 2 
trigger1 = ctrl &&(stateno=50 || stateno = 108 || stateno = 109)&& p2bodydist x<30 && random < (50 * (AIlevel ** 2 / 64.0))

[State -1, B air]
type = ChangeState
value = 240
triggerall = AIlevel && numenemy && roundstate = 2 
trigger1 =ctrl  && (stateno=50 || stateno = 108 || stateno = 109)&& p2bodydist x<30 && random < (50 * (AIlevel ** 2 / 64.0))

[State -1, C air]
type = ChangeState
value = 250
triggerall = AIlevel && numenemy && roundstate = 2 
trigger1 = ctrl  && (stateno=50 || stateno = 108 || stateno = 109) && p2bodydist x<50 && random < (50 * (AIlevel ** 2 / 64.0))
trigger2 = stateno = 225 && movehit && time >= 31  && random < (150 * (AIlevel ** 2 / 64.0))

[State -1, Y air]
type = ChangeState
value = 270
triggerall = AIlevel && numenemy && roundstate = 2 
trigger1 = ctrl  && (stateno=50 || stateno = 108 || stateno = 109) && p2bodydist x<20 && random < (50 * (AIlevel ** 2 / 64.0))
trigger2 = stateno = 225 && movehit && time >= 43  && random < (650 * (AIlevel ** 2 / 64.0))

[State -1, Z air]
type = ChangeState
value = 280
triggerall = AIlevel && numenemy && roundstate = 2 
trigger1 = ctrl  && (stateno=50 || stateno = 108 || stateno = 109) && p2bodydist x<25 && random < (30 * (AIlevel ** 2 / 64.0))
trigger2 = stateno = 225 && movehit && time >= 38  && random < (550 * (AIlevel ** 2 / 64.0))

[State -1, X air]
type = ChangeState
value = 255
triggerall = AIlevel && numenemy && roundstate = 2 
trigger1 = ctrl  && (stateno=50 || stateno = 108 || stateno = 109) && p2bodydist x<25 && random < (30 * (AIlevel ** 2 / 64.0))
trigger2 = stateno = 225 && movehit && time >= 43  && random < (800 * (AIlevel ** 2 / 64.0))

[State -1, Multiple Slashes]
type = ChangeState
value = 285
triggerall = AIlevel && numenemy && roundstate = 2 
trigger1 = ctrl  && (stateno=50 || stateno = 108 || stateno = 109) && p2bodydist x<25 && random < (50 * (AIlevel ** 2 / 64.0))
;;------------

