; _________________________________________
;| Character by Kira5472                   |
; ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
;==============================================================================================
;=======================================< HELPER STATES >========================================
;==============================================================================================

;---------------------------------------------------------------------------
;Slash
[Statedef 300]
physics  = N
anim = 300
ctrl = 0
velset=0,0
sprpriority=4

[State 300, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 300, Scale]
type = AngleDraw
trigger1 = 1
scale = .15,.3

[State 300, Rotate]
type = AngleSet
trigger1 = !Time
value = 30

[State 300, BindToRoot]
type = BindToRoot
trigger1 =1
pos = -5,-35
ignorehitpause =1
[State 300, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 300, Destroyself]
type = destroyself
trigger1 =root,stateno!=200
trigger2 =root,Movetype=H
trigger3 =!animtime

;---------------------------------------------------------------------------
;Slash
[Statedef 310]
physics  = N
anim = 310
ctrl = 0
velset=0,0
sprpriority=5

[State 300, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 300, Scale]
type = AngleDraw
trigger1 = 1
scale = .2,.14

[State 300, Rotate]
type = AngleSet
trigger1 = !Time
value = -10

[State 300, BindToRoot]
type = BindToRoot
trigger1 =1
pos = -73,-96
ignorehitpause =1
[State 300, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 300, Destroyself]
type = destroyself
trigger1 =root,stateno!=210
trigger2 =root,Movetype=H
trigger3 =!animtime

;---------------------------------------------------------------------------
;Slash
[Statedef 320]
physics  = N
anim = 320
ctrl = 0
velset=0,0
sprpriority=4

[State 320, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 320, Scale]
type = AngleDraw
trigger1 = 1
scale = .15,.15

[State 320, BindToRoot]
type = BindToRoot
trigger1 =1
pos = 0,0
ignorehitpause =1
[State 320, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 320, Destroyself]
type = destroyself
trigger1 =root,stateno!=220&&root,stateno!=221&&root,stateno!=1200&&root,stateno!=1250&&root,stateno!=1400&&root,stateno!=1450
trigger2 =root,Movetype=H
trigger3 =!animtime

;---------------------------------------------------------------------------
;Slash
[Statedef 330]
physics  = N
anim = 330
ctrl = 0
velset=0,0
sprpriority=4

[State 330, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 330, Scale]
type = AngleDraw
trigger1 = 1
scale = .15,.2

[State 330, Rotate]
type = AngleSet
trigger1 = !Time
value = 40

[State 330, BindToRoot]
type = BindToRoot
trigger1 =1
pos = -25,-16
ignorehitpause =1
[State 330, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 330, Destroyself]
type = destroyself
trigger1 =root,stateno!=230
trigger2 =root,Movetype=H
trigger3 =!animtime

;---------------------------------------------------------------------------
;Slash
[Statedef 340]
physics  = N
anim = 340
ctrl = 0
velset=0,0
sprpriority=5

[State 340, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 340, Scale]
type = AngleDraw
trigger1 = 1
scale = .25, .2

[State 340, Rotate]
type = AngleSet
trigger1 = !Time
value = 30

[State 340, BindToRoot]
type = BindToRoot
trigger1 =1
pos = -55,-5
ignorehitpause =1
[State 340, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 340, Destroyself]
type = destroyself
trigger1 =root,stateno!=240
trigger2 =root,Movetype=H
trigger3 =!animtime

;---------------------------------------------------------------------------
;Slash
[Statedef 350]
physics  = N
anim = 350
ctrl = 0
velset=0,0
sprpriority=4

[State 350, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 350, Scale]
type = AngleDraw
trigger1 = 1
scale = .15,.2

[State 330, Rotate]
type = AngleSet
trigger1 = !Time
value = 40

[State 350, BindToRoot]
type = BindToRoot
trigger1 =1
pos = -10,-10
ignorehitpause =1
[State 350, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 350, Destroyself]
type = destroyself
trigger1 =root,stateno!=250&&root,stateno!=221&&root,stateno!=3053
trigger2 =root,Movetype=H
trigger3 =!animtime

;---------------------------------------------------------------------------
;Slash
[Statedef 500]
physics  = N
anim = 500
ctrl = 0
velset=0,0
sprpriority=4

[State 500, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 500, Scale]
type = AngleDraw
trigger1 = 1
scale = .15,.15

[State 500, Rotate]
type = AngleSet
trigger1 = !Time
value = 30

[State 500, BindToRoot]
type = BindToRoot
trigger1 =1
pos = -50,-37
ignorehitpause =1
[State 500, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 500, Destroyself]
type = destroyself
trigger1 =root,stateno!=400
trigger2 =root,Movetype=H
trigger3 =!animtime
;---------------------------------------------------------------------------
;Slash
[Statedef 510]
physics  = N
anim = 510
ctrl = 0
velset=0,0
sprpriority=5

[State 500, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 500, Scale]
type = AngleDraw
trigger1 = 1
scale = .15,.15

[State 500, Rotate]
type = AngleSet
trigger1 = !Time
value = 30

[State 500, BindToRoot]
type = BindToRoot
trigger1 =1
pos = -50,-37
ignorehitpause =1
[State 500, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 500, Destroyself]
type = destroyself
trigger1 =root,stateno!=410
trigger2 =root,Movetype=H
trigger3 =!animtime

;---------------------------------------------------------------------------
;Slash
[Statedef 520]
physics  = N
anim = 520
ctrl = 0
velset=0,0
sprpriority=4

[State 520, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 300, Scale]
type = AngleDraw
trigger1 = 1
scale = .15,.3

[State 300, Rotate]
type = AngleSet
trigger1 = !Time
value = 30

[State 300, BindToRoot]
type = BindToRoot
trigger1 =1
pos = -5,-35
ignorehitpause =1
[State 320, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 320, Destroyself]
type = destroyself
trigger1 =root,stateno!=420
trigger2 =root,Movetype=H
trigger3 =!animtime
;---------------------------------------------------------------------------
;Slash
[Statedef 550]
physics  = N
anim = 550
ctrl = 0
velset=0,0
sprpriority=4

[State 550, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 550, Scale]
type = AngleDraw
trigger1 = 1
scale = .15,.10
[State 812, Rotate]
type = AngleSet
trigger1 = !Time
value = -10

[State 550, BindToRoot]
type = BindToRoot
trigger1 =1
pos = 25,37
ignorehitpause =1
[State 550, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 550, Destroyself]
type = destroyself
trigger1 =root,stateno!=450
trigger2 =root,Movetype=H
trigger3 =!animtime

;---------------------------------------------------------------------------
;Slash
[Statedef 660]
physics  = N
anim = 660
ctrl = 0
velset=0,0
sprpriority=4

[State 660, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 660, Scale]
type = AngleDraw
trigger1 = 1
scale = .12,.12
[State 660, Rotate]
type = null;AngleSet
trigger1 = !Time
value = -10

[State 660, BindToRoot]
type = BindToRoot
trigger1 =1
pos = 25,25
ignorehitpause =1
[State 660, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 660, Destroyself]
type = destroyself
trigger1 =root,stateno!=600 && root,stateno!=1003
trigger2 =root,Movetype=H
trigger3 =!animtime
;---------------------------------------------------------------------------
;Slash
[Statedef 661]
physics  = N
anim = 661
ctrl = 0
velset=0,0
sprpriority=4

[State 660, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 660, Scale]
type = AngleDraw
trigger1 = 1
scale = .15,.15
[State 660, Rotate]
type = AngleSet
trigger1 = !Time
value = 45

[State 660, BindToRoot]
type = BindToRoot
trigger1 =1
pos = 55,35
ignorehitpause =1
[State 660, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 660, Destroyself]
type = destroyself
trigger1 =root,stateno!=610
trigger2 =root,Movetype=H
trigger3 =!animtime
;---------------------------------------------------------------------------
;Slash
[Statedef 662]
physics  = N
anim = 662
ctrl = 0
velset=0,0
sprpriority=5

[State 660, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 660, Scale]
type = AngleDraw
trigger1 = 1
scale = .12,.12
[State 660, Rotate]
type = AngleSet
trigger1 = !Time
value = 90

[State 660, BindToRoot]
type = BindToRoot
trigger1 =1
pos = 100,-35
ignorehitpause =1
[State 660, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 660, Destroyself]
type = destroyself
trigger1 =root,stateno!=620&&root,stateno!=3153
trigger2 =root,Movetype=H
trigger3 =!animtime

;---------------------------------------------------------------------------
;Slash
[Statedef 670]
physics  = N
anim = 670
ctrl = 0
velset=0,0
sprpriority=4

[State 670, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 670, Scale]
type = AngleDraw
trigger1 = 1
scale = .2,.2
[State 670, Rotate]
type = AngleSet
trigger1 = !Time
value = 0

[State 670, BindToRoot]
type = BindToRoot
trigger1 =1
pos = -70,35
ignorehitpause =1
[State 670, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 670, Destroyself]
type = destroyself
trigger1 =root,stateno!=630
trigger2 =root,Movetype=H
trigger3 =!animtime
;---------------------------------------------------------------------------
;Slash
[Statedef 671]
physics  = N
anim = 671
ctrl = 0
velset=0,0
sprpriority=4

[State 670, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 670, Scale]
type = AngleDraw
trigger1 = 1
scale = .2,.2
[State 670, Rotate]
type = AngleSet
trigger1 = !Time
value = 0

[State 670, BindToRoot]
type = BindToRoot
trigger1 =1
pos = -70,35
ignorehitpause =1
[State 670, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 670, Destroyself]
type = destroyself
trigger1 =root,stateno!=640
trigger2 =root,Movetype=H
trigger3 =!animtime
;---------------------------------------------------------------------------
;Slash
[Statedef 672]
physics  = N
anim = 672
ctrl = 0
velset=0,0
sprpriority=5

[State 670, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 660, Scale]
type = AngleDraw
trigger1 = 1
scale = .15,.15
[State 660, Rotate]
type = AngleSet
trigger1 = !Time
value = 90

[State 660, BindToRoot]
type = BindToRoot
trigger1 =1
pos = 100,-35
ignorehitpause =1
[State 670, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 670, Destroyself]
type = destroyself
trigger1 =root,stateno!=650
trigger2 =root,Movetype=H
trigger3 =!animtime

;-------------------------------------------------------------------------------
; Sword
[Statedef 1040]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 1040
sprpriority = 2

[State 0, VelSet]
type = VelSet
triggerall = root,ailevel > 0
trigger1 = time = 0
x = 25

[State 0, VelSet]
type = VelSet
triggerall = root,ailevel = 0
trigger1 = time = 0
x = 25
y = 0

[State 200, 1]
type = HitDef
triggerall = !movecontact
trigger1 = 1
attr = A, NP
animtype  = Light
damage    = 0
guardflag = MA
pausetime = 0,35
sparkno= -1 + 0 * (var(33) := 8020)
guard.sparkno= -1 + 0 * (var(34) := 8000)
sparkxy= -10 + 0 * (var(35) := 71), var(36):=-75
hitsound=S2, 7
guardsound=s130, 2
ground.type = High
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = 0
air.velocity = 0
Fall = 0
Envshake.time = 5
numhits = 0

[State 200, End]
type = ChangeState
trigger1 = root,stateno != [1000,1005]
value = 1043

[State 200, End P2]
type = ChangeState
trigger1 = movehit = 1
value = 1042

[State 200, End]
type = ChangeState
trigger1 = frontedgebodydist < 0
trigger2 = rootdist x < -400
trigger3 = pos y >= 0
trigger4 = moveguarded
value = 1043

;-------------------------------------------------------------------------------
; Sword P2 State
[Statedef 1042]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 1042
sprpriority = 2

[State 200, 1]
type = HitDef
trigger1 = 1
attr = A, NP
animtype  = Light
damage    = 0
guardflag = MA
pausetime = 0,5
sparkno = -1
guard.sparkno = s7000
sparkxy = -8,-25
hitsound   = -1
guardsound = -1
ground.type = High
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = 0
air.velocity = 0
Fall = 0
numhits = 0

[State 200, End]
type = ChangeState
trigger1 = root,stateno != [1000,1005]
value = 1043

[State 200, End]
type = Changestate
trigger1 = rootdist x > 0
trigger2 = root,stateno = 1003
trigger3 = root,stateno = 1005
value = 1043
;-------------------------------------------------------------------------------
; Sword End
[Statedef 1043]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 9999
sprpriority = 2

[State 200, End]
type = Destroyself
trigger1 = time = 1

;-------------------------------------------------------------------------------
; Sword EX
[Statedef 1060]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 1040
sprpriority = 2

[State 0, VelSet]
type = VelSet
triggerall = root,ailevel > 0
trigger1 = time = 0
x = 25

