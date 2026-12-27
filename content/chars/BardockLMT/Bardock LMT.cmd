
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
[Command]
name ="sp6"
command =D,B,a
time =20
[Command]
name ="sp5"
command =D,B,b
time =20
[Command]
name ="sp4"
command =D,B,c
time =20
[Command]
name ="sp3"
command =D,F,c
time =20
[Command]
name ="sp2"
command =D,F,a
time =20
[Command]
name ="sp1"
command =D,F,b
time =20
;-| Special Motions |------------------------------------------------------
[Command]
name ="BURST"
command =a+b
time =20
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

;---------------------------------------------------------------------------
; 2. State entry
; --------------

; Don't remove the following line. It's required by the CMD standard.
[Statedef -1]
[State 0, Helper]
type = Helper
triggerall=roundstate=2
triggerall=numhelper(269)=0
trigger1=command="holdfwd"&&command="z"&&!AIlevel
trigger2=ctrl&&Random<AILevel*5&&AIlevel
helpertype = normal ;player
name ="gini" 
ID =269
stateno =269
pos =-40,0
postype = p1    ;p2,front,back,left,right
facing =1
ownpal =1
size.xscale =const(size.xscale) 
size.yscale =const(size.yscale) 
;===========================================================================
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
[State -1,ssj]
type =ChangeState
value =199
triggerall=roundstate=2
triggerall=alive&&numenemy
triggerall=movetype!=H
triggerall=var(13)!=0
triggerall=stateno!=199
trigger1= ctrl||stateno=0||stateno=10||stateno=11||stateno=12||stateno=20||stateno=100||stateno=105||stateno=50||stateno=195
trigger1=fvar(5)<=0
trigger2=command="holddown"
trigger2=command="z"&&!AIlevel&&ctrl
;---------------------------------------------------------------------------
;ssj
[State -1,ssj]
type =ChangeState
value =198
triggerall=stateno!=199
triggerall=var(14)=1
triggerall=var(13)<3;||fvar(5)>=0.2&&var(13)=1||fvar(5)>=0.3&&var(13)=2
triggerall=roundstate=2
triggerall=alive&&numenemy
triggerall=statetype!=A
triggerall=movetype!=H
triggerall=stateno!=198
trigger1 =command="holddown"
trigger1 =command="s"&&!AIlevel
trigger1 = ctrl
trigger2=ctrl&&Random<AILevel*20&&AIlevel&&pos y>-1
;---------------------------------------------------------------------------
;ssj
[State -1,ssj]
type =ChangeState
value =197
triggerall=stateno!=199
triggerall=var(13)=0&&var(14)=0
triggerall=fvar(5)>=0.50
triggerall=roundstate=2
triggerall=alive&&numenemy
triggerall=statetype!=A
triggerall=movetype!=H
triggerall=stateno!=197
trigger1 =command="holddown"
trigger1 =command="s"&&!AIlevel
trigger1 = ctrl
trigger2=ctrl&&Random<AILevel*60&&AIlevel&&pos y>-1
;trigger3=p2statetype=L&&Random<AILevel*90&&numtarget&&ctrl&&p2bodydist x <60
;trigger4=numtarget(540)>=1&&pos y >=0&&p2bodydist x <60&&AIlevel&&stateno=563&&p2bodydist y >-110
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;sp11
[State -1,sp11]
type =ChangeState
value =590
triggerall=var(13)!=3
triggerall=stateno!=199&&stateno!=550&&stateno!=551&&stateno!=590&&stateno!=591&&stateno!=592&&stateno!=593
triggerall=stateno!=198&&stateno!=197&&stateno!=194
triggerall=power>5000
triggerall=roundstate=2
triggerall=alive&&numenemy
triggerall=movetype!=H&&numtarget(590)=0
triggerall=stateno!=590
trigger1 =command="y"&&!AIlevel
trigger1 = ctrl
trigger2=ctrl&&Random<AILevel*30&&p2bodydist y >-160&&AIlevel&&p2bodydist y <40
;trigger3=p2statetype=L&&Random<AILevel*90&&numtarget&&ctrl&&p2bodydist x <60
;trigger4=numtarget(540)>=1&&pos y >=0&&p2bodydist x <60&&AIlevel&&stateno=546&&p2bodydist y >-110
;trigger2 = enemynear,hitdefattr = SCA, AA, HA, SP, SA&&AIlevel&&inguarddist
;---------------------------------------------------------------------------
;sp10
[State -1,sp10]
type =ChangeState
value =580
triggerall=var(13)=3
triggerall=stateno!=199&&stateno!=550&&stateno!=551&&stateno!=590&&stateno!=591&&stateno!=592&&stateno!=593
triggerall=stateno!=198&&stateno!=197&&stateno!=194
triggerall=power>5000
triggerall=roundstate=2
triggerall=alive&&numenemy
triggerall=movetype!=H&&numtarget(580)=0
triggerall=stateno!=580
trigger1 =command="c"&&command="holddown"&&!AIlevel
trigger1 = ctrl
trigger2=ctrl&&Random<AILevel*10&&p2bodydist y >-160&&AIlevel&&p2bodydist y <40
;trigger3=p2statetype=L&&Random<AILevel*90&&numtarget&&ctrl&&p2bodydist x <60
;trigger4=numtarget(540)>=1&&pos y >=0&&p2bodydist x <60&&AIlevel&&stateno=546&&p2bodydist y >-110
;trigger2 = enemynear,hitdefattr = SCA, AA, HA, SP, SA&&AIlevel&&inguarddist
;---------------------------------------------------------------------------
;sp9
[State -1,sp9]
type =ChangeState
value =575
triggerall=var(13)=3
triggerall=stateno!=199&&stateno!=550&&stateno!=551&&stateno!=590&&stateno!=591&&stateno!=592&&stateno!=593
triggerall=stateno!=198&&stateno!=197&&stateno!=194
triggerall=power>5000
triggerall=roundstate=2
triggerall=alive&&numenemy
triggerall=movetype!=H&&numtarget(575)=0
triggerall=stateno!=575
trigger1 =command="b"&&command="holddown"&&!AIlevel
trigger1 = ctrl
trigger2=ctrl&&Random<AILevel*10&&p2bodydist y >-160&&AIlevel&&p2bodydist y <40
;trigger3=p2statetype=L&&Random<AILevel*90&&numtarget&&ctrl&&p2bodydist x <60
;trigger4=numtarget(540)>=1&&pos y >=0&&p2bodydist x <60&&AIlevel&&stateno=546&&p2bodydist y >-110
;trigger2 = enemynear,hitdefattr = SCA, AA, HA, SP, SA&&AIlevel&&inguarddist
;sp8
[State -1,sp8]
type =ChangeState
value =570
triggerall=var(13)=3
triggerall=stateno!=199&&stateno!=550&&stateno!=551&&stateno!=590&&stateno!=591&&stateno!=592&&stateno!=593
triggerall=stateno!=198&&stateno!=197&&stateno!=194
triggerall=power>5000
triggerall=roundstate=2
triggerall=alive&&numenemy
triggerall=movetype!=H&&numtarget(570)=0
triggerall=stateno!=570
trigger1 =command="a"&&command="holddown"&&!AIlevel
trigger1 = ctrl
trigger2=ctrl&&Random<AILevel*10&&p2bodydist y >-70&&p2bodydist y <40&&AIlevel&&p2bodydist x <60
trigger3=p2statetype=L&&Random<AILevel*90&&numtarget&&ctrl&&p2bodydist x <60&&p2bodydist y >-70
;trigger4=numtarget(540)>=1&&pos y >=0&&p2bodydist x <60&&AIlevel&&stateno=546&&p2bodydist y >-110
;trigger2 = enemynear,hitdefattr = SCA, AA, HA, SP, SA&&AIlevel&&inguarddist
;---------------------------------------------------------------------------
;sp7
[State -1,sp7]
type =ChangeState
value =550
triggerall=var(13)!=3
triggerall=stateno!=199&&stateno!=550&&stateno!=551&&stateno!=590&&stateno!=591&&stateno!=592&&stateno!=593
triggerall=stateno!=198&&stateno!=197&&stateno!=194
triggerall=power>5000
triggerall=roundstate=2
triggerall=alive&&numenemy
triggerall=statetype!=A
triggerall=movetype!=H&&numtarget(550)=0
triggerall=stateno!=550
trigger1 =command="x"&&!AIlevel
trigger1 = ctrl
trigger2=ctrl&&Random<AILevel*10&&p2bodydist y >-160&&AIlevel&&p2bodydist x <70&&pos y>-1
trigger3=p2statetype=L&&Random<AILevel*90&&numtarget&&ctrl&&p2bodydist x <60
;trigger4=numtarget(540)>=1&&pos y >=0&&p2bodydist x <60&&AIlevel&&p2bodydist y >-110;stateno=546&&
;trigger2 = enemynear,hitdefattr = SCA, AA, HA, SP, SA&&AIlevel&&inguarddist
;---------------------------------------------------------------------------
;sp6
[State -1,sp6]
type =ChangeState
value =540
triggerall=var(13)!=3
triggerall=stateno!=199&&stateno!=550&&stateno!=551&&stateno!=590&&stateno!=591&&stateno!=592&&stateno!=593
triggerall=stateno!=198&&stateno!=197&&stateno!=194
triggerall=power>1000
triggerall=roundstate=2
triggerall=alive&&numenemy
triggerall=statetype!=A
triggerall=movetype!=H&&numtarget(540)=0
triggerall=stateno!=540
trigger1 =command="sp6"&&!AIlevel
trigger1 = ctrl
trigger2=ctrl&&Random<AILevel*10&&p2bodydist y >-160&&AIlevel&&p2bodydist x <100&&pos y>-1
;---------------------------------------------------------------------------
;sp5
[State -1,sp5]
type =ChangeState
value =530
triggerall=stateno!=199&&stateno!=550&&stateno!=551&&stateno!=590&&stateno!=591&&stateno!=592&&stateno!=593
triggerall=stateno!=198&&stateno!=197&&stateno!=194
triggerall=var(13)!=3
triggerall=power>1000
triggerall=roundstate=2
triggerall=alive&&numenemy
;triggerall=statetype!=A
triggerall=movetype!=H
triggerall=stateno!=530
trigger1 =command="sp5"&&!AIlevel
trigger1 = ctrl
trigger2=ctrl&&Random<AILevel*80&&p2bodydist y >-60&&AIlevel&&inguarddist
;trigger3=p2statetype!=L&&Random<AILevel*90&&numtarget&&ctrl
trigger2 = enemynear,hitdefattr = SCA, AA, HA, SP, SA&&AIlevel&&inguarddist
trigger3 = enemynear,hitdefattr = SCA, AP, HP, HA&&AIlevel&&inguarddist
trigger3=ctrl&&Random<AILevel*80&&p2bodydist y >-60&&AIlevel&&inguarddist
trigger4 = (enemynear,numproj || (enemynear,numhelper && p2movetype != H))&&AIlevel&&inguarddist
trigger4=ctrl&&Random<AILevel*80&&p2bodydist y >-60&&AIlevel&&inguarddist
trigger5=inguarddist&&Random<AILevel*100
trigger5=stateno=[120,155]
trigger5=gethitvar(damage)
;trigger4=stateno=240&&movehit=1&&AIlevel&&Random<AILevel*90
;trigger5=(numtarget(501)>=1||numtarget(156)>=1||numtarget(507)>=1)&&AIlevel&&Random<AILevel*90&&numtarget(520)=0
;---------------------------------------------------------------------------
;sp4
[State -1,sp4]
type =ChangeState
value =525
triggerall=stateno!=199&&stateno!=550&&stateno!=551&&stateno!=590&&stateno!=591&&stateno!=592&&stateno!=593
triggerall=stateno!=198&&stateno!=197&&stateno!=194
triggerall=var(13)!=3
triggerall=power>1000
triggerall=roundstate=2
triggerall=alive&&numenemy
triggerall=statetype!=A
triggerall=movetype!=H
triggerall=stateno!=525
trigger1 =command="sp4"&&!AIlevel
trigger1 = ctrl
trigger2=ctrl&&Random<AILevel*30&&p2bodydist x >30&&p2bodydist y >-60
trigger3=p2statetype=L&&Random<AILevel*90&&numtarget&&ctrl
trigger4=stateno=531&&movehit=1&&AIlevel&&Random<AILevel*120&&pos y>-1
trigger5=(numtarget(531)>=1)&&AIlevel&&Random<AILevel*90&&numtarget(525)=0&&pos y>-1
;---------------------------------------------------------------------------
;sp3
[State -1,sp3]
type =ChangeState
value =520
triggerall=stateno!=199&&stateno!=550&&stateno!=551&&stateno!=590&&stateno!=591&&stateno!=592&&stateno!=593
triggerall=stateno!=198&&stateno!=197&&stateno!=194
triggerall=var(13)!=3
triggerall=power>1000
triggerall=roundstate=2
triggerall=alive&&numenemy
;triggerall=statetype!=A
triggerall=movetype!=H
triggerall=stateno!=520&&stateno!=521&&stateno!=516&&stateno!=510&&stateno!=515
trigger1 =command="sp3"&&!AIlevel
trigger1 = ctrl
trigger2=ctrl&&Random<AILevel*30&&p2bodydist x >30
trigger3=p2statetype=L&&Random<AILevel*90&&numtarget&&ctrl
trigger4=stateno=240&&movehit=1&&AIlevel&&Random<AILevel*90
trigger5=(numtarget(501)>=1||numtarget(156)>=1||numtarget(507)>=1)&&AIlevel&&Random<AILevel*90&&numtarget(520)=0
;---------------------------------------------------------------------------
;sp2
[State -1,sp2]
type =ChangeState
value =515
triggerall=stateno!=199&&stateno!=550&&stateno!=551&&stateno!=590&&stateno!=591&&stateno!=592&&stateno!=593
triggerall=stateno!=198&&stateno!=197&&stateno!=194
triggerall=var(13)!=3
triggerall=power>1000
triggerall=roundstate=2
triggerall=alive&&numenemy
;triggerall=statetype!=A
triggerall=movetype!=H
triggerall=stateno!=515&&stateno!=516&&stateno!=510
trigger1 =command="sp2"&&!AIlevel
trigger1 = ctrl
trigger2=ctrl&&Random<AILevel*30&&p2bodydist x >30
trigger3=p2statetype=L&&Random<AILevel*90&&numtarget&&ctrl
trigger4=stateno=240&&movehit=1&&AIlevel&&Random<AILevel*90
trigger5=(numtarget(501)>=1||numtarget(156)>=1||numtarget(507)>=1)&&AIlevel&&Random<AILevel*90&&numtarget(515)=0&&ctrl
;---------------------------------------------------------------------------
;sp1
[State -1,sp1]
type =ChangeState
value =510
triggerall=stateno!=199&&stateno!=550&&stateno!=551&&stateno!=590&&stateno!=591&&stateno!=592&&stateno!=593
triggerall=stateno!=198&&stateno!=197&&stateno!=194
triggerall=stateno!=199
triggerall=var(13)!=3
triggerall=power>1000
triggerall=roundstate=2
triggerall=alive&&numenemy
triggerall=statetype!=A
triggerall=movetype!=H
triggerall=stateno!=510&&stateno!=515&&stateno!=516
trigger1 =command="sp1"&&!AIlevel
trigger1 = ctrl
trigger2=ctrl&&Random<AILevel*30&&p2bodydist x >30
trigger3=p2statetype=L&&Random<AILevel*90&&numtarget&&ctrl
trigger4=stateno=240&&movehit=1&&AIlevel&&Random<AILevel*90
trigger5=(numtarget(501)>=1||numtarget(156)>=1||numtarget(507)>=1)&&AIlevel&&Random<AILevel*90&&numtarget(510)=0
;---------------------------------------------------------------------------
;power charge
[State -1,power charge]
type =ChangeState
value =195; 195
triggerall=stateno!=199
triggerall=roundstate=2
triggerall=alive
;triggerall=statetype!=A
triggerall=movetype!=H
triggerall=stateno!=195
triggerall=!AIlevel
trigger1 =command!="holddown"
trigger1 =command="hold_s"
;trigger1 = statetype != A
trigger1 = ctrl
; energ
[State -1,energ]
type =ChangeState
value =195
triggerall=stateno!=199
triggerall=roundstate=2
triggerall=stateno!=195
triggerall=AIlevel
triggerall=movetype!=H
triggerall=(enemynear,HitDefAttr!=SCA,NA,SA,HA,NP,SP,HP,NT,ST,HT)
triggerall=alive
triggerall=power!=powermax;<2000
;triggerall=statetype =S
trigger1=ctrl&&Random<AILevel*90&&p2bodydist x >60
trigger2=(stateno=100||stateno=0||stateno=20||stateno=50)&&Random<AILevel*80&&p2bodydist x >30
trigger3=(stateno=100||stateno=0||stateno=20||stateno=50)&&Random<AILevel*100&&p2statetype=L
;===========================================================================
;---------------------------------------------------------------------------

