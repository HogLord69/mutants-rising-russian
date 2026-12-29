#########################################################################################
# This is the dialogue file for the Mysterious Merchant in Cedar City entrance (CEDC74)	#
# This file is written for Fallout 2 total conversion mod, Mutants Rising by skye sken	#
#########################################################################################

# SPECIFIC SCRIPTING

# This critter should be located near the caravans on the entrace map town square
# Appearance is male in leather jacket, and is wearing a power fist.
# Is accompanied by three armed guards in red combat armor.
# Attacking him makes all of Brotherhood hostile.
# Sells specialized tech, books, meds, drugs, tools, and sometimes very rare weapons & armor (like Tesla Armor) for very high prices.
# He should only be present every other week.


# NPC DESCRIPTIONS & QUEST MESSAGES

{100}{}{Вы видите торговца нездешнего вида.}
{101}{}{Вы видите торговца Мирмидона.}
{102}{}{Он красив и обаятелен, на губах играет лёгкая улыбка.}

{105}{}{Вы продали Мирмидону чертежи винтокрыла.}


# FLOATS

# pickpicket failure
{150}{}{Внимание!} #hostile



# DIALOGUE

#node001
{200}{}{Добрый день. Не желаете поторговать?}
{201}{}{Конечно. Что у вас есть?} #open shop, then go to node003
{202}{}{У меня, э-э... У меня для вас те самые чертежи.} #if Dude has the vertibird blueprints and the quest to return them: 
{203}{}{Кто вы?} #node002 -> Disable this option after it has been asked once
{204}{}{Э-э, прошу прощения.} #end
{205}{}{Угу!} #if dumb: trade, then go to node003
{206}{}{А э.} #if dumb: end

#node002
{210}{}{Меня зовут Мирмидон. Я вожу караваны.}
{211}{}{Откуда вы родом?} #node004
{212}{}{А почему ваши охранники в красной броне?} # node007 ?
{213}{}{Можно посмотреть ваши товары?} #open shop, then go to node003

#node003
{220}{}{С вами приятно иметь дело.}
{221}{}{Покажите ещё раз, что у вас есть.} #open shop, then return to this node again
{222}{}{Исчо.} #if dumb: open shop, then return to this node again
{223}{}{[Уйти]} #end

#node004
{230}{}{Мой дом в Солт-Лейк-Сити.}
{231}{}{Где это?} #node005
{232}{}{Что вы можете о нём рассказать?} #node007
{233}{}{Интересно. Давайте торговать.} #open shop, then go to node003
{234}{}{Приятно поболтали, но мне пора бежать.} #end

#node005
{240}{}{Далеко на севере, за горными хребтами. Простите, но мой народ не слишком гостеприимен к посторонним. Собственно, на нашу территорию никого не пускают.}
{241}{}{А что у вас за народ?} #node007
{242}{}{Почему?} #node006
{243}{}{Что ж, и на том спасибо. Не придётся зря ноги топтать. До свидания.} #node008 --> If Dude is clad in Power Armor end dialogue instead

#node006
{250}{}{Просто так уж у нас заведено. Ещё раз прошу прощения. Но торговать мы всегда рады.}
{251}{}{Кто такие «вы»?} #node007
{252}{}{Торговать? Звучит неплохо.} #open shop, then go to node003
{253}{}{Загадочно. Что ж, не буду вас задерживать.} #node008 --> If Dude is clad in Power Armor end dialogue instead

#node007
{260}{}{Скажем так: я представляю купцов своего города, и на этом остановимся. Мне, вообще-то, не разрешено говорить больше.}
{261}{}{Ничего страшного. Поторгуем?} #open shop, then go to node003
{262}{}{Жаль. Тогда до встречи.} #node008 --> If Dude is clad in Power Armor end dialogue instead

#node008
{270}{}{Послушайте. Вы, похоже, не из этих мест. Вы связаны с Братством?}
{271}{}{Да. Мы с Братством друзья. А что?} #node009
{272}{}{Нет, я тут совсем недавно. А что?} #node010

#node009
{280}{}{Да просто так. Обычная болтовня, понимаете? Ну, до встречи.}
{281}{}{[ГОТОВО]} #end

#node010
{290}{}{Вы бывали внутри города?}
{291}{}{Ещё нет, но собираюсь.} #node011
{292}{}{Нет, не довелось.} #node011
{293}{}{Э-э, конечно.} #node011

#node011
{300}{}{Но вы ведь видели, как тут летают эти штуковины, винтокрылы? Великолепные машины.}
{301}{}{Это точно. К чему вы клоните?} #node012
{302}{}{Впервые о них слышу. А почему вы спрашиваете?} #node009

#node012
{310}{}{Видите ли, дома у меня есть друг, который страстно увлечён механикой, авиацией, аэродинамикой и прочим. Я ни на что не намекаю, но был бы очень благодарен, если бы кто-нибудь случайно обронил копию чертежей такого винтокрыла.}
{311}{}{Вот этих чертежей? Конечно, я их продам.} #if Dude has the blueprints somehow already: node015
{312}{}{Насколько благодарны?} #node013
{313}{}{Буду поглядывать, вдруг они мне попадутся.} #node014
{314}{}{У меня сейчас было жутко странное дежавю. Простите, это очень отвлекает. До свидания.} #end

#node013
{320}{}{О, скажем, на $2000. Торг неуместен.}
{321}{}{Они как раз при мне. Забирайте, конечно.} #if Dude has the blueprints somehow already: node015
{322}{}{Посмотрим, удастся ли мне их раздобыть.} #node014
{323}{}{Я подумаю.} #node014

#node014 --> Allow player to return the vertibird plans
{330}{}{Спасибо. И помните: это была просто дружеская болтовня, никто ничего не предлагал и ни о чём не договаривался. С друзьями принято делиться, а болтун находка для шпиона.}
{331}{}{Разумеется.} #end

#node015 --> Remove Vertibird blueprints from player inventory and add $2000 instead, add also 1500 XP and play line 105 in ticker box
{340}{}{О, я вижу, вы обронили эти чертежи. Кажется, и я обронил вот этот мешочек с крышками. [проворно вручает вам $2000]}
{341}{}{Спасибо!} #end