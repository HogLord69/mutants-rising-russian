#Dialogue for NCR15 looters by Ardent. More info here: http://forum.mutantsrising.com/viewtopic.php?f=28&t=317&start=20
#Note that the same script/dialogue is meant for all three looters, but only one of them will bring up the dialogue screen. The rest is just floating messages.

#descriptions
{100}{}{Вы видите людей, поспешно набивающих товаром холщовые мешки.}#this is only used in look_at_p_proc until the dialogue is initiated.
{101}{}{Вы видите мародёра.}#this appears after dude has talked to the looter and they have made a deal, or are fighting.
{102}{}{Вы видите торговца.}#this appears after dude has talked to the looter and is convinced they are but merchants.
{103}{}{Вы видите типичного любителя поживиться в пустоши.}#this line goes to description_p_proc

#random floats by the non-dialogue looters, triggered in talk_p_proc.
{150}{}{Чё уставился?}
{151}{}{Вали отсюда на хрен.}
{152}{}{Мы ничё такого не делаем!}
{153}{}{Э-э... а чё ты делаешь в нашей лавке?}
{154}{}{Мы собираем вещи, чтобы сбежать от мутантов.}
{155}{}{Э-э, это наши вещи.}
{156}{}{А тебе больше некуда податься?}
{157}{}{Эй, закрыто! Вали отсюда!}
{158}{}{Кыш! Иди отсюда!}
{159}{}{Не видишь, я занят?}

#floats cast by the talking looter, after the dialogue has been finished
{160}{}{У нас ведь уговор? Так что оставь нас в покое!}
{161}{}{Свою долю ты получаешь, вот и вали отсюда!}
{162}{}{Ты нас не видишь.}
{163}{}{Хватит уже разговоров.}
{164}{}{Ступай, ступай!}

#dialogue

#node1
#starting node, dialogue starts automatically when Dude is in a few hexes' range from the prospector, or when dude clicks to talk on the "talking" looter.
{200}{}{Ого, приятель! Вали-ка отсюда, если жизнь дорога! На нас напали, и мы сворачиваем лавку. Никто не знает, когда мутанты вернутся!}
{201}{}{На мой город тоже напали. Сочувствую вам. Помочь?}#to node2
{202}{}{Моя мочь помогать!}#dumb option, to node2
{203}{}{Э-э, ладно. Я пойду.}#this ends dialogue. The looters leave quickly leaving no loot behind.
{204}{}{Ладна, моя идти.}#dumb option for the above
{205}{}{Правда? А по мне, это сильно смахивает на мародёрство.}#PE >=5 or INT>=5 -> leads to node 3
{206}{}{Моя видеть мутанты дома. Там быть ещё плохие люди. Вы, люди, не воровать?}#PE>=5, like 205

#node2
{210}{}{Слушай, придурок, просто... э-э... То есть мы тут почти закончили. Да. Спасибо, что спрашиваешь. Э-э... Просто ступай, ладно?}
{211}{}{Ладно. Удачи вам, ребята!}#end dialogue, looters leave quickly.
{212}{}{Моя идти. Пока-пока!}#likewise, but dumb option
{213}{}{А вы точно не грабите эту лавку?} #PE >=5 or INT>=5 -> leads to node 3
{214}{}{Почему нервный человек говорить моя уйти? Нервный человек не воровать?}#PE>=5 -> to node3, dumb option

#node3
{220}{}{Мародёрство? С-с-с чего ты взял? Э-э... конечно нет, это, э-э... наша лавка, да. Просто сворачиваемся...}#reply to an intelligent dude (INT>=4)
{221}{}{Воровать? Ха-ха-ха! Вот шутка! Нет, э-э, мы сворачиваем лавку из-за мутантов. Так что иди себе, ладно? Просто проваливай отсюда к чёрту!}#reply to dumb dudes
{222}{}{Слушайте, ребята, я легко могу сдать вас полиции, и вас повесят, как тех бедолаг у входа. А могу и забыть, что я тут вижу, если вы согласны поделиться.}#Speech skill >= 75, leads to node4
{223}{}{Забудьте о мутантах, вам придётся расстаться с товаром, чтобы уйти от меня!}#Strength >= 7, leads to node5
{224}{}{Моя не нравиться, как человек говорить. Моя думать, человек воровать! Моя бить плохой человек в лицо, если он не оставить вещи!} #Strength >= 7, leads to node5, dumb option.
{225}{}{Думаете, меня так легко одурачить?! Я не дам вам это украсть!}#enter combat
{226}{}{Человек злой! Моя не нравиться! Моя думать, люди воровать! Моя вас теперь остановить!}#combat, dumb option
{227}{}{Пожалуй, пока придётся вам поверить. Кажется, мне пора.}#end of dialogue, looters disappear.
{228}{}{Не надо злиться! Моя теперь идти.}#end dialogue, dumb option, looters disappear.

