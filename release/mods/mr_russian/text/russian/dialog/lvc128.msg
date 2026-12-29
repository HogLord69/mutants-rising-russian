#########################################################################################
# This is the dialogue file for Deuter, the treasure trove guardian of Radfolk (LVC128)	#
# This file is written for Fallout 2 total conversion mod, Mutants Rising by skye sken	#
#########################################################################################

# SPECIFIC SCRIPTING

# Deuter falls asleep randomly every 10-30 seconds for 20-30 seconds. When he is sleeping, he floats characteristic snoring floats and his vigilance is lowered significantly, making it easier for Dude to sneak past him.


# NPC DESCRIPTIONS & QUEST MESSAGES

{100}{}{Вы видите долговязого гуля.}
{101}{}{Вы видите Дойтера.}
{102}{}{С него будто заживо содрали кожу!}


# FLOATS

# Dude uses lockpick skill on the treasure trove door AND Deuter is awake
{150}{}{Прекрати.}
{151}{}{Ты меня слышал.} #hostile

# Deuter is asleep while Dude tries to initiate conversation
{152}{}{Хр-р-р-р-р-р-р-р}
{153}{}{Хр-р-ш... ХР-Р-Р-Р...}
{154}{}{*ворчит* хр-р-р-р-р *бормочет*}

# Dude is seen pilfering the lock or picks up an item after being let into the vault
{155}{}{Вор!} #hostile

# Dialogue-ending floats
{156}{}{Ха-ха. Катись отсюда, пока я тебе нос не разбил в красную сливу.}
{157}{}{В тот день, когда Гейб назовёт гладкокожего другом, я пойду сниматься в белье для журнала «Кошачья лапка».}


# DIALOGUE 

#node001 --> introduction + return; open this node immidiately if Dude tampers with the door and Deuter sees that
{200}{}{Я Дойтер. Стерегу наше сокровище. Даже не думай туда влезть, гладкокожий, а то влезу в ТЕБЯ.}
{201}{}{Сокровище?} #node003  remove this option after it has been asked once: 
{202}{}{Можно с тобой поторговать?} #if Gabriel has allowed it or Dude has won the game, go to shop and then node002, if not go to node004
{203}{}{У меня есть всё по твоему списку.} #node008  if Dude has 4 x fruit, 1 x inflatable doll and 2 x Ghoul's Gold: remove them: 
{204}{}{Напомни, что было в твоём списке?} #node012  if Dude has 4 x fruit, 1 x inflatable doll and 2 x Ghoul's Gold: remove them: 
{205}{}{Неважно.} #end

#node002
{210}{}{Хмф.}
{211}{}{Покажи ещё раз свои сокровища.} #open shop and return to this node afterwards
{212}{}{До свидания.} #end

#node003
{220}{}{Просто куча хлама. Гладкокожему тут ничего интересного. Мы тут внизу нищие, и всё, что находим, кто-то уже выбросил.}
{221}{}{Хочется взглянуть.} #if Gabriel has allowed it or Dude has won the game, go to shop and then node002, if not go to node004
{222}{}{В таком случае не буду мешать.} #end

#node004
{230}{}{Мы с гладкокожими дел не ведём. Пока Гейб не скажет, что ты нормальный.}
{231}{}{Гейб? Габриэль, что ли? О, мы с ним старые друзья. Уверен, он не против.} #speech 45%: end: spawn float 157
{233}{}{С гладкокожими, значит? А если я тоже себя изуродую так, чтобы походить на человеческую сосиску, тогда сторгуемся?} #INT 6+: end: spawn float 156
{234}{}{Ты человек азартный? Как насчёт сыграть, чтобы убить время?} #node005  disable if Dude has lost a challenge to Deuter already: 
{235}{}{А может, ты просто меня впустишь, и никто не умрёт?} #end: spawn float 156
{236}{}{Жалко. Ну, увидимся.} #end

