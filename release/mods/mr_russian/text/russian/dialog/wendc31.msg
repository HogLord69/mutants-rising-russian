#########################################################################################
# This is the dialogue file for Stinger guard at the gate and other members (WENDC31).	#
# This .txt is written for Fallout 2 total conversion mod, Mutants Rising by skye sken. #
#########################################################################################

# NPC DESCRIPTIONS AND QUEST MESSAGES

#This is for the fellow at the gate and the few stinger guards.
{100}{}{Вы видите вооружённого охранника.}
{101}{}{Вы видите часового Стингеров.}
{102}{}{Похоже, он подозревает всех и вся.}

#This is for a general male stinger
{103}{}{Вы видите решительного человека.}
{104}{}{Вы видите одного из Стингеров.}
{105}{}{Он выглядит очень занятым.}

#This is for a general female stinger
{106}{}{Вы видите решительного человека.}
{107}{}{Вы видите одного из Стингеров.}
{108}{}{Она выглядит очень занятой.}


# FLOATS

#Talk to: general stinger members
{150}{}{Не мешайте.}
{151}{}{У меня важное задание.}
{152}{}{Зачем вы здесь?}
{153}{}{Вы уже говорили со Скоттом?}
{154}{}{Ответ: «Нет».}
{155}{}{С чужаками дела ведёт Гэри.}
{156}{}{Будьте осторожны.}
{157}{}{Вам не ко мне.}
{158}{}{У меня нет времени.}
{159}{}{Не сейчас.}

#Talk to: general stinger guard
{160}{}{Занимайтесь своим делом.}
{161}{}{Нам нечего обсуждать.}
{162}{}{Вы свободны, можете идти.}
{163}{}{Я за вами слежу.}
{164}{}{Не делайте того, о чём пожалеете.}
{165}{}{Мы умеем за себя постоять.}
{166}{}{Думайте, прежде чем действовать.}
{167}{}{Заканчивайте свои дела и уходите.}
{168}{}{Доверие для нас непозволительная роскошь.}
{169}{}{За вами наблюдают.}

#Talk to: any stinger after Dude has completed Murdoch's quest
{170}{}{Спасибо за помощь.}
{171}{}{Скотт говорит, вам можно верить.}
{172}{}{Примите нашу благодарность.}
{173}{}{*кивает*}
{174}{}{У меня насчёт вас и сомнений не было.}
{175}{}{В городе смотрите в оба.}
{176}{}{Вам здесь рады.}
{177}{}{Рад вас видеть.}
{178}{}{Привет.}
{179}{}{Мёрдок говорит, вы молодец.}

#Pick pocket failed
{180}{}{Что это вы задумали? Прекратите.}
{181}{}{Карманник!}

#Dude is wearing Norman clothes or is Norman
{182}{}{Проваливайте, мы с такими, как вы, дел не имеем!}


# GENERAL TALK WITH THE GUARD AT THE GATE

#On daytime hours 0700-2059
#node000
{200}{}{В чём дело?}
{201}{}{Что это за место?} #exhaust: node001
{202}{}{Можно войти?} #node002
{203}{}{Я здесь по поручению Вэл. Можно войти?} #exhaust: node002
{204}{}{У меня письмо для Скотта.}#node002, dude has candice's letter
{205}{}{Печальный повод: ваша смерть.} #stingers go hostile
{206}{}{Мне надо выйти.} #end: transport player outside the fence
{207}{}{Вообще-то ни в чём. Извините.} #end

#node001
{210}{}{Если вы до сих пор не знаете, значит, вам и не положено. Прошу отойти от ворот.}
{211}{}{[Конец]} #end

#node002
{220}{}{Не думаю. Уходите.} #if Dude hasn't got Val's module or is reputed as normal or lower in Wendover.
{221}{}{[Он недолго переговаривается по рации] Хорошо. Я отведу вас к Скотту.} #if Dude has the module or has a good reputation in Wendover, or if Dude has visited the Stingers before.
{222}{}{[Он недолго переговаривается по рации] Хорошо. Я отведу вас к Скотту, но ваши друзья должны остаться здесь.}#dude has companions
{223}{}{[Он недолго переговаривается по рации] Хорошо. Я отведу вас к Скотту, но собака должна остаться здесь.}#dude only has the dog companion
{224}{}{[Он недолго переговаривается по рации] Хорошо. Я отведу вас к Скотту, но ваши друзья должны остаться здесь. Собака тоже.}#dude has companions + dog
{225}{}{Мне особо приказали вас *не* пускать. Уходите, пока ещё можете.} #if Scott's respect for Dude is 0.
{226}{}{Да, пожалуйста.} #if allowed: end, then transport Dude near Scott and initiate conversation with him.
{227}{}{*вздох* Хорошо, они подождут здесь.}#take to scott, make all party members wait
{2271}{}{*вздох* Хорошо, собака подождёт здесь.}#take to scott, make all party members wait
{228}{}{Я, пожалуй, передумаю. Лучше не надо.} #if allowed: end
{229}{}{[Конец]} #if doesn't get permission: end


#On night-time hours 2100-0659
#node003
{230}{}{Ночью вход закрыт для всех.}
{231}{}{Но меня пригласил Скотт.} #if invited: node004
{232}{}{Понятно. Тогда до свидания.} #end

#node004
{240}{}{[Он недолго переговаривается по рации] Да, он вас ждёт. Я вас провожу.}
{241}{}{Спасибо.} #if allowed: end, then transport Dude near Scott and initiate conversation with him.


# GENERAL TALK WITH THE GUARD AT THE GATE FOR DUMB DUDES

#On daytime hours 0700-2059
#node005
{250}{}{В чём дело?}
{251}{}{Што за место?} #exhaust: node006
{252}{}{Моя хотеть туда.} #node007
{253}{}{У моя валшебный самородок, Вэл дать.} #node007
{254}{}{Не-не, жуб-жуббер! Моя идти! Хи-хи!} #end
{255}{}{Моя надо идти.} #end: transport player outside the fence

#node006
{260}{}{Не думаю, что вам нужно это знать. До свидания.}
{261}{}{Э, пока. Стой.} #end

#node007
{270}{}{Не думаю. Уходите.} #if Dude hasn't got Val's module or is reputed as normal or lower in Wendover.
{271}{}{[Он недолго переговаривается по рации] Хорошо. Я отведу вас к Скотту.} #if Dude has the module or has a good reputation in Wendover, or has visited the Stingers before.
{272}{}{Ура!} #if allowed: end, then transport Dude near Scott and initiate conversation with him.
{273}{}{Стой! Моя не хотеть!} #if allowed: end
{274}{}{Но моя оч-чень, оч-чень, оч-чень хотеть!} #if doesn't get permission: end

#At night
#node008
{280}{}{Ночью вход закрыт для всех.}
{281}{}{Но моя хотеть баиньки...} #end


# FORCE THIS TALK IF ANY STINGER GUARD NOTICES DUDE SNEAKING INSIDE THEIR BASE AT NIGHT

#node009
{290}{}{Вам пора уходить.}
{291}{}{Хорошо.} #end, transport player outside the fence
{292}{}{А нельзя остаться на ночь?} #node010
{293}{}{А вы меня заставьте.} #end, stingers go hostile
{294}{}{Но моя хотеть спать!} #if dumb: end, transport player outside the fence

#node010
{300}{}{Нет.}
{301}{}{Ладно.} #end, transport player outside the fence
{302}{}{Досадно. Тогда придётся вместо этого забрать вашу голову.} #end, stingers go hostile
