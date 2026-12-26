
[Remap]
x = x
y = y
z = z
a = a
b = b
c = c
s = s

[Command]
name = "Especial1"     
command = ~D,DF,F,a
time = 10

[Command]
name = "Especial2"     
command = ~D,DB,B,a
time = 10

[Command]
name = "Especial3"     
command = ~D,DF,F,b
time = 10

[Command]
name = "Especial4"     
command = ~D,DB,B,b
time = 10

[Command]
name = "Especial5"     
command = ~D,DF,F,c
time = 10

[Command]
name = "Especial6"     
command = ~D,DB,B,c
time = 10

[Command]
name = "SUPER1"     
command = x
time = 10

[Command]
name = "FF"     
command = F, F
time = 10

[Command]
name = "BB"   
command = B, B
time = 10

[Command]
name = "recovery" 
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

[Command]
name = "fwd"
command = $F
time = 1

[Command]
name = "downfwd"
command = $DF
time = 1

[Command]
name = "down"
command = $D
time = 1

[Command]
name = "downback"
command = $DB
time = 1

[Command]
name = "back"
command = $B
time = 1

[Command]
name = "upback"
command = $UB
time = 1

[Command]
name = "up"
command = $U
time = 1

[Command]
name = "upfwd"
command = $UF
time = 1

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

[Command]
name = "holdfwd"
command = /$F
time = 1

[Command]
name = "holddownfwd"
command = /$DF
time = 1

[Command]
name = "holddown"
command = /$D
time = 1

[Command]
name = "holddownback"
command = /$DB
time = 1

[Command]
name = "holdback"
command = /$B
time = 1

[Command]
name = "holdupback"
command = /$UB
time = 1

[Command]
name = "holdup"
command = /$U
time = 1

[Command]
name = "holdupfwd"
command = /$UF
time = 1

[Statedef -1]

[State -1, Z]
type = ChangeState
trigger1 = !AILevel && !IsHelper && RoundState = 2 && Alive
trigger1 = Ctrl && StateType != A && MoveType != H
trigger1 = Power >= 200 && !var(26)
trigger1 = command = "z" && (command = "holdfwd" || command = "holdback")
value = IfElse(command = "holdfwd",106,107)
ctrl = 0

[State -1, Golpe novo]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = !MoveContact
var(59) = 0

[State -1, Power no acerto]
type = PowerAdd
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = EnemyNear,AILevel > 0
trigger1 = (StateNo = [200,211]) || StateNo = 410 || (StateNo = [600,620])
trigger1 = MoveHit && !MoveGuarded && !HitPauseTime && var(59) = 0
value = 100

[State -1, Power na defesa dele]
type = PowerAdd
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = EnemyNear,AILevel > 0
trigger1 = (StateNo = [200,211]) || StateNo = 410 || (StateNo = [600,620])
trigger1 = MoveGuarded && !HitPauseTime && var(59) = 0
value = 40

[State -1, Golpe pago]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = MoveContact && !HitPauseTime
var(59) = 1

[State -1, Ultimo super]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 3300 || StateNo = 3400
fvar(8) = StateNo

[State -1, Ultimo especial]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 1100 || StateNo = 3200 || StateNo = 3300 || StateNo = 3400 || StateNo = 1000 || StateNo = 1200 || StateNo = 1300 || StateNo = 1400
fvar(9) = StateNo

[State -1, Usou 1000]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 1000
var(43) = var(43) | 1

[State -1, Usou 1200]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 1200
var(43) = var(43) | 4

[State -1, Usou 1300]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 1300 || StateNo = 1301
var(43) = var(43) | 8

[State -1, Usou 1400]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 1400
var(43) = var(43) | 16

[State -1, Rodizio completo]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 1000 || StateNo = 1200 || StateNo = 1300 || StateNo = 1400
trigger1 = ((var(43) & 1) > 0) + ((var(43) & 4) > 0) + ((var(43) & 8) > 0) + ((var(43) & 16) > 0) >= 3
var(43) = IfElse(StateNo = 1000,1,IfElse(StateNo = 1200,4,IfElse(StateNo = 1300,8,16)))

[State -1, Ultimate usado]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 3200
fvar(17) = 1

[State -1, Guarda para o Ultimate]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = fvar(17) = 0 && var(35) && Life >= 450 && (EnemyNear,Life) > 560
var(42) = 3000

[State -1, Desiste de guardar]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(42) = 3000 && Power < 3000 && Life < 450
var(42) = 1000

[State -1, Plano super]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = fvar(17) = 1 && Time = 1 && (StateNo = 705 || StateNo = 1000 || StateNo = 1300 || StateNo = 1200 || StateNo = 1400)
var(42) = IfElse(Random < 350,2000,1000)

[State -1, Aprende: quebraram a defesa]
type = VarAdd
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = MoveType = H && Time = 1 && fvar(19) < 6
trigger1 = (StateNo != [120,155]) && (PrevStateNo = [130,155])
fvar(19) = 1

[State -1, Quique zera]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = P2MoveType != H
fvar(23) = 0

[State -1, Sem pulo a toa]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 40 && !(var(21) = 8 && PrevStateNo = 420) && var(44) = 0
value = 0
ctrl = 1

[State -1, Sem pulo duplo a toa]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 45
value = 50
ctrl = 1

[State -1, Meio livre]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = P2MoveType != H
fvar(24) = 0

[State -1, Fim da carga]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 500 && Time >= 5
trigger1 = Power >= PowerMax || Time >= 160 || EnemyNear,NumProj > 0 || (P2MoveType = A && P2BodyDist X < 170 && !(P2StateNo >= 1000 && Abs(EnemyNear,Vel X) < 2 && (EnemyNear,Time) < 28)) || (P2MoveType != H && P2StateType != L && P2BodyDist X - 12 * (EnemyNear,Vel X) < 62) || (P2StateNo = 5120 && P2BodyDist X < 90) || (P2MoveType = H && P2StateType = A && P2BodyDist X < 60 && (EnemyNear,Vel Y) > 0 && P2BodyDist Y > -122)
value = 501
ctrl = 0

[State -1, Tamanho]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = P2MoveType != H
var(49) = 8 + Random % 5

[State -1, Agarrao livre]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = P2MoveType != H
var(54) = 0

[State -1, Escolha zera]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = 1
var(46) = 0

[State -1, Vez do super]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (var(45) & 5) = 5 && !(var(45) & 8)
trigger1 = var(42) < 2000 && Life >= 450
var(42) = 2000

[State -1, Marca super]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 3300 || StateNo = 3400 || StateNo = 3200 || (Life < 450 && Power < 2000)
var(45) = var(45) | 8

[State -1, Marca 1000]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 1000
var(45) = var(45) | 2

[State -1, Marca 1200]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 1200
var(45) = var(45) | 16

[State -1, Marca 1450]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 1450
var(45) = var(45) | 32

[State -1, Sacola A]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (var(45) & 13) = 13
var(45) = var(45) & 50

[State -1, Sacola B]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (var(45) & 18) = 18
var(45) = var(45) & 13

[State -1, Pulo especial livre]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = P2MoveType != H || StateNo = 1450
var(44) = 0

[State -1, Combo > Ultimate]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(34) && (var(22) >= var(49) - 1 || ((var(45) & 13) = 5 && Power >= 2000 && var(22) >= 4) || ((EnemyNear,Life) < 560 && var(22) >= 3)) && (StateNo = [200,211])
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = Power >= 3000
value = 3200
ctrl = 0

[State -1, Combo > Super]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(34) && (var(22) >= var(49) - 1 || ((var(45) & 13) = 5 && Power >= 2000 && var(22) >= 4) || ((EnemyNear,Life) < 560 && var(22) >= 3)) && (StateNo = [200,211])
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = Power >= 2000
trigger1 = ((var(45) & 5) = 5 && !(var(45) & 8)) || (EnemyNear,Life) < 560 || Power >= 2800 || var(33) < 100
value = IfElse(fvar(8) = 3300 || (fvar(8) = 0 && Random < 500),3400,3300)
ctrl = 0

