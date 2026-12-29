# LVC16_Vicky
# Originally by Exile, and Dude101 before him.
# Shortened by Skye

# NPC DESCRIPTIONS
{100}{}{Вы видите фигуристую барменшу.}
{101}{}{Вы видите Вики, барменшу бара «Звезда».}
{102}{}{Её гибкая фигура небрежно выставлена напоказ. Ух-х!}

#node001 --> Open dialogue here if no affiliation
{199}{}{Привет, я Вики. Что будете?}
{200}{}{Что закажете?} #regular
{201}{}{Что-нибудь ещё?} #after shopping
{202}{}{Выпить.} #open shop, then return to this node with response 201
{203}{}{Что это за место?} #remove once asked: node002
{204}{}{Ничего.} #end
{205}{}{Пииить!} #barter, go back here.
{206}{}{УГУмуп!} #dumb: end

#node002
{210}{}{Такое, где обслуживают всех и не задают вопросов. Понятно?}
{211}{}{Да, мэм.} #node001, respond with 201
{212}{}{Да пожалуйста.} #end

#node003 --> Open once here if Dude is a Brotherhood member, or has a -15 reputation in Vegas, or has killed Dirty Dirk, AND has not completed the Find the Mutant Spy for Duke; allow player to talk to Reynald
{220}{}{Мы о вас слышали. Вам стоит подняться наверх и поговорить с Рейнальдом.}
{221}{}{Кто такой Рейнальд?} #node004
{222}{}{Ладно, послушаю, что он скажет.} #end
{223}{}{Мне надо быть в другом месте.} #end

#node004
{230}{}{Он тут всем заправляет. И он вас ждёт.}
{231}{}{Хорошо, пойду к нему.}
{232}{}{Мне это неинтересно.} #end
