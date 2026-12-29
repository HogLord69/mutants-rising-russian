#Isaac, Taylor and Zac, the dumb cannibalistic Supermutants
#Red Sands, level 1
#By Ardent

{100}{}{Вы видите супермутанта.}
{101}{}{Вы видите Айзека.}
{102}{}{Похоже, чудовище обезумело от голода. Но его бугрящиеся мышцы, кажется, сильны как никогда.}

# dude entering the floor
{150}{}{Ой-ой, лучше держаться подальше.}

# display_msg
{160}{}{Вы слышите, как тикает бомба.}

#These are floats for the scripted cutscene. Actors who utter a given float are assigned above each line/series of lines.
#Leave a couple of seconds between each float.
#ISAAC - stands in front of Orrell's doors.
{200}{}{ОТКРЫВАЙ!}#play punch animation
{201}{}{ОТКРЫВАЙ! ДВЕРЬ!}#play punch animation
{202}{}{ЖИВО! ОТКРЫВАЙ ЖИВО!}#play punch animation, then longer pause
#TAYLOR - stands next to Isaac
{203}{}{Может, людишки боятся?}
#ISAAC
{204}{}{А?}
#TAYLOR
{205}{}{Дай я попробуй.}
#ISAAC
{206}{}{Нхур-р-рх!}
#TAYLOR
{207}{}{Пусти!}
#ISAAC
{208}{}{Хр-рм-пф!}#steps away from the door. Taylor moves in to the door.
#TAYLOR
{209}{}{Мы не обижай человек... если пусти!}
{210}{}{Открывай живо! Друг. Мы друг.}
{211}{}{Почему человек не открывай дверь? Для друг?}
{212}{}{ОТКРЫВАЙ ДВЕРЬ, ЖАЛКИЙ ЛЮДИШКИ!}#play punch animation
#ISAAC
{213}{}{Это глупо! Почему не ешь собачий корм, как другой парни?!}
#TAYLOR
{214}{}{Они не делись, потому что ты слишком тупой!}
#ISAAC
{215}{}{А ты умный?!}
#TAYLOR
{216}{}{Да. Я умный, но те парни *думай*, что я тупой, как ты.}
{217}{}{Потому что мы братья!}
#ZAC
{218}{}{*скулит*}
#TAYLOR
{219}{}{Я знай, ты Голландный! Знай!}
#ISAAC
{220}{}{Чего мы делай?}
#TAYLOR
{221}{}{Мы бум-бум дверь! ЗАК!}
#ZAC
{222}{}{?}
#TAYLOR (stepping away from the door)
{223}{}{Бум дверь, Зак!}
#ZAC (moves in to the door)
{224}{}{БУМ!}
#ZAC -> when standing next to the door, play punch animation. Set a timer to 10 seconds and make Zac step back from the door.
#After 10 seconds, there is an explosion and the doors vanish. Lt. Orrell is immediatelly killed. The Vermillion League soldiers attack the mutants.

#Float when Isaac sees Dude (no human companions)
{250}{}{Что?! ЧЕЛОВЕК!}#hostile
#Float when Isaac sees Dude (at least one human companion is present)
{251}{}{Что?! ЛЮДИШКИ!!}

#TAYLOR
{500}{}{Вы видите супермутанта.}
{501}{}{Вы видите Тейлора.}
{502}{}{Вы видите бледноватого супермутанта с тупым выражением лица.}

#Float when Taylor sees Dude (no human companions)
{505}{}{Гляди! ЕДА!}#hostile
#Float when Taylor sees Dude (at least one human companion is present)
{506}{}{Уа-а-аргх! Ешь людишек!}

#ZAC
{1000}{}{Вы видите супермутанта.}
{1001}{}{Вы видите Зака.}
{1002}{}{Этот супермутант заметно мельче двух своих товарищей. И с виду ещё глупее их. Вероятно, это вершина супермутантской тупости.}

#Float when Zac sees Dude (no human companions)
{1005}{}{М-м-мну-у-ух!}#hostile
#Float when Zac sees Dude (at least one human companion is present)
{1006}{}{Арм-м-ар-р-рм-хнг-г-г!}
