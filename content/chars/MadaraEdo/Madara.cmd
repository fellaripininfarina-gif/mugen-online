; 汉化版功夫人的cmd文件
;
; 两部分:按键定义和state入口（就是按什么键进入什么state。原谅我吧……想不出好名字了）
; (state入口在按键定义之后)
;
; 1. 按键定义
; ---------------------
; 注意: 按键和招式名分大小写。
; 八个方向分别是:
;   B, DB, D, DF, F, UF, U, UB     (全大写)
;   对应后，下后，下，下前，前，前上，上，上后。
; 六个按键是:
;   a, b, c, x, y, z               (全小写)
;   在默认按键的情况下，xyz在上排，abc在下排。
;   推荐使用xyz作为拳，abc作为脚。
;
; 每一个[Command]定义一个操作指令。
; 这些操作指令可以在cmd和cns里被调用。
; 操作指令的语法规范如下:
;
;   [Command]
;   name = "指令名"
;   command = 按键输入
;   time = 接受指令输入的时间 (可选)
;   buffer.time = 输入缓存的时间 (可选)
;
; - 指令名
;   指令的名字，在调用时需要输入同样的名字，比如trigger1=command="指令名"。
;   指令名区分大小写。(QCB_a和Qcb_a或者QCB_A不同)。
;
; - 按键输入
;   输入的按键的列表。每一个键由逗号隔开。一个方向键或者一个攻击键叫为一个符号。
;   方向键和攻击键之前可以用特殊符号来达到一些效果:
;   斜杠 (/) - 表示之后的一个键必须被按住不放
;          举例, command = /D       ;按住不放下方向键
;               command = /DB, a   ;按住不放下后方向键的时候按a
;   波浪号 (~) - 表示按键被松开
;          举例, command = ~a       ;松开a键
;               command = ~D, F, a ;松开下方向键，按前方向键，再按a
;          如果你想让某个键蓄力一段时间再放开，可以再波浪号之后加入你想保持蓄力的时间(以帧为单位)
;          举例, command = ~30a     ;按住a30帧，再松开
;   美金 ($) - 仅限上下左右方向键。表示包括正和斜方向
;          举例, command = $D       ;包括下，下后和下前
;               command = $B       ;包括后，下后和上后
;   加号 (+) - 仅限攻击键。表示同时按多个键。
;          举例, command = a+b      ;同时按a和b
;               command = x+y+z    ;同时按x，y和z
;   大于号 (>) - 表示上一次按键和这一次按键之中不能掺杂其他的按键
;          举例, command = a, >~a   ;按下a再松开a，而其中不按下或者松开其他键
;   这些符号可以组合使用:
;     举例, command = ~30$D, a+b     ;按住下，下后或者下前30帧，松开，然后同时按a和b
;
;   注意: 连续按方向键的指令会被MUGEN引擎自动理解如下:
;         举例，cmd文件中的定义:
;           command = F, F
;         会被引擎理解成:
;           command = F, >~F, >F
;
;   对于有多个方向键的定义，例如四分之一圈下前，为了让招数能更容易的使出，最好在定义由一个"松开方向键"起始。
;
; - 指令输入时间 (可选)
;   接受指令输入的时间，以帧为单位。默认值可以在[Defaults]条目修改，通常为15。
;
; - 指令缓存时间 (可选)
;   输入的指令被缓存的时间。当一个指令被输入时，它在这段时间里都是有效的。
;   最基本的情况是设置成值为1。这种情况下只有在这一帧输入指令才会执行。如果值更高，比如3或4，输入会提前进入缓存，然后当可以执行时就被执行。这样人物的操作会松快一些，因为玩家可以提前输入指令，比如在还没有击中敌人时就开始取消，或者从受击状态还没有获得控制时就切反。
;   但这也有副作用，因为在缓存的期间会认为一直在输入这个指令。举例来说，把这个值设成30，然后发一个很快的招式，比如功夫人的站轻拳，看它的效果。
;   默认值可以在[Defaults]条目修改。
;   这个参数对蓄力指令不起作用，参数的值会自动当作1。
;
; 如果有多种输入有同样的名子，每一种输入都会读出这个指令。你可以用这个技巧来让一个招式接受不同的输入。
;
; 以下是一些常用指令的输入示例:
;
; [Command] ;下前 + x
; name = "下前x"
; command = ~D, DF, F, x
;
; [Command] ;向后半圈 + a
; name = "后半圈a"
; command = ~F, DF, D, DB, B, a
;
; [Command] ;下前下前 + y
; name = "下前下前y"
; command = ~D, DF, F, D, DF, F, y
;
; [Command] ;连打b
; name = "连打b"
; command = b, b, b, b, b
; time = 30
;
; [Command] ;蓄后，前 + z
; name = "蓄后前z"
; command = ~60$B, F, z
; time = 10
;
; [Command] ;蓄下，上 + c
; name = "蓄下上c"
; command = ~60$D, U, c
; time = 10


