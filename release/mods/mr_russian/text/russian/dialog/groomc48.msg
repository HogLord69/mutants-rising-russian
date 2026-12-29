#BONE: GROOMC48
#NODES 001 - 002: NORMAL AND DUMBDUDE NODES.
#..................... By Jinx.

#DESCRIPTION
{100}{}{Вы видите очень старую и злую собаку.}
{101}{}{Вы видите Кость.}
{102}{}{Хотя собака старая, облезлая и полуслепая, она, похоже, всё ещё вполне способна вырвать вам глотку.}

#FLOATS: DENY INTERACTION WITH OBJECT (NOT USED IF WEARING GOPHERS ROBES)
{120}{}{Гр-р-р...}

#IDLE FLOATS WHEN CLOSE WHILE WEARING GOPHERS ROBES
{130}{}{*Зевает*}
{131}{}{*Нюх, нюх*}

#TALK-TO FLOATS IF WEARING GOPHERS ROBES
{140}{}{[Лениво виляет хвостом]}
{141}{}{*Пыхтит*}
{142}{}{*Нюх* Р-рав?}

#------NORMAL AND DUMBDUDE NODES------

#NODE_001: Forced greeting node if Dude comes within 2 hexes. Not used if Dude is wearing Gophers Robes.
{210}{}{[Когда вы подходите, старая собака рычит и скалит зубы]}
{211}{}{Хочешь угощение, девочка? Сочное вяленое мясо, а?} #Dude has meat jerky. N002
{212}{}{Э-э, хорошая собачка. [Отступить]} #end. Force Dude back 2 hexes.
{213}{}{Собачка хотеть мяско? Мяско ням-ням. [Погладить себя по животу]} #DumbDude only. has meat jerky. N002
{214}{}{Э-э... Собачка не любить? Ладна. [Отступить]} #DumbDude only. end. Force back 2 hexes.

#NODE_002
{220}{}{[К мясу она, похоже, совершенно равнодушна. Её *гораздо больше* интересует, в какую часть вашего тела вцепиться зубами] Гр-р-р-р...}
{221}{}{Ладно, ладно, ухожу. [Отступить]} #end. Force Dude back 2 hexes.
{222}{}{Э-э... Собачка не любить? Ладна. [Отступить]} #DumbDude only. end. Force back 2 hexes.