;===========================================================================
;---------------------------------------------------------------------------
; Run Fwd
[State -1, Run Fwd]
type = ChangeState
value = 100
triggerall=stateno!=199
triggerall=stateno!=100
triggerall=roundstate=2&&!AIlevel
trigger1 = command = "FF";||command="holdfwd"&&statetype=A
trigger1 = ctrl

;---------------------------------------------------------------------------
; Run Back
[State -1, Run Back]
type = ChangeState
value = 105
triggerall=stateno!=199
triggerall=stateno!=105
triggerall=roundstate=2&&!AIlevel
trigger1 = command = "BB";||command="holdback"&&statetype=A
trigger1 = ctrl

;---------------------------------------------------------------------------
;===========================================================================
;---------------------------------------------------------------------------
; Taunt
[State -1, Taunt]
type =null;ChangeState
value =510; 195
triggerall=stateno!=199
triggerall = command = "s";&&ailevel
triggerall=roundstate=2
;trigger1 = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
;1
[State 1]
type =ChangeState
value = 200
triggerall=stateno!=199
trigger1 = command = "a"&&!AIlevel
trigger1 = command != "holddown"
triggerall= statetype!=A
triggerall=movetype!=H
;triggerall=stateno!=200
triggerall=roundstate=2&&numenemy
trigger1 = ctrl
trigger2=p2bodydist y >-30
trigger2=p2bodydist x =[-20,35]
trigger2=AIlevel&&ctrl
trigger2=Random<AILevel*100
trigger3=Random<AILevel*40
trigger3=stateno=300&&movehit=1
trigger3=command="a"&&!AIlevel
;---------------------------------------------------------------------------
;2
[State 2]
type =ChangeState
value = 300
triggerall=stateno!=199
trigger1 = command = "b"&&!AIlevel
triggerall = command != "holddown"
triggerall=command!="sp6"
triggerall=command!="sp5"
triggerall=command!="sp4"
triggerall=command!="sp3"
triggerall=command!="sp2"
triggerall=command!="sp1"
triggerall =statetype!=A
triggerall=movetype!=H
triggerall=roundstate=2&&numenemy
trigger1= ctrl
trigger2=p2bodydist y >-30
trigger2=p2bodydist x =[-20,50]
trigger2=AIlevel&&ctrl
trigger2=Random<AILevel*100
trigger3=Random<AILevel*20
trigger3=(stateno=200||stateno=210||stateno=220||stateno=230||stateno=240)&&movehit=1
trigger4=(stateno=200||stateno=210||stateno=220||stateno=230||stateno=240)&&movehit=1
trigger4= command = "b"&&!AIlevel
;---------------------------------------------------------------------------
;3
[State 3]
type =ChangeState
value = 400
triggerall=stateno!=199
trigger1 = command = "a"&&!AIlevel
trigger1 = command != "holddown"
triggerall = statetype=A
triggerall=movetype!=H
triggerall=roundstate=2
trigger1 = ctrl
trigger2=p2bodydist y >-40&&p2bodydist y<5&&AIlevel
trigger2=ctrl&&p2statetype!=L
trigger2=p2bodydist x =[-20,60]
trigger3=(stateno=320||stateno=330)&&movehit=1
trigger3= command = "a"&&!AIlevel
;---------------------------------------------------------------------------
;3
[State 3]
type =ChangeState
value = 440
triggerall=stateno!=199&&stateno!=550&&stateno!=551&&stateno!=590&&stateno!=591&&stateno!=592&&stateno!=593
triggerall=stateno!=198&&stateno!=197&&stateno!=194
trigger1 = command = "b"&&!AIlevel
trigger1 = command != "holddown"
triggerall = statetype=A||stateno=[120,155]
triggerall=movetype!=H||stateno=[120,155]
triggerall=roundstate=2
trigger1 = ctrl
trigger2=p2bodydist y >-40&&p2bodydist y<15&&AIlevel
trigger2=ctrl&&p2statetype!=L
trigger2=Random<AILevel*70
trigger2=p2bodydist x =[-20,60]
trigger3=(stateno=320||stateno=330)&&movehit=1&&Random<AILevel*50&&AIlevel&&p2statetype!=L
trigger4=movetype=A&&animtime=0&&movehit=0&&helper,movehit=0&&numtarget&&AIlevel&&target,movetype=H&&p2statetype!=L;&&ctrl
trigger4=target,stateno!=[120,155]
trigger4=stateno!=250&&stateno!=440&&stateno!=510&&stateno!=515&&stateno!=520
trigger5=inguarddist&&Random<AILevel*70
trigger5=stateno=[120,155]
trigger5=gethitvar(damage)
;trigger3= command = "b"&&!AIlevel
;------------------------------------------------------------------------------
;===========ar==================================================================
;---------------------------------------------------------------------------
;3
[State 1]
type =ChangeState
value =500
triggerall=stateno!=199
triggerall=statetype!=A
trigger1 = command = "c"&&!AIlevel
trigger1 = command != "holddown"
triggerall =stateno!=500
triggerall=movetype!=H
triggerall=roundstate=2&&numenemy
trigger1 = ctrl
trigger2=Random<AILevel*70&&p2bodydist x >20&&p2bodydist y >-50&&p2bodydist y <10
trigger2=ailevel&&ctrl
[State 1]
type =ChangeState
value =505
triggerall=stateno!=199
triggerall=statetype=A
trigger1 = command = "c"&&!AIlevel
trigger1 = command != "holddown"
triggerall =stateno!=505
triggerall=movetype!=H
triggerall=roundstate=2&&numenemy
trigger1 = ctrl
trigger2=Random<AILevel*70&&p2bodydist y >20
trigger2=ailevel&&ctrl
trigger3=(stateno=260||stateno=340)&&movehit=1&&ailevel&&Random<AILevel*50&&p2bodydist y >20
;trigger2=p2bodydist y =[-30,5]
;trigger2=p2bodydist x =[-40,45]
;trigger2=AIlevel
;trigger2 =stateno=210&&movehit=1&&command = "a"&&!AIlevel
;trigger3=stateno=210&&movehit=1&&AIlevel
;--------------------------------------------------------------------------------
;normais
;================================================================================
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
[State -1,AIjump]
type =ChangeState
value =46
triggerall=stateno!=199
triggerall=numenemy&&roundstate=2
triggerall=roundstate=2&&ALIVE
triggerall=stateno!=46
trigger1=command="holdfwd"&&!AIlevel
trigger1=command="y"
trigger1=ctrl
;---------------------------------------------------------------------------
[State -1,AIjump]
type =ChangeState
value =46
triggerall=stateno!=199
triggerall=numenemy&&roundstate=2
triggerall=roundstate=2&&ALIVE
triggerall=stateno!=46&&ctrl
triggerall=numtarget(46)=0
;triggerall=statetype!=A
;trigger1=ctrl||stateno=50||stateno=51||stateno=52||stateno=100||stateno=105||stateno=0||stateno=20
triggerall=AIlevel
;triggerall=p2statetype=A
trigger1=p2bodydist y !=[-70,70];p2bodydist y <-25&&p2bodydist y >-90;facing*(p2bodydist y - Pos y)<0;&&p2bodydist y <-10&&numtarget
trigger1=p2bodydist x !=[-40,40]
trigger2=p2bodydist x >60&&Random<AILevel*50
trigger3=p2bodydist y <-20&&Random<AILevel*50
trigger4=p2bodydist y >50&&Random<AILevel*50
;trigger2=stateno=1000&&facing*(p2bodydist y - Pos y)<0||stateno=23&&facing*(p2bodydist y - Pos y)<0
; jump2cancel
[State -2,jumpCansel]
type = ChangeState
triggerall=stateno!=199
value =cond(power!=powermax,195,0)
triggerall=stateno!=0&&stateno!=195
triggerall=numenemy&&roundstate=2
triggerall=statetype!=A&&ctrl
triggerall=stateno!=0
triggerall=AIlevel
trigger1=stateno=40
trigger2=stateno=11||stateno=10
trigger3=p2bodydist y <-90
;-----------------------------------
[State -1, AI REcupera-se]
type = ChangeState
value = 5200
triggerall=stateno!=199
triggerall = alive
triggerall =AILevel 
triggerall = roundstate = 2
triggerall = statetype = L
trigger1 = stateno = 5100
trigger1 = time >= 0
trigger2 = stateno = 5110
trigger2 = anim = [5110,5111]
trigger2 = time >= 0
trigger2 = ((enemynear,movetype = A) || (p2bodydist X <= 100))
trigger3 = stateno = 5120
trigger3 = anim = [5110,5111]
trigger3 = time >= 0
trigger3 = ((enemynear,movetype = A) || (p2bodydist X <= 100))
trigger4 = stateno = 5072
trigger4 = time >= 0
trigger4 = ((enemynear,movetype = A) || (p2bodydist X <= 100))
;-----------------------------------
[State -1, AI REcupera-se]
type = ChangeState
value = 5210
triggerall=stateno!=199
triggerall = alive
triggerall =AILevel 
triggerall = roundstate = 2
triggerall = statetype =A
trigger1 = stateno = 5050
trigger1 = time=0&&Random<AILevel*30
trigger2 = stateno =5050
trigger2 = anim =[5050,5059]
trigger2 = time = 0&&Random<AILevel*60
trigger2 = ((enemynear,movetype = A) || (p2bodydist X <= 100))
;-----------------------------------------------------------------------
;---------------------------------------------------------------------------
[State -1,Guard]
type = ChangeState
value = 120
ctrl = 0
triggerall=var(13)!=3
triggerall=stateno!=199
triggerall=roundstate=2
triggerall =stateno != [120,155]
triggerall = !ishelper
triggerall = AIlevel && numenemy
triggerall = roundstate = 2 && InGuardDist
triggerall = inguarddist
triggerall = ctrl
trigger1 = enemynear,hitdefattr = SCA, AA, HA, SP, SA
trigger2 = enemynear,hitdefattr = SCA, AP, HP, HA
trigger3 = enemynear,numproj || (enemynear,numhelper && p2movetype != H)
;---------------------------------------------------------------------------
; Run Fwd AI
[State -1, Run Fwd]
type = ChangeState
value = 102
triggerall=stateno!=199
triggerall=numenemy&&roundstate=2
triggerall=alive
triggerall=roundstate=2
triggerall=stateno!=102
triggerall=movetype!=H
triggerall=p2movetype!=A
triggerall=statetype !=A
triggerall=ctrl
triggerall=AIlevel
trigger1=p2bodydist x >90
trigger1=random<30&&!numtarget
trigger2=random<150&&numtarget&&p2bodydist x >80
trigger3=P2BodyDist x >=70-EnemyNear,vel x*3
;===========================================================================
;---------------------------------------------------------------------------
; Run Back AI
[State -1, Run Back]
type = ChangeState
value =107
triggerall=var(13)!=3
triggerall=stateno!=199&&stateno!=198&&stateno!=197&&stateno!=194
triggerall=facing!=enemy,facing&&stateno!=157
triggerall =statetype!=L&&numenemy&&roundstate=2
triggerall = Ailevel && roundstate = 2&&ctrl
triggerall=stateno!=107; statetype !=A
trigger1=p2movetype=A||(EnemyNear,HitDefAttr=SCA,NA,SA,HA,NP,SP,HP,NT,ST,HT,AA,AP,AT)
trigger1=p2bodydist x <100
;trigger2=numtarget(201)>=1
;trigger2=target,stateno=7010
;trigger2=Random<AILevel*90&&AIlevel
;---------------------------------------------------------------------------
; Run Back AI
[State teleport]
type =ChangeState
value =157
triggerall=var(13)!=3
triggerall=stateno!=199&&stateno!=198&&stateno!=197&&stateno!=194
triggerall =statetype!=L&&numenemy&&roundstate=2&&AIlevel&&power>1000&&Random<AILevel*60
triggerall = Ailevel && roundstate = 2
triggerall=stateno!=157; statetype !=A
trigger1=p2statetype=L;&&ctrl
trigger1=movetype!=A;||(EnemyNear,HitDefAttr=SCA,NA,SA,HA,NP,SP,HP,NT,ST,HT,AA,AP,AT)
;trigger1=p2bodydist x <100
;trigger1=stateno=107
;trigger1=backedgebodydist<=20 
;trigger2=facing=enemy,facing
;trigger2=p2bodydist x <0
;trigger2=numtarget(201)>=1
;trigger2=target,stateno=7010
;trigger2=Random<AILevel*90&&AIlevel
;---------------------------------------------------------------------------
;eperar AI
[State 1]
type =ChangeState
value =563
triggerall=var(13)!=3
triggerall=stateno!=199&&stateno!=198&&stateno!=197&&stateno!=194
triggerall =statetype!=L&&numenemy&&roundstate=2&&AIlevel&&power>5000&&Random<AILevel*60
triggerall = Ailevel && roundstate = 2
triggerall=stateno!=563; statetype !=A
trigger1=stateno=546&&statetime>=190
;---------------------------------------------------------------------------