;-| 重新排列按键 |-----------------------------------------------------
; 这一段可以让玩家简单的重新排列攻击按键。格式是:
;  以前对应的键 = 修改后的键
; 如果不填写修改后的键，则以前对应的键将失效。
[Remap]
x = x
y = y
z = z
a = a
b = b
c = c
s = s

;-| 默认输入时间 |-------------------------------------------------------
[Defaults]
; 默认接受指令的时间，最小为1。
command.time = 15

; 默认指令蓄力的时间，最小为1，最大为30。
command.buffer.time = 1


;-| 超必杀技 |--------------------------------------------------------
;下面有两个技能是一样的，但是输入不同。
;两种输入都会触发command = 三连功夫掌"。
;为了方便玩家操作，指令接受时间不是默认的15，而是20。
;
;-| Supers |-------------------------------------------------------

[command]
name = "SUPER1"
command = x
time = 30

[command]
name = "SUPER2"
command = a+b
time = 30

[command]
name = "SUPER3"
command = a+b+c
time = 30

[command]
name = "SUPER4"
command = b+c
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


;-| 按两次 |-----------------------------------------------------------
[Command]
name = "FF"     ;必须包括 (不要删除)
command = F, F
time = 10

[Command]
name = "BB"     ;必须包括 (不要删除)
command = B, B
time = 10

[Command]
name = "前前"
command = F, F
time = 10

[Command]
name = "后后"
command = B, B
time = 10

;-| 同时按键 |-----------------------------------------------
[Command]
name = "recovery";必须包括 (不要删除)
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

;-| 方向＋攻击键 |---------------------------------------------------------
[Command]
name = "下+a"
command = /$D,a
time = 1

[Command]
name = "下+b"
command = /$D,b
time = 1

;-| 单攻击键 |---------------------------------------------------------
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

;-| 蓄方向键 |--------------------------------------------------------------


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
[Command]
name = "hold_B"
command = /B
time = 10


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

;---------------------------------------------------------------------------
; 2. state入口
; --------------
; 在这一段里，人物会依据输入来转到相应的state里。
;
; 入口示例如下:
;   [State -1, 标签]           ;标签可以是任意你想要来标注这个入口的名字
;   type = ChangeState          ;不要改
;   value = 要跳转到的state
;   trigger1 = command = "招式名"
;   . . .  (其他trigger)
;
; - 一些常用的trigger:
;   - statetype
;       S, C or A : 现在人物的状态 (站立, 下蹲, 空中)
;   - ctrl
;       0 or 1 : 如果人物可控，则值为1，否则为0。除非取消另一个招数，否则出招是一般要求ctrl=1
;   - stateno
;       现在人物的state号 - 在取消招数时常用。
;   - movecontact
;       0 or 1 : 如果上一个招数接触到了敌人，则值为1，否则为0。在取消招数时常用。
;
; 注意: 入口的顺序很重要。
;   如果指令A是指令B的一部分，则指令B的入口应排在指令A前。
;   比如说，下前下前XY应该排在下前XY之前，下前XY应该排在下前X之前，下前X应该排在X之前。
;
; 关于trigger的详细解释，请参阅MUGEN自带的cns参考说明。
;
; 提示:
; 这部分是cns的延伸。-1这个state是一个特殊state，无论人物实际上在哪个state，-1这个state每一帧都会执行。


; 不要删除下面这行。语法标准要求CMD文件必须包括这行。
[Statedef -1]
; SHONEN: la IA ahora ataca por su cuenta (antes solo apretaba botones al azar)
[State -1, IA remate]
type = ChangeState
value = 1400
triggerall = ailevel > 0 && roundstate = 2 && numenemy
triggerall = ctrl && statetype != A
triggerall = enemynear, alive
triggerall = power >= 3000
triggerall = numhelper(1420) = 0
triggerall = p2bodydist x < 200
trigger1 = random < 40

