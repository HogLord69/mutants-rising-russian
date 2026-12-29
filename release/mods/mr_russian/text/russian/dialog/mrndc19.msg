#NPC Scavengers by ColdSpike

# Five Scavengers
# Whiskey Bob is the Leader 
# Black Male Townie (Jo)
# Truckercap Townie x 2
# A Female is work overalls (Rebecca)

#General Examine for Leader
{100}{}{Вы видите сильно пьяного мусорщика.}
{101}{}{Вы видите пьяного мужчину в комбинезоне.}
{102}{}{Вы видите изрядно потрёпанного мусорщика.}
{103}{}{Вы видите мусорщика.} #If Dude has already spoken to him

#Binocular Option for Leader
{110}{}{Мужчина, который выше остальных в своей группе, возможно, главарь. От него несёт застоявшимся виски.}
{111}{}{Вы видите мусорщика. Он хмурится на вас, сжимая в руках любимую выпивку.} #If Dude has already spoken to him

#General Examine for Scavengers
{120}{}{Вы видите горожанина в кепке дальнобойщика.}
{121}{}{Вы видите женщину в рабочем комбинезоне.}
{122}{}{Вы видите чернокожего мужчину.}


#Float Dialogue

## Talk-to neutral disposition for the others ##
{150}{}{Э, говори с Бобом, приятель.}
{151}{}{Я занят.}
{152}{}{У меня в паху гниёт, зараза.}
{153}{}{Говори с боссом.}
{154}{}{Пошёл ты.}
{155}{}{Отвали.}
{156}{}{Хм, не очень-то ты людям доверяешь, а?} #if Dude is wearing Power Armor
{157}{}{Хе, а ты с характером, шлюха.} #if Dude becomes a Hooker in Las Vegas

## Talk-to good disposition for the others ##
{160}{}{Если Боб не против, то и я не против...}
{161}{}{Крышки ещё есть? А у нас товар есть.}
{162}{}{Продашь это... или как?} #if Dude is wearing Power Armor
{163}{}{Неплохо! Слыхал, ты с ней за ночь десятерых обслужила.} #if Dude becomes a Hooker in Las Vegas

## Talk-to bad disposition for the others ##
{170}{}{Отвали, пока мы тебя не отделали.}
{171}{}{Торгуй или проваливай.}
{172}{}{Босс с тобой торговать станет, а у меня есть принципы.}
{173}{}{Мне тебе сказать нечего. Уходи или сдохни.}
{174}{}{Думаешь, этот твой модный костюмчик тебе поможет?} #if Dude is wearing Power Armor Double brackets will crash the game
{175}{}{Тебе чего, перепихнуться? Трахайся, торгуй или вали!} #if Dude becomes a Hooker in Las Vegas


#Windowed Dialogue

#node001
{200}{}{Надеюсь, у тебя есть чем торговать. Я человек занятой.}
{201}{}{Поторгуем?} #node002
{202}{}{Забудь... козёл.} #end, Float154, initiates combat

#node002
{210}{}{Смотря есть ли у тебя что-нибудь стоящее. Для начала неплохо бы выпивку.}
{211}{}{Крышки-то вы наверняка берёте?} #node003
{213}{}{У меня ничего нет. Пока.} #end, Float171

#node003
{220}{}{Хе, ещё как берём. Вообще-то тебе повезло, что я с тобой разговариваю. Остальные обычно беседуют с моей пушкой.}
{221}{}{Ладно, тогда давай торговать.} #open shop: go to node004 after
{222}{}{Я ухожу.} #end, Float154, initiates combat

#node004
{260}{}{И это всё? Проваливай!}
{261}{}{Это всё. Удачи вам в пути.} #end
{262}{}{Хочу взглянуть напоследок...} #end, Float155, initiates combat
{262}{}{Хочу взглянуть напоследок...} #open shop: go to node004 after.


#Dumb Dialogue

#node005
{270}{}{Боже, ну и тупой же у тебя вид.} #male
{271}{}{Боже, ну и тупой же у тебя вид... Но тело что надо... Может, развлечёмся с тобой, а?} #female
{272}{}{Э. Торговать хотеть?} #node006
{273}{}{Моя не дупой...!} #end, Float155, initiates combat Typically, you'd want to have an option not to do either of these two, trading or attacking. Just something that ends the conversation

#node006
{280}{}{Вот что, поторгуем, и я даже сделаю тебе большую нацидку! Это как скидка, только... наоборот!}
{281}{}{[Торговать]} #go to node007 after
{282}{}{Моя идти.} #end

#node007
{290}{}{А теперь проваливай.}
{291}{}{Исчо [Торговать]} #open shop, go to node007 after
{292}{}{[Отвалить]} #end