#########################################################################################
# This is the dialogue file for a super mutant convoy escorting some slaves (MORC17) 	#
# This file is written for Fallout 2 total conversion mod, Mutants Rising by skye sken	#
#########################################################################################

# SPECIFIC SCRIPTING

# Party composition: Nightkin supermutant, Green supermutant x 4, brahmin, a bunch of tribals and generic peasant slaves
# The slaves will only respond with their floats if prompted while any of the super mutants are alive
# Slave will not help Dude against the mutants, but won't attack Dude. If Dude attacks any of them, they will always run away

# NPC DESCRIPTIONS & QUEST MESSAGES

# Nightkin sergeant
{100}{}{Вы видите супермутанта-найткина.}
{101}{}{Похоже, он командует этим отрядом.}

# Green supermutant
{102}{}{Вы видите солдата-супермутанта.}
{103}{}{На вид крепкий мутант.}

# Slaves
{104}{}{Вы видите раба.}
{105}{}{Он выглядит сломленным.}
{106}{}{Она выглядит сломленной.}


# FLOATS

# in case dude talks to slaves before killing all mutant slavers
{140}{}{Чем я это заслужил!}
{141}{}{Пожалуйста, помогите нам!}
{142}{}{Убейте наших похитителей, скорее!}

# Nightkin sergeant combat floats
{150}{}{Ещё овцы для Создателя!} #boast
{151}{}{Взять их!} #boast
{152}{}{Вперёд!} #boast
{153}{}{УРХ!} #gets hit
{154}{}{А-аргх!} #gets hit
{155}{}{Мр-ра-а-агх!} #gets hit
{156}{}{Клянусь Морроу, я убью тебя!} #receives critical hit
{157}{}{За Единство!} #crits
{158}{}{Гр-р-р!} #near death
{159}{}{Отступаем, братья!} #panics

# Green mutant combat floats
{160}{}{Хрррг.} #gets hit
{161}{}{[Стонет от боли]} #gets hit
{162}{}{Ннннгх.} #gets hit
{163}{}{Не сопротивляйся.} #boast
{164}{}{Будет больно.} #boast
{165}{}{Твоё время вышло!} #boast
{166}{}{УФ.} #receives critical hit
{167}{}{Покайся!} #crits
{168}{}{Братья, на помощь!} #near death
{169}{}{Хватит.} #panics

# Slaves after the mutants have been slain and Dude has talked once with any of the slaves in dialogue
{170}{}{Долго же вы добирались.}
{171}{}{Я уматываю отсюда.}
{172}{}{Мой дом сожгли...}
{173}{}{Что же мне теперь делать?}
{174}{}{Неужели всё это сон?}
{175}{}{Они сказали, что нас отправят «в чан».}
{176}{}{До чего гнусные твари.}
{177}{}{Спасибо.}
{178}{}{А вдруг я не найду дорогу домой?}
{179}{}{Где мы?}

# Slave combat floats
{180}{}{Пощадите!} #gets hit
{181}{}{Пожалуйста!} #gets hit
{182}{}{Чем я это заслужил!} #gets hit
{183}{}{Оставьте нас в покое!} #boast
{184}{}{Не так я должен был умереть!} #boast
{185}{}{У меня нет оружия!} #boast
{186}{}{А-а! Я калека!} #hit in the leg
{187}{}{Вдруг стало темно.} #hit in the eyes
{188}{}{Ургх!} #hit in the groin
{189}{}{Голова кружится...} #hit in the head

# Nightkin lieutenant random idle floats once in a while
{190}{}{Вас накормят.}
{191}{}{Не бойтесь.}
{192}{}{Мы на месте.}
{193}{}{Скоро вы станете едины с Единством.}
{194}{}{Обработать их.}
{195}{}{*Бззт* Чаны не готовы. *Бззт*}
{196}{}{*Бззт* Они освобождают место. *Бззт*}
{197}{}{*Бззт* Скот на обработке. *Бззт*}
{198}{}{*Бззт* Понял *Бззт*}
{199}{}{*Бззт* Так точно. *Бззт*}


# DIALOGUE

#node001 : if Dude kills all the mutants, and speaks to any slave open from here, but only once (if there are children, they do not open this conversation)
{200}{}{Вы меня убьёте? Пожалуйста, не убивайте.} #random
{201}{}{Эти ужасные мутанты похитили нас. По-моему, они собирались нас съесть!} #random
{202}{}{[Смотрит на вас неуверенно и испуганно]} #random
{203}{}{Вы... Вы убили мутантов. Для этого нужна смелость, незнакомец.} #random
{204}{}{Вы свободны. Уходите, пока можете.} #node002
{205}{}{Не стоит благодарности. На моём месте так поступил бы каждый.} #node003
{206}{}{Теперь я ваш хозяин. На колени, рабы.} #-10 karma: end: make all of the slaves hostile and run away from Dude
{207}{}{Некогда мне возиться с какими-то жалкими рабами. Делайте что хотите.} #end
{208}{}{Плохой мутанты мёртвый.} #dumb: node002
{209}{}{Теперь идти.} #dumb: node003

#node002 --> karma +8
{210}{}{О, хвала небесам, вы подоспели вовремя! Я никогда вас не забуду!} #random
{211}{}{Какой ужас — попасть в плен к таким чудовищам. В общем, спасибо вам и от меня. Я пойду.} #random
{212}{}{И не говорите! Я ухожу, пока не явились новые мутанты.} #random
{213}{}{[Готово]} #end: all slaves now respond with floats only

#node003 --> karma +8
{220}{}{Не знаю, важно ли это вам, но для меня вы герой. Прощайте, таинственный незнакомец!} #random
{221}{}{[В панике убегает, не сказав ни слова]} #random
{222}{}{До сих пор не верится, что всё это случилось на самом деле. Мне надо домой, сейчас же!} #random
{223}{}{[Готово]} #end: all slaves now respond with floats only