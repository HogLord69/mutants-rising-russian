#########################################################################################
# This is the dialogue file for a super mutant convoy escorting some slaves (MRENC29) 	#
# This file is written for Fallout 2 total conversion mod, Mutants Rising by skye sken	#
#########################################################################################

# SPECIFIC SCRIPTING

# Party composition: Nightkin supermutant, Green supermutant x 4, brahmin, a bunch of tribals and generic people
# The slaves will only respond with their floats if prompted while any of the super mutants are alive
# Slave will not help Dude against the mutants, but won't attack Dude. If Dude attacks any of them, they will always run away

# NPC DESCRIPTIONS & QUEST MESSAGES

# Nightkin sergeant
{100}{}{Вы видите супермутанта-найткина.}
{101}{}{Похоже, он главный в этом отряде.}

# Green supermutant
{102}{}{Вы видите супермутанта-солдата.}
{103}{}{С виду крепкий мутик.}

# Slaves
{104}{}{Вы видите раба.}
{105}{}{Вид у него покорный.}
{106}{}{Вид у неё покорный.}


# FLOATS

# Nightkin sergeant combat floats
{150}{}{Ещё овечки для Создателя!} #boast
{151}{}{Взять их!} #boast
{152}{}{Вперёд!} #boast
{153}{}{УРХ!} #gets hit
{154}{}{А-аргх!} #gets hit
{155}{}{Мр-ра-агх!} #gets hit
{156}{}{Клянусь Морроу, я убью тебя!} #receives critical hit
{157}{}{За Единство!} #crits
{158}{}{Гр-р-р!} #near death
{159}{}{Отступаем, братья!} #panics

# Green mutant combat floats
{160}{}{Хр-р-рг.} #gets hit
{161}{}{[Стонет в муках]} #gets hit
{162}{}{Н-н-нгх.} #gets hit
{163}{}{Иди с нами по-хорошему.} #boast
{164}{}{Будет больно.} #boast
{165}{}{Ваше время вышло!} #boast
{166}{}{УФ.} #receives critical hit
{167}{}{Покайся!} #crits
{168}{}{Братья, помогите!} #near death
{169}{}{Хватит.} #panics

# Slaves after the mutants have been slain and Dude has talked once with any of the slaves in dialogue
{170}{}{Что-то вы не торопились.}
{171}{}{Уношу ноги отсюда.}
{172}{}{Мой дом сожгли дотла...}
{173}{}{Что же мне теперь делать?}
{174}{}{Это всё был сон?}
{175}{}{Они говорили, что ведут нас в Радио-Сити.}
{176}{}{До чего мерзкие твари.}
{177}{}{Спасибо.}
{178}{}{А если я не найду дорогу домой?}
{179}{}{Где это мы?}

# Slave combat floats
{180}{}{Пощадите!} #gets hit
{181}{}{Пожалуйста!} #gets hit
{182}{}{За что мне всё это?!} #gets hit
{183}{}{Оставьте нас в покое!} #boast
{184}{}{Не так мне полагалось умереть!} #boast
{185}{}{У меня нет оружия!} #boast
{186}{}{А-а! Меня искалечили!} #hit in the leg
{187}{}{Вдруг всё почернело.} #hit in the eyes
{188}{}{Ургх!} #hit in the groin
{189}{}{Голова кружится...} #hit in the head


# DIALOGUE

#node001 : if Dude kills all the mutants, and speaks to any slave open from here, but only once (if there are children, they do not open this conversation)
{200}{}{Вы меня убьёте? Пожалуйста, не убивайте.} #random
{201}{}{Эти жуткие мутанты нас похитили. По-моему, они собирались нас съесть!} #random
{202}{}{[Смотрит на вас неуверенно и испуганно]} #random
{203}{}{Вы... Вы убили мутантов. Для такого нужна смелость, странник.} #random
{204}{}{Вы свободны. Ступайте домой и не попадайте в беду.} #node002
{205}{}{Не стоит благодарности. На моём месте так поступил бы каждый.} #node003
{206}{}{Теперь я ваш хозяин. Кланяйтесь мне, рабы.} #-10 karma: end: make all of the slaves hostile and run away from Dude
{207}{}{Некогда мне нянчиться с какими-то жалкими рабами. Делайте что хотите.} #end
{208}{}{Плохой мутики дохлый.} #dumb: node002
{209}{}{Теперь идти.} #dumb: node003

#node002 --> karma +8
{210}{}{О, хвала небесам, что вы подоспели вовремя! Я вас никогда не забуду!} #random
{211}{}{Какой ужас — попасть в плен к таким чудовищам. В общем, спасибо вам от меня. Я пойду.} #random
{212}{}{И не говорите! Я ухожу, пока новые мутанты не набежали.} #random
{213}{}{[Готово]} #end: all slaves now respond with floats only

#node003 --> karma +8
{220}{}{Не знаю, важно ли это вам, но для меня вы настоящий герой. Прощайте, таинственный странник!} #random
{221}{}{[В панике убегает, не говоря ни слова]} #random
{222}{}{До сих пор не верится, что всё это было на самом деле. Мне надо домой, сейчас же!} #random
{223}{}{[Готово]} #end: all slaves now respond with floats only