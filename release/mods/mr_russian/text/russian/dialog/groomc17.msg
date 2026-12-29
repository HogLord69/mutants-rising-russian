#J: GROOMC17
#..................... By Jinx.
#NODES 001 - 004: NODES USED IF DUDE HAS BEEN KICKED OUT OF BAR.
#LINE_1000+: Dudette Only.

#DESCRIPTION
{100}{}{Вы видите высокую рыжеволосую женщину. На табличке с именем написано «Дж».}
{101}{}{Вы видите Дж, вышибалу.}
{102}{}{Этой высокой рыжеволосой женщине лет тридцать пять. Черты лица у неё чёткие, а тело крепкое и мускулистое.}

#SCREEN MESSAGES
{103}{}{Вас вышвырнули из бара «Барракуда».} #Given if Dude is thrown out of bar.

#WARNING FLOAT IF DUDE HAS WEAPON EQUIPPED
{150}{}{Сэр, уберите оружие. Сейчас же.} #First warning. Only Dude.
{151}{}{Мэм, уберите оружие. Сейчас же.} #First warning. Only Dudette.
{152}{}{Или убираешь оружие, или вылетишь у меня на улицу вверх тормашками.} #Final warning.
{153}{}{Ну всё, тебя предупреждали. Вали отсюда к чёрту.} #fade-to-black and place Dude outside of Barracuda Bar. Give screen message '103'. NPC J and Casey will force node001 or node003 for the next 12 ingame hours before Dude can freely enter again.

#FLOATS: STEAL FAIL
{160}{}{Лучше прекрати, а то поссоримся.}
{161}{}{Такое дерьмо, как ты, ничему не учится. На выход, живо!} #fade-to-black and place Dude outside of Barracuda Bar. Give screen message '103'. NPC J and Casey will force node001 or node003 for the next 12 ingame hours before Dude can freely enter again.

#FLOATS: DENY INTERACTION WITH OBJECT
{170}{}{Не лезь туда, больше повторять не буду, чёрт побери.}
{171}{}{Я ведь тебя предупреждала, дурья башка? Марш на улицу.} #fade-to-black and place Dude outside of Barracuda Bar. Give screen message '103'. NPC J and Casey will force node001 or node003 for the next 12 ingame hours before Dude can freely enter again.

#FLOATS: RANDOM TALK-TO FLOATS
{180}{}{Я вышибала, а не бармен.}
{181}{}{Да, «Дж» — это сокращение. И нет, не от «Джей».}
{182}{}{Не зли Фрэнзи. С ней бывает, ну, очень непросто. К тому же она, наверное, пьяная *подмигивает*}
{183}{}{Только не безобразничай, ясно?}
{184}{}{Вонь? Да, со временем привыкаешь.}
{185}{}{Да ладно, иди лучше выпей. Не *такая* уж я интересная.}
{186}{}{Извини, но мне тут правда надо за порядком следить. Народ порой буянит.}
{187}{}{Хочешь кого-нибудь заболтать до смерти? Попробуй Фреда-Небылицу, слабо? *подмигивает*} #Disable if NPC Far-Fetch-Fred is dead.
{188}{}{Люси славная, но рук не распускай. Она, считай, ещё девчонка, мигом за решётку загремишь.} #Male Dude only. Disable if NPC Lucy is dead OR Quest: Lucy, You're Not Home? is active.
{189}{}{Никогда не пойму, зачем Люси водится с Джеймсом. Он же такой... говнюк.} #Disable if NPC Lucy is dead OR Quest: Lucy, You're Not Home? is active.
{190}{}{Скучаю по Люси. С ней всегда было веселее...} #Only used if NPC Lucy is dead.
{191}{}{В «Барракуде» всегда рады бойцам Авангарда.} #Reputation Title: Proletarian Vanguard
{192}{}{Крови, конечно, пролилось немало, но хорошо, что всё наконец утихает.} #Reputation Title: Proletarian Vanguard
{193}{}{Знаешь, много хороших людей погибло. Паршивая у мира цена...} #Reputation Title: Proletarian Vanguard
{194}{}{Ты теперь у нас вроде как герой. Только не проси у Фрэнзи выпивку за так *подмигивает*} #Reputation Title: Proletarian Vanguard
{195}{}{Привет, помощник шерифа.} #Reputation Title: Honorary Deputy
{196}{}{Можешь передать Баску, что у нас тут всё спокойно. Никаких проблем.} #Reputation Title: Honorary Deputy
{197}{}{Только не позволяй себе лишнего, правила для всех одни.} #Reputation Title: Honorary Deputy
{198}{}{Настроение тут пока мрачное, но ты не переживай. Ты молодец.} #Reputation Title: Honorary Deputy
{199}{}{Мнишь себя большой шишкой? Нечем тебе гордиться...} #Reputation Title: Flunky. Disable all other talk-to floats.
{200}{}{Не о чем мне говорить с громилами Джеймса.} #Reputation Title: Flunky. Disable all other talk-to floats.
{201}{}{[Не обращает на вас внимания]} #Reputation Title: Flunky. Disable all other talk-to floats.
{202}{}{Я за тобой слежу...} #Reputation Title: Flunky. Disable all other talk-to floats.

#FRENZY PISSED RANDOM TALK-TO FLOATS
{210}{}{Фрэнзи на тебя жутко зла. А значит, и мне ты не нравишься.}
{211}{}{Влипнешь в неприятности, на мою помощь не рассчитывай.}
{212}{}{Чувствуешь? Это неприятное чувство пришло сюда вместе с *тобой*.}

#------NODES USED IF DUDE HAS BEEN KICKED OUT OF BAR------

#node001: Greeting node force initiated if Dude tries to approach/walk past NPC. Disable after 12 in-game hours.
{300}{}{Вот так запросто тебя туда никто не пустит. Прогуляйся и попробуй попозже, *пожалуйста*}
{301}{}{Да брось, что за бред. Пусти меня обратно!} #node002
{302}{}{Ладно. [Уйти]} #end. Force Dude back two hexes.

#node002
{310}{}{Думаешь, если орать и беситься, это поможет? А? Иди смени тон, тогда посмотрим.}
{311}{}{Ага, как скажешь. [Уйти]} #end. Force Dude back two hexes.

#node003: Greeting node force initiated if Dude tries to approach/walk past NPC. Dude has reputation title 'Flunky'. Disable after 12 in-game hours.
{320}{}{Проваливай, ты ещё наказан, шпана.}
{321}{}{Ты правда хочешь связаться с другом Джеймса?} #node004
{322}{}{Да пошла ты. [Уйти]} #end. Force Dude back two hexes.

#node004
{330}{}{*гнусавым голосом* «Ты правда хочешь связаться с другом Джеймса». Ой, не смеши. Вали отсюда к чёрту, сопля.}
{331}{}{Да пошла ты. [Уйти]} #end. Force Dude back two hexes.

----------------------------------
