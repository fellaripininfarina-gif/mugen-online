[command]
name = "dfa"
command = ~D,F,a
time = 25

[command]
name = "dfb"
command = ~D,F,b
time = 25

[command]
name = "dfx"
command = ~D,F,x
time = 25

[command]
name = "dfy"
command = ~D,F,y
time = 25

[command]
name = "dfc"
command = ~D,F,c
time = 25

[command]
name = "dba"
command = ~D,B,a
time = 25

[command]
name = "dbb"
command = ~D,B,b
time = 25

[command]
name = "dbx"
command = ~D,B,x
time = 25

[command]
name = "dby"
command = ~D,B,y
time = 25

[command]
name = "dbc"
command = ~D,B,c
time = 25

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
name = "recovery"
command = /a+b+x+y
time = 1

[command]
name = "FF"
command = ~F,F
time = 24

[command]
name = "BB"
command = ~B,B
time = 24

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
name = "c"
command = a+b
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
name = "z"
command = x+y
time = 1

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

[Statedef -1]

[State -1]
type = ChangeState
triggerall = !ailevel
Triggerall = statetype != A
value = 333
triggerall = command = "x"
trigger1 = ctrl

[State -1]
type = ChangeState
triggerall = !ailevel
Triggerall = statetype != A
value = 652
triggerall = command = "FF"
trigger1 = (statetype != A) && ctrl

[State -1]
type = ChangeState
triggerall = !ailevel
Triggerall = statetype != A
value = 654
triggerall = command = "BB"
trigger1 = (statetype != A) && ctrl

[State -1]
type = ChangeState
triggerall = !ailevel
Triggerall = statetype != A
value = 11111
triggerall = command = "dfa"
trigger1 = (statetype = s) && ctrl

[State -1]
type = ChangeState
triggerall = !ailevel
Triggerall = statetype != A
value = 22222
triggerall = command = "dfb"
trigger1 = (statetype = s) && ctrl

[State -1]
type = ChangeState
triggerall = !ailevel
Triggerall = statetype != A
value = 33333
triggerall = command = "dfc"
trigger1 = (statetype = s) && ctrl

[State -1]
type = ChangeState
triggerall = !ailevel
Triggerall = statetype != A
value = 44444
triggerall = command = "dba"
trigger1 = (statetype = s) && ctrl

[State -1]
type = ChangeState
triggerall = !ailevel
Triggerall = statetype != A
value = 777
triggerall = command = "dbb"
trigger1 = (statetype = s) && ctrl

[State -1]
type = ChangeState
triggerall = !ailevel
Triggerall = statetype != A
value = 11990
triggerall = command = "dbc"
trigger1 = (statetype = s) && ctrl

[State -1]
type = ChangeState
triggerall = !ailevel
Triggerall = statetype != A
value = 555
triggerall = command = "a"
trigger1 = ctrl

[State -1]
type = ChangeState
triggerall = !ailevel
Triggerall = statetype != A
value = 666
triggerall = command = "b"
trigger1 = ctrl

[State -1]
type = ChangeState
triggerall = !ailevel
Triggerall = statetype != A
value = 888
triggerall = command = "c"
trigger1 = ctrl

[State -1]
type = ChangeState
triggerall = !ailevel
Triggerall = statetype != A
value = 999
triggerall = command = "s"
trigger1 = ctrl