[State 0, VelSet]
type = VelSet
triggerall = root,ailevel = 0
trigger1 = time = 0
x = 25
y = 0

[State 200, 1]
type = HitDef
triggerall = !movecontact
trigger1 = 1
attr = A, NP
animtype  = Light
damage    = 0
guardflag = MA
pausetime = 0,35
sparkNo=-1 + 0 * (var(33) := 8020)
guard.sparkno= -1 + 0 * (var(34) := 8000)
sparkxy= -10 + 0 * (var(35) := 71), var(36):=-75
hitsound=S2, 7
guardsound=s130, 2
ground.type = High
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = 0
air.velocity = 0
Fall = 0
Envshake.time = 5
numhits = 0

[State 200, End]
type = ChangeState
trigger1 = root,stateno != [1050,1055]
value = 1063

[State 200, End P2]
type = ChangeState
trigger1 = movehit = 1
value = 1062

[State 200, End]
type = ChangeState
trigger1 = frontedgebodydist < 0
trigger2 = rootdist x < -400
trigger3 = pos y >= 0
trigger4 = moveguarded
value = 1063

;-------------------------------------------------------------------------------
; Sword EX P2 State
[Statedef 1062]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 1042
sprpriority = 2

[State 200, 1]
type = HitDef
trigger1 = 1
attr = A, NP
animtype  = Light
damage    = 0
guardflag = MA
pausetime = 0,5
sparkno = -1
guard.sparkno = s7000
sparkxy = -8,-25
hitsound   = -1
guardsound = -1
ground.type = High
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = 0
air.velocity = 0
Fall = 0
numhits = 0

[State 200, End]
type = ChangeState
trigger1 = root,stateno != [1050,1055]
value = 1063

[State 200, End]
type = Changestate
trigger1 = rootdist x > 0
trigger2 = root,stateno = 3003
trigger3 = root,stateno = 3005
value = 1063
;-------------------------------------------------------------------------------
; Sword EX End
[Statedef 1063]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 9999
sprpriority = 2

[State 200, End]
type = Destroyself
trigger1 = time = 1

;-------------------------------------------------------------------------------
; Sword Super
[Statedef 1066]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 1040
sprpriority = 2

[State 0, VelSet]
type = VelSet
triggerall = root,ailevel > 0
trigger1 = time = 0
x = 25

[State 0, VelSet]
type = VelSet
triggerall = root,ailevel = 0
trigger1 = time = 0
x = 25
y = 0

[State 200, 1]
type = HitDef
triggerall = !movecontact
trigger1 = 1
attr = A, SP
animtype  = Light
damage    = 0
guardflag = MA
pausetime = 0,35
sparkNo=-1 + 0 * (var(33) := 8020)
guard.sparkno= -1 + 0 * (var(34) := 8000)
sparkxy= -10 + 0 * (var(35) := 71), var(36):=-75
hitsound=S2, 7
guardsound=s130, 2
ground.type = High
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = 0
air.velocity = 0
Fall = 0
Envshake.time = 5
numhits = 0

[State 200, End]
type = ChangeState
trigger1 = root,stateno != [3000,3005]
value = 1069

[State 200, End P2]
type = ChangeState
trigger1 = movehit = 1
value = 1068

[State 200, End]
type = ChangeState
trigger1 = frontedgebodydist < 0
trigger2 = rootdist x < -400
trigger3 = pos y >= 0
trigger4 = moveguarded
value = 1069

;-------------------------------------------------------------------------------
; Sword Super P2 State
[Statedef 1068]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 1042
sprpriority = 2

[State 200, 1]
type = HitDef
trigger1 = 1
attr = A, SP
animtype  = Light
damage    = 0
guardflag = MA
pausetime = 0,5
sparkno = -1
guard.sparkno = s7000
sparkxy = -8,-25
hitsound   = -1
guardsound = -1
ground.type = High
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = 0
air.velocity = 0
Fall = 0
numhits = 0

[State 200, End]
type = ChangeState
trigger1 = root,stateno != [3000,3005]
value = 1069

[State 200, End]
type = Changestate
trigger1 = rootdist x > 0
trigger2 = root,stateno = 3003
trigger3 = root,stateno = 3005
value = 1069
;-------------------------------------------------------------------------------
; Sword Super End
[Statedef 1069]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 9999
sprpriority = 2

[State 200, End]
type = Destroyself
trigger1 = time = 1

;-------------------------------------------------------------------------------
; Heavy Sword
[Statedef 1070]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 3305
sprpriority = 2

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = 25
y = 0

[State 200, 1]
type = HitDef
triggerall = !movecontact
trigger1 = 1
attr = A, HP
animtype  = Light
damage    = 0
guardflag = MA
pausetime = 0,35
sparkNo=-1 + 0 * (var(33) := 8020)
guard.sparkno= -1 + 0 * (var(34) := 8000)
sparkxy= -10 + 0 * (var(35) := 71), var(36):=-75
hitsound=S2, 7
guardsound=s130, 2
ground.type = High
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = 0
air.velocity = 0
Fall = 0
Envshake.time = 5
numhits = 0

[State 200, End]
type = ChangeState
trigger1 = root,stateno != [3300,3319]
value = 1073

[State 200, End P2]
type = ChangeState
trigger1 = movehit = 1
value = 1072

[State 200, End]
type = ChangeState
trigger1 = frontedgebodydist < 0
trigger2 = rootdist x < -400
trigger3 = pos y >= 0
trigger4 = moveguarded
value = 1073

;-------------------------------------------------------------------------------
; Heavy Sword P2 State
[Statedef 1072]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 3305
sprpriority = 2

[State 200, 1]
type = HitDef
trigger1 = 1
attr = A, HP
animtype  = Light
damage    = 0
guardflag = MA
pausetime = 0,5
sparkno = -1
guard.sparkno = s7000
sparkxy = -8,-25
hitsound   = -1
guardsound = -1
ground.type = High
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = 0
air.velocity = 0
Fall = 0
numhits = 0

[State 200, End]
type = ChangeState
trigger1 = root,stateno != [3300,3319]
value = 1073

[State 200, End]
type = Changestate
trigger1 = rootdist x > 0
trigger2 = root,stateno = 3313
trigger3 = root,stateno = 3319
value = 1073
;-------------------------------------------------------------------------------
; Heavy Sword End
[Statedef 1073]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 9999
sprpriority = 2

[State 200, End]
type = Destroyself
trigger1 = time = 1

;-------------------------------------------------------------------------------
; Sword MAX
[Statedef 1074]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 1040
sprpriority = 2

[State 0, VelSet]
type = VelSet
triggerall = root,ailevel > 0
trigger1 = time = 0
x = 25

[State 0, VelSet]
type = VelSet
triggerall = root,ailevel = 0
trigger1 = time = 0
x = 25
y = 0

[State 200, 1]
type = HitDef
triggerall = !movecontact
trigger1 = 1
attr = A, SP
animtype  = Light
damage    = 0
guardflag = MA
pausetime = 0,35
sparkNo=-1 + 0 * (var(33) := 8020)
guard.sparkno= -1 + 0 * (var(34) := 8000)
sparkxy= -10 + 0 * (var(35) := 71), var(36):=-75
hitsound=S2, 7
guardsound=s130, 2
ground.type = High
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = 0
air.velocity = 0
Fall = 0
Envshake.time = 5
numhits = 0

[State 200, End]
type = ChangeState
trigger1 = root,stateno != [3050,3055]
value = 1076

[State 200, End P2]
type = ChangeState
trigger1 = movehit = 1
value = 1075

[State 200, End]
type = ChangeState
trigger1 = frontedgebodydist < 0
trigger2 = rootdist x < -400
trigger3 = pos y >= 0
trigger4 = moveguarded
value = 1076

;-------------------------------------------------------------------------------
; Sword MAX P2 State
[Statedef 1075]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 1042
sprpriority = 2

[State 200, 1]
type = HitDef
trigger1 = 1
attr = A, SP
animtype  = Light
damage    = 0
guardflag = MA
pausetime = 0,5
sparkno = -1
guard.sparkno = s7000
sparkxy = -8,-25
hitsound   = -1
guardsound = -1
ground.type = High
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = 0
air.velocity = 0
Fall = 0
numhits = 0

[State 200, End]
type = ChangeState
trigger1 = root,stateno != [3050,3055]
value = 1076

[State 200, End]
type = Changestate
trigger1 = rootdist x > 0
trigger2 = root,stateno = 3053
trigger3 = root,stateno = 3055
value = 1076
;-------------------------------------------------------------------------------
; Sword MAX End
[Statedef 1076]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 9999
sprpriority = 2

[State 200, End]
type = Destroyself
trigger1 = time = 1
;-------------------------------------------------------------------------------
;Thunder
[Statedef 1110]
type    = S
movetype= A
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 1110
sprpriority = 2

[State 1501, PosSet]
type = PosSet
trigger1 = !time
y = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 =!time
value = S1110,0
channel = -1

[State 1110, Hitdef]
type = HitDef
trigger1 = Time = 0
attr = A, SP
damage = 6, 1
animtype = Heavy
guardflag = M
hitflag = MAF
priority = 3, Hit
pausetime = 5, 5
sparkno = -1+0*(var(11) := 8050)
guard.sparkno = -1 + 0*(var(12):=1)
sparkxy = var(13):=220, var(14):=-65
hitsound = s1110, 1
guardsound = s6, 0
ground.type = High
air.type = High
ground.slidetime = 5
ground.velocity = -4,-7
air.velocity = -4,-7
ground.hittime  = 20
air.hittime = 20
airguard.velocity = -1.9,-.8
fall = 1
air.fall = 1
fall.recover = 0
palfx.time = 40
palfx.add = 0,0,240
palfx.mul = 120,224,150
palfx.sinadd = 85,55,110,10
Palfx.color = 0
palfx.invertall = 0

[State 1110]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1
;-------------------------------------------------------------------------------
;EX Thunder
[Statedef 1160]
type    = S
movetype= A
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 1110
sprpriority = 2

[State 1501, PosSet]
type = PosSet
trigger1 = !time
y = 0

[State 0, PlaySnd]
type = PlaySnd
trigger1 =!time
value = S1110,0
channel = -1

[State 1110, Hitdef]
type = HitDef
trigger1 = Time = 0
attr = A, SP
damage = 10, 1
animtype = Heavy
guardflag = M
hitflag = MAF
priority = 3, Hit
pausetime = 5, 5
sparkno = -1+0*(var(11) := 8050)
guard.sparkno = -1 + 0*(var(12):=1)
sparkxy = var(13):=220, var(14):=-65
hitsound = s1110, 1
guardsound = s6, 0
ground.type = High
air.type = High
ground.slidetime = 5
ground.velocity = -4,-7
air.velocity = -4,-7
ground.hittime  = 20
air.hittime = 20
airguard.velocity = -1.9,-.8
fall = 1
air.fall = 1
fall.recover = 0
palfx.time = 40
palfx.add = 0,0,240
palfx.mul = 120,224,150
palfx.sinadd = 85,55,110,10
Palfx.color = 0
palfx.invertall = 0

[State 1110]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1

;-------------------------------------------------------------------------------
;Fire
[Statedef 1220]
type    = A
movetype= A
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 1220
sprpriority = 2