#node005
{240}{}{Хм-м. А во что сыграем?}
{241}{}{Давай в кости. Если выиграю я, покажешь свой товар.} #node009  allow if Dude has a pair of dice or loaded dice: 
{242}{}{Давай в покер. Если выиграю я, покажешь свой товар.} #node009  allow if Dude has a deck of cards or a deck of marked cards; 
{243}{}{Кто кого перепьёт! Если свалю тебя под стол, торгуешь со мной.} #node010  if Dude has five alcohol items: 
{244}{}{Давай на руках бороться. Проиграешь, торгуешь со мной.} #node006
{245}{}{Давай сыграем так: я буду бить тебя кулаком, пока ты не умрёшь. Весело же.} #end: spawn float 156
{246}{}{А впрочем, давай не надо.} #end

#node006
{250}{}{*фыркает* С тобой? Вряд ли. Я тебе руку переломлю, как веточку.} #if STR less than 7
{251}{}{Ещё как. Проиграешь ты так, хлюпик... [поигрывает жилистыми мышцами]} #if STR 7-8 not Bruiser
{252}{}{Хе, может, и повеселимся. Ладно, давай.} #if STR 9+ or 7+ and Bruiser trait
{253}{}{[Бороться с ним на руках]} #node007
{254}{}{Неважно.} #end

#node007 --> Fade to Black and Back
{260}{}{[В пылу эпической схватки вы случайно отрываете ему руку. Кровь хлещет во все стороны, Дойтер в ужасе визжит] а-а-А-А-А-А-АР-р-ргх....!!!} #if STR 10, Bruiser and Heavy Handed
{261}{}{Н-н-нгх... *дзынь*.. *уф* *пых*... А-ах... Чёрт... Поверить не могу, что проиграл такому гладкокожему сопляку.} #if STR 7+
{262}{}{Н-н-нгх-х... *тук*. Ха-ха, я выиграл! Лузер, лузер, дважды лузер.} #if STR less
{263}{}{Ура.} #node008  if won: 
{264}{}{[Потереть запястье] Чёрт.} #node011  if lost: 
{265}{}{Упс.} #if you ripped his arm off: end: the ghoul town goes hostile and cripple Deuter's right hand

#node008 --> Allow trading with Deuter in the future
{270}{}{[Ворчит] Ладно. Я человек слова. Хочешь, поторгуем.}
{271}{}{Отлично. Показывай, что есть.} #node002  open shop, then go to 
{272}{}{Не сейчас.} #end

#node009 --> FTBAB; do a LUCK + Gambling check
{280}{}{[После недолгой игры удача наконец улыбается вам, и Дойтер разочарованно ворчит] Тьфу...} #if win
{281}{}{[После недолгой игры удача отворачивается от вас] Да! Вот это я понимаю.} #if loss
{282}{}{Ура!} #node008  if win: 
{283}{}{Облом.} #node011  if loss: 

#node010 --> FTBAB --> remove five alcohol items from Dude's inventory --> Do and END check vs Deuter's --> heavily intoxicate Dude
{290}{}{[Вы пьёте как в последний раз и в конце концов хохочете с грязным гулем невесть над чем. После пары бутылок Дойтера клонит в сон, и он засыпает как убитый]} #won
{291}{}{[Вы пьёте как в последний раз и в конце концов хохочете с грязным гулем невесть над чем. После пары бутылок вас клонит в сон, и вы отключаетесь прямо на полу]} #lost
{292}{}{Приятных снов.} #won: end: put Deuter to sleep for a few hours
{293}{}{Хр-р-р-р.} #lost: end, advance time 3h

#node011
{300}{}{Я выиграл. Теперь моё слово. Принеси-ка мне вкусных фруктов, а? Штуки четыре. Ещё хочу секс-куклу и пару бутылочек лагера «Золото гуля». Притащишь, и, может, да, может быть, дам взглянуть на наш товар.}
{301}{}{[Готово]} #end

#node012
{310}{}{Принеси мне четыре вкусных фрукта. Ещё хочу секс-куклу и пару бутылочек лагера «Золото гуля». Притащишь, и, может, да, может быть, дам взглянуть на наш товар.}
{311}{}{[Готово]} #end