[State -1, Meio K]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(21) != 8 && var(34)
trigger1 = (StateNo = [200,202]) || StateNo = 210 || StateNo = 211 || StateNo = 410
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = Power >= 1000 && var(42) < 3000
trigger1 = var(35) || Life > LifeMax * .85 || Power >= 2000
trigger1 = fvar(24) < 3 && P2BodyDist X < 32 && (Random < 450 || var(22) >= var(49))
trigger1 = !(var(45) & 1) && var(22) >= 2
var(46) = 10

[State -1, Meio R]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(21) != 8 && var(34)
trigger1 = (StateNo = [200,202]) || StateNo = 210 || StateNo = 211 || StateNo = 410
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = Power >= 1000 && var(42) < 3000
trigger1 = var(35) || Life > LifeMax * .85 || Power >= 2000
trigger1 = fvar(24) < 3 && P2BodyDist X < 32 && (Random < 450 || var(22) >= var(49))
trigger1 = !(var(45) & 4) && var(22) >= 2 && (P2StateType != A || P2BodyDist Y < -16) && (var(46) = 0 || var(33) < 500)
var(46) = 12

[State -1, Meio agarra]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(21) != 8 && var(34)
trigger1 = (StateNo = [200,202]) || StateNo = 210 || StateNo = 211 || StateNo = 410
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = Power >= 1000 && var(42) < 3000
trigger1 = var(35) || Life > LifeMax * .85 || Power >= 2000
trigger1 = fvar(24) < 3 && P2BodyDist X < 32 && (Random < 450 || var(22) >= var(49))
trigger1 = (var(45) & 18) != 18 && P2StateType != A && var(22) >= 1 && var(54) = 0 && (var(46) = 0 || Random < 700)
var(46) = 11

[State -1, Marca K]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(46) = 10
var(45) = var(45) | 1

[State -1, Marca R]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(46) = 12 || StateNo = 1400
var(45) = var(45) | 4

[State -1, Meio conta]
type = VarAdd
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(46) = 10 || var(46) = 12 || ((StateNo = 1000 || StateNo = 1200 || StateNo = 1450) && Time = 1)
fvar(24) = 1

[State -1, Meio Kyakushiki]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(46) = 10
value = 1300
ctrl = 0

[State -1, Meio agarrao]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(46) = 11
value = 400
ctrl = 0

[State -1, Meio Ranshiki]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(46) = 12
value = 1400
ctrl = 0

[State -1, Segura a rota]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 1400 || StateNo = 1401) && var(21)
var(34) = 240

[State -1, Volta rota]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 1000 && Time >= 60) || (StateNo = 1301 && Time >= 40)
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = P2BodyDist X < 60
var(21) = 10

[State -1, Volta passo]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 1000 && Time >= 60) || (StateNo = 1301 && Time >= 40)
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = P2BodyDist X < 60
var(22) = var(49) - 5

[State -1, Volta tempo]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 1000 && Time >= 60) || (StateNo = 1301 && Time >= 40)
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = P2BodyDist X < 60
var(34) = 240

[State -1, Ranshiki > Saraivada]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 1401 && Time >= 75 && StateType != A
trigger1 = P2MoveType = H && (EnemyNear,Life) > 0 && P2BodyDist X < 48 && var(21) && var(21) != 8
trigger1 = Power >= 1000 && var(42) < 3000
trigger1 = !(var(45) & 16) && var(33) < 400
value = 1200
ctrl = 0

[State -1, Ranshiki > Especial 1]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 1401 && Time >= 75 && StateType != A
trigger1 = P2MoveType = H && (EnemyNear,Life) > 0 && P2BodyDist X < 48 && var(21) && var(21) != 8
trigger1 = Power >= 1000 && var(42) < 3000
trigger1 = !(var(45) & 2)
value = 1000
ctrl = 0

[State -1, Volta2 passo]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 1401 && Time >= 75 && StateType != A
trigger1 = P2MoveType = H && (EnemyNear,Life) > 0 && P2BodyDist X < 48 && var(21) && var(21) != 8
var(22) = var(49) - 5

[State -1, Volta2 tempo]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 1401 && Time >= 75 && StateType != A
trigger1 = P2MoveType = H && (EnemyNear,Life) > 0 && P2BodyDist X < 48 && var(21) && var(21) != 8
var(34) = 240

[State -1, Volta do Ranshiki]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 1401 && Time >= 75 && StateType != A
trigger1 = P2MoveType = H && (EnemyNear,Life) > 0 && P2BodyDist X < 48 && var(21) && var(21) != 8
value = 210
ctrl = 0

[State -1, Volta aos golpes]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 1000 && Time >= 60) || (StateNo = 1301 && Time >= 40)
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = P2BodyDist X < 60
value = IfElse(var(33) < 500,210,202)
ctrl = 0

[State -1, Fecha agarrao]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(21) != 8 && var(34)
trigger1 = (StateNo = [200,202]) || StateNo = 210 || StateNo = 211 || StateNo = 410
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = var(22) >= var(49) && var(54) = 0 && P2StateType != A && P2BodyDist X < 30
value = 400
ctrl = 0

[State -1, Ja agarrou]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 225
var(54) = 1

[State -1, Fecha rasteira]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(21) != 8 && var(34)
trigger1 = (StateNo = [200,202]) || StateNo = 210 || StateNo = 211 || StateNo = 410
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = var(22) >= var(49) && StateNo != 410 && (P2BodyDist Y > -20 || var(22) >= var(49) + 8)
value = 410
ctrl = 0

[State -1, Acabou]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 410 && var(22) >= var(49) && MoveHit && !HitPauseTime && var(21) != 8
var(21) = 0

[State -1, Sorteia golpe]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(21) != 8 && var(34)
trigger1 = (StateNo = [200,202]) || StateNo = 210 || StateNo = 211 || StateNo = 410
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
var(46) = (IfElse(StateNo = 410,2,IfElse(StateNo <= 202,StateNo - 200,StateNo - 207)) + 1 + var(33) % 4) % 5

[State -1, Sem vai e volta]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(21) != 8 && var(34)
trigger1 = (StateNo = [200,202]) || StateNo = 210 || StateNo = 211 || StateNo = 410
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = IfElse(var(46) < 3,200 + var(46),207 + var(46)) = PrevStateNo
var(46) = (var(46) + 1) % 5

[State -1, Sem repetir]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(21) != 8 && var(34)
trigger1 = (StateNo = [200,202]) || StateNo = 210 || StateNo = 211 || StateNo = 410
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = var(46) = IfElse(StateNo = 410,9,IfElse(StateNo <= 202,StateNo - 200,StateNo - 207))
var(46) = (var(46) + 1) % 5

[State -1, Troca o lento]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(21) != 8 && var(34)
trigger1 = (StateNo = [200,202]) || StateNo = 210 || StateNo = 211 || StateNo = 410
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = var(46) = 1 && P2StateType = A
var(46) = IfElse(StateNo = 202,3,2)

[State -1, Passo]
type = VarAdd
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(21) != 8 && var(34)
trigger1 = (StateNo = [200,202]) || StateNo = 210 || StateNo = 211 || StateNo = 410
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
var(22) = 1

[State -1, Proximo golpe]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(21) != 8 && var(34)
trigger1 = (StateNo = [200,202]) || StateNo = 210 || StateNo = 211 || StateNo = 410
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
value = IfElse(var(46) < 3,200 + var(46),207 + var(46))
ctrl = 0

[State -1, R8 passo 1]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) = 8 && var(34) && var(22) = 0
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = StateNo = 200
var(22) = 1

[State -1, R8 200 > 201]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) = 8 && var(34) && var(22) = 1
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = StateNo = 200
value = 201
ctrl = 0

