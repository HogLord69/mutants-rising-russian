#Dialogue for NCR15 looters by Ardent. More info here: http://forum.mutantsrising.com/viewtopic.php?f=28&t=317&start=20
#Note that the same script/dialogue is meant for all three looters, but only one of them will bring up the dialogue screen. The rest is just floating messages.

#descriptions
{100}{}{Вы видите мужчин, которые деловито набивают товаром холщовые мешки.}#this is only used in look_at_p_proc until the dialogue is initiated.
{101}{}{Вы видите мародёра.}#this appears after dude has talked to the looter and they have made a deal, or are fighting.
{102}{}{Вы видите торговца.}#this appears after dude has talked to the looter and is convinced they are but merchants.
{103}{}{Вы видите обычного искателя лёгкой наживы, каких в Пустоши полно.}#this line goes to description_p_proc
{104}{}{Вы стрясли с мародёров долю, да ещё и избавились от них. Отличная работа!}
{105}{}{Все мародёры ушли.}

#random floats by the non-dialogue looters, triggered in talk_p_proc.
{150}{}{Чё уставился?}
{151}{}{Вали отсюда на хрен.}
{152}{}{Мы ничё такого не делаем!}
{153}{}{Э-э... а ты чё делаешь в нашем магазине?}
{154}{}{Мы собираем вещи, от мутиков бежим.}
{155}{}{Э, это наши вещи.}
{156}{}{Тебе чё, пойти больше некуда?}
{157}{}{Эй, закрыто! Вали отсюда!}
{158}{}{Кыш! Пошёл прочь!}
{159}{}{Не видишь, я занят?}

#floats cast by the talking looter, after the dialogue has been finished
{160}{}{Мы ведь договорились? Ну так отстань от нас!}
{161}{}{Долю ты получил, так что катись!}
{162}{}{Ты нас не видел.}
{163}{}{Хватит, наговорились.}
{164}{}{Топай отсюда!}

#dialogue

#node1
#starting node, dialogue starts automatically when Dude is in a few hexes' range from the prospector, or when dude clicks to talk on the "talking" looter.
{200}{}{Ого, чувак! Вали-ка отсюда, если тебе жизнь дорога! На нас напали, и мы сворачиваем лавочку. Никто не знает, когда мутики вернутся!}
{201}{}{На мой город тоже напали, так что сочувствую. Помощь нужна?}#to node2
{202}{}{Моя твоя помога-ать.}#dumb option, to node2
{203}{}{Э, ладно. Тогда я пойду.}#this ends dialogue. The looters leave quickly leaving no loot behind.
{204}{}{Ладно, моя идти.}#dumb option for the above
{205}{}{Правда? А по-моему, это очень похоже на мародёрство.}#PE >=5 or INT>=5 -> leads to node 3
{206}{}{Моя видеть дома мутиков. Там ещё плохие люди быть. Твоя люди не воровать?}#PE>=5, like 205

#node2
{210}{}{Слушай, просто... э-э... В смысле, мы уже почти закончили. Просто топай отсюда, а?}
{211}{}{Хорошо, удачи вам.}#end dialogue, looters leave quickly.
{212}{}{Моя идти.}#likewise, but dumb option
{213}{}{Вы грабите этот магазин?} #PE >=5 or INT>=5 -> leads to node 3
{214}{}{Твоя чего пугаться?}#PE>=5 -> to node3, dumb option

#node3
{220}{}{П-п-почему ты так думаешь? Э-э... ясное дело, нет, мы, э... хозяева этого, э... магазина, да. Просто сворачиваем лавочку...}#reply to an intelligent dude (INT>=4)
{221}{}{Нет, э, мы сворачиваем лавочку из-за мутантов. Просто уходи, ладно? Просто вали отсюда к чёртовой матери.}#reply to dumb dudes
{222}{}{Слушайте, парни, я ведь запросто могу сдать вас полиции, и вас повесят, как тех бедолаг у входа. А могу и забыть всё, что вижу, если вы готовы поделиться.}#Speech skill >= 75, leads to node4
{223}{}{Забудьте про мутантов. Чтобы уйти от меня, вам придётся расстаться с товаром!}#Strength >= 7, leads to node5
{224}{}{Моя сильный. Моя бить.} #Strength >= 7, leads to node5, dumb option.
{225}{}{Думаете, меня так легко провести?! Я не дам вам украсть всё это!}#enter combat
{226}{}{Злюки. Моя пинать твои яйца в кашу.}#combat, dumb option
{227}{}{Пожалуй, пока придётся вам поверить. Думаю, мне пора.}#end of dialogue, looters disappear.
{228}{}{Бу-у. Моя теперь идти.}#end dialogue, dumb option, looters disappear.