[State 1000, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1

[State 0, VelSet]
type = VelSet
trigger1 = 1
x = 11

[State 1110, Hitdef]
type = HitDef
trigger1 = Time = 0
attr = A, SP
damage = 10, 1
animtype = Heavy
guardflag = M
hitflag = MAF
priority = 3, Hit
pausetime = 0, 0
sparkno = -1+0*(var(11) := 8050)
guard.sparkno = -1 + 0*(var(12):=1)
sparkxy = var(13):=220, var(14):=-65
hitsound = s1220, 0
guardsound = s6, 0
ground.type = High
air.type = High
ground.slidetime = 5
ground.velocity = -4,-7
air.velocity = -4,-7
ground.hittime  = 20
air.hittime = 20
airguard.velocity = -1.9,-.8
fall = 1
air.fall = 1
fall.recover = 0
PalFX.time = 40
PalFX.add = -200,-200,-200
PalFX.mul = 256,256,256
PalFX.sinadd = 50,50,50,50
PalFX.invertall = 0
PalFX.color = 256
envshake.time = 12
envshake.ampl = Ifelse(random<=500,-10,10)

[State 0, DestroySelf]
type = DestroySelf
trigger1 = frontedgebodydist < 0
trigger2 = rootdist x < -400
trigger3 = pos y >= 0

[State 0, ChangeState]
type = ChangeState
trigger1 = movecontact
value = 1221
;-------------------------------------------------------------------------------
;Explosion
[Statedef 1221]
type    = A
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
sprpriority = 3
anim = 1221

[State 1000, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1

[State 0, DestroySelf]
type = DestroySelf
trigger1 = !animtime

;-------------------------------------------------------------------------------
;EX Fire
[Statedef 1222]
type    = A
movetype= A
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 1220
sprpriority = 2

[State 1000, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1

[State 0, VelSet]
type = VelSet
trigger1 = 1
x = 11

[State 1110, Hitdef]
type = HitDef
trigger1 = Time = 0
attr = A, SP
damage = 11, 1
animtype = Heavy
guardflag = M
hitflag = MAF
priority = 3, Hit
pausetime = 0, 5
sparkno = -1+0*(var(11) := 8050)
guard.sparkno = -1 + 0*(var(12):=1)
sparkxy = var(13):=220, var(14):=-65
hitsound = s1220, 0
guardsound = s6, 0
ground.type = High
air.type = High
ground.slidetime = 5
ground.velocity = -4,-7
air.velocity = -4,-7
ground.hittime  = 20
air.hittime = 20
airguard.velocity = -1.9,-.8
fall = 1
air.fall = 1
fall.recover = 0
PalFX.time = 40
PalFX.add = -200,-200,-200
PalFX.mul = 256,256,256
PalFX.sinadd = 50,50,50,50
PalFX.invertall = 0
PalFX.color = 256
envshake.time = 12
envshake.ampl = Ifelse(random<=500,-10,10)

[State 0, DestroySelf]
type = DestroySelf
trigger1 = frontedgebodydist < 0
trigger2 = rootdist x < -400
trigger3 = pos y >= 0

[State 0, ChangeState]
type = ChangeState
trigger1 = movecontact
value = 1221

;-------------------------------------------------------------------------------
;Blizzard Hitbox
[Statedef 1306]
type    = A
movetype= A
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 1306
sprpriority = 2

[State 1501, PosSet]
type = null;PosSet
trigger1 = !time
y = 0

[State 0, PlaySnd]
type = null;PlaySnd
trigger1 =!time
value = S1110,0
channel = -1

[State 760, FX]
type = explod
trigger1 = !time
anim = 1305
sprpriority = 5
postype = p1
pos = 200, -59
pausemovetime = 84
supermovetime = -1
scale = 2.5, 2.5
ownpal = 1

[State 1110, Hitdef]
type = HitDef
trigger1 = Time = 0
attr = A, SP
damage = 5, 1
animtype = Heavy
guardflag = M
hitflag = MAF
priority = 3, Hit
pausetime = 0, 80
sparkno = -1+0*(var(11) := 8050)
guard.sparkno = -1 + 0*(var(12):=1)
sparkxy = var(13):=220, var(14):=-65
hitsound = s1305, 0
guardsound = s1305, 0
ground.type = High
air.type = High
ground.slidetime = 5
ground.velocity = -2
air.velocity = -2,-6
ground.hittime  = 20
air.hittime = 20
airguard.velocity = -1.9,-.8
air.fall = 1
fall.recover = 0
palfx.time = 80
palfx.add = 0,50,240
palfx.mul = 120,224,150
palfx.sinadd = 85,55,110,10
Palfx.color = 0
palfx.invertall = 0

[State 1110]
type = destroyself
trigger1 = time = 84

;-------------------------------------------------------------------------------
;EX Blizzard Hitbox
[Statedef 1316]
type    = A
movetype= A
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 1306
sprpriority = 2

[State 1501, PosSet]
type = null;PosSet
trigger1 = !time
y = 0

[State 0, PlaySnd]
type = null;PlaySnd
trigger1 =!time
value = S1110,0
channel = -1

[State 760, FX]
type = explod
trigger1 = !time
anim = 1305
sprpriority = 5
postype = p1
pos = 200, -59
pausemovetime = 84
supermovetime = -1
scale = 2.5, 2.5
ownpal = 1

[State 1110, Hitdef]
type = HitDef
trigger1 = Time = 0
attr = A, SP
damage = 16, 1
animtype = Heavy
guardflag = M
hitflag = MAF
priority = 3, Hit
pausetime = 0, 80
sparkno = -1+0*(var(11) := 8050)
guard.sparkno = -1 + 0*(var(12):=1)
sparkxy = var(13):=220, var(14):=-65
hitsound = s1305, 0
guardsound = s1305, 0
ground.type = High
air.type = High
ground.slidetime = 5
ground.velocity = -2
air.velocity = -2,-6
ground.hittime  = 20
air.hittime = 20
airguard.velocity = -1.9,-.8
air.fall = 1
fall.recover = 0
palfx.time = 80
palfx.add = 0,50,240
palfx.mul = 120,224,150
palfx.sinadd = 85,55,110,10
Palfx.color = 0
palfx.invertall = 0

[State 1110]
type = destroyself
trigger1 = time = 84

;-------------------------------------------------------------------------------
; MAX Warp Strike Weapon 1
[Statedef 3056]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 3056
sprpriority = 2

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = 0

[State 0, VelSet]
type = VelSet
trigger1 = time = 25
x = 25
y = 0

[State 0, AssertSpecial]
type = null;AssertSpecial
trigger1 = 1
flag = Unguardable

[State 200, 1]
type = HitDef
triggerall = !movecontact
trigger1 = 1
attr = A, NP
animtype  = Light
damage    = 4
guardflag = MA
getpower = 0,0
pausetime = 0,35
sparkNo=-1 + 0 * (var(33) := 8022)
guard.sparkNo=-1 + 0 * (var(34) := 8000)
hitsound=S2, 7
guardsound=s130, 2
ground.type = High
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = 0
air.velocity = 0
Fall = 1
air.fall = 1
fall.recover = 0
Envshake.time = 5
numhits = 1

[State 200, End]
type = destroyself
trigger1 = frontedgebodydist < 0
trigger2 = rootdist x < -400
trigger3 = pos y >= 0
trigger4 = moveguarded
trigger5 = movehit

;-------------------------------------------------------------------------------
; MAX Warp Strike Weapon 2
[Statedef 3057]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 3057
sprpriority = 2

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = 0

[State 0, VelSet]
type = VelSet
trigger1 = time = 25
x = 25
y = 0

[State 0, AssertSpecial]
type = null;AssertSpecial
trigger1 = 1
flag = Unguardable

[State 200, 1]
type = HitDef
triggerall = !movecontact
trigger1 = 1
attr = A, NP
animtype  = Light
damage    = 4
guardflag = MA
getpower = 0,0
pausetime = 0,35
sparkNo=-1 + 0 * (var(33) := 8022)
guard.sparkNo=-1 + 0 * (var(34) := 8000)
hitsound=S2, 7
guardsound=s130, 2
ground.type = High
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = 0
air.velocity = 0
Fall = 1
air.fall = 1
fall.recover = 0
Envshake.time = 5
numhits = 1

[State 200, End]
type = destroyself
trigger1 = frontedgebodydist < 0
trigger2 = rootdist x < -400
trigger3 = pos y >= 0
trigger4 = moveguarded
trigger5 = movehit

;-------------------------------------------------------------------------------
; MAX Warp Strike Weapon 3
[Statedef 3058]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 3058
sprpriority = 2

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = 0

[State 0, VelSet]
type = VelSet
trigger1 = time = 25
x = 25
y = 0

[State 0, AssertSpecial]
type = null;AssertSpecial
trigger1 = 1
flag = Unguardable

[State 200, 1]
type = HitDef
triggerall = !movecontact
trigger1 = 1
attr = A, NP
animtype  = Light
damage    = 4
guardflag = MA
getpower = 0,0
pausetime = 0,35
sparkNo=-1 + 0 * (var(33) := 8022)
guard.sparkNo=-1 + 0 * (var(34) := 8000)
hitsound=S2, 7
guardsound=s130, 2
ground.type = High
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = 0
air.velocity = 0
Fall = 1
air.fall = 1
fall.recover = 0
Envshake.time = 5
numhits = 1

[State 200, End]
type = destroyself
trigger1 = frontedgebodydist < 0
trigger2 = rootdist x < -400
trigger3 = pos y >= 0
trigger4 = moveguarded
trigger5 = movehit

;-------------------------------------------------------------------------------
; MAX Warp Strike Weapon 4
[Statedef 3059]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 3059
sprpriority = 2

[State 0, VelSet]
type = VelSet
trigger1 = time = 0
x = 0

[State 0, VelSet]
type = VelSet
trigger1 = time = 25
x = 25
y = 0

[State 0, AssertSpecial]
type = null;AssertSpecial
trigger1 = 1
flag = Unguardable

[State 200, 1]
type = HitDef
triggerall = !movecontact
trigger1 = 1
attr = A, NP
animtype  = Light
damage    = 4
guardflag = MA
getpower = 0,0
pausetime = 0,35
sparkNo=-1 + 0 * (var(33) := 8022)
guard.sparkNo=-1 + 0 * (var(34) := 8000)
hitsound=S2, 7
guardsound=s130, 2
ground.type = High
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = 0
air.velocity = 0
Fall = 1
air.fall = 1
fall.recover = 0
Envshake.time = 5
numhits = 1

[State 200, End]
type = destroyself
trigger1 = frontedgebodydist < 0
trigger2 = rootdist x < -400
trigger3 = pos y >= 0
trigger4 = moveguarded
trigger5 = movehit

;-------------------------------------------------------------------------------
;Super Flare Drive Explosion
[Statedef 3105]
type    = A
movetype= H
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
sprpriority = 3
anim = 3105

[State 1000, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1

[State 1110, Hitdef]
type = HitDef
trigger1 = Time = 0
attr = A, SP
damage = 46, 4
animtype = up
guardflag = M
hitflag = MAF
priority = 3, Hit
pausetime = 0,10
getpower = 0,0
sparkno = -1+0*(var(11) := 8050)
guard.sparkno = -1 + 0*(var(12):=1)
sparkxy = var(13):=220, var(14):=-65
hitsound = s1220, 0
guardsound = s1220, 0
ground.type = High
air.type = High
ground.slidetime = 5
ground.velocity = 0,-10
air.velocity = 0,-9
ground.hittime  = 20
air.hittime = 20
airguard.velocity = -1.9,-.8
fall = 1
air.fall = 1
fall.recover = 0
PalFX.time = 40
PalFX.add = -200,-200,-200
PalFX.mul = 256,256,256
PalFX.sinadd = 50,50,50,50
PalFX.invertall = 0
PalFX.color = 256
envshake.time = 12
envshake.ampl = Ifelse(random<=500,-10,10)

[State 0, DestroySelf]
type = DestroySelf
trigger1 = !animtime

;-------------------------------------------------------------------------------
;Super Blizzard Hitbox
[Statedef 3206]
type    = A
movetype= A
physics = N
juggle  = 1
velset = 0,0
ctrl = 0
anim = 1306
sprpriority = 2

[State 1501, PosSet]
type = null;PosSet
trigger1 = !time
y = 0

[State 0, PlaySnd]
type = null;PlaySnd
trigger1 =!time
value = S1110,0
channel = -1

[State 760, FX]
type = explod
trigger1 = !time
anim = 1305
sprpriority = 5
postype = p1
pos = 200, -59
pausemovetime = 84
supermovetime = -1
scale = 2.5, 2.5
ownpal = 1

[State 1110, Hitdef]
type = HitDef
trigger1 = Time = 0
attr = A, SP
damage = 16, 1
animtype = Heavy
guardflag = M
hitflag = MAF
priority = 3, Hit
pausetime = 0, 80
getpower = 0,0
sparkno = -1+0*(var(11) := 8050)
guard.sparkno = -1 + 0*(var(12):=1)
sparkxy = var(13):=220, var(14):=-65
hitsound = s1305, 0
guardsound = s1305, 0
ground.type = High
air.type = High
ground.slidetime = 5
ground.velocity = -2
air.velocity = -2,-6
ground.hittime  = 20
air.hittime = 20
airguard.velocity = -1.9,-.8
air.fall = 1
fall.recover = 0
palfx.time = 80
palfx.add = 0,50,240
palfx.mul = 120,224,150
palfx.sinadd = 85,55,110,10
Palfx.color = 0
palfx.invertall = 0

[State 1110]
type = destroyself
trigger1 = !animtime

;---------------------------------------------------------------------------
;The Royal Arms - Sword 1
[Statedef 3430]
physics  = N
anim = 3430
ctrl = 0
velset=0,0
sprpriority=5

[State 670, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 660, Rotate]
type = AngleSet
trigger1 = !Time
value = 0

[State 0, VelSet]
type = VelSet
trigger1 = !time
x = 15
y = 15

[State 670, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 670, Destroyself]
type = destroyself
trigger1 =!animtime

;---------------------------------------------------------------------------
;The Royal Arms - Sword 2
[Statedef 3431]
physics  = N
anim = 3431
ctrl = 0
velset=0,0
sprpriority=5

[State 670, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 660, Rotate]
type = AngleSet
trigger1 = !Time
value = 0

[State 0, VelSet]
type = VelSet
trigger1 = !time
x = -15
y = 15

[State 670, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 670, Destroyself]
type = destroyself
trigger1 =!animtime

;---------------------------------------------------------------------------
;The Royal Arms - Lance
[Statedef 3432]
physics  = N
anim = 3432
ctrl = 0
velset=0,0
sprpriority=5

[State 670, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 660, Rotate]
type = AngleSet
trigger1 = !Time
value = 0

[State 0, VelSet]
type = VelSet
trigger1 = !time
x = 15

[State 670, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 670, Destroyself]
type = destroyself
trigger1 =!animtime

;---------------------------------------------------------------------------
;The Royal Arms - Sword 3
[Statedef 3433]
physics  = N
anim = 3433
ctrl = 0
velset=0,0
sprpriority=5

[State 670, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 660, Rotate]
type = AngleSet
trigger1 = !Time
value = 0

[State 0, VelSet]
type = VelSet
trigger1 = !time
x = -15
y = -15

[State 670, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 670, Destroyself]
type = destroyself
trigger1 =!animtime

;---------------------------------------------------------------------------
;The Royal Arms - Sword 4
[Statedef 3434]
physics  = N
anim = 3434
ctrl = 0
velset=0,0
sprpriority=5

[State 670, Transparency]
type = Trans
trigger1 = 1
trans = Add

[State 660, Rotate]
type = AngleSet
trigger1 = !Time
value = 90

[State 0, VelSet]
type = VelSet
trigger1 = !time
y = -15

[State 670, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 670, Destroyself]
type = destroyself
trigger1 =!animtime

;---------------------------------------------------------------------------
;The Royal Arms Finish FX
[Statedef 3445]
physics  = N
anim = 1122
ctrl = 0
velset=0,0
sprpriority=4

[State 1100, Trans]
type = Trans
trigger1 =time<4
trans = add
ignorehitpause =1

[State 1100, Trans]
type = Trans
trigger1 =time>=4
trans = addalpha
alpha = 256-(24*(time-4)),256
ignorehitpause =1

[State 1120, Scale]
type = AngleDraw
trigger1 = 1
scale = .3,.95

[State 1120, BindToRoot]
type = BindToRoot
trigger1 =1
pos = 60,3
ignorehitpause =1
[State 1120, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 1120, Destroyself]
type = destroyself
trigger1 =root,stateno!=3414
trigger2 =root,Movetype=H
trigger3 =time>=12
;---------------------------------------------------------------------------
;The Royal Arms Finish FX
[Statedef 3446]
physics  = N
anim = 1123
ctrl = 0
velset=0,0
sprpriority=4

[State 1100, Trans]
type = Trans
trigger1 =time<4
trans = add
ignorehitpause =1

[State 1100, Trans]
type = Trans
trigger1 =time>=4
trans = addalpha
alpha = 256-(24*(time-4)),256
ignorehitpause =1

[State 1120, Scale]
type = AngleDraw
trigger1 = 1
scale = 1,.35

[State 1120, BindToRoot]
type = BindToRoot
trigger1 =1
pos = 60,3
ignorehitpause =1
[State 1120, Assert]
type = AssertSpecial
Trigger1 = 1
flag = noshadow
ignorehitpause =1
[State 1120, Destroyself]
type = destroyself
trigger1 =root,stateno!=3414
trigger2 =root,Movetype=H
trigger3 =time>=12

;-------------------------------------------------------------------------------
[Statedef 3480]
physics=N
anim=3480
Sprpriority=-99999

[State 3480, ScreenBound]
type = ScreenBound
trigger1 =1
value = 1
[State 3480, PosSet]
type = PosSet
trigger1 =1
x =ceil(pos x-GameHeight / GameWidth)
y =ceil(pos y-GameHeight / GameWidth)
ignorehitpause=1
[State 3480, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1
[State 3480, AssertSpecial]
type = AssertSpecial
trigger1 = 1
Flag = noFG
Flag2= nobardisplay
ignorehitpause =1

[State 3480,Speed]
type=null;helper
trigger1 =(Root,StateNo =[3300,3310])
trigger2 =(Root,StateNo =[3410,3422])
helpertype=normal
stateno=3490
ID=3490
name="lines"
postype=back
supermovetime=99999
pausemovetime=99999
ownpal=1
ignorehitpause=1
size.xScale=1
size.yScale=1

[State 3480, end]
type=destroyself
trigger1 = root,MoveType = H
[State 3480, ChangeState]
type = ChangeState
trigger1 =root,stateno=3311
trigger2 =root,stateno=3422&&root,animelemtime(9)>=15
trigger3 = (Root,StateNo !=[3300,3310]) && Root,StateNo != 3400 && (Root,StateNo !=[3410,3422])
value =3481
;-------------------------------------------------------------------------------
[Statedef 3481]
physics=N

[State 3481, Assert]
type=trans
trigger1=1
trans=addalpha
alpha=256-8*time, 0+8*time
ignorehitpause=1
[State 3481, ScreenBound]
type = ScreenBound
trigger1 =1
value = 1
[State 0, PosSet]
type = PosSet
trigger1 =1
x =ceil(pos x-GameHeight / GameWidth)
y =ceil(pos y-GameHeight / GameWidth)
ignorehitpause=1
[State 3481, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1
[State 3481, end]
type=destroyself
trigger1 =time>=32
;---------------------------------------------------------------------
;Line
[Statedef 3490]
physics=N
anim=3490
ctrl=0
velset=Ifelse(root,facing=1,2+random%8,-2-random%8), 0
sprpriority=-4+random%6

[State 3490, PosSet]
type = PosSet
trigger1 =1
x =floor(pos x-GameWidth)+random/2
y =ceil(pos y-GameHeight)+random/2

[State 3490, VarRandom]
type = VarRandom
trigger1 =!time
v =41
range = 0,8
ignorehitpause =1

[State 3490, AngleDraw]
type = AngleDraw
trigger1 =var(41)
scale = .5+Ifelse(var(41)>=7,.25,Ifelse((var(41)=[3,5]),.125,Ifelse((var(41)=[1,2]),.1,.35))),.75+Ifelse(var(41)>=7,.25,Ifelse((var(41)=[3,5]),.125,Ifelse((var(41)=[1,2]),.1,.35)))
ignorehitpause =1

[State 3490, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1
[State 3490, Assert]
type=trans
trigger1=1
trans=addalpha
alpha=256-32*var(41), 256
ignorehitpause=1

[State 3490, End]
type=destroyself
trigger1=root,Movetype=H
trigger2=time>=14
trigger3 =(root,stateno!=[3300,3310])&&(root,stateno!=[3410,3422])

;---------------------------------------------------------------------------
;CAMERA FOCUS
[Statedef 6001]
type = S
physics  = S
anim = 0
ctrl = 0

[state 6001,TURN]
type=turn
trigger1=ishelper(6001)
trigger1=facing!=root,facing
ignorehitpause=1

[State 6001,vel]
type = VelSet
trigger1 = parent,pos X > 0
x = ifelse(facing = 1,4,-4)
[State 6001,vel]
type = VelSet
trigger1 = parent,pos X < 0
x = ifelse(facing = 1,-4,4)
[State 6001,vel]
type = VelSet
trigger1 = parent,pos X = [-5,5]
x = 0

[State 6001, WIDTH]
type = Width
trigger1 = 1
value = 1,1

[State 6001, NHB]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1

[State 6001,AS]
type = AssertSpecial
Trigger1 = 1
flag = invisible
flag2 = noshadow

[State 6001,Bound]
type = ScreenBound
trigger1 =1
value =1
movecamera = 320,0
[State 6001,push]
type = PlayerPush
trigger1 =1
value = 0

[State 6001, Destroyself]
type = destroyself
trigger1 = Time = 50
trigger1 = enemy, Life >= 1
trigger2=numhelper(6001)>=2

;========================<SPARKS>=============================
;Guard Spark (Normal)
[StateDef 8000]
type = A
physics = N
moveType = I
anim = 8000
velset = 0,0
sprPriority = 5

[State 8000, Assert: No Shadow]
type = AssertSpecial
trigger1 = 1
flag = NoShadow
ignoreHitPause = 1

[State 8000, Scale]
type = AngleDraw
trigger1 = 1
scale = 0.125 + (0.046875 * Time), 0.125 + (0.046875 * Time)
ignoreHitPause = 1

[State 8000, Transparency]
type = Trans
trigger1 = Time < 4
trans = AddAlpha
alpha = 256, 256
ignoreHitPause = 1

[State 8000, Transparency]
type = Trans
trigger1 = Time >= 4
trans = AddAlpha
alpha = 256 - 64 * (Time - 4), 256
ignoreHitPause = 1

[State 8000, End]
type = DestroySelf
trigger1 = Time >= 8


;Guard Spark (Special)
[StateDef 8001]
type = A
physics = N
moveType = I
anim = 8001
velSet = 0,0
sprPriority = 5

[State 8001, Assert: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = NoShadow
ignoreHitPause = 1

[State 8001, Scale]
type = AngleDraw
trigger1 = 1
scale = 0.25 + (0.03125 * Time), 0.25 + (0.03125 * Time)
ignoreHitPause = 1

[State 8001, Transparency]
type = Trans
trigger1 = time < 4
trans = AddAlpha
alpha = 256, 256
ignoreHitPause = 1

[State 8001, Transparency]
type = Trans
trigger1 = Time >= 4
trans = AddAlpha
alpha = 256 - 64 * (Time - 4), 256
ignoreHitPause = 1

[State 8001, End]
type = DestroySelf
trigger1 = Time >= 8


;=========================================================================
;HI Res Hitspark Coding 1.0
;=========================================================================
;Hit Spark for Helpers and Throws
[StateDef 8005]
physics = N
anim = 8010
velSet = 0,0
sprPriority = Ifelse(root,stateno=3301,15,5)

[State 8005, Assert: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = NoShadow

[State 8005, VarSet]
type = VarSet
trigger1 =!time 
var(33)=Ifelse((parent,stateno=[0,999]),8012,Ifelse((parent,stateno=[1000,2999]),8013,8014))
[State 8005, VarSet]
type = VarSet
trigger1 =!time 
fvar(18)=Ifelse(var(33)=8010,0.3,Ifelse(var(33)=8011,0.35,Ifelse(var(33)=8012,0.4,Ifelse(var(33)=8013,0.45,0.5))))
[State 8005, RemapPal]
type = RemapPal
trigger1 =!time&&((root,var(43)=0)||(root,var(43)=2))
source = 8010,1
dest = 8010,Ifelse(var(33)=8014,3,Ifelse(var(33)=8013,2,1))

[State 8005, AngleSet]
type = AngleDraw
trigger1 = 1
value = 30 * (Random % 12)+30*time

[State 8005, Scale]
type = AngleDraw
trigger1 = Time < 10
scale = fvar(18) - (Time * fvar(18)*0.1), fvar(18) - (Time * fvar(18)*0.1)
[State 8005, Scale]
type = AngleDraw
trigger1 = Time >= 10
scale = 0,0

[State 8005, Transparency]
type = Trans
trigger1 = 1
trans = AddAlpha
alpha = 256 - (16 * Time),256

[State 8005, Helper]
type = Helper
trigger1 =!time 
helpertype = normal
name ="Center" 
ID =8011 
stateno =8011
persistent=0
size.xscale =1 
size.yscale =1 
ownpal=0
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
[State 8005, Helper]
type = Helper
trigger1 =!time 
helpertype = normal
name ="Streaks" 
ID =8012
stateno =8012
persistent=0
size.xscale =1 
size.yscale =1 
ownpal=0
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
[State 8005, Helper]
type = Helper
trigger1 =!time&&(var(33)=[8012,8014])
trigger1 =root,var(43)=0
trigger2 =!time&&(var(33)=[8013,8014])
trigger2 =root,var(43)
helpertype = normal
name ="Back" 
ID =8013
stateno =8013
facing = -1
persistent=0
size.xscale =1 
size.yscale =1 
ownpal=0
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
[State 8005, Helper]
type = Helper
trigger1 =!time
helpertype = normal
name ="Impact" 
ID =8014
stateno =8014
facing = -1
persistent=0
size.xscale =1 
size.yscale =1 
ownpal=0
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1

[State 8005, End]
type = DestroySelf
trigger1 = Time >= 16
;-------------------------------------------------------------------------
;Hit Spark
[StateDef 8010]
physics = N
anim = 8010
velSet = 0,0
sprPriority = 5

[State 8010, Assert: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = NoShadow

[State 8010, VarSet]
type = VarSet
trigger1 =!time 
var(33)=root,var(33)
[State 8010, VarSet]
type = VarSet
trigger1 =!time 
fvar(18)=Ifelse(var(33)=8010,0.3,Ifelse(var(33)=8011,0.35,Ifelse(var(33)=8012,0.4,Ifelse(var(33)=8013,0.45,0.5))))
[State 8010, RemapPal]
type = RemapPal
trigger1 =!time&&((root,var(43)=0)||(root,var(43)=2))
source = 8010,1
dest = 8010,Ifelse(var(33)=8014,3,Ifelse(var(33)=8013,2,1))

[State 8010, AngleSet]
type = AngleDraw
trigger1 = 1
value = 30 * (Random % 12)+30*time

[State 8010, Scale]
type = AngleDraw
trigger1 = Time < 10
scale = fvar(18) - (Time * fvar(18)*0.1), fvar(18) - (Time * fvar(18)*0.1)
[State 8010, Scale]
type = AngleDraw
trigger1 = Time >= 10
scale = 0,0

[State 8010, Transparency]
type = Trans
trigger1 = 1
trans = AddAlpha
alpha = 256 - (16 * Time),256

[State 8010, Helper]
type = Helper
trigger1 =!time 
helpertype = normal
name ="Center" 
ID =8011 
stateno =8011
persistent=0
size.xscale =1 
size.yscale =1 
ownpal=0
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
[State 8010, Helper]
type = Helper
trigger1 =!time 
helpertype = normal
name ="Streaks" 
ID =8012
stateno =8012
persistent=0
size.xscale =1 
size.yscale =1 
ownpal=0
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
[State 8010, Helper]
type = Helper
trigger1 =!time&&(var(33)=[8012,8014])
trigger1 =root,var(43)=0
trigger2 =!time&&(var(33)=[8013,8014])
trigger2 =root,var(43)
helpertype = normal
name ="Back" 
ID =8013
stateno =8013
facing = -1
persistent=0
size.xscale =1 
size.yscale =1
ownpal=0
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1 
[State 8010, Helper]
type = Helper
trigger1 =!time
helpertype = normal
name ="Impact" 
ID =8014
stateno =8014
facing = -1
persistent=0
size.xscale =1 
size.yscale =1 
ownpal=0
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1

[State 8010, End]
type = DestroySelf
trigger1 = Time >= 16
;-------------------------------------------------------------------------
;Center Spark
[StateDef 8011]
physics = N
anim = 8011
velSet = 0,0
sprPriority = Ifelse(root,stateno=3301,15,5)

[State 8011, Assert: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = NoShadow

[State 8011, VarSet]
type = VarSet
trigger1 =!time 
var(33)=parent,var(33)
[State 8011, VarSet]
type = VarSet
trigger1 =!time 
fvar(17)=Ifelse(var(33)=8010,0.15,Ifelse(var(33)=8011,0.175,Ifelse(var(33)=8012,0.2,Ifelse(var(33)=8013,0.225,0.25))))
[State 8011, VarSet]
type = VarSet
trigger1 =!time 
fvar(18)=Ifelse(var(33)=8010,0.009375,Ifelse(var(33)=8011,0.0109375,Ifelse(var(33)=8012,0.0125,Ifelse(var(33)=8013,0.0140625,0.015625))))

[State 8011, AngleSet]
type = AngleDraw
trigger1 = !time
value = 90 * (Random % 4)

[State 8011, Scale]
type = AngleDraw
trigger1 = 1
scale =  fvar(17) + (fvar(18) * Time), fvar(17) + (fvar(18) * Time)

[State 8011, Transparency]
type = Trans
trigger1 = 1
trans = AddAlpha
alpha = 256 - (16 * Time),256

[State 8011, End]
type = DestroySelf
trigger1 = Time >= 16
;-------------------------------------------------------------------------
;Streaks Spark
[StateDef 8012]
physics = N
anim = 8012
velSet = 0,0
sprPriority = Ifelse(root,stateno=3301,15,5)

[State 8012, Assert: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = NoShadow

[State 8012, VarSet]
type = VarSet
trigger1 =!time 
var(33)=parent,var(33)
[State 8012, VarSet]
type = VarSet
trigger1 =!time 
fvar(17)=Ifelse(var(33)=8010,0.15,Ifelse(var(33)=8011,0.175,Ifelse(var(33)=8012,0.2,Ifelse(var(33)=8013,0.225,0.25))))
[State 8012, VarSet]
type = VarSet
trigger1 =!time 
fvar(18)=Ifelse(var(33)=8010,0.009375,Ifelse(var(33)=8011,0.0109375,Ifelse(var(33)=8012,0.0125,Ifelse(var(33)=8013,0.0140625,0.015625))))

[State 8012, AngleSet]
type = AngleDraw
trigger1 = !time
value = 90 * (Random % 4)

[State 8012, Scale]
type = AngleDraw
trigger1 = 1
scale =  fvar(17) + (fvar(18) * Time), fvar(17) + (fvar(18) * Time)

[State 8012, Transparency]
type = Trans
trigger1 = 1
trans = AddAlpha
alpha = 256 - (16 * Time),256

[State 8012, End]
type = DestroySelf
trigger1 = Time >= 16
;-------------------------------------------------------------------------
;Back Spark
[StateDef 8013]
physics = N
anim = Ifelse(root,var(43),8016,8013)
velSet = 0,0
sprPriority =Ifelse(root,stateno=3301,11,-3)
[State 8013, Assert: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = NoShadow

[State 8013, VarSet]
type = VarSet
trigger1 =!time 
var(33)=parent,var(33)
[State 8013, VarSet]
type = VarSet
trigger1 =!time&&anim=8016 
fvar(17)=Ifelse(var(33)=8013,0.4,0.5)
[State 8013, VarSet]
type = VarSet
trigger1 =!time&&anim=8016 
fvar(18)=Ifelse(var(33)=8013,0.4,0.5)
[State 8013, VarSet]
type = VarSet
trigger1 =!time&&anim!=8016 
fvar(17)=Ifelse(var(33)=8012,0.35,Ifelse(var(33)=8013,0.375,0.4))
[State 8013, VarSet]
type = VarSet
trigger1 =!time&&anim!=8016 
fvar(18)=0.0125

[State 8013, AngleSet]
type = AngleDraw
trigger1 = !time
value = Ifelse(random<=500,360,-360)

[State 8013, Scale]
type = AngleDraw
trigger1 = anim=8016
scale =  fvar(17), fvar(18)
[State 8013, Scale]
type = AngleDraw
trigger1 = anim!=8016
scale =  fvar(17) + (fvar(18) * Time), fvar(17) - (fvar(18) * Time)

[State 8013, Transparency]
type = Trans
trigger1 = 1
trans = AddAlpha
alpha = 256 - (32 * Time),256

[State 8013, End]
type = DestroySelf
trigger1 = Time >= 8
;-------------------------------------------------------------------------
;Impact Spark
[StateDef 8014]
physics = N
anim = 8014
velSet = 0,0
sprPriority =Ifelse(root,stateno=3301,13,3)

[State 8014, Assert: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = NoShadow

[State 8014, VarSet]
type = VarSet
trigger1 =!time 
var(33)=parent,var(33)

[State 8014, VarSet]
type = VarSet
trigger1 =!time&&((parent,stateno=8005)||(parent,stateno=8010))
fvar(17)=Ifelse(var(33)=8010,0.3,Ifelse(var(33)=8011,0.35,Ifelse(var(33)=8012,0.4,Ifelse(var(33)=8013,0.45,0.5))))
[State 8014, VarSet]
type = VarSet
trigger1 =!time&&((parent,stateno=8005)||(parent,stateno=8010))
fvar(18)=Ifelse(var(33)=8010,0.0375,Ifelse(var(33)=8011,0.04375,Ifelse(var(33)=8012,0.05,Ifelse(var(33)=8013,0.05625,0.0625))))
[State 8014, VarSet]
type = VarSet
trigger1 =!time&&((parent,stateno=8015)||(parent,stateno=8020))
fvar(17)=Ifelse(var(33)=8020,0.2,Ifelse(var(33)=8021,0.225,Ifelse(var(33)=8022,0.25,Ifelse(var(33)=8023,0.275,0.3))))
[State 8014, VarSet]
type = VarSet
trigger1 =!time&&((parent,stateno=8015)||(parent,stateno=8020))
fvar(18)=0.025

[State 8014, VarSet]
type = VarSet
trigger1 =!time
var(10)=Ifelse((var(33)=[8010,8012]),128,Ifelse(var(33)=8013,192,256))
[State 8014, VarSet]
type = VarSet
trigger1 =!time
var(11)=Ifelse(var(33)>=8020,64,Ifelse((var(33)=[8010,8012]),16,Ifelse(var(33)=8013,24,32)))

[State 8014, AngleSet]
type = AngleDraw
trigger1 = !time
value = 30 * (Random % 12)

[State 8014, Scale]
type = AngleDraw
trigger1 = (parent,stateno=8005||parent,stateno=8010)
scale =  fvar(17) - (fvar(18) * Time), fvar(17) - (fvar(18) * Time)
[State 8014, Scale]
type = AngleDraw
trigger1 = (parent,stateno=8015||parent,stateno=8020)
scale =  fvar(17) + (fvar(18) * Time), fvar(17) + (fvar(18) * Time)

[State 8014, Transparency]
type = Trans
trigger1 = 1
trans = AddAlpha
alpha = var(10) - (var(11) * Time),256

[State 8014, End]
type = DestroySelf
trigger1 = Time >= 8
;-------------------------------------------------------------------------
;Slash Spark for Helpers and Throws
[StateDef 8015]
physics = N
anim = 8040
velSet = 0,0
sprPriority = 5

[State 8015, Assert: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = NoShadow

[State 8015, VarSet]
type = VarSet
trigger1 =!time 
var(33)=Ifelse((parent,stateno=[0,999]),8022,Ifelse((parent,stateno=[1000,2999]),8023,8024))
[State 8015, VarSet]
type = VarSet
trigger1 =!time 
fvar(17)=0.025
[State 8015, VarSet]
type = VarSet
trigger1 =!time 
fvar(18)=Ifelse(var(33)=8020,0.35,Ifelse(var(33)=8021,0.375,Ifelse(var(33)=8022,0.4,Ifelse(var(33)=8023,0.425,0.45))))
[State 8015, RemapPal]
type = RemapPal
trigger1 =!time&&((root,var(43)=0)||(root,var(43)=2))
source = 8010,1
dest = 8010,Ifelse(var(33)=8024,3,Ifelse(var(33)=8023,2,1))

[State 8015, AngleSet]
type = AngleDraw
trigger1 = !time
value = 30 * (Random % 12)

[State 8015, Scale]
type = AngleDraw
trigger1 = 1
scale = fvar(18) + (Time * fvar(17)), fvar(18) - (Time * fvar(17))

[State 8015, Transparency]
type = Trans
trigger1 = 1
trans = AddAlpha
alpha = 256 - (16 * Time),256

[State 8015, Helper]
type = Helper
trigger1 =!time 
helpertype = normal
name ="Center" 
ID =8021 
stateno =8021
persistent=0
size.xscale =1 
size.yscale =1 
ownpal=0
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
[State 8015, Helper]
type = Helper
trigger1 =!time&&root,var(43)=0
helpertype = normal
name ="Streaks" 
ID =8022
stateno =8022
persistent=0
size.xscale =1 
size.yscale =1 
ownpal=0
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
[State 8015, Helper]
type = Helper
trigger1 =!time&&root,var(43)=0&&(var(33)=[8022,8024])
helpertype = normal
name ="Back" 
ID =8023
stateno =8023
facing = -1
persistent=0
size.xscale =1 
size.yscale =1 
ownpal=0
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
[State 8015, Helper]
type = Helper
trigger1 =!time&&root,var(43)=0
helpertype = normal
name ="Impact" 
ID =8014
stateno =8014
facing = -1
persistent=0
size.xscale =1 
size.yscale =1 
ownpal=0
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
[State 8015, Helper]
type = Helper
trigger1 =time <= 4&&root,var(43)
helpertype = normal
name ="Particles" 
ID =8024
stateno =8024
size.xscale =1 
size.yscale =1
ownpal=0
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1

[State 8015, End]
type = DestroySelf
trigger1 = Time >= 16


;-------------------------------------------------------------------------
;Slash Spark
[StateDef 8020]
physics = N
anim = 8040
velSet = 0,0
sprPriority = 5

[State 8020, Assert: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = NoShadow

[State 8020, VarSet]
type = VarSet
trigger1 =!time 
var(33)=root,var(33)
[State 8020, VarSet]
type = VarSet
trigger1 =!time 
fvar(17)=0.025
[State 8020, VarSet]
type = VarSet
trigger1 =!time 
fvar(18)=Ifelse(var(33)=8020,0.35,Ifelse(var(33)=8021,0.375,Ifelse(var(33)=8022,0.4,Ifelse(var(33)=8023,0.425,0.45))))
[State 8020, RemapPal]
type = RemapPal
trigger1 =!time&&((root,var(43)=0)||(root,var(43)=2))
source = 8010,1
dest = 8010,Ifelse(var(33)=8024,3,Ifelse(var(33)=8023,2,1))

[State 8020, AngleSet]
type = AngleDraw
trigger1 = !time
value = 30 * (Random % 12)

[State 8020, Scale]
type = AngleDraw
trigger1 = 1
scale = fvar(18) + (Time * fvar(17)), fvar(18) - (Time * fvar(17))

[State 8020, Transparency]
type = Trans
trigger1 = 1
trans = AddAlpha
alpha = 256 - (16 * Time),256

[State 8020, Helper]
type = Helper
trigger1 =!time 
helpertype = normal
name ="Center" 
ID =8021 
stateno =8021
persistent=0
size.xscale =1 
size.yscale =1 
ownpal=0
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
[State 8020, Helper]
type = Helper
trigger1 =!time&&root,var(43)=0
helpertype = normal
name ="Streaks" 
ID =8022
stateno =8022
persistent=0
size.xscale =1 
size.yscale =1 
ownpal=0
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
[State 8020, Helper]
type = Helper
trigger1 =!time&&root,var(43)=0&&(var(33)=[8022,8024])
helpertype = normal
name ="Back" 
ID =8023
stateno =8023
facing = -1
persistent=0
size.xscale =1 
size.yscale =1 
ownpal=0
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
[State 8020, Helper]
type = Helper
trigger1 =!time&&root,var(43)=0
helpertype = normal
name ="Impact" 
ID =8014
stateno =8014
facing = -1
persistent=0
size.xscale =1 
size.yscale =1 
ownpal=0
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
[State 8020, Helper]
type = Helper
trigger1 =time <= 4&&root,var(43)
helpertype = normal
name ="Particles" 
ID =8024
stateno =8024
size.xscale =1 
size.yscale =1
ownpal=0
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1
[State 8020, End]
type = DestroySelf
trigger1 = Time >= 16
;-------------------------------------------------------------------------
;Center Slash
[StateDef 8021]
physics = N
anim = Ifelse(root,var(43),8044,8041)
velSet = 0,0
sprPriority = 5

[State 8021, Assert: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = NoShadow

[State 8021, VarSet]
type = VarSet
trigger1 =!time 
var(33)=parent,var(33)
[State 8021, VarSet]
type = VarSet
trigger1 =!time 
fvar(17)=Ifelse(var(33)=8020,0.25,Ifelse(var(33)=8021,0.275,Ifelse(var(33)=8022,0.3,Ifelse(var(33)=8023,0.325,0.35))))

[State 8021, AngleSet]
type = AngleDraw
trigger1 = !time
value = 90 * (Random % 4)

[State 8021, Scale]
type = AngleDraw
trigger1 =anim!=8044
scale = fvar(17) - (0.0125 * time), fvar(17) - (0.0125 * time)
[State 8021, Scale]
type = AngleDraw
trigger1 =anim=8044
scale = (fvar(17) - 0.05) + (0.025 * time), (fvar(17) - 0.05) + (0.025 * time)

[State 8021, Transparency]
type = Trans
trigger1 =root,var(43)=0
trans = AddAlpha
alpha = 256 - (16 * Time),256
[State 8021, Transparency]
type = Trans
trigger1 =root,var(43)!=0
trans = AddAlpha
alpha = 256 - (32 * Time),256

[State 8021, End]
type = DestroySelf
trigger1 = Ifelse(root,var(43)=0,Time >= 10,Time >= 16)
;-------------------------------------------------------------------------
;Streaks Slash
[StateDef 8022]
physics = N
anim = 8042
velSet = 0,0
sprPriority = 5

[State 8022, Assert: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = NoShadow

[State 8022, VarSet]
type = VarSet
trigger1 =!time 
var(33)=parent,var(33)
[State 8022, VarSet]
type = VarSet
trigger1 =!time 
fvar(17)=Ifelse(var(33)=8020,0.09,Ifelse(var(33)=8021,0.175,Ifelse(var(33)=8022,0.2,Ifelse(var(33)=8023,0.225,0.25))))

[State 8022, AngleSet]
type = AngleDraw
trigger1 = !time
value = 90 * (Random % 4)

[State 8022, Scale]
type = AngleDraw
trigger1 = 1
scale =  fvar(17) + (0.0125 * Time), fvar(17) + (0.0125 * Time)

[State 8022, Transparency]
type = Trans
trigger1 = 1
trans = AddAlpha
alpha = 256 - (16 * Time),256

[State 8022, End]
type = DestroySelf
trigger1 = Time >= 16
;-------------------------------------------------------------------------
;Back Slash
[StateDef 8023]
physics = N
anim = 8043
velSet = 0,0
sprPriority =-3
[State 8023, Assert: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = NoShadow

[State 8023, VarSet]
type = VarSet
trigger1 =!time 
var(33)=parent,var(33)
[State 8023, VarSet]
type = VarSet
trigger1 =!time
fvar(17)=Ifelse(var(33)=8022,0.2,Ifelse(var(33)=8022,0.225,0.25))
[State 8023, VarSet]
type = VarSet
trigger1 =!time
fvar(18)=0.025

[State 8023, AngleSet]
type = AngleDraw
trigger1 = !time
value = Ifelse(random<=500,360,-360)

[State 8023, Scale]
type = AngleDraw
trigger1 = anim=8016
scale =  fvar(17), fvar(18)
[State 8023, Scale]
type = AngleDraw
trigger1 = anim!=8016
scale =  fvar(17) + (fvar(18) * Time), fvar(17) + (fvar(18) * Time)

[State 8023, Transparency]
type = Trans
trigger1 = 1
trans = AddAlpha
alpha = 256 - (32 * Time),256

[State 8023, End]
type = DestroySelf
trigger1 = Time >= 8

;-------------------------------------------------------------------------
;Particles
[StateDef 8024]
physics = N
anim = 8045
velset = -10 + (random / 50.0), -10 + (random / 50.0)
sprPriority = 5

[State 8024, Assert: NoShadow]
type = AssertSpecial
trigger1 = 1
flag = NoShadow
[State 8024, VarSet]
type = VarSet
trigger1 =!time 
fvar(17)= 0.25 + (random / 5000.0)

[State 8024, Scale]
type = AngleDraw
trigger1 = 1
scale = fvar(17) , fvar(17)

[State 8024, Transparency]
type = Trans
trigger1 = 1
trans = AddAlpha
alpha = 256 - (32 * Time),256

[State 8024, End]
type = DestroySelf
trigger1 = Time >= 16

;Jump dust
[Statedef 8100]
type = S
anim = 1
velset = 0, 0

[State 8100, Bind]
type = bindtoroot
trigger1 = time

[State 8100, Dust]
type = explod
trigger1 = !time
anim = 8100
sprpriority = 3
postype = p1
pos = 0, ceil(pos y)
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 8100, Dust]
type = explod
trigger1 = !time || time = 2 || time = 6
anim = 8101
sprpriority = 3
postype = p1
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 8100, End]
type = destroyself
trigger1 = time >= 7


;Dash dust
[Statedef 8103]
type = A
anim = 1
velset = 0, 0
sprpriority = 5

[State 8103, Pos]
type = posset
trigger1 = !time = 0
y = 0

[State 8103, Dust]
type = explod
trigger1 = time = 0 || time = 3 || time = 6
anim = 8103
ID = ifelse((time = 6), 3, ifelse((time = 3), 2, 1))
postype = p1
pos = 0, -4
random = 8, 8
vel = -3 -(random / 1000.0), -2 -(random / 2000.0)
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
removetime = 16
sprpriority = 3
pausemovetime = -1
supermovetime = -1

[State 8103, Scale]
type = modifyexplod
trigger1 = numexplod(1)
ID = 1
scale = 0.1 + (0.025 * time), 0.1 + (0.025 * time)
trans = addalpha
alpha = 256 -(16 * time), 256

[State 8103, Scale]
type = modifyexplod
trigger1 = numexplod(2)
ID = 2
scale = 0.1 + (0.025 * (time -3)), 0.1 + (0.025 * (time -3))
trans = addalpha
alpha = 256 -(16 * (time -3)), 256

[State 8103, Scale]
type = modifyexplod
trigger1 = numexplod(3)
ID = 3
scale = 0.1 + (0.025 * (time -6)), 0.1 + (0.025 * (time -6))
trans = addalpha
alpha = 256 -(16 * (time -6)), 256

[State 8103, End]
type = removeexplod
trigger1 = time >= 22

[State 8103, End]
type = destroyself
trigger1 = !numexplod

;-----------------------------------
;Ground Impact 
[Statedef 8110]
type = A
anim = 1
velset = 0, 0
sprpriority = 5

[State 8110, FX]
type = explod
trigger1 = !time
anim = 8110
ID = ifelse(time = 8, 3, ifelse(time = 4, 2, 1))
postype = p1
removetime = 8
sprpriority = -4
pausemovetime = -1
supermovetime = -1

[State 8110, FX]
type = explod
trigger1 = !time
anim = 8120
ID = 2
postype = p1
removetime = 8
sprpriority = -4
pausemovetime = -1
supermovetime = -1

[State 8110, Scale]
type = modifyexplod
trigger1 = 1
scale = 0.25 + (0.03125 * time), 0.25 + (0.03125 * time)
trans = addalpha
alpha = ifelse(time < 4, 256, 256 -(64 * (time -4))), 256

[State 8110, End]
type = removeexplod
trigger1 = time >= 8

[State 8110, End]
type = destroyself
trigger1 = !numexplod

;WALL IMPACT DUST
[StateDef 8111]
type = A
anim = 1
velSet = 0,0
sprPriority = 5

[State 8111, Impact Dust Explod 1]
type = Explod
trigger1 = !Time
anim = 8111
ID = ifElse(Time = 8, 3, ifElse(Time = 4, 2, 1))
posType = P1
removeTime = 8
sprPriority = -4
pauseMoveTime = -1
superMoveTime = -1

[State 8111, Impact Dust Explod 2]
type = Explod
trigger1 = !Time
anim = 8121
ID = 2
posType = P1
removeTime = 8
sprPriority = -4
pauseMoveTime = -1
superMoveTime = -1

[State 8111, Scale]
type = ModifyExplod
trigger1 = 1
scale = 0.25 + (0.03125 * Time), 0.25 + (0.03125 * Time)
trans = AddAlpha
alpha = ifElse(Time < 4, 256, 256 - (64 * (Time - 4))), 256

[State 8111, Remove Explods]
type = RemoveExplod
trigger1 = Time >= 8

[State 8111, End]
type = DestroySelf
trigger1 = !NumExplod

;FLAMES
[Statedef 8150]
type = A
velset = 0, 0
anim = 1

[State 8150, player]
type = varset
trigger1 = !time
var(0) = parent, var(43)

[State 8150, Pos]
type = posset
trigger1 = playerIDexist(var(0))
x = ceil(playerID(var(0)), pos x)
y = ceil(playerID(var(0)), pos y) + (playerID(var(0)), const(size.mid.pos.y))

[State 8150, Pos]
type = posset
trigger1 = playerIDexist(var(0))
trigger1 = playerID(var(0)), statetype = L
x = ceil(playerID(var(0)), pos x)
y = ceil(playerID(var(0)), pos y) - 20

[State 8150, facing]
type = turn
trigger1 = playerIDexist(var(0))
trigger1 = facing != (playerID(var(0)), facing)

[State 8150, flames]
type = explod
trigger1 = playerIDexist(var(0))
anim = 8150
sprpriority = 3
postype = p1
random = 40, 40
vel = (random / 2000.0), -.5 -(random / 2000.0)
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
scale = 0.5, 0.5
ownpal = 1

[State 8150, flames]
type = explod
trigger1 = playerIDexist(var(0))
anim = 8150
sprpriority = 3
postype = p1
random = 60, 60
vel = (random / 2000.0), -.5 -(random / 2000.0)
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
scale = 0.5, 0.5
ownpal = 1

[State 8150, End]
type = destroyself
trigger1 = time >= 600
trigger2 = !playerIDexist(var(0))

[State 8150, End]
type = destroyself
triggerall = playerIDexist(var(0))
trigger1 = playerID(var(0)), ctrl
trigger2 = playerID(var(0)), movetype != H || playerID(var(0)), stateno = 5300
trigger3 = playerID(var(0)), statetype = L && (playerID(var(0)), stateno != [5080, 5081])

;RECOVER FX
[Statedef 8200]
type = A
velset = 0, 0
anim = 8200
sprpriority = 5

[State 8200, No Shadow]
type = assertspecial
trigger1 = 1
flag = noshadow
ignoreHitPause = 1

[State 8200, Scale]
type = angledraw
trigger1 = 1
scale = 0.25 + (0.017 * time), 0.25 + (0.017 * time)
ignoreHitPause = 1

[State 8200, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = ceil(256 -17.1 * time), 256
ignoreHitPause = 1

[State 8200, End]
type = destroyself
trigger1 = time >= 15


;COUNTER FX
[Statedef 8290]
type = A
physics = N
velset = 0, 0
anim = 1

[State 8290, Circle]
type = explod
trigger1 = !numexplod(8290)
anim = 8290
ID = 8290
sprpriority = 64
postype = p1
facing = facing
removetime = 32
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 8290, Scale]
type = modifyexplod
trigger1 = time < 8
ID = 8290
scale = 0.5, 0.5
trans = addalpha
alpha = 256, 0

[State 8290, Scale]
type = modifyexplod
trigger1 = time >= 8
ID = 8290
scale = 0.5 + .0625 * (time -8), 0.5 + .0625 * (time -8)
trans = addalpha
alpha = 256 -32 * (time -8), 32 * (time -8)

[State 8290, Safety]
type = removeexplod
trigger1 = time >= 16

[State 8290, End]
type = destroyself
trigger1 = time >= 16

;MAX MODE TEXT FX
[StateDef 8291]
type = A
physics = N
velSet = 0,0
anim = 1

[State 8291, "Power Up!" Text Explod]
type = Explod
trigger1 = !NumExplod(8291)
anim = 8291
ID = 8291
sprPriority = 64
posType = P1
facing = Facing
removeTime = 32
pauseMoveTime = -1
superMoveTime = -1
ownPal = 1

[State 8291, Scale]
type = ModifyExplod
trigger1 = Time < 8
ID = 8291
scale = 0.5, .5
trans = AddAlpha
alpha = 256,0

[State 8291, Scale]
type = ModifyExplod
trigger1 = Time >= 8
ID = 8291
scale = 0.5 + 0.0625 * (Time - 8), 0.5 + 0.0625 * (Time - 8)
trans = AddAlpha
alpha = 256 - 32 * (Time - 8), 32 * (Time - 8)

[State 8291, Safety]
type = RemoveExplod
trigger1 = Time >= 16

[State 8291, End]
type = DestroySelf
trigger1 = Time >= 16

;POWER CHARGE MAIN FX 
[Statedef 8330]
type = A
physics = N
movetype = I
anim = 1
ctrl = 0
velset = 0, 0

[State 8330, Bind]
type = bindtoroot
trigger1 = (root, stateno = 730)
pos = 0,0

[State 8330, Snd]
type = playsnd
trigger1 = !time
value = 730,0
channel = 0

[State 8330, Aura]
type = explod
trigger1 = !numexplod(8330)
ID = 8330
anim = 8330
sprpriority = 3
postype = p1
bindtime = -1
removetime = -1
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 8330, Dust]
type = explod
trigger1 = !(time % 6)
anim = 8105
sprpriority = -3
postype = p1
pos = 0, -ceil(pos y)
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 8330, FX]
type = modifyexplod
trigger1 = numexplod(8330) && root, power < 3000
ID = 8330
scale = 0.5, 0.1 + 0.4 * (root, power / 3000.0)

[State 8330, FX]
type = modifyexplod
trigger1 = numexplod(8330) && root, power >= 3000
ID = 8330
scale = 0.5, 0.5

[State 8330, End]
type = stopsnd
trigger1 = root, stateno != 730
channel = 0

[State 8330, End]
type = removeexplod
trigger1 = root, stateno != 730

[State 8330, End]
type = destroyself
trigger1 = root, stateno != 730


;POWER CHARGE Particles 
[Statedef 8331]
type = A
physics = N
movetype = I
anim = 1
ctrl = 0
velset = 0, 0

[State 8331, Bind]
type=bindtoroot
trigger1= !(time%8)
pos=ceil(-153+(random/3.125)),ceil(82-(random/3.125))

[State 8331, Particle]
type=explod
trigger1= (time%8)=1
anim=8331
sprpriority=ifelse(random<750,5,-1)
postype=p1
vel= ((rootdist x+1)/32.0), ((rootdist y-75)/32.0)
scale= ifelse(random<500,.5,-.5), ifelse(random<500,.5,-.5)
pausemovetime=-1
supermovetime=-1
ownpal=1

[State 8331, End]
type = removeexplod
trigger1 = root, stateno != 730

[State 8331, End]
type = destroyself
trigger1 = root, stateno != 730


;ZERO COUNTER PAUSE
[Statedef 8350]
type = A
physics = N
movetype = I
anim = 1
ctrl = 0
velset = 0, 0

[State 8350, BG PalFX]
type = bgpalfx
trigger1 = 1
time = 1
color = 16 * time
mul = 16 * time, 16 * time, 16 * time

[State 8350, Circle]
type = explod
trigger1 = !time
anim = 8350
ID = 1
sprpriority = 3
postype = p1
removetime = 16
supermovetime = -1
ownpal = 1

[State 8350, Scale]
type = modifyexplod
trigger1 = numexplod(1)
ID = 1
scale = (0.0625 * time), (0.0625 * time)
trans = addalpha
alpha = 256 -(16 * time), 256

[State 8350, Lightning]
type = explod
trigger1 = !time
anim = 8351
ID = 2
sprpriority = -2
postype = p1
pos = 0, -ceil(pos y)
supermovetime = -1
ownpal = 1

[State 8350, End]
type = destroyself
trigger1 = time >= 16


;CUSTOM COMBO
[Statedef 8400]
type = A
physics = N
movetype = I
anim = 8400
ctrl = 0
velset = 0, 0
sprpriority = 5

[State 8400, Assert]
type = assertspecial
trigger1 = 1
flag = noshadow
ignoreHitPause = 1

[State 8400, BG PalFX]
type = bgpalfx
trigger1 = time < 25
time = 1
mul = 128, 128, 128

[State 8400, Rotate]
type = angleset
trigger1 = !time
value = 6 * (random % 60)

[State 8400, Rotate]
type = angleadd
trigger1 = 1
value = -6

[State 8400, Scale]
type = angledraw
trigger1 = time < 8
scale = (0.0625 * time), (0.0625 * time)
ignoreHitPause = 1

[State 8400, Scale]
type = angledraw
trigger1 = time >= 8
scale = 0.5, 0.5
ignoreHitPause = 1

[State 8400, Trans]
type = trans
trigger1 = time < 16
trans = addalpha
alpha = 256, 256
ignoreHitPause = 1

[State 8400, Trans]
type = trans
trigger1 = time >= 16
trans = addalpha
alpha = ceil(256 - 25.6 * (time -16)), 256
ignoreHitPause = 1

[State 8400, Lines]
type = explod
trigger1 = !time
anim = 8401
ID = 1
sprpriority = 5
postype = p1
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
removetime = 16
supermovetime = -1

[State 8400, Scale]
type = modifyexplod
trigger1 = numexplod(1)
ID = 1
scale = 2 -(0.125 * time), 2 -(0.125 * time)
trans = addalpha
alpha = ifelse(time < 4, 64 * time, 256), 256

[State 8400, Circle]
type = explod
trigger1 = time = 16
anim = 8402
ID = 2
sprpriority = 5
postype = p1
removetime = 32
supermovetime = -1

[State 8400, Scale]
type = modifyexplod
trigger1 = numexplod(2)
ID = 2
scale = (0.1 * (time -16)), (0.1 * (time -16))
trans = addalpha
alpha = ceil(256 - 25.6 * (time -16)), 256

[State 8400, Safety]
type = removeexplod
trigger1 = time >= 26

[State 8400, End]
type = destroyself
trigger1 = time >= 26


;========================< SUPERPAUSE FX >=============================
;--- --Level 1 -----
[Statedef 8500]
type = A
velset = 0, 0
anim = 8500
sprpriority = 5

[State 8500, Assert]
type = assertspecial
trigger1 = 1
flag = noshadow
ignoreHitPause = 1

[State 8500, BG PalFX]
type = bgpalfx
trigger1 = time < 39
time = 1
color = 0
mul = 0, 0, 256

[State 8500, Rotate]
type = angleset
trigger1 = !time
value = 6 * (random % 60)

[State 8500, Rotate]
type = angleadd
trigger1 = 1
value = -6

[State 8500, Scale]
type = angledraw
trigger1 = time < 16
scale = (0.03125 * time), (0.03125 * time)
ignoreHitPause = 1

[State 8500, Scale]
type = angledraw
trigger1 = time >= 16
scale = 0.5, 0.5
ignoreHitPause = 1

[State 8500, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256, 256
ignoreHitPause = 1

[State 8500, Lines]
type = explod
trigger1 = time = 0 || time = 8 || time = 16 || time = 24
anim = 8501
ID = ifelse(time = 24, 4, ifelse(time = 16, 3, ifelse(time = 8, 2, 1)))
sprpriority = 5
postype = p1
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
removetime = 16
supermovetime = -1

[State 8500, Scale]
type = modifyexplod
trigger1 = numexplod(1)
ID = 1
scale = 1 -(0.0625 * time), 1 -(0.0625 * time)
trans = addalpha
alpha = ifelse(time < 4, 64 * time, 256), 256

[State 8500, Scale]
type = modifyexplod
trigger1 = numexplod(2)
ID = 2
scale = 1 -(0.0625 * (time -8)), 1 -(0.0625 * (time -8))
trans = addalpha
alpha = ifelse((time -8) < 4, 64 * (time -8), 256), 256

[State 8500, Scale]
type = modifyexplod
trigger1 = numexplod(3)
ID = 3
scale = 1 -(0.0625 * (time -16)), 1 -(0.0625 * (time -16))
trans = addalpha
alpha = ifelse((time -16) < 4, 64 * (time -16), 256), 256

[State 8500, Scale]
type = modifyexplod
trigger1 = numexplod(4)
ID = 4
scale = 1 -(0.0625 * (time -24)), 1 -(0.0625 * (time -24))
trans = addalpha
alpha = ifelse((time -24) < 4, 64 * (time -24), 256), 256

[State 8500, Circle]
type = explod
trigger1 = time = 24
anim = 8502
ID = 10
sprpriority = 5
postype = p1
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
removetime = 32
supermovetime = -1

[State 8500, Scale]
type = modifyexplod
trigger1 = numexplod(10)
ID = 10
scale = 2 -(0.125 * (time -24)), 2 -(0.125 * (time -24))
trans = addalpha
alpha = ifelse((time -24) < 4, 64 * (time -24), 256), 256

[State 8500, Safety]
type = removeexplod
trigger1 = time >= 40

[State 8500, End]
type = destroyself
trigger1 = time >= 40


;--- --Level 2 -----
[Statedef 8510]
type = A
velset = 0, 0
anim = 8510
sprpriority = 5

[State 8510, Assert]
type = assertspecial
trigger1 = 1
flag = noshadow
ignoreHitPause = 1

[State 8510, BG PalFX]
type = bgpalfx
trigger1 = time < 39
time = 1
color = 0
mul = 192, 0, 256

[State 8510, Rotate]
type = angleset
trigger1 = !time
value = 6 * (random % 60)

[State 8510, Rotate]
type = angleadd
trigger1 = 1
value = -6

[State 8510, Scale]
type = angledraw
trigger1 = time < 16
scale = (0.03125 * time), (0.03125 * time)
ignoreHitPause = 1

[State 8510, Scale]
type = angledraw
trigger1 = time >= 16
scale = 0.5, 0.5
ignoreHitPause = 1

[State 8510, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256, 256
ignoreHitPause = 1

[State 8510, Lines]
type = explod
trigger1 = time = 0 || time = 8 || time = 16 || time = 24
anim = 8511
ID = ifelse(time = 24, 4, ifelse(time = 16, 3, ifelse(time = 8, 2, 1)))
sprpriority = 5
postype = p1
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
removetime = 16
supermovetime = -1

[State 8510, Scale]
type = modifyexplod
trigger1 = numexplod(1)
ID = 1
scale = 1 -(0.0625 * time), 1 -(0.0625 * time)
trans = addalpha
alpha = ifelse(time < 4, 64 * time, 256), 256

[State 8510, Scale]
type = modifyexplod
trigger1 = numexplod(2)
ID = 2
scale = 1 -(0.0625 * (time -8)), 1 -(0.0625 * (time -8))
trans = addalpha
alpha = ifelse((time -8) < 4, 64 * (time -8), 256), 256

[State 8510, Scale]
type = modifyexplod
trigger1 = numexplod(3)
ID = 3
scale = 1 -(0.0625 * (time -16)), 1 -(0.0625 * (time -16))
trans = addalpha
alpha = ifelse((time -16) < 4, 64 * (time -16), 256), 256

[State 8510, Scale]
type = modifyexplod
trigger1 = numexplod(4)
ID = 4
scale = 1 -(0.0625 * (time -24)), 1 -(0.0625 * (time -24))
trans = addalpha
alpha = ifelse((time -24) < 4, 64 * (time -24), 256), 256

[State 8510, Circle]
type = explod
trigger1 = time = 24
anim = 8512
ID = 10
sprpriority = 5
postype = p1
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
removetime = 32
supermovetime = -1

[State 8510, Scale]
type = modifyexplod
trigger1 = numexplod(10)
ID = 10
scale = 2 -(0.125 * (time -24)), 2 -(0.125 * (time -24))
trans = addalpha
alpha = ifelse((time -24) < 4, 64 * (time -24), 256), 256

[State 8510, Safety]
type = removeexplod
trigger1 = time >= 40

[State 8510, End]
type = destroyself
trigger1 = time >= 40


;--- --Level 3 -----
[Statedef 8520]
type = A
velset = 0, 0
anim = 8520
sprpriority = 5

[State 8520, Assert]
type = assertspecial
trigger1 = 1
flag = noshadow
ignoreHitPause = 1

[State 8520, Assert]
type = assertspecial
trigger1 = time < 40
flag = nobardisplay
flag2 = noBG
flag3 = noFG

[State 8520, Rotate]
type = angleset
trigger1 = !time
value = 6 * (random % 60)

[State 8520, Rotate]
type = angleadd
trigger1 = 1
value = -6

[State 8520, Scale]
type = angledraw
trigger1 = time < 16
scale = (0.03125 * time), (0.03125 * time)
ignoreHitPause = 1

[State 8520, Scale]
type = angledraw
trigger1 = time >= 16
scale = 0.5, 0.5
ignoreHitPause = 1

[State 8520, Trans]
type = trans
trigger1 = 1
trans = addalpha
alpha = 256, 256
ignoreHitPause = 1

[State 8520, Portrait]
type = explod
trigger1 = !time
anim = 8525
ID = 20
sprpriority = -16
postype = back
removetime = 40
supermovetime = -1

[State 8520, Portrait]
type = explod
trigger1 = !time
anim = 8525
ID = 21
sprpriority = -16
postype = back
removetime = 40
supermovetime = -1

[State 8520, Scale]
type = modifyexplod
trigger1 = numexplod(20) && time < 16
ID = 20
postype = back
pos = 160, floor((1.3333333 * gameheight / gamewidth) * 121)
scale = 1 - (0.03125 * time), 1 - (0.03125 * time)
trans = addalpha
alpha = (8 * time), 256

[State 8520, Scale]
type = modifyexplod
trigger1 = numexplod(21) && time < 16
ID = 21
postype = back
pos = 160, floor((1.3333333 * gameheight / gamewidth) * 121)
scale = 2 - (0.09375 * time), 2 - (0.09375 * time)
trans = addalpha
alpha = (8 * time), 256

[State 8520, Scale]
type = modifyexplod
trigger1 = numexplod(20) && (time = [16, 32])
ID = 20
postype = back
pos = 160, floor((1.3333333 * gameheight / gamewidth) * 121)
scale = 0.5, 0.5
trans = addalpha
alpha = 256, 256

[State 8520, Scale Portrait 2b]
type = ModifyExplod
trigger1 = NumExplod(21) && (Time = [16,32])
ID = 21
scale = 0,0

[State 8520, Scale Portrait 1c]
type = ModifyExplod
trigger1 = NumExplod(20) && Time >= 32
ID = 20
posType = Back
pos = 160 + (8 * (Time - 32)), floor((1.3333333 * GameHeight / GameWidth) * 121)
scale = 0.5, 0.5
trans = AddAlpha
alpha = 128 - 16 * (Time - 32), 256

[State 8520, Scale Portrait 2c]
type = ModifyExplod
trigger1 = NumExplod(21) && Time >= 32
ID = 21
posType = Back
pos = 160 - (8 * (Time - 32)), floor((1.3333333 * GameHeight / GameWidth) * 121)
scale = 0.5, 0.5
trans = AddAlpha
alpha = 128 - 16 * (Time - 32), 256

[State 8520, Lines]
type = explod
trigger1 = time = 0 || time = 8 || time = 16 || time = 24
anim = 8521
ID = ifelse(time = 24, 4, ifelse(time = 16, 3, ifelse(time = 8, 2, 1)))
sprpriority = 5
postype = p1
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
removetime = 16
supermovetime = -1

[State 8520, Scale]
type = modifyexplod
trigger1 = numexplod(1)
ID = 1
scale = 1 -(0.0625 * time), 1 -(0.0625 * time)
trans = addalpha
alpha = ifelse(time < 4, 64 * time, 256), 256

[State 8520, Scale]
type = modifyexplod
trigger1 = numexplod(2)
ID = 2
scale = 1 -(0.0625 * (time -8)), 1 -(0.0625 * (time -8))
trans = addalpha
alpha = ifelse((time -8) < 4, 64 * (time -8), 256), 256

[State 8520, Scale]
type = modifyexplod
trigger1 = numexplod(3)
ID = 3
scale = 1 -(0.0625 * (time -16)), 1 -(0.0625 * (time -16))
trans = addalpha
alpha = ifelse((time -16) < 4, 64 * (time -16), 256), 256

[State 8520, Scale]
type = modifyexplod
trigger1 = numexplod(4)
ID = 4
scale = 1 -(0.0625 * (time -24)), 1 -(0.0625 * (time -24))
trans = addalpha
alpha = ifelse((time -24) < 4, 64 * (time -24), 256), 256

[State 8520, Circle]
type = explod
trigger1 = time = 24
anim = 8522
ID = 10
sprpriority = 5
postype = p1
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
removetime = 32
supermovetime = -1

[State 8520, Scale]
type = modifyexplod
trigger1 = numexplod(10)
ID = 10
scale = 2 -(0.125 * (time -24)), 2 -(0.125 * (time -24))
trans = addalpha
alpha = ifelse((time -24) < 4, 64 * (time -24), 256), 256

[State 8520, Safety]
type = removeexplod
trigger1 = time >= 40

[State 8520, End]
type = destroyself
trigger1 = time >= 40


;========================= SPECIAL FINISH =================
[Statedef 8600]
ctrl = 0
anim = 9999
sprpriority = -10

[State 8600, Assert]
type = AssertSpecial
trigger1 = 1
flag = NoMusic
flag2 = nobardisplay
flag3 = nofg
ignorehitpause=1

[State 8600, PlaySnd]
type = PlaySnd
trigger1 = !time
value = S8600,0
volume = 255
channel = 0
persistent=0

[State 8600, Explod]
type = Explod
trigger1 = time = 0
anim =8550
ID = 8600
pos = 0,0
postype = back
facing = 1
vfacing = 1
bindtime = -1
vel = 0,0
accel = 0,0
random = 0,0
removetime =30
supermovetime = 9999
pausemovetime = 9999
scale = 1.2,1.2
sprpriority = -990
ontop = 0
shadow = 0,0,0
ownpal = 0
removeongethit = 1
ignorehitpause = 1
;persistent =

[State 8600, ModifyExplod]
type = ModifyExplod
trigger1 = time>=1
ID = 8600
trans = addalpha
alpha=256-((time)*10),256

[State 8600, End]
type=removeexplod
trigger1= time>=120
trigger2= roundstate<3
[State 8600, End]
type=destroyself
trigger1= roundstate!=3


;SUPER FINISH
[Statedef 8605]
type = A
velset = 0, 0
anim = 1

[State 8605, Super Finish Sound]
type = PlaySnd
trigger1 = !Time
value = 8600,1
channel = 0

[State 8600, Snd]
type = sndpan
trigger1 = time <= 80
channel = 1
abspan = ceil(sin(gametime / 20.0 * pi) * 160)

[State 8600, BG PalFX]
type = bgpalfx
trigger1 = time < 16
time = 1
mul = 0, 0, 0

[State 8600, BG PalFX]
type = bgpalfx
trigger1 = time = [16, 24)
time = 1
mul = 32 * (time -16), 32 * (time -16), 32 * (time -16)

[State 8600, Move Name: Custom Combo]
type = varset
trigger1 = !time && root, var(23) = 900
var(0) = 1

[State 8605, Move Name: Warp Strike]
type = VarSet
trigger1 = !Time && (Root, var(23) = [3000,3099])
var(0) = 2

[State 8605, Move Name: Flare Drive]
type = VarSet
trigger1 = !Time && (Root, var(23) = [3100,3199])
var(0) = 3

[State 8605, Move Name: Blizzard Spike]
type = VarSet
trigger1 = !Time && (Root, var(23) = [3200,3299])
var(0) = 4

[State 8605, Move Name: Warp Drive]
type = VarSet
trigger1= !Time && (Root, var(23) = [3300,3399])
var(0) = 5

[State 8605, Move Name: The Royal Arms]
type = VarSet
trigger1= !Time && Root, var(23) = [3400,3499]
var(0) = 6

[State 8600, MvC]
type = explod
trigger1 = !time
anim = 8600
ID = 8600
ontop = 1
postype = left
pos = 160, floor((1.3333333 * gameheight / gamewidth) * 120)
scale = 0.5, 0.5 * (1.3333333 * gameheight / gamewidth)
bindtime = -1
removetime = 32
pausemovetime = -1
supermovetime = -1

[State 8600, Fade]
type = modifyexplod
trigger1 = numexplod(8600)
ID = 8600
trans = addalpha
alpha = ifelse(time < 16, 256, 256 -32 * (time -16)), 256

[State 8600, Text]
type = explod
trigger1 = !time && var(0)
anim = 8610 + var(0)
ID = 10
ontop = 1
postype = left
pos = 160, floor((1.3333333 * gameheight / gamewidth) * 120)
scale = 0.5, 0.5 * (1.3333333 * gameheight / gamewidth)
bindtime = -1
removetime = 32
pausemovetime = -1
supermovetime = -1

[State 8600, Text]
type = explod
trigger1 = !time && var(0)
anim = 8610 + var(0)
ID = 11
ontop = 1
postype = left
pos = 160, floor((1.3333333 * gameheight / gamewidth) * 120)
scale = 0.5, 0.5 * (1.3333333 * gameheight / gamewidth)
bindtime = -1
removetime = 8
pausemovetime = -1
supermovetime = -1

[State 8600, Fade]
type = modifyexplod
trigger1 = numexplod(10)
ID = 10
trans = addalpha
alpha = ifelse(time < 16, 256, 256 -32 * (time -16)), ifelse(time < 16, 0, 32 * (time -16))

[State 8600, Fade]
type = modifyexplod
trigger1 = numexplod(11)
ID = 11
scale = 0.5 + (0.0625 * time), 0.5 + (0.0625 * time)
trans = addalpha
alpha = 256 - (32 * time), 32 * time

[State 8600, Circle]
type = explod
trigger1 = !time
anim = 8601
ID = 8601
under = 1
postype = left
pos = 160, floor((1.3333333 * gameheight / gamewidth) * 120)
bindtime = -1
removetime = 16
pausemovetime = -1
supermovetime = -1

[State 8600, Fade]
type = modifyexplod
trigger1 = numexplod(8601)
ID = 8601
scale = (0.25 * time) * (1.3333333 * gameheight / gamewidth), (0.25 * time) * (1.3333333 * gameheight / gamewidth)
trans = addalpha
alpha = 256 - (16 * time), 256

[State 8600, Assert]
type = assertspecial
trigger1 = time < 16
flag = noFG

[State 8600, Assert]
type = assertspecial
trigger1 = time < 24
flag = nobardisplay

[State 8600, End]
type = removeexplod
trigger1 = time >= 24
trigger2 = roundstate < 3

[State 8600, End]
type = destroyself
trigger1 = roundstate < 3
;CAMERA CONTROL
[Statedef 8999]
type = S
velset = 0, 0
anim = 1

[State 8999, bound]
type = screenbound
trigger1 = 1
value = 0
movecamera = 1, 1
ignoreHitPause = 1

[State 8999, End]
type = destroyself
trigger1 = roundstate = 2