[State -1, IA meteoro]
type = ChangeState
value = 2200
triggerall = ailevel > 0 && roundstate = 2 && numenemy
triggerall = ctrl && statetype != A
triggerall = enemynear, alive
triggerall = power >= 2000
triggerall = numhelper(2231) = 0
triggerall = p2bodydist x > 100
trigger1 = random < 15

[State -1, IA fuego]
type = ChangeState
value = 1000
triggerall = ailevel > 0 && roundstate = 2 && numenemy
triggerall = ctrl && statetype != A
triggerall = enemynear, alive
triggerall = power >= 1000
triggerall = p2bodydist x > 90
trigger1 = random < 25

[State -1, IA golpe 1]
type = ChangeState
value = 200
triggerall = ailevel > 0 && roundstate = 2 && numenemy
triggerall = ctrl && statetype != A
triggerall = enemynear, alive
triggerall = p2bodydist x < 50
triggerall = abs(p2dist y) < 60
trigger1 = random < 90

[State -1, IA golpe 2]
type = ChangeState
value = 300
triggerall = ailevel > 0 && roundstate = 2 && numenemy
triggerall = ctrl && statetype != A
triggerall = enemynear, alive
triggerall = p2bodydist x < 55
triggerall = abs(p2dist y) < 60
trigger1 = random < 80

[State -1, IA golpe 3]
type = ChangeState
value = 400
triggerall = ailevel > 0 && roundstate = 2 && numenemy
triggerall = ctrl && statetype != A
triggerall = enemynear, alive
triggerall = p2bodydist x < 70
triggerall = abs(p2dist y) < 60
trigger1 = random < 70

[State -1, IA frenar]
type = ChangeState
value = 0
triggerall = ailevel > 0 && stateno = 100
trigger1 = p2bodydist x < 25

[State -1, IA correr]
type = ChangeState
value = 100
triggerall = ailevel > 0 && roundstate = 2 && numenemy
triggerall = ctrl && statetype != A
triggerall = enemynear, alive
triggerall = p2bodydist x > 70
triggerall = stateno != 100
trigger1 = random < 80


;===========================================================================
;---------------------------------------------------------------------------


;===========================================================================
;这个控制器不触发招数。如果人物可以从普通技取消到必杀技，这个控制器会把var(1)设置成1。下面必杀技的控制器会用到这个变量。
;Since a lot of special moves rely on the same conditions, this reduces
;redundant logic.
[State -1, 变量清零]
type = VarSet
trigger1 = 1
var(1) = 0

[State -1, 检查可否取消]
type = VarSet
trigger1 = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [200,299]) || (stateno = [400,499])
trigger2 = stateno != 440 ;蹲重脚例外
trigger2 = movecontact
trigger3 = stateno = 1310 || stateno = 1330 ;格挡后
var(1) = 1

;---------------------------------------------------------------------------

;===========================================================================
;---------------------------------------------------------------------------
;前跑
[State -1, 前跑]
type = ChangeState
value = 100
trigger1 = command = "前前"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;后跑
[State -1, 后跑]
type = ChangeState
value = 105
trigger1 = command = "后后"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------




; SPECIALS:
;===========================================================================
; Katon Gokakyu(HOLD)
[State -1, Katon Gokakyu(HOLD)]
type = ChangeState
Triggerall = power >= 1000
value = 1000
Triggerall = command = "SPECIAL 1"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
; Katon Gokakumiku(HOLD)
[State -1, Katon Gokakyu(HOLD)]
type = ChangeState
Triggerall = power >= 1000
value = 1100
Triggerall = command = "SPECIAL 2"
Triggerall = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
[State -1,Mokuton: Mokuryuu no Jutsu]
type = ChangeState
value = 1200
triggerall = power >= 1500
triggerall = command = "SPECIAL 4"
trigger1 = statetype = s
trigger1 = ctrl

[State -1,Mokuton]
type = ChangeState
value = 1300
triggerall = power >= 1500
triggerall = numhelper(1301)<=0&& numhelper(1303)<=0
triggerall = command = "SPECIAL 3"
trigger1 = statetype = s
trigger1 = ctrl

