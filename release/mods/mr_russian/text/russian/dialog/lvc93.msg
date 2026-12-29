#This text file is for LVC93, Gary's Ghoul Thug
#This text file was written by Angry (Steve Lowther) for Mutants Rising, by Nuclear Winter Studios
#floats only


#hostile with Dude if during midnight attacks
#Appearance: General ghoul, Harold ghoul


#DESCRIPTION
{100}{}{Вы видите хорошо вооружённого гуля.}
{101}{}{Вы видите гуля-бандита.}
{102}{}{Этот гуль вечно хмурится.}


#COMBAT FLOATS
{150}{}{Истекай кровью!}
{151}{}{В голову надо стрелять, да?} #IF hit in head
{152}{}{Смерть всем гладкокожим!}
{153}{}{Ну как, нравится получать пулю в голову?} #IF hits Dude in head
{154}{}{Сдохни, гладкокожий!}
{155}{}{Изобью тебя, как свою собаку!}
{156}{}{Беги, коли охота, я и в спину выстрелю.}
{157}{}{Годами этого ждал.}
{158}{}{Кто-то сейчас умрёт, и это буду не я.}
{159}{}{Война меня не убила, Пустошь меня не убила, а уж ты и подавно не убьёшь.} #IF hit
{160}{}{Кажется, я ошибся: ты можешь меня убить.} #IF near death

#NON COMBAT FLOATS
{165}{}{Отвали, гладкокожий.} #interact once
{166}{}{Сказано тебе: отвали.} #interact twice
{167}{}{Уходи.} #interact third: #all following
{168}{}{Отвали, если жизнь дорога.}
{169}{}{Ну ты и заноза в заднице.}
{170}{}{Пошёл вон отсюда.}
{171}{}{Ты меня бесишь.}
{172}{}{Дерьмокожий.}

#SPECIAL FLOATS
{200}{}{Вот он! Держи его!} #used when initiating combat from ghoul town alert (map var 2), male only
{201}{}{Вот она! Держи её!} #used when initiating combat from ghoul town alert (map var 2), female only


