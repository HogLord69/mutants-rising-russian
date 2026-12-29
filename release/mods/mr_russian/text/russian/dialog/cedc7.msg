#########################################################################################
# This is the dialogue file for Paladin Edwards, the man who knew too much (CEDC7).	#
# This .txt is written for Fallout 2 total conversion mod, Mutants Rising by skye sken	#
#########################################################################################

### SPECIFIC SCRIPTING ###

# Edwards or his briefcase shouldn't be present in the hideout until Dude has either one of the two quests ('These Papers are all Wrong, Andy' or 'Tying up Loose Ends')
# If Dude brings Edwards to the Entrance map while he is a temporary follower, the whole Brotherhood should become hostile towards Dude & Edwards (the quest obviously fails)


### NPC DESCRIPTIONS & QUEST MESSAGES ###

{100}{}{Вы видите паладина.}
{101}{}{Вы видите паладина Эдвардса.}
{102}{}{Он нервничает, держится замкнуто и постоянно настороже.}


### FLOATS ###

# If Dude decides to kill Edwards
{150}{}{Так просто вы меня не возьмёте!}

# If Dude tries to sweet talk Edwards
{151}{}{Лживый язык тебя не спасёт, приспешник!}

# Edwards notices Dumb Dude and goes hostile (no dialogue)
{152}{}{Опять громилы Уэзерса?! К оружию!}

# If Dude brings Edwards (as a temporary companion) into the Entrance map, the gate guards should spawn this line and the whole Brotherhood becomes hostile
{153}{}{Вот предатель, которого искал Уэзерс! Взять их!}

# If Edwards somehow survives the battle at the entrance map, he should spawn this line at some point after the combat and become hostile toward Dude (and no longer be a companion ofc)
{154}{}{Вы всё погубили, позволив охране нас увидеть. Из-за вас Братство обречено... Вы за это заплатите.}

# Spatial floats
{155}{}{Нельзя попадаться на глаза охране у входа, нас застрелят на месте. Надо идти через канализацию.}
{156}{}{Осторожно, впереди приспешники Уэзерса!}
{157}{}{Спутников придётся оставить, на базу их не пустят.}

# Talk-to Floats while Edwards is a temporary companion
{160}{}{Поспешим.}
{161}{}{Нам нельзя здесь задерживаться.}
{162}{}{Это важнее нас обоих.}
{163}{}{Идите вперёд, я за вами.}
{164}{}{Если встретим сопротивление, не останавливайтесь.}

# Talk-to Floats after Coup d'Etat when Edwards has relocated to the correction center
{170}{}{Спасибо, } #insert player name + 171
{171}{}{.}
{172}{}{Братство у вас в огромном долгу.}
{173}{}{Рад снова видеть тебя, друг.}
{174}{}{Вы поистине помогли нам в самый тяжёлый час.}


# Float sequence while Weathers' cronies are walking away
{180}{}{Ого. Я знал, что Андерсон умён, но чтобы настолько всё предусмотреть...} # Edwards
{181}{}{Вы шутите? Это всё чистая выдумка! Нас чуть не изрешетили подручные Уэзерса!} # Dude
{182}{}{О... Точно... Ну, спасибо, что вытащили нас из этой передряги!} # Edwards
{183}{}{Не останавливаемся!} # Dude


### DIALOGUE ###

#node001
{200}{}{Стойте! Что вам здесь нужно?}
{201}{}{Паладин Эдвардс, я полагаю? Мне велено найти вас и получить доказательства против Уэзерса.} #if 'These Papers are all Wrong, Andy': node002
{202}{}{У вас есть доказательства против моего начальника, Уэзерса. Они мне нужны.} #if 'Tying up Loose Ends': node005
{203}{}{Я здесь, чтобы оборвать твою жизнь.} #end: float line 150: hostile
{204}{}{Ничего. Уже ухожу.} #node007

#node002
{210}{}{Наконец-то Андерсон прозрел! Но... я не уверен, что вам можно доверять. Как вы меня нашли?}
{211}{}{Дарси намекнула, где вас искать.} #if Dude has talked to Darcy about Edwards: node004
{212}{}{Нетрудно догадаться, что вы где-то недалеко от города.} #node003
{213}{}{Просто счастливое совпадение.} #node003

