#CASEY: GROOMC16
#..................... By Jinx.
#NODES 001 - 004: NODES USED IF DUDE HAS BEEN KICKED OUT OF BAR.
#LINE_1000+: Dudette Only.

#DESCRIPTION
{100}{}{Вы видите крупного темнокожего мужчину. На табличке с именем написано «Кейси».}
{101}{}{Вы видите Кейси, вышибалу.}
{102}{}{Этот здоровяк явно вышибала. Глаза у него серьёзные, но на губах играет приветливая улыбка.}

#SCREEN MESSAGES
{103}{}{Вас вышвырнули из бара «Барракуда».} #Given if Dude is thrown out of bar.

#WARNING FLOAT IF DUDE HAS WEAPON EQUIPPED
{150}{}{Сэр, уберите оружие. Сейчас же.} #First warning. Only Dude.
{151}{}{Мэм, уберите оружие. Сейчас же.} #First warning. Only Dudette.
{152}{}{Повторять не буду. Убери. Своё. Оружие.} #Final warning.
{153}{}{Ну всё, тебя предупреждали. Проваливай, шпана.} #fade-to-black and place Dude outside of Barracuda Bar. Give screen message '103'. NPC J and Casey will force node001 or node003 for the next 12 ingame hours before Dude can freely enter again.

#FLOATS: STEAL FAIL
{160}{}{Со мной такое дерьмо не прокатит.}
{161}{}{Руки при себе держи и проваливай!} #fade-to-black and place Dude outside of Barracuda Bar. Give screen message '103'. NPC J and Casey will force node001 or node003 for the next 12 ingame hours before Dude can freely enter again.

#FLOATS: DENY INTERACTION WITH OBJECT
{170}{}{Не лезь туда, больше повторять не буду.}
{171}{}{Ну всё. И чтоб я тебя тут какое-то время не видел.} #fade-to-black and place Dude outside of Barracuda Bar. Give screen message '103'. NPC J and Casey will force node001 or node003 for the next 12 ingame hours before Dude can freely enter again.

#FLOATS: RANDOM TALK-TO FLOATS
{180}{}{Добро пожаловать в бар «Барракуда».}
{181}{}{Э-э, ну да, бар-то внутри, если что.}
{182}{}{Заходи давай, выпей, потрепись, отдохни.}
{183}{}{Вышибала, встречающий, швейцар... Называй как хочешь, мне всё удаётся неплохо.}
{184}{}{Веди себя в «Барракуде» прилично, и будем лучшими друзьями, идёт?}
{185}{}{Не так уж и плохо стоять тут весь день. По крайней мере, когда есть тень.}
{186}{}{Не бойся, за вход не берём. Заходи.}
{187}{}{Поболтай с мистером Монзолом, если застанешь его там. Его всегда забавно послушать.} #Disable if NPC Far-Fetch-Fred is dead.
{188}{}{И не вздумай приставать к нашей милой официанточке, ясно?} #Male Dude only. Disable if NPC Lucy is dead OR Quest: Lucy, You're Not Home? is active.
{189}{}{Люси девчонка славная, но здравого смысла в ней ни на грош.} #Disable if NPC Lucy is dead OR Quest: Lucy, You're Not Home? is active.
{190}{}{Нет больше Люси... Будь прокляты ублюдки, что её у нас отняли.} #Only used if NPC Lucy is dead.
{191}{}{Всегда рады вам, сэр.} #Reputation Title: Proletarian Vanguard. Dude only.
{192}{}{Всегда рады вам, мэм.} #Reputation Title: Proletarian Vanguard. Dudette only.
{193}{}{Мейсон, конечно, малость перегибает... Ну, теперь-то хоть всё позади.} #Reputation Title: Proletarian Vanguard
{194}{}{*принюхивается* Чёрт, на улицах до сих пор кровью воняет.} #Reputation Title: Proletarian Vanguard
{195}{}{Добро пожаловать в «Барракуду», помощник шерифа.} #Reputation Title: Honorary Deputy
{196}{}{Передай капитану Баску, пусть как-нибудь зайдёт пива выпить. Надо ж и с простым народом общаться.} #Reputation Title: Honorary Deputy
{197}{}{Только не позволяй себе лишнего, правила для всех одни.} #Reputation Title: Honorary Deputy
{198}{}{Ты славно помогаешь этому городу. Чертовски славно.} #Reputation Title: Honorary Deputy
{199}{}{Один неверный шаг, и пожалеешь.} #Reputation Title: Flunky. Disable all other talk-to floats.
{200}{}{Я тебе не приятель, шпана.} #Reputation Title: Flunky. Disable all other talk-to floats.
{201}{}{Выпить надо? Ну так заходи и не трать моё время, чёрт побери.} #Reputation Title: Flunky. Disable all other talk-to floats.
{202}{}{Ну, крышки есть крышки, даже если они в дерьме *сплёвывает*} #Reputation Title: Flunky. Disable all other talk-to floats.

#FLOATS: FRENZY PISSED RANDOM TALK-TO FLOATS
{210}{}{Не знаю, что ты там творишь, но тёплого приёма здесь не жди.}
{211}{}{Дело внутри есть? Веди себя прилично, и я *постараюсь* тебя не заметить.}
{212}{}{Извини, но если ты на ножах с Фрэнзи, то всё... Тебе крышка.}

#------NODES USED IF DUDE HAS BEEN KICKED OUT OF BAR------

#node001: Greeting node force initiated if Dude tries to approach/walk past NPC. Disable after 12 in-game hours.
{300}{}{Сэр, сейчас вам туда нельзя. Прогуляйтесь, подумайте, в чём были неправы, и попробуйте попозже, ладно?}
{1000}{}{Мэм, сейчас вам туда нельзя. Прогуляйтесь, подумайте, в чём были неправы, и попробуйте попозже, ладно?}
{301}{}{Да брось, что за бред. Пусти меня обратно.} #node002
{302}{}{Ладно. [Уйти]} #end. Force Dude back two hexes.

#node002
{310}{}{А ну-ка сбавь тон, ясно? Чем скорее уйдёшь и проспишься, тем скорее мы снова станем друзьями.}
{311}{}{Ага, как скажешь. [Уйти]} #end. Force Dude back two hexes.

#node003: Greeting node force initiated if Dude tries to approach/walk past NPC. Dude has reputation title 'Flunky'. Disable after 12 in-game hours.
{320}{}{Проваливай, кусок дерьма. Я пока не в настроении тебя пускать.}
{321}{}{Ты правда хочешь связаться с другом Джеймса?} #node004
{322}{}{Да пошёл ты. [Уйти]} #end. Force Dude back two hexes.

#node004
{330}{}{Ха! Не боюсь я такого дерьма, как ты. Пугай кого-нибудь другого.}
{331}{}{Да пошёл ты. [Уйти]} #end. Force Dude back two hexes.

----------------------------------