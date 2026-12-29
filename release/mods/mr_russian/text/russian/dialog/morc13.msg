#########################################################################################
# This is the dialogue file for mutant quartermaster in Radiocity base (MORC13) 	#
# This file is written for Fallout 2 total conversion mod, Mutants Rising by skye sken	#
#########################################################################################

# SPECIFIC SCRIPTING

# Only opens dialogue if Dude is a super mutant


# NPC DESCRIPTIONS & QUEST MESSAGES

{100}{}{Вы видите супермутанта-интенданта.}
{101}{}{Его оружие и снаряжение блестят, будто их недавно бережно начистили.}


# FLOATS

# Responds with floats only after first mutant dialogue
{150}{}{Ты готов.}
{151}{}{Будь молодец.}
{152}{}{Свободен.}
{153}{}{Иди.}
{154}{}{Иди служить.}


# DIALOGUE

#node001 --> Introduction; only happens once and only if Dude has been vatted into a super mutant; responds with floats after this exchange
{200}{}{Новый? Пушка надо?}
{201}{}{Надо.} #node002
{202}{}{Моя и так хорошо.} #end

#node002
{210}{}{Бери только одна. Одна хватит. Патроны тоже бери.}
{211}{}{Силовой кулак.} #node003
{212}{}{Плазменный граната.} #node004
{213}{}{Плазменный винтовка.} #node005
{214}{}{Ракетница.} #node006
{215}{}{Миниган «Мститель».} #node007
{216}{}{Улучшенный огнемёт.} #node008
{217}{}{Ничё.} #end

#node003 --> Give Dude a Power Fist and 40 small energy cells 
{220}{}{Хороший удар. Делать много больно. Весело. [Вручает вам силовой кулак и несколько малых энергобатарей]}
{221}{}{[Готово]} #end

#node004 --> Give Dude 5 Plasma Grenades
{230}{}{Эта делать БОЛЬШОЙ бум. Плавить сталь, стена, мясо. Осторожно, друг. [Вручает вам пыльную связку плазменных гранат]}
{231}{}{[Готово]} #end

#node005 --> Give Dude a Plasma Rifle and 30 microfusion cells
{240}{}{«Острый Бо-бо», а? Всё плавить, но надо близко. На. [Вручает вам плазменную винтовку «Винчестер П94» и микроядерные батареи к ней]}
{241}{}{[Готово]} #end

#node006 --> Give Dude a Rocket Launcher and 3 Rocket APs and 3 Explosive Rockets
{250}{}{Ракета делать много БУМ! Ха-ха-ха. Хороший выбор. [Вручает вам ракетницу и ящик с шестью ракетами]}
{251}{}{[Готово]} #end

#node007 --> Give Dude an Avenger Minigun and 100x 5mm JHP
{260}{}{С эта нести много боль. Но жрать ленту ух как. Полегче. [Вручает вам миниган CZ57 «Мститель» и несколько коробок экспансивных патронов калибра 5 мм]}
{261}{}{[Готово]} #end

#node008 --> Give Dude an Improved Flamer and 10 x Flamer fuel mk.I 
{270}{}{Гори, гори ясно! Хорошо косить слабых. Хороший разгром. [Вручает вам улучшенный огнемёт и несколько канистр топлива]}
{271}{}{[Готово]} #end