[State -1, R8 passo 2]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) = 8 && var(34) && var(22) = 1
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = StateNo = 201
var(22) = 2

[State -1, R8 201 > 202]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) = 8 && var(34) && var(22) = 2
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = StateNo = 201
value = 202
ctrl = 0

[State -1, R8 passo 3]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) = 8 && var(34) && var(22) = 2
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = StateNo = 202
var(22) = 3

[State -1, R8 202 > 420]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) = 8 && var(34) && var(22) = 3
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = StateNo = 202
value = 420
ctrl = 0

[State -1, Pulo > Ranshiki do ar]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 50 && PrevStateNo = 40 && var(44) = 1 && Power >= 1000 && Pos Y < -4
value = 1450
ctrl = 0

[State -1, Launcher > Pulo]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) = 8 && var(34)
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = StateNo = 420
value = 40
ctrl = 0

[State -1, Pulo do combo]
type = VelSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 50 && PrevStateNo = 40 && var(21) = 8 && var(34) && var(41)
trigger1 = P2MoveType = H && Time <= 1
x = IfElse(P2BodyDist X > 9,4,1.6)
y = -9.4

[State -1, Entrada aerea]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) = 8 && var(34) && var(41) && StateNo = 50 && PrevStateNo = 40
trigger1 = P2MoveType = H && P2StateType = A && (EnemyNear,Life) > 0
trigger1 = (P2BodyDist X = [-10,36]) && Abs(P2BodyDist Y) <= 50 && Time <= 16
value = 600
ctrl = 0

[State -1, Ar 600 > 601]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(34)
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = StateNo = 600
value = 601
ctrl = 0

[State -1, Ar 601 > 610]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(34)
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = StateNo = 601
value = 610
ctrl = 0

[State -1, Ar 610 > especial]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(34)
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = StateNo = 610
trigger1 = Power >= 1000 && !var(25) && Pos Y < -18 && (var(42) < 3000 || (EnemyNear,Life) < 300)
trigger1 = var(35) || Life > LifeMax * .85 || Power >= 2000
value = 1450
ctrl = 0

[State -1, Ar 610 > 620]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(34)
trigger1 = MoveHit && P2MoveType = H && (EnemyNear,Life) > 0 && !HitPauseTime && !MoveGuarded
trigger1 = StateNo = 610
value = 620
ctrl = 0

[State -1, Cola no chao]
type = PosAdd
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(34) && MoveType = A && !HitPauseTime && StateType != A
trigger1 = ((StateNo = [200,220]) || StateNo = 400 || StateNo = 410 || StateNo = 420) && Time <= 12 && !MoveContact
trigger1 = P2MoveType = H && (P2BodyDist X = [5,60])
x = IfElse(P2BodyDist X - 4 > 9,9,P2BodyDist X - 4)

[State -1, Cola no ar]
type = PosAdd
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(21) && var(34) && (StateNo = [600,620]) && Time <= 6 && !MoveContact && !HitPauseTime
trigger1 = P2MoveType = H && P2StateType = A && (P2BodyDist X = [-10,60]) && Pos Y < -8
x = IfElse(P2BodyDist X > 6,IfElse(P2BodyDist X - 6 > 7,7,P2BodyDist X - 6),0)
y = IfElse(Abs(P2BodyDist Y) > 6,IfElse(P2BodyDist Y > 0,IfElse(P2BodyDist Y > 7,7,P2BodyDist Y),IfElse(P2BodyDist Y < -7,-7,P2BodyDist Y)),0)

[State -1, Agarrao > Ultimate]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType = H && P2StateNo = 227 && (EnemyNear,Life) > 0 && (P2BodyDist X = [-12,60])
trigger1 = Power >= 3000 && !var(25)
value = 3200
ctrl = 0

[State -1, Agarrao > Super]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType = H && P2StateNo = 227 && (EnemyNear,Life) > 0 && (P2BodyDist X = [-12,60])
trigger1 = Power >= 2000 && !var(25)
trigger1 = ((var(45) & 5) = 5 && !(var(45) & 8)) || (EnemyNear,Life) < 560 || Power >= 2800 || var(33) < 100
value = IfElse(fvar(8) = 3300 || (fvar(8) = 0 && Random < 500),3400,3300)
ctrl = 0

[State -1, Agarrao > Saraivada]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType = H && P2StateNo = 227 && (EnemyNear,Life) > 0 && (P2BodyDist X = [-12,60])
trigger1 = Power >= 1000 && var(42) < 3000
trigger1 = var(35) || Life > LifeMax * .85 || Power >= 2000
trigger1 = !(var(45) & 16) && (var(33) < 550 || (var(45) & 2))
value = 1200
ctrl = 0

[State -1, Agarrao > Especial 1]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType = H && P2StateNo = 227 && (EnemyNear,Life) > 0 && (P2BodyDist X = [-12,60])
trigger1 = Power >= 1000 && var(42) < 3000
trigger1 = var(35) || Life > LifeMax * .85 || Power >= 2000
trigger1 = !(var(45) & 2)
value = 1000
ctrl = 0

[State -1, Agarrao > passo]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20) && MoveType = I && StateType != A
trigger1 = P2MoveType = H && P2StateNo = 227 && (EnemyNear,Life) > 0 && (P2BodyDist X = [-12,60])
trigger1 = P2BodyDist Y + 6 * (EnemyNear,Vel Y) + 8 >= -42 && P2BodyDist Y + 6 * (EnemyNear,Vel Y) + 8 <= 2 && (EnemyNear,Vel Y) > 0
var(22) = var(49) - 5

[State -1, Agarrao > rota]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20) && MoveType = I && StateType != A
trigger1 = P2MoveType = H && P2StateNo = 227 && (EnemyNear,Life) > 0 && (P2BodyDist X = [-12,60])
trigger1 = P2BodyDist Y + 6 * (EnemyNear,Vel Y) + 8 >= -42 && P2BodyDist Y + 6 * (EnemyNear,Vel Y) + 8 <= 2 && (EnemyNear,Vel Y) > 0
var(21) = 10

[State -1, Agarrao > tempo]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20) && MoveType = I && StateType != A
trigger1 = P2MoveType = H && P2StateNo = 227 && (EnemyNear,Life) > 0 && (P2BodyDist X = [-12,60])
trigger1 = P2BodyDist Y + 6 * (EnemyNear,Vel Y) + 8 >= -42 && P2BodyDist Y + 6 * (EnemyNear,Vel Y) + 8 <= 2 && (EnemyNear,Vel Y) > 0
var(34) = 200

[State -1, Agarrao > Sequencia]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20) && MoveType = I && StateType != A
trigger1 = P2MoveType = H && P2StateNo = 227 && (EnemyNear,Life) > 0 && (P2BodyDist X = [-12,60])
trigger1 = P2BodyDist Y + 6 * (EnemyNear,Vel Y) + 8 >= -42 && P2BodyDist Y + 6 * (EnemyNear,Vel Y) + 8 <= 2 && (EnemyNear,Vel Y) > 0
value = 210
ctrl = 0

[State -1, Espera cair]
type = CtrlSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20) && MoveType = I && StateType != A
trigger1 = P2MoveType = H && (EnemyNear,Life) > 0 && P2BodyDist X < 60 && (P2StateNo = 227 || (P2StateNo = 5050 && fvar(23) < 4 && P2BodyDist Y < -20 && (EnemyNear,Vel Y) > -3))
trigger1 = Ctrl
value = 0

[State -1, Parou de esperar]
type = CtrlSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20) && MoveType = I && StateType != A
trigger1 = !Ctrl && !(P2MoveType = H && (P2StateNo = 227 || P2StateNo = 5050))
value = 1

[State -1, Quique > Ultimate]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20 || StateNo = 100 || StateNo = 117) && MoveType = I && StateType != A
trigger1 = P2MoveType = H && P2StateType = A && (EnemyNear,Life) > 0 && P2StateNo != 82744 && P2StateNo != 82745 && P2StateNo != 5210 && P2StateNo != 227 && (EnemyNear,Vel Y) > 0
trigger1 = Power >= 3000 && !var(25) && (P2BodyDist X = [-5,70]) && (P2BodyDist Y = [-80,-25])
value = 3200
ctrl = 0

