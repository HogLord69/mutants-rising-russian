#########################################################################################
# This is the dialogue file for the tribal slaves in Radiocity tower level 2 (MORC26) 	#
# This file is written for Fallout 2 total conversion mod, Mutants Rising by skye sken	#
#########################################################################################

# SPECIFIC SCRIPTING

# Leader opens dialogue as soon as he sees Dude
# Only the leader has spoken dialogue, others respond with floats
# Leader opens dialogue if Dude lets the slaves go free by either using repair or science on the terminal
# If Slave Leader dies during the fight with the guards, the slaves will just run to the west staircase after the fight and disappear


# NPC DESCRIPTIONS & QUEST MESSAGES


{100}{}{Вы видите вожака рабов.}
{101}{}{Он похож на воина, на лучшего из своего племени.}

{105}{}{Вы видите раба из племени.}
{106}{}{Он почти сломлен.}
{107}{}{Она почти сломлена.}

{110}{}{Вы освободили рабов.} #gain some XP and karma



# FLOATS

# Leader responds with these floats after first dialogue until Dude has killed the mutants in the next room
{150}{}{Убей тех, кто нас стережёт. Прошу.}
{151}{}{Освободи нас. Срази наших стражей.}

# Leader responds with these if he has been asked to attack the mutants with Dude but combat has not yet started
{152}{}{Мы ждём твоего знака.}
{153}{}{Мы с тобой.}

# Leader says this line if Mutant Dude opens up the force fields before saying they will help the slaves
{154}{}{Свет погас! Настал наш час!} #all tribals go hostile and attack Dude with fists

# Leader says this if the super mutant guards are killed, but the force fields are still up
{155}{}{Погаси эту стену света.}
{156}{}{Освободи нас. Молю тебя.}
{157}{}{Свет боли ещё сияет. Мы в западне.}


# Talk-to floats for all the other tribal slaves
{160}{}{Тш-ш-ш.}
{161}{}{Колдун.}
{162}{}{В западне.}
{163}{}{О-ох.}
{164}{}{У-у-ух...}
{165}{}{Нет. Нет.}
{166}{}{А-а-а-ух...}



# DIALOGUE

#node001
{200}{}{Сюда. Освободи нас.}
{201}{}{Кто вы?} #node002
{202}{}{С какой стати мне вас освобождать?} #node003
{203}{}{Как мне вас освободить?} #node004
{204}{}{Умф?} #if dumb: node004
{205}{}{[Уйти]} #end

#node002
{210}{}{Имя тайна. Племя тайна. Освободи нас. Мы не делим хлеб, пока доверие не заслужено.}
{211}{}{Освобожу, если смогу.} #node004
{212}{}{А что вы мне дадите, если освобожу?} #node003
{213}{}{Очень жаль. Я ухожу.} #end

#node003
{220}{}{Демоны жадности ослепили твоё сердце. Неужели ты не поможешь нам в наш самый тёмный час?}
{221}{}{Хорошо, попробую вам как-нибудь помочь.} #node004
{222}{}{Нет у меня жалости к таким дикарям. По мне, хоть сгниёте тут.} #end
{223}{}{Пока я не могу вам помочь.} #end

#node004
{230}{}{Срази тех, кто нас стережёт, чтобы мы ушли отсюда свободными. Тихой тенью мы покинем это место камня и смерти.}
{231}{}{[Готово]} #end: responds with floats 150-151 until the nearby mutants are dead

#node005 --> Start dialogue here if Dude has opened the cells, but the mutant guards are still alive
{240}{}{Мы благодарим тебя за свободу, но нам не уйти, пока стражи вон там не лягут мёртвыми и кровь их не будет взята. Сделаешь ли ты это для нас?}
{241}{}{Хм, посмотрю, что можно сделать.} #end
{242}{}{Я нападу на них, но, чтобы их одолеть, мне нужна ваша помощь.} #node006
{243}{}{Разбирайтесь с этим сами.} #end: tribals stay in the prison and leader responds with 150-151 until the mutants are dead
{244}{}{Убить мутанты, УМФ?} #if dumb: end

#node006
{250}{}{Да будет так. Мы ударим по нашим тюремщикам вместе с тобой. Когда скажешь.}
{251}{}{Спасибо. Начинаем.} #end: set the tribals so they participate in the fight
{252}{}{Нет, лучше вам всё-таки не вмешиваться. Драться буду я.} #end

#node007 --> Start dialogue here if Dude or Mutant Dude has slain the mutant guards nearby the cells; display line 110 in ticker and give some XP
{260}{}{Ты могучий воин. Мы скромный народ, но благодарность наша не знает границ. Мы будем помнить тебя в наших песнях.}
{261}{}{Не стоит благодарности. Как вы сюда попали?} #node008
{262}{}{Хватит болтать. Уходите, пока не пришли новые мутанты.} #node009
{263}{}{Угу.} #if dumb or mutant: node009

#node008
{270}{}{Нас схватили на северных тропах, где пасутся наши брамины. На нас напали зелёные демоны со злыми сердцами.}
{271}{}{Сочувствую.} #node009
{272}{}{Хм. Значит, вас взяли в плен.} #node009

#node009
{280}{}{Мы пойдём тенями и найдём выход отсюда. Чистой воды тебе и лёгкого смеха. Пусть твой гнев разрушит это проклятое место.}
{281}{}{Удачи.} #end: all living tribals run to the west staircase and disappear
{282}{}{Ганк ук!} #if dumb or mutant: end: all living tribals run to the west staircase and disappear

#node010 --> Start dialogue here if Dude is a mutant
{290}{}{Мы плюём на тебя. Уходи и больше не мучай нас.}
{291}{}{Кто твоя.} #node011
{292}{}{Хо-хо-хо. Хе-хе-хе.} #node012
{293}{}{Ладна.} #end

#node011
{300}{}{Имя тайна. Племя тайна. Зелёный демон может сломать нам тело, но не сердце.}
{301}{}{Хотеть на свобода?} #node012
{302}{}{Моя легко раздавить сердце. Вот... так.} #node012
{303}{}{Умпфо.} #end

#node012
{310}{}{Однажды кто-нибудь из моего рода сразит тебя и возьмёт твою кровь.}
{311}{}{Моя помогать, если хотеть.} #node013
{312}{}{[Почесать голову]} #end

#node013 --> Make it possible for Dude to lower the force fields without the tribals becoming hostile
{320}{}{[Смотрит на вас с глубоким подозрением] Освободи нас. Мы не делим хлеб, пока доверие не заслужено.}
{321}{}{[Готово]} #end

#node014 --> Start dialogue here if Mutant Dude promised to help, but mutant guards are still alive
{330}{}{Ты освобождаешь нас. Мой кулак дрожит от гнева за тех, кого забрали, но сердцем я должен тебе верить. Твои сородичи ещё здесь, и мы в западне.}
{331}{}{[ДАЛЬШЕ]} #node004