[State -1,Mokuton]
type = ChangeState
value = 1310
triggerall = power >= 500
triggerall = numhelper(1301)>0|| numhelper(1303)>0
triggerall = numhelper(1311)<=0
triggerall = command = "SPECIAL 3"
trigger1 = statetype = s
trigger1 = ctrl

; Chibaku Tensei
[State -1, Chibaku Tensei]
type = ChangeState
triggerall = numhelper(2231) = 0
triggerall = p2bodydist x > 100
Triggerall = power >= 2000
value = 2200
Triggerall = command = "SPECIAL 5"
Triggerall = statetype != A
trigger1 = ctrl

; Susanoo slash
[State -1, Kyubi Susanoo]
type = ChangeState
triggerall = numhelper(1420) = 0
Triggerall = power >= 3000
value = 1400
Triggerall = command = "SPECIAL 6"
Triggerall = statetype != A
trigger1 = ctrl



; Uchihagaeshi:
[State -1,Tengai Shinsei]
type = ChangeState
value = 1500
triggerall = power >= 250
triggerall = command = "holddown"
triggerall = command = "b"
trigger1 = statetype != A
trigger1 = ctrl

;Fujutsu Kyuin:
[State -1,Tengai Shinsei]
type = ChangeState
value = 2100
triggerall = power >= 500
triggerall = command = "holddown"
triggerall = command = "a"
trigger1 = statetype != A
trigger1 = ctrl

; Mokuton Bunshin no Jutsu
[State -1, Mokuton Bunshin no Jutsu]
type = ChangeState
triggerall = numhelper(4000) = 0
Triggerall = power >= 1000
value = 650
triggerall = command = "c"
triggerall = command = "holddown"
Triggerall = statetype != A
trigger1 = ctrl
trigger2 = numhelper(700) > 0

;Perfect Susano'o
[State -1,Perfect Susano'o ]
type = ChangeState
value = 3000
triggerall = var(9) = 0
triggerall = var(25)=0
triggerall = power >= 3000
triggerall = command = "s"
triggerall = command = "holddown"
trigger1 = statetype != A
trigger1 = ctrl


;Perfect Susano'o
[State -1,Perfect Susano'o ]
type = ChangeState
value = 3102
triggerall = var(25)=1
triggerall = var(9) = 0
triggerall = power >= 0
triggerall = command = "s"
triggerall = command = "holddown"
trigger1 = statetype != A


; Power Charge
[State -1, Power Charge]
type = ChangeState
triggerall = power < powermax
value = 500
triggerall = command = "s"
Triggerall = statetype != A
trigger1 = ctrl

; A
[State -1, A]
type = ChangeState
triggerall = var(2) < 3
value = 200
triggerall = command = "a"
Triggerall = statetype != A
trigger1 = ctrl


; B
[State -1, A]
type = ChangeState
triggerall = var(2) < 3
value = 300
triggerall = command = "b"
Triggerall = statetype != A
trigger1 = ctrl



; C
[State -1, A]
type = ChangeState
triggerall = var(2) < 3
value = 400
triggerall = command != "holddown"
triggerall = command = "c"
Triggerall = statetype != A
trigger1 = ctrl



; A Aire
[State -1, A Aire]
type = ChangeState
value = 600
triggerall = command = "a"
Triggerall = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------

[State -1, 空中撑杆跳]
type = ChangeState
value = 610
triggerall = var(21)<=3
triggerall = command = "b"
Triggerall = statetype = A
trigger1 = ctrl


[state -1]
type=changestate
value = 620
triggerall = command != "holddown"
triggerall = var(21)<=3
trigger1 = command = "c"
triggerall = ctrl = 1
triggerall = Statetype =A 

;Tengai Shinsei
[State -1,Tengai Shinsei]
type = ChangeState
value = 1800
triggerall = power >= 2500
triggerall = command = "y"
trigger1 = statetype != A
trigger1 = ctrl

;PERFEKT SUSANO
[State -1,Tengai Shinsei]
type = ChangeState
value = 30000
triggerall = power >= 3000
triggerall = command = "x"
trigger1 = statetype != A
trigger1 = ctrl

; Pret
[State -1, Pret]
type = ChangeState
triggerall = numhelper(490) = 0
value = 480
triggerall = command = "z"
Triggerall = statetype != A
trigger1 = ctrl