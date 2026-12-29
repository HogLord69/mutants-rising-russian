#########################################################################################
# This is the dialogue file for Devin Grask, Morrow's physician in Radiocity (MORC2) 	#
# This file is written for Fallout 2 total conversion mod, Mutants Rising by skye sken	#
#########################################################################################

# SPECIFIC SCRIPTING

# Should be surrounded by a cadre of Mr Handy-robots and Advanced Sentry Bots which protect him (unless their control terminal is hacked)
# Neat doctor appearance



# NPC DESCRIPTIONS & QUEST MESSAGES

{100}{}{Вы видите бледного старика в заляпанном халате.}
{101}{}{Вы видите Дэвина Граска.} #if player has talked with Penrose about Devin Grask
{102}{}{На вид он немощен, но взгляд на его вытянутом лице очень напряжённый.}


# FLOATS

# When he sees Dude, he goes hostile
{150}{}{Ты! Морроу будет доволен, если я от тебя избавлюсь.}

# When he sees Dude, if Brute is with him, he goes hostile
{151}{}{Громила! Почему ты идёшь за этим чужаком?! Ты принадлежишь МНЕ!} #Brute attacks Grask

# When he sees Dude, goes hostile, and his robots have been hacked to turn against him
{152}{}{Ты! Слуги мои, уничтожить! Слуги? Постойте, нет! НЕТ!}

# After operation, responds to mutant Dude with these floats in sequence
{160}{}{Иди. ЖИВО!}
{161}{}{Ты меня не слышал? ИДИ.}
{162}{}{Ну и ну. Мятежный мутант... Слуги, обезвредить. Я должен его осмотреть.} #hostile

# during inspection (Ed)
{170}{}{Все системы в норме.}
{171}{}{Растите, мои мутантики. Растите!}
{172}{}{Надеюсь, этот выйдет не таким тупым, как предыдущий.}
{173}{}{Прекрасный экземпляр. Или лучше сказать, экземпутант?}
{174}{}{Какая трата... моего драгоценного времени.}
{175}{}{Ну когда же придут здесь прибраться? В таких условиях работать невозможно.}

# dude getting dipped scene (Ed)
{180}{}{Новый доброволец. Отличный экземпляр. Прекрасное пополнение для наших трудовых рядов.}
{181}{}{Подготовьте его к погружению. Чан номер 9, пожалуйста.}
{182}{}{*Вздыхает* ГОТОВИТЬ К ПОГРУЖЕНИЮ!}
{183}{}{У нас перерыв. Готовить после перерыв.} # mutant
{184}{}{МУТАНТЫ! ГОТОВИТЬ! ЖИВО!}
{185}{}{МЫ ПЕРЕРЫВ! ПОТОМ МАКАТЬ!} # mutant
{186}{}{О господи. Ладно!}
{187}{}{И с такими мутантами приходится иметь дело...} # while walking away


# DIALOGUE (only for vatted mutant Dudes; will be hostile towards all human Dudes)

#node001 --> intro
{200}{}{А, свеженькое мясо из чана. Подойди, я тебя усовершенствую. Ложись в Автодок.}
{201}{}{Э-э.} #node002
{202}{}{Не-а.} #node002

#node002
{210}{}{Ну же, скорее. Что с этим мутантом? Он глухой? Повинуйся.}
{211}{}{Ладна.} #node003
{212}{}{Гр-р-ра-а-а!!} #end: hostile

#node003 --> Advance time 3h, increase player damage resistance by 15% and HP by 50
{220}{}{[Вас быстро усыпляют и оперируют: для этого бесчеловечного учёного процедура, похоже, самая обычная. Он вживляет вам под кожу и на кожу разные боевые модули, и теперь свалить вас будет труднее.]}
{221}{}{[ДАЛЬШЕ]} #node004

#node004
{230}{}{[Когда вы приходите в себя, вас тщательно осматривают] Жизненные показатели в норме... Повреждений нет... Ты готов. Иди, выполняй свои задачи.}
{231}{}{У-у-у-э-э...} #node005

#node005
{240}{}{У него проблемы со слухом... МУТАНТ, ПОВИНУЙСЯ! ИДИ.}
{241}{}{[Тяжело потопать прочь]} #end: Devin Grask responds with floats anymore
{242}{}{[Схватить его и раздавить насмерть]} #end: kill Devin Grask with explosion animation