#node4
#this is a charisma roll with a -15 modifier. A success leads to node6. A failure leads to node7.

#node5
#this is a strength roll with a base -2 modifier. The modifier can be offset by having companions. Every companion adds 1 to the modifier (so having 3 companions gives you a modifier of +1). Success leads to node8, failure to node9.

#node6
{230}{}{[Мужчина нервно облизывает потрескавшиеся губы] Ладно, оставим тебе четверть того, что тут нашли. А тебя здесь не было, верно? Идёт?}
{231}{}{Вы меня недооцениваете. Вы не хуже меня знаете, что без моей доброй воли вам конец. А моя добрая воля стоит половины добычи.}#Barter >= 50, leads to node10
{232}{}{Идёт. А теперь валите отсюда к чёрту.}#leads to node13

#node7
{240}{}{Полиции в этом городе больше нет, кретин. Они, чёрт возьми, мертвы или где-то прячутся. И хуже для тебя то, что мы не любим, когда нам угрожают...}
{241}{}{[драться]}#attack

#node8
{250}{}{Ого! Приятель! Спокойно! Возьми четверть добычи и оставь нас в покое, а? Хе-хе-хе, на всех хватит! Хе-хе.}
{251}{}{Не вижу, что тут смешного. Вы нарушаете закон, и ваше наказание только что явилось.}#fight
{252}{}{Плохой человек не смешной. И моя наказывать плохие люди за воровать!}#fight
{253}{}{Звучит разумно. Но половина добычи была бы разумнее.}#barter >= 50, leads to node10
{254}{}{Моя хотеть больше. Пополам.}#barter >= 50, leads to node10
{255}{}{Вот теперь ты начинаешь говорить дело. Ладно, оставьте мою долю и убирайтесь, пока я не передумаю.}#go to node13
{256}{}{Теперь моя нравиться, что человек говорить.}#go to node13

#node9
{260}{}{Не пугай нас, идиот! Нас трое, а ты тут без компании.}#no companions
{261}{}{Не пугайте нас, идиоты! Нас троих за глаза хватит, чтобы разделаться со всей вашей компанией!}#at least one companion
{262}{}{Тогда поехали!}#fight

#node10
#This is a barter roll with a 0 modifier. Success leads to node11, failure to node12.

#node11
{270}{}{Ни стыда ни совести! Ладно, кровосос! Вот твоя доля! А теперь отойди и держи свою часть уговора, а не то...}
{271}{}{Конечно, болтайте дальше, неудачники.}#end dialogue, looters leave the shop running.
{272}{}{Мне просто нужна честная доля за мои хлопоты. А теперь идите, вы свободны.}#likewise
{273}{}{Моя спасибо! Пока-пока!}#dumb option, end dialogue

#node12
{280}{}{Ты жалок. Либо 25 процентов, либо пуля в череп. Выбирай, чего угостить.}
{281}{}{Ладно, пусть будет 25%. Я человек разумный.}#only male dudes, to node14
{282}{}{Ладно, пусть будет 25%. Я девушка разумная.}#only females, to node14
{283}{}{Моя лучше 25 процентов.}#node14
{284}{}{Забудьте. Я всё заберу с ваших трупов!}#fight
{285}{}{Моя говорить пополам, но моя может взять всё!}#fight

#node13
{290}{}{Ну вот, твоя доля. А теперь отойди и помалкивай обо всём этом.}
{291}{}{Конечно, не волнуйтесь.}#end dialogue
{292}{}{Моя никому ничего не говорить!} #end dialogue, dumb option

#node14
{300}{}{Так-то лучше. Вот твоя доля. А теперь отойди и помалкивай обо всём этом.}
{301}{}{Конечно, не волнуйтесь.}#end dialogue
{302}{}{Моя никому ничего не говорить!} #end dialogue, dumb option

#Notes on scripting:
#When dude makes a deal with the looters, or if he/she lets them run free, they start running towards the edge of the map. They then disappear.
#The talking looter is carrying a bag item labelled 'loot'. The item should have a script on itself -
#if dude uses it, the bag disappears, and loot is added to dude's inventory
#(you decide on the loot, but I think it should be some cash, a few rounds of ammo, maybe a stimpak, a rope and some flares)
#Alternatively, dude can carry the loot item to the sheriff, or whoever keeps order in NCR15,
#and trade it for some positive karma.
#Note that all options involving making a deal with the looters, or grabbing the loot for oneself means bad karma.