[State -1, Quique > Super]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20 || StateNo = 100 || StateNo = 117) && MoveType = I && StateType != A
trigger1 = P2MoveType = H && P2StateType = A && (EnemyNear,Life) > 0 && P2StateNo != 82744 && P2StateNo != 82745 && P2StateNo != 5210 && P2StateNo != 227 && (EnemyNear,Vel Y) > 0
trigger1 = ((var(45) & 5) = 5 && !(var(45) & 8)) || (EnemyNear,Life) < 560 || Power >= 2800 || var(33) < 100
trigger1 = Power >= 2000 && !var(25) && (P2BodyDist X = [-5,70]) && (P2BodyDist Y = [-80,-25])
value = IfElse(fvar(8) = 3300 || (fvar(8) = 0 && Random < 500),3400,3300)
ctrl = 0

[State -1, Preso pulo]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20 || StateNo = 100 || StateNo = 117) && MoveType = I && StateType != A
trigger1 = P2MoveType = H && (P2StateNo = [5000,5035]) && (EnemyNear,Life) > 0 && fvar(23) < 4 && (P2BodyDist X = [-8,50]) && (P2BodyDist Y = [-44,16])
trigger1 = StateNo = 100 || PrevStateNo = 52 || PrevStateNo = 1401 || PrevStateNo = 1201 || PrevStateNo = 705
trigger1 = Power >= 1000 && var(42) < 3000
trigger1 = !(var(45) & 32) && P2BodyDist X > 24
var(44) = 1

[State -1, Preso > Pulo]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20 || StateNo = 100 || StateNo = 117) && MoveType = I && StateType != A
trigger1 = P2MoveType = H && (P2StateNo = [5000,5035]) && (EnemyNear,Life) > 0 && fvar(23) < 4 && (P2BodyDist X = [-8,50]) && (P2BodyDist Y = [-44,16])
trigger1 = StateNo = 100 || PrevStateNo = 52 || PrevStateNo = 1401 || PrevStateNo = 1201 || PrevStateNo = 705
trigger1 = Power >= 1000 && var(42) < 3000
trigger1 = !(var(45) & 32) && P2BodyDist X > 24
trigger1 = var(44) = 1
value = 40
ctrl = 0

[State -1, Preso passo]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20 || StateNo = 100 || StateNo = 117) && MoveType = I && StateType != A
trigger1 = P2MoveType = H && (P2StateNo = [5000,5035]) && (EnemyNear,Life) > 0 && fvar(23) < 4 && (P2BodyDist X = [-8,50]) && (P2BodyDist Y = [-44,16])
trigger1 = StateNo = 100 || PrevStateNo = 52 || PrevStateNo = 1401 || PrevStateNo = 1201 || PrevStateNo = 705
var(22) = var(49) - 5

[State -1, Preso rota]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20 || StateNo = 100 || StateNo = 117) && MoveType = I && StateType != A
trigger1 = P2MoveType = H && (P2StateNo = [5000,5035]) && (EnemyNear,Life) > 0 && fvar(23) < 4 && (P2BodyDist X = [-8,50]) && (P2BodyDist Y = [-44,16])
trigger1 = StateNo = 100 || PrevStateNo = 52 || PrevStateNo = 1401 || PrevStateNo = 1201 || PrevStateNo = 705
var(21) = 10

[State -1, Preso tempo]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20 || StateNo = 100 || StateNo = 117) && MoveType = I && StateType != A
trigger1 = P2MoveType = H && (P2StateNo = [5000,5035]) && (EnemyNear,Life) > 0 && fvar(23) < 4 && (P2BodyDist X = [-8,50]) && (P2BodyDist Y = [-44,16])
trigger1 = StateNo = 100 || PrevStateNo = 52 || PrevStateNo = 1401 || PrevStateNo = 1201 || PrevStateNo = 705
var(34) = 198

[State -1, Preso > golpes]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20 || StateNo = 100 || StateNo = 117) && MoveType = I && StateType != A
trigger1 = P2MoveType = H && (P2StateNo = [5000,5035]) && (EnemyNear,Life) > 0 && fvar(23) < 4 && (P2BodyDist X = [-8,50]) && (P2BodyDist Y = [-44,16])
trigger1 = StateNo = 100 || PrevStateNo = 52 || PrevStateNo = 1401 || PrevStateNo = 1201 || PrevStateNo = 705
value = 210
ctrl = 0

[State -1, Corre no preso]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20) && MoveType = I && StateType != A
trigger1 = Ctrl
trigger1 = P2MoveType = H && (P2StateNo = [5000,5035]) && (EnemyNear,Life) > 0 && fvar(23) < 4 && (P2BodyDist X = [42,120]) && (P2BodyDist Y = [-60,16])
value = 100
ctrl = 1

[State -1, Quique passo]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20 || StateNo = 100 || StateNo = 117) && MoveType = I && StateType != A
trigger1 = P2MoveType = H && P2StateType = A && (EnemyNear,Life) > 0 && P2StateNo != 82744 && P2StateNo != 82745 && P2StateNo != 5210 && P2StateNo != 227 && (EnemyNear,Vel Y) > 0
trigger1 = fvar(23) < 4 && (P2BodyDist X = [-8,44]) && P2BodyDist Y + 6 * (EnemyNear,Vel Y) + 8 >= -42 && P2BodyDist Y + 6 * (EnemyNear,Vel Y) + 8 <= -6
var(22) = var(49) - 5

[State -1, Quique rota]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20 || StateNo = 100 || StateNo = 117) && MoveType = I && StateType != A
trigger1 = P2MoveType = H && P2StateType = A && (EnemyNear,Life) > 0 && P2StateNo != 82744 && P2StateNo != 82745 && P2StateNo != 5210 && P2StateNo != 227 && (EnemyNear,Vel Y) > 0
trigger1 = fvar(23) < 4 && (P2BodyDist X = [-8,44]) && P2BodyDist Y + 6 * (EnemyNear,Vel Y) + 8 >= -42 && P2BodyDist Y + 6 * (EnemyNear,Vel Y) + 8 <= -6
var(21) = 10

[State -1, Quique tempo]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20 || StateNo = 100 || StateNo = 117) && MoveType = I && StateType != A
trigger1 = P2MoveType = H && P2StateType = A && (EnemyNear,Life) > 0 && P2StateNo != 82744 && P2StateNo != 82745 && P2StateNo != 5210 && P2StateNo != 227 && (EnemyNear,Vel Y) > 0
trigger1 = fvar(23) < 4 && (P2BodyDist X = [-8,44]) && P2BodyDist Y + 6 * (EnemyNear,Vel Y) + 8 >= -42 && P2BodyDist Y + 6 * (EnemyNear,Vel Y) + 8 <= -6
var(34) = 199

[State -1, Quique conta]
type = VarAdd
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20 || StateNo = 100 || StateNo = 117) && MoveType = I && StateType != A
trigger1 = P2MoveType = H && P2StateType = A && (EnemyNear,Life) > 0 && P2StateNo != 82744 && P2StateNo != 82745 && P2StateNo != 5210 && P2StateNo != 227 && (EnemyNear,Vel Y) > 0
trigger1 = fvar(23) < 4 && (P2BodyDist X = [-8,44]) && P2BodyDist Y + 6 * (EnemyNear,Vel Y) + 8 >= -42 && P2BodyDist Y + 6 * (EnemyNear,Vel Y) + 8 <= -6
fvar(23) = 1