#node4
#this is a charisma roll with a -15 modifier. A success leads to node6. A failure leads to node7.

#node5
#this is a strength roll with a base -2 modifier. The modifier can be offset by having companions. Every companion adds 1 to the modifier (so having 3 companions gives you a modifier of +1). Success leads to node8, failure to node9.

#node6
{230}{}{[Мужчина нервно облизывает потрескавшиеся губы] Ладно, оставим тебе четверть того, что нашли. И тебя здесь не было, да? По рукам?}
{231}{}{Я вижу ваши лица, а память на лица у меня хорошая, если вы понимаете, о чём я. Но половина вашей добычи, пожалуй, поможет мне забыть.}#Barter >= 50, leads to node10
{232}{}{По рукам.}#leads to node13

#node7
{240}{}{Нету больше в этом городе полиции. А ещё, к твоему несчастью, мы не любим, когда нам угрожают...}
{241}{}{[Драться]}#attack

#node8
{250}{}{Ого! Чувак! Успокойся! Может, возьмёшь четверть добычи и оставишь нас в покое? Хе-хе-хе, тут на всех хватит! Хе-хе.}
{251}{}{Не понимаю, чему вы смеётесь. Вы нарушаете закон, и расплата только что явилась.}#fight
{252}{}{Моя твоя убивать.}#fight
{253}{}{Звучит разумно. Но половина добычи была бы ещё разумнее.}#barter >= 40, leads to node10
{254}{}{Хотеть БОЛЬШЕ. Моя думать, пятьдесят-шестьдесят.}#barter >= 20, leads to node10
{255}{}{Вот теперь вы говорите разумно. Ладно, оставьте мою долю и убирайтесь, пока я не передумаю.}#go to node13
{256}{}{Ладна.}#go to node13

#node9
{260}{}{Ты нас не напугал, идиот! Нас тут трое, на тебя хватит с лихвой!}#no companions
{261}{}{Ну так поехали!}#fight

#node10
#This is a barter roll with a 0 modifier. Success leads to node11, failure to node12.

#node11
{270}{}{Ладно, кровопийца. Вот твоя доля [Вручает вам мешок]. А теперь отойди и держи слово, а не то...}
{271}{}{С удовольствием, козёл.}#end dialogue, looters leave the shop running.
{272}{}{Мне просто нужна честная доля за труды. А теперь можете идти.}#likewise
{273}{}{Моя спасибо! Пока-пока!}#dumb option, end dialogue

#node12
{280}{}{Жалкое зрелище. Получишь свою четверть и будешь доволен. А не будешь, мы тебе задницу надерём.}
{281}{}{Ладно, пусть будет 25%. Я человек разумный.}#only male dudes, to node14
{282}{}{Ладно, пусть будет 25%. Я девушка разумная.}#only females, to node14
{283}{}{Ла-адно...}#node14
{284}{}{Забудьте. Я сниму всё с ваших трупов!}#fight
{285}{}{Моя брать всё!}#fight

#node13
{290}{}{Ну, вот твоя часть. А теперь отойди и смотри, никому ни слова.}
{291}{}{Конечно.}#end dialogue
{292}{}{Ага.} #end dialogue, dumb option

#node14
{300}{}{Так-то лучше. Вот твоя доля. А теперь отойди и смотри, никому ни слова.}
{301}{}{Конечно.}#end dialogue
{302}{}{Угу!} #end dialogue, dumb option