#node003
{220}{}{Кто вас послал?}
{221}{}{Андерсон.} #node004
{222}{}{Уэзерс.} #end: float line 150: hostile
{223}{}{Не ваше дело.} #end: float line 150: hostile

#node004
{230}{}{Видимо, придётся поверить вам на слово. Нужно как можно скорее доставить этот портфель Андерсону. От этого зависит, выживет ли всё Братство.}
{231}{}{Тогда не будем терять времени. Идите за мной.} #end: Edwards becomes temporary companion
{232}{}{Интересно. Дай-ка я вырву этот портфель из твоих холодных мёртвых пальцев.} #end: float line 150: hostile

#node005
{240}{}{Нет! Где ваше чувство долга и чести?! Разве вы не видите, что Уэзерс нас погубит?!}
{241}{}{Этим не страдаю. А теперь доказательства.} #node006
{242}{}{Не нам с вами судить Уэзерса. В следующий раз вежливо просить не буду.} #node006
{243}{}{Послушайте, я не хочу, чтобы это кончилось кровью. За что вы согласитесь отдать доказательства?} #node006
{244}{}{Именно на это я и надеюсь. Жаль, вы не увидите, как всё, что вы построили, обратится в прах.} #end: hostile

#node006
{250}{}{Вы их не получите. Только через мой труп.}
{251}{}{Подумайте: стоит ли жертвовать собой ради этой умирающей конторы? Отдайте то, что мне нужно, и уйдёте живым.} #if speech 90%+: node012
{252}{}{Всё меняется, Эдвардс. В новом порядке, который создаёт Уэзерс, для таких, как вы, места не будет, но умирать вам необязательно. Просто уйдите, и этот кошмар закончится.} #if INT 7+ OR Smooth Talker OR Negotiator: node012
{253}{}{Глупец. Отдайте доказательства, и я сохраню вам жизнь.} #if speech under 90%: end: hostile: float line 150
{254}{}{Тогда умри.} #end: hostile: float line 150

#node007
{260}{}{Боюсь, вы видели слишком много, чтобы просто уйти. Спрашиваю ещё раз: что вы здесь делаете?}
# insert here the same options as in node001 except 204

#node008
{270}{}{[Угрюмо смотрит на вас, потом вздыхает] Всё безнадёжно, да? Доказательства против Уэзерса вот в этом портфеле. Он заминирован, но я его обезврежу, если вы дадите мне уйти.}
{271}{}{Даю слово. А теперь обезвредьте портфель.} #node009
{272}{}{Тьфу. Твоя трусость мне отвратительна. Пожалуй, я всё равно от тебя избавлюсь.} #end: hostile: float line 150

#node009 --> FTBAB: Advance time 5min: Move Disarmed Edwards' briefcase to Dude's inventory
{280}{}{Готово. Теперь я ухожу. [выжидающе смотрит на вас]}
{281}{}{Идите.} #end: FTBAB; Remove Edwards critter from the game
{282}{}{Планы изменились. Теперь, когда портфель обезврежен, мне нужно сдержать одно обещание [Атаковать]} #end: hostile: float line 150; -25 Karma

#node010 --> After Rotten Apples, after Weathers is dead; do this talk only once. After Dude exits this dialogue in any way, do a FTBAB and have Edwards teleport into the corrections center, near Senior Paladin Joseph (Edwards is his ward)
{290}{}{Без вас мы бы вряд ли справились. Спасибо.}
{291}{}{Всегда пожалуйста.} #node011
{292}{}{Кажется, куда бы меня ни занесло, везде меня чуть не убивают.} #node011

#node011
{300}{}{Пожалуй, навещу Джозефа. Он будет рад узнать, что я всё-таки не предатель.}
{301}{}{[Готово]} #end

#node012
{310}{}{Ошибаетесь. Сегодня я умирать не собираюсь, а вот вы умрёте.}
{311}{}{Может, вы меня и убьёте, но Уэзерс знает об этом месте и окружил его. Вам не уйти, если не договоритесь со мной. Отдайте доказательства, и я гарантирую вам безопасный выход. Начнёте всё сначала где-нибудь в другом месте.} #if Barter 85%: node008
{312}{}{Прошу вас, не надо, Эдвардс. Я не хочу вас убивать, но убью, если не оставите мне выбора.} #end: hostile: float line 151
{313}{}{Это мы ещё посмотрим.} #end: hostile: float line 150