[State -1, Quique > Sequencia]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20 || StateNo = 100 || StateNo = 117) && MoveType = I && StateType != A
trigger1 = P2MoveType = H && P2StateType = A && (EnemyNear,Life) > 0 && P2StateNo != 82744 && P2StateNo != 82745 && P2StateNo != 5210 && P2StateNo != 227 && (EnemyNear,Vel Y) > 0
trigger1 = var(21) = 10 && var(34) = 199
value = 210
ctrl = 0

[State -1, Corre atras]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 0 || StateNo = 20) && MoveType = I && StateType != A
trigger1 = Ctrl
trigger1 = P2MoveType = H && P2StateType = A && (EnemyNear,Life) > 0 && P2StateNo != 82744 && P2StateNo != 82745 && P2StateNo != 5210 && P2StateNo != 227 && (EnemyNear,Vel Y) > 0
trigger1 = fvar(23) < 4 && (P2BodyDist X = [45,100]) && P2BodyDist Y < -30
value = 100
ctrl = 1

[State -1, Carga apos nocaute]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType = H && P2StateType = A && PrevStateNo = 220 && P2BodyDist X > 40 && Power < 3000 && (EnemyNear,Life) > 0
value = 500
ctrl = 0

[State -1, Pressao baixa]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = MoveGuarded && !HitPauseTime && (StateNo = [200,211]) && P2BodyDist X < 28 && P2StateType != A
trigger1 = Random < 90 * AILevel
value = IfElse(Random < 500,410,400)
ctrl = 0

[State -1, Longe awakening]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = MoveType != H && StateType != A && Pos Y >= 0 && (EnemyNear,Life) > 0
trigger1 = (Ctrl && StateNo < 1000 && StateNo != 500) || StateNo = 130 || StateNo = 131 || StateNo = 140
trigger1 = (P2MoveType = A && P2StateNo >= 1000 && Abs(EnemyNear,Vel X) < 2 && !(EnemyNear,NumProj)) || P2StateNo = 500 || (P2StateNo = [5050,5119]) || (P2MoveType = I && !(EnemyNear,Ctrl) && (P2StateNo != [120,155]) && P2StateNo != 52 && P2StateNo != 501)
trigger1 = P2BodyDist X > 90
trigger1 = var(2) = 0 && var(4) = 0 && var(35) = 0 && Power >= 1000 && Life <= LifeMax * .85
value = 701
ctrl = 0

[State -1, Longe pode]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = MoveType != H && StateType != A && Pos Y >= 0 && (EnemyNear,Life) > 0
trigger1 = (Ctrl && StateNo < 1000 && StateNo != 500) || StateNo = 130 || StateNo = 131 || StateNo = 140
trigger1 = (P2MoveType = A && P2StateNo >= 1000 && Abs(EnemyNear,Vel X) < 2 && !(EnemyNear,NumProj)) || P2StateNo = 500 || (P2StateNo = [5050,5119]) || (P2MoveType = I && !(EnemyNear,Ctrl) && (P2StateNo != [120,155]) && P2StateNo != 52 && P2StateNo != 501)
trigger1 = (P2BodyDist X = [60,430]) && Power >= 1000
trigger1 = var(42) < 3000 || Power < 2200 || Life < 450
var(46) = 20

[State -1, Longe super]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(46) = 20 && Power >= 2000 && P2BodyDist X < 280 && P2StateType = S && (Random < 350 || (EnemyNear,Life) < 560)
trigger1 = P2MoveType != A || (EnemyNear,Time) < 15
value = IfElse(fvar(8) = 3300 || (fvar(8) = 0 && Random < 500),3400,3300)
ctrl = 0

[State -1, Longe Saraivada]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(46) = 20 && fvar(9) != 1200 && P2StateNo != 5050 && Random < 400
trigger1 = P2MoveType != A || (EnemyNear,Time) < 15
value = 1200
ctrl = 0

[State -1, Longe Kyakushiki]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(46) = 20 && fvar(9) != 1300 && P2StateType = S && P2BodyDist X < 150 && Random < 350
trigger1 = P2MoveType != A || (EnemyNear,Time) < 15
value = 1300
ctrl = 0

[State -1, Longe Ranshiki]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = var(46) = 20
value = 1400
ctrl = 0

[State -1, Saraivada em quem vem]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = MoveType != H && StateType != A && Pos Y >= 0 && (EnemyNear,Life) > 0
trigger1 = (Ctrl && StateNo < 1000 && StateNo != 500) || StateNo = 130 || StateNo = 131 || StateNo = 140
trigger1 = P2MoveType = I && (P2StateNo = 60 || P2StateType = A) && (P2BodyDist X = [95,230]) && Power >= 1000 && var(42) < 3000 && fvar(9) != 1200
trigger1 = var(35) || Life > LifeMax * .85 || Power >= 2000
trigger1 = Random < 12 * AILevel
value = 1200
ctrl = 0

[State -1, Solta carga p/ punir]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 500 && Time >= 5 && Power >= 1000 && P2BodyDist X > 60 && ((P2MoveType = A && P2StateNo >= 1000 && Abs(EnemyNear,Vel X) < 2 && !(EnemyNear,NumProj)) || (P2StateNo = [5080,5110]))
value = 501
ctrl = 0

[State -1, Carrega na parada dele]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = MoveType != H && StateType != A && Pos Y >= 0 && (EnemyNear,Life) > 0
trigger1 = (Ctrl && StateNo < 1000 && StateNo != 500) || StateNo = 130 || StateNo = 131 || StateNo = 140
trigger1 = P2MoveType = A && P2StateNo >= 1000 && Abs(EnemyNear,Vel X) < 2 && !(EnemyNear,NumProj)
trigger1 = P2BodyDist X > 85 && (EnemyNear,Time) < 25 && Power < 1000
value = 500
ctrl = 0

[State -1, Contra o agarrao]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 130 || StateNo = 131) && Power >= 1000 && !var(25) && P2BodyDist X < 45
trigger1 = P2MoveType = A && (EnemyNear,HitDefAttr = SCA,NT,ST)
value = 1100
ctrl = 0

[State -1, Recua do agarrao]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 130 || StateNo = 131) && BackEdgeBodyDist > 40 && P2BodyDist X < 60
trigger1 = P2MoveType = A && (EnemyNear,HitDefAttr = SCA,NT,ST,HT)
value = 102
ctrl = 0

[State -1, Contra-ataque na defesa]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (fvar(9) != 1100 || Life < 450 || Power >= 2000) && (var(42) < 2000 || (var(42) = 2000 && Power < 1500) || Life < 450)
trigger1 = (StateNo = 130 || StateNo = 131) && Power >= 1000 && !var(25) && P2BodyDist X < 45 && P2MoveType = A
trigger1 = var(35) || Life > LifeMax * .85 || Power >= 2000
trigger1 = Random < 25 * AILevel
value = 1100
ctrl = 0

[State -1, Punicao]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 130 || StateNo = 131) && Time >= 1 && P2BodyDist X < 26 && P2StateType != A && P2MoveType = I
var(21) = 4

[State -1, Punicao]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 130 || StateNo = 131) && Time >= 1 && P2BodyDist X < 26 && P2StateType != A && P2MoveType = I
var(22) = 0

[State -1, Punicao]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 130 || StateNo = 131) && Time >= 1 && P2BodyDist X < 26 && P2StateType != A && P2MoveType = I
var(34) = 240

[State -1, Punicao]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (StateNo = 130 || StateNo = 131) && Time >= 1 && P2BodyDist X < 26 && P2StateType != A && P2MoveType = I
value = 410
ctrl = 0

[State -1, Contra-ataque]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (fvar(9) != 1100 || Life < 450 || Power >= 2000) && (var(42) < 2000 || (var(42) = 2000 && Power < 1500) || Life < 450)
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = Power >= 1000 && !var(25)
trigger1 = var(35) || Life > LifeMax * .85 || Power >= 2000
trigger1 = (P2MoveType = A && (P2BodyDist X = [-6,45]) && Abs(P2BodyDist Y) < 50)
trigger1 = EnemyNear,HitDefAttr = SCA,NA,SA,NT,ST
trigger1 = Random < 60 * AILevel
value = 1100
ctrl = 0

