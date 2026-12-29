#########################################################################################
# This is the dialogue file for Manny Sullavich, the youngest Sullavich (LVC32).	#
# This .txt is written for Fallout 2 total conversion mod, Mutants Rising by skye sken	#
#########################################################################################

### SPECIFIC SCRIPTING ###

# Only opens dialogue only if Player's karma is -50 or is Vilified in Las Vegas, otherwise uses floats
# Appearance: Full Leather Jacket Long Hair
# He has many APs (12) and uses a Sawed-off Shotgun


### NPC DESCRIPTIONS & QUEST MESSAGES ###

{100}{}{Вы видите молодого человека с широкой ухмылкой.}
{101}{}{Вы видите Мэнни Эстраде.}
{102}{}{Этот шакалёнок почему-то никак не может стереть ухмылку со своей длинной физиономии.}


### FLOATS ###

# talk to floats if Manny won't talk to Dude or after dialogue
{150}{}{Пфффф.}
{151}{}{Поговори с моим братом.}
{152}{}{Да?}
{153}{}{Некогда мне.}
{154}{}{Проваливай.}


### DIALOGUE ###

#node001 --> Introduction (Only does this dialogue once)
{200}{}{Хочешь боксировать?}
{201}{}{Конечно. Где записаться?} #node003
{202}{}{Да. А ты, значит, боксёрская груша?} #node003
{203}{}{Нет. Хочу сделать ставку.} #node002
{204}{}{Я уже ухожу.} #end

#node002
{210}{}{Жаль. Зря теряешь время. Ставок тут не принимают. Бои подстроены.}
{211}{}{Да неужели?}

#node003
{220}{}{Ха. Не повезло тебе. Алан новых бойцов не берёт.}
{221}{}{Обидно.} #node004

#node004
{230}{}{Но если хочется настоящей заварушки... Знаю я одно место.}
{231}{}{Какое место?} #node005
{232}{}{Мне неинтересно.} #end

#node005 -> Allow player to access the illegal fight ring
{240}{}{Иди на вокзал в промышленном районе. Скажи Джимми пароль: «Мидас». Захочешь сделать ставку, захвати деньжат, а захочешь подраться, захвати побольше воли к жизни.}
{241}{}{Хм, спасибо.} #end