[State -1, Contra a corrida]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = (fvar(9) != 1100 || Life < 450 || Power >= 2000) && (var(42) < 2000 || (var(42) = 2000 && Power < 1500) || Life < 450)
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = Power >= 1000 && !var(25)
trigger1 = var(35) || Life > LifeMax * .85 || Power >= 2000
trigger1 = P2MoveType = I && !(EnemyNear,Ctrl) && (EnemyNear,Vel X) > 3 && P2StateType != L
trigger1 = P2BodyDist X = [20,95]
trigger1 = Random < 14 * AILevel
value = 1100
ctrl = 0

[State -1, Recua do agarrao 2]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = StateNo != 102 && BackEdgeBodyDist > 40 && P2MoveType = A && P2BodyDist X < 45
trigger1 = EnemyNear,HitDefAttr = SCA,NT,ST,HT
trigger1 = Random < 90 * AILevel
value = 102
ctrl = 0

[State -1, Pelas costas]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L && !(EnemyNear,Ctrl) && (EnemyNear,Facing) = Facing
trigger1 = (P2BodyDist X = [-6,30]) && (P2BodyDist Y = [-24,10])
var(21) = 6

[State -1, Pelas costas]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L && !(EnemyNear,Ctrl) && (EnemyNear,Facing) = Facing
trigger1 = (P2BodyDist X = [-6,30]) && (P2BodyDist Y = [-24,10])
var(22) = 0

[State -1, Pelas costas]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L && !(EnemyNear,Ctrl) && (EnemyNear,Facing) = Facing
trigger1 = (P2BodyDist X = [-6,30]) && (P2BodyDist Y = [-24,10])
var(34) = 240

[State -1, Pelas costas]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L && !(EnemyNear,Ctrl) && (EnemyNear,Facing) = Facing
trigger1 = (P2BodyDist X = [-6,30]) && (P2BodyDist Y = [-24,10])
value = 210
ctrl = 0

[State -1, Dado da interrupcao]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = P2MoveType != A
fvar(18) = Random

[State -1, Interrompe]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType = A && (EnemyNear,Time) <= 3 && (P2BodyDist X = [-6,30]) && (P2BodyDist Y = [-24,10])
trigger1 = fvar(18) < AILevel * (85 + 9 * fvar(19))
var(21) = 4 + var(23) % 2

[State -1, Interrompe]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType = A && (EnemyNear,Time) <= 3 && (P2BodyDist X = [-6,30]) && (P2BodyDist Y = [-24,10])
trigger1 = fvar(18) < AILevel * (85 + 9 * fvar(19))
var(22) = 0

[State -1, Interrompe]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType = A && (EnemyNear,Time) <= 3 && (P2BodyDist X = [-6,30]) && (P2BodyDist Y = [-24,10])
trigger1 = fvar(18) < AILevel * (85 + 9 * fvar(19))
var(34) = 240

[State -1, Interrompe]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType = A && (EnemyNear,Time) <= 3 && (P2BodyDist X = [-6,30]) && (P2BodyDist Y = [-24,10])
trigger1 = fvar(18) < AILevel * (85 + 9 * fvar(19))
value = 410
ctrl = 0

[State -1, Defesa altura]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = (P2MoveType = A && !(P2StateNo >= 1000 && P2BodyDist X > 85 && Abs(EnemyNear,Vel X) < 2 && (EnemyNear,Time) < 25 && !(EnemyNear,NumProj)) && (InGuardDist || P2BodyDist X < 90) && P2BodyDist X > -20) || (EnemyNear,NumProj > 0 && P2BodyDist X < 170)
var(20) = IfElse(StateType = A,132,IfElse(P2StateType = C,131,130))

[State -1, Defesa tempo]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = (P2MoveType = A && !(P2StateNo >= 1000 && P2BodyDist X > 85 && Abs(EnemyNear,Vel X) < 2 && (EnemyNear,Time) < 25 && !(EnemyNear,NumProj)) && (InGuardDist || P2BodyDist X < 90) && P2BodyDist X > -20) || (EnemyNear,NumProj > 0 && P2BodyDist X < 170)
var(29) = 10 + AILevel

[State -1, Defesa]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = (P2MoveType = A && !(P2StateNo >= 1000 && P2BodyDist X > 85 && Abs(EnemyNear,Vel X) < 2 && (EnemyNear,Time) < 25 && !(EnemyNear,NumProj)) && (InGuardDist || P2BodyDist X < 90) && P2BodyDist X > -20) || (EnemyNear,NumProj > 0 && P2BodyDist X < 170)
trigger1 = (var(20) = [130,132]) && Random < 60 + 105 * AILevel
value = var(20)
ctrl = 0

[State -1, Awakening]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = var(2) = 0 && var(4) = 0 && var(35) = 0 && Power >= 1000 && Life <= LifeMax * .85
trigger1 = P2MoveType != A || P2BodyDist X > 60
value = 701
ctrl = 0

[State -1, Pega a corrida]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType = I && !(EnemyNear,Ctrl) && (EnemyNear,Vel X) > 3 && P2StateType != L
trigger1 = P2BodyDist X - 3 * (EnemyNear,Vel X) < 24 && P2BodyDist X > -5 && (P2BodyDist Y = [-20,8])
trigger1 = Random < 110 * AILevel
var(21) = 4

[State -1, Pega a corrida]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType = I && !(EnemyNear,Ctrl) && (EnemyNear,Vel X) > 3 && P2StateType != L
trigger1 = P2BodyDist X - 3 * (EnemyNear,Vel X) < 24 && P2BodyDist X > -5 && (P2BodyDist Y = [-20,8])
var(22) = 0

[State -1, Pega a corrida]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType = I && !(EnemyNear,Ctrl) && (EnemyNear,Vel X) > 3 && P2StateType != L
trigger1 = P2BodyDist X - 3 * (EnemyNear,Vel X) < 24 && P2BodyDist X > -5 && (P2BodyDist Y = [-20,8])
var(34) = 240

[State -1, Pega a corrida]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType = I && !(EnemyNear,Ctrl) && (EnemyNear,Vel X) > 3 && P2StateType != L
trigger1 = P2BodyDist X - 3 * (EnemyNear,Vel X) < 24 && P2BodyDist X > -5 && (P2BodyDist Y = [-20,8])
value = 410
ctrl = 0

[State -1, Antiaereo]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L
trigger1 = P2StateType = A && P2MoveType != A && (P2BodyDist X = [-6,22]) && (P2BodyDist Y = [-44,-10])
var(21) = 10

[State -1, Antiaereo]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L
trigger1 = P2StateType = A && P2MoveType != A && (P2BodyDist X = [-6,22]) && (P2BodyDist Y = [-44,-10])
var(22) = 0

[State -1, Antiaereo]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L
trigger1 = P2StateType = A && P2MoveType != A && (P2BodyDist X = [-6,22]) && (P2BodyDist Y = [-44,-10])
var(34) = 240

[State -1, Antiaereo]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L
trigger1 = P2StateType = A && P2MoveType != A && (P2BodyDist X = [-6,22]) && (P2BodyDist Y = [-44,-10])
value = 210
ctrl = 0

[State -1, Ultimate]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L
trigger1 = Power >= 3000 && !var(25) && P2StateType != A && (P2BodyDist X = [20,150])
trigger1 = (EnemyNear,Time) >= 8 && P2StateNo != 52 && P2StateNo != 12 && !(EnemyNear,Ctrl) && (P2StateNo != [120,155]) && P2MoveType = I
trigger1 = Random < 30 * AILevel
value = 3200
ctrl = 0

[State -1, Super]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L
trigger1 = Power >= 2000 && var(42) = 2000 && !var(25) && P2StateType != A && (P2BodyDist X = [20,170])
trigger1 = !(EnemyNear,Ctrl) && (P2StateNo != [120,155]) && P2MoveType = I
trigger1 = Random < 25 * AILevel
value = IfElse(fvar(8) = 3300 || (fvar(8) = 0 && Random < 500),3400,3300)
ctrl = 0

[State -1, Sorteio]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = 1
var(33) = Random

[State -1, Agarrao]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L
trigger1 = !var(36) && P2StateType != A && (P2BodyDist X = [-6,28]) && (P2BodyDist Y = [-20,12])
trigger1 = !var(37) && P2BodyDist X < 24 && var(33) < IfElse(Power >= 1000 && (var(45) & 18) != 18,480,250)
value = 400
ctrl = 0

[State -1, Rodizio]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L
trigger1 = !var(36) && P2StateType != A && (P2BodyDist X = [-6,28]) && (P2BodyDist Y = [-20,12])
trigger1 = var(33) < 100 * AILevel + 199
var(23) = (var(23) + 1) % 24

[State -1, Rota]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L
trigger1 = !var(36) && P2StateType != A && (P2BodyDist X = [-6,28]) && (P2BodyDist Y = [-20,12])
trigger1 = var(33) < 100 * AILevel + 199
var(21) = IfElse(var(33) < 560,4 + var(23) % 2,IfElse(0,8,IfElse(var(23) % 5 = 0,1,IfElse(var(23) % 5 = 1,6,IfElse(var(23) % 5 = 2,2,IfElse(var(23) % 5 = 3,7,3))))))

[State -1, Rota]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L
trigger1 = !var(36) && P2StateType != A && (P2BodyDist X = [-6,28]) && (P2BodyDist Y = [-20,12])
trigger1 = var(33) < 100 * AILevel + 199
var(22) = 0

[State -1, Rota]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L
trigger1 = !var(36) && P2StateType != A && (P2BodyDist X = [-6,28]) && (P2BodyDist Y = [-20,12])
trigger1 = var(33) < 100 * AILevel + 199
var(34) = 260

[State -1, Abre]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L
trigger1 = !var(36) && P2StateType != A && (P2BodyDist X = [-6,28]) && (P2BodyDist Y = [-20,12])
trigger1 = var(33) < 100 * AILevel + 199
value = IfElse(var(21) = 4 || var(21) = 5,410,IfElse(var(21) = 6 || var(21) = 7,210,200))
ctrl = 0

[State -1, Especial 1]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L
trigger1 = Power >= 1000 && !var(25) && var(42) < 3000
trigger1 = var(35) || Life > LifeMax * .85 || Power >= 2000
trigger1 = !(var(43) & 1) && P2StateType = S && (P2StateNo = 500 || (P2MoveType = I && !(EnemyNear,Ctrl) && (P2StateNo != [120,155]) && (EnemyNear,Vel X) = 0)) && (P2BodyDist X = [4,30])
trigger1 = Random < 40 * AILevel
value = 1000
ctrl = 0

[State -1, Solta carga p/ Ranshiki]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 500 && Time >= 5
trigger1 = !(var(43) & 16) && Power >= 1000 && !var(25) && var(42) < 3000 && (P2StateNo = [5080,5110]) && P2BodyDist X > 80
trigger1 = var(35) || Life > LifeMax * .85 || Power >= 2000
value = 501
ctrl = 0

[State -1, Ranshiki no caido]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = !(var(43) & 16) && Power >= 1000 && !var(25) && var(42) < 3000 && (P2StateNo = [5080,5110]) && P2BodyDist X > 80
trigger1 = var(35) || Life > LifeMax * .85 || Power >= 2000
value = 1400
ctrl = 0

[State -1, Ranshiki]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L
trigger1 = Power >= 1000 && !var(25) && var(42) < 3000
trigger1 = var(35) || Life > LifeMax * .85 || Power >= 2000
trigger1 = !(var(43) & 16) && P2StateNo = 500 && P2BodyDist X > 110
trigger1 = Random < 30 * AILevel
value = 1400
ctrl = 0

[State -1, Saraivada]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L
trigger1 = Power >= 1000 && Power < 2900 && !var(25) && Power >= var(42) && var(42) < 3000
trigger1 = var(35) || Life > LifeMax * .85 || Power >= 2000
trigger1 = P2MoveType != A && !(EnemyNear,Ctrl)
trigger1 = !(var(43) & 4) && (P2BodyDist X = [70,215]) && Random < IfElse(P2StateNo = 500 || P2StateNo = 501,50,5) * AILevel
value = 1200
ctrl = 0

[State -1, Kyakushiki]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = P2MoveType != H && P2StateType != L
trigger1 = Power >= 1000 && Power < 2900 && !var(25) && Power >= var(42) && var(42) < 3000
trigger1 = var(35) || Life > LifeMax * .85 || Power >= 2000
trigger1 = P2MoveType != A && !(EnemyNear,Ctrl)
trigger1 = !(var(43) & 8) && (P2BodyDist X = [30,130]) && Random < 14 * AILevel
value = 1300
ctrl = 0

[State -1, Carga]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = !var(28) && Power < 3000 && P2MoveType != A && !(EnemyNear,NumProj)
trigger1 = (P2BodyDist X > 105 && P2BodyDist X - 14 * (EnemyNear,Vel X) > 75) || (P2BodyDist X > 26 && (P2StateNo = [5080,5119]))
trigger1 = Random < 40 + 45 * AILevel
value = 500
ctrl = 0

[State -1, Recuo]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = !var(38) && StateNo != 102 && BackEdgeBodyDist > 80 && Power < 2900 && P2BodyDist X < 90 && (P2StateNo = [5080,5120])
trigger1 = Random < 25 * AILevel
value = 102
ctrl = 0

[State -1, Corrida]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType != A && Pos Y >= 0
trigger1 = !var(39) && StateNo != 100 && StateNo != 102 && StateNo != 117 && P2BodyDist X > 28 && P2StateType != L && P2MoveType = I
trigger1 = Random < 20 + 22 * AILevel
value = 100
ctrl = 1

[State -1, Para corrida]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 100 && Time > 15 && (P2BodyDist X < 16 || P2StateType = L || Time > 60)
value = 117
ctrl = 0

[State -1, Para recuo]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = StateNo = 102 && Time > 16 && (P2BodyDist X > 100 || BackEdgeBodyDist <= 18 || Time > 38)
value = 118
ctrl = 0

[State -1, Ar rota]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType = A && StateNo != 110 && StateNo != 115 && P2StateType != L && P2MoveType != H
trigger1 = (P2BodyDist X = [-4,31]) && (P2BodyDist Y = [-30,45])
trigger1 = P2MoveType != A && Random < 100 * AILevel
var(21) = 4

[State -1, Ar rota]
type = VarSet
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType = A && StateNo != 110 && StateNo != 115 && P2StateType != L && P2MoveType != H
trigger1 = (P2BodyDist X = [-4,31]) && (P2BodyDist Y = [-30,45])
var(34) = 160

[State -1, Ar abre]
type = ChangeState
trigger1 = !IsHelper && AILevel > 0 && RoundState = 2 && Alive && NumEnemy
trigger1 = Ctrl && MoveType != H && (StateNo != [120,155]) && StateNo != 500 && StateNo != 106 && StateNo != 107 && StateNo < 3000 && (EnemyNear,Life) > 0
trigger1 = StateType = A && StateNo != 110 && StateNo != 115 && P2StateType != L && P2MoveType != H
trigger1 = (P2BodyDist X = [-4,31]) && (P2BodyDist Y = [-30,45])
value = IfElse(P2BodyDist Y > 30,620,IfElse(var(23) % 3 = 2,601,600))
ctrl = 0

[State -1, Run Fwd]
type = ChangeState
triggerall = !AILevel
triggerall = var(2) <= 1
value = 100
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl
[State -1, Run Back]
type = ChangeState
triggerall = !AILevel
triggerall = var(2) <= 1
value = 102
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl

[State -1, Run Fwd]
type = ChangeState
triggerall = !AILevel
triggerall = var(2) = 4
value = 17100
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl
[State -1, Run Back]
type = ChangeState
triggerall = !AILevel
triggerall = var(2) = 4
value = 17102
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl

[State -1, Run Fwd]
type = ChangeState
triggerall = !AILevel
triggerall = var(2) = [2,3]
value = 11100
triggerall = stateno != 11100
triggerall = stateno != 11105
trigger1 = command = "FF"
trigger1 = ctrl

[State -1, Run Fwd]
type = ChangeState
triggerall = !AILevel
triggerall = var(2) = [2,3]
value = 11105
triggerall = stateno != 11100
triggerall = stateno != 11105
trigger1 = command = "BB"
trigger1 = ctrl

[State -1, Run Fwd]
type = ChangeState
triggerall = !AILevel
triggerall = var(2) >= 5
value = 19100
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl
[State -1, Run Back]
type = ChangeState
triggerall = !AILevel
triggerall = var(2) >= 5
value = 19105
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl
[State -1, Air Dash Forward]
type = ChangeState
triggerall = !AILevel
triggerall = var(2) <= 1
triggerall = stateno != 110
triggerall = stateno != 115
value = 110
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = ctrl
[State -1, Air Dash Backwards]
type = ChangeState
triggerall = !AILevel
triggerall = var(2) <= 1
triggerall = stateno != 110
triggerall = stateno != 115
value = 115
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
[State -1, Air Dash Forward]
type = ChangeState
triggerall = !AILevel
triggerall = var(2) = 4
triggerall = stateno != 17110
triggerall = stateno != 17115
value = 17110
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = ctrl
[State -1, Air Dash Backwards]
type = ChangeState
triggerall = !AILevel
triggerall = var(2) = 4
triggerall = stateno != 17110
triggerall = stateno != 17115
value = 17115
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
[State -1, Air Dash Forward]
type = ChangeState
triggerall = !AILevel
triggerall = var(2) >= 5
triggerall = stateno != 19110
triggerall = stateno != 19115
value = 19110
trigger1 = command = "FF"
trigger1 = statetype = A
trigger1 = ctrl
[State -1, Air Dash Backwards]
type = ChangeState
triggerall = !AILevel
triggerall = var(2) >= 5
triggerall = stateno != 19110
triggerall = stateno != 19115
value = 19115
trigger1 = command = "BB"
trigger1 = statetype = A
trigger1 = ctrl
[State -1,]
type = ChangeState
triggerall = !AILevel
Triggerall = Power >= 1000
value = 1000
triggerall = command = "Especial1"
trigger1 = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
triggerall = !AILevel
Triggerall = Power >= 1000
value = 1200
triggerall = command = "Especial3"
trigger1 = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
triggerall = !AILevel
Triggerall = Power >= 1000
value = 1100
triggerall = command = "Especial2"
trigger1 = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
triggerall = !AILevel
Triggerall = power >= 1000
value = 1400
triggerall = command = "Especial5"
Triggerall = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
triggerall = !AILevel
Triggerall = power >= 1000
value = 1300
triggerall = command = "Especial4"
Triggerall = statetype != A
trigger1 = ctrl

[State -1,]
type = ChangeState
triggerall = !AILevel
triggerall = var(2) = 0
triggerall = var(4) = 0
Triggerall = power >= 1000
value = 701
triggerall = command = "Especial6"
Triggerall = statetype != A
trigger1 = ctrl

[State -1, Super Aogin Ranzanko]
type = ChangeState
triggerall = !AILevel
triggerall = Power >= 2000
triggerall = command = "y"
triggerall = command = "holddown"
triggerall = statetype != A
trigger1 = ctrl
value = 3400

[State -1, Super Messhiki]
type = ChangeState
triggerall = !AILevel
triggerall = Power >= 2000
triggerall = command = "y"
triggerall = command != "holddown"
triggerall = statetype != A
trigger1 = ctrl
value = 3300

[State -1,]
type = ChangeState
triggerall = !AILevel
Triggerall = power >= 3000
value = 3200
triggerall = command = "SUPER1"
trigger1 = statetype != A
trigger1 = ctrl

[State -1, Air Especial 1]
type = ChangeState
triggerall = !AILevel
triggerall = Power >= 1000
triggerall = command = "Especial1"
triggerall = statetype = A
value = 1000
trigger1 = ctrl
trigger2 = (StateNo = [600,620]) && MoveContact

[State -1, Air Especial 4 Kyakushiki]
type = ChangeState
triggerall = !AILevel
triggerall = Power >= 1000
triggerall = command = "Especial4"
triggerall = statetype = A
value = 1300
trigger1 = ctrl
trigger2 = (StateNo = [600,620]) && MoveContact

[State -1, Air Especial 5 Ranshiki]
type = ChangeState
triggerall = !AILevel
triggerall = Power >= 1000
triggerall = command = "Especial5"
triggerall = statetype = A
value = 1450
trigger1 = ctrl
trigger2 = (StateNo = [600,620]) && MoveContact

[State -1, Power Charge]
type = ChangeState
triggerall = !AILevel
Triggerall = power < 3000
value = 500
triggerall = command = "s"
trigger1 = statetype !=A
trigger1 = ctrl

[State -1, Down + A Collar Grab]
type = ChangeState
triggerall = !AILevel
value = 400
triggerall = command = "a"
triggerall = command = "holddown"
triggerall = statetype = S || statetype = C
trigger1 = ctrl
trigger2 = (StateNo = [200,211]) && MoveContact

[State -1, Down + B Low Sweep]
type = ChangeState
triggerall = !AILevel
value = 410
triggerall = command = "b"
triggerall = command = "holddown"
triggerall = statetype = S || statetype = C
trigger1 = ctrl
trigger2 = (StateNo = [200,211]) && MoveContact

[State -1, Down + C Launcher]
type = ChangeState
triggerall = !AILevel
value = 420
triggerall = command = "c"
triggerall = command = "holddown"
triggerall = statetype = S || statetype = C
trigger1 = ctrl
trigger2 = (StateNo = [200,212]) && MoveContact
trigger3 = StateNo = 410 && MoveHit

[State -1, Stand Light Punch]
type = ChangeState
triggerall = !AILevel
value = 200
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = statetype != a
trigger1 = ctrl
[State -1, Stand Medium Punch]
type = ChangeState
triggerall = !AILevel
value = 210
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = statetype != a
trigger1 = ctrl
[State -1, Stand Medium Punch]
type = ChangeState
triggerall = !AILevel
value = 220
triggerall = command = "c"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
[State -1, Jump Light Punch]
type = ChangeState
triggerall = !AILevel
value = 600
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl
[State -1, Jump Light Punch]
type = ChangeState
triggerall = !AILevel
value = 610
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl

[State -1, Jump Light Punch]
type = ChangeState
triggerall = !AILevel
value = 620
triggerall = command = "c"
trigger1 = statetype = A
trigger1 = ctrl

[State -1, ]
type = ChangeState
triggerall = !AILevel
triggerall = Var(53) > 0
triggerall = statetype != A
triggerall = ailevel = 0 && roundstate = 2
Triggerall = P2stateno != [2000,4500]
value = Cond(P2bodydist x > 100,1701,1700)
triggerall = enemy,hitdefattr != SCA,NT,ST,HT 
triggerall = command = "z"
Triggerall = MoveType = H
trigger1 =  ctrl = 0

[State -1, ]
type = ChangeState
triggerall = !AILevel
triggerall = Var(53) > 0
triggerall = statetype = A
triggerall = ailevel = 0 && roundstate = 2
Triggerall = P2stateno != [2000,4500]
value = Cond(Statetype = A,1701,1700)
triggerall = enemy,hitdefattr != SCA,NT,ST,HT 
triggerall = command = "z"
Triggerall = MoveType = H
trigger1 =  ctrl = 0