#TRAY ROMERO: GROOMC40
#..................... By Jinx.
#NODES 001 - 015: NORMAL NODES
#NODES 016 - 022: MIDNIGHT MEETING GUARD
#NODES 023 - 029: SEX NODES
#1000+ Lines are for Female Dudette Only.
#NOTE ON VARIABLES
#GLM_DENY_FAIL: Global Variable. Activated if Dude/Dudette has denied Mason's offer to join the Vanguard or failed one of Mason's quests. Disables Variables 'BUSY_COMMON' and/or 'BUSY_ALLY'.
#GLM_BASK_QUEST: Global Variable. Activated if Dude/Dudette completed any quest given by NPC Captain Nolan Bask. Disables Variables 'BUSY_COMMON' and/or 'BUSY_ALLY'.
#GLM_ACCESS_X: Global Variable. Activated after Dude has received the midnight meeting invitation from an NPC.
#           0: No invitation received.
#           1: Invited by Tray Romero.
#           2: Invited by Kate Figgerty.
#           3: Invited by Jen Calhoun.
#           4: Invited by Seamus Hodgkin.
#           5: Invited by Lester Dermott.
#           6: Access has been granted and door unlocked.
#GLM_BUSY_ALLY: Global Variable. Activated after Dude has initiated quest 'Obtaining the Cure'.
#GLM_BUSY_COMMON: Local Variable. Activated after Dude has initiated NODE_001 once.

#DESCRIPTION
{100}{}{Вы видите рослого темнокожего мужчину с угрюмым лицом.}
{101}{}{Вы видите Трея Ромеро.}
{102}{}{Под тёмной кожей этого мужчины лет двадцати пяти перекатываются крепкие мускулы. Движется он неловко, словно привык, что ему везде тесно.}

#SCREEN MESSAGES
{103}{}{Вас пригласили на «полуночное собрание»...} #Given if Dude is invited to Masons Midnight Meeting.

#SPECIFIC TALK-TO FLOATS
{150}{}{Нечего мне тебе сказать, приятель.} #Global Variable 'GLM_DENY_FAIL' is active. Dude is male.
{1000}{}{Простите, мэм, но кто не с нами, тот с ними...} #Global Variable 'GLM_DENY_FAIL' is active. Dude is female.
{151}{}{Не о чем мне говорить с торгашеской шавкой. Проваливай.} #Global Variable 'GLM_BASK_QUEST' is active.
{152}{}{Я занят. Иди лучше с пьянчугами в «Барракуде» потрепись...} #Local Variable: 'GLM_BUSY_COMMON' is active.
{153}{}{Топай отсюда, мне работать надо.} #Local Variable: 'GLM_BUSY_COMMON' is active.
{154}{}{Эй, мы же официально *не знакомы*, помнишь? Так что топай, пока на нас внимания не обратили, а?} #Global Variable 'GLM_BUSY_ALLY' is active.
{155}{}{Слышал, что Мейсон сказал? Так шевели задницей, а?} #At Mason's Home during meeting. Quest No Water For the Poor Man accepted, not completed. Ignore activated variables.
{156}{}{Отличная работа. Бабахнуло так, что аж здесь было слышно.} #At Mason's Home during meeting. Quest No Water For the Poor Man completed. Ignore activated variables.
{157}{}{Заходи, у босса не вся ночь впереди, знаешь ли.} #Global Variable 'GLM_ACCESS_6' is active.
{158}{}{Не трогай дверь.} #Used during Midnight meet. Interrupts Dude interacting with door to Mason's Home if it is still locked and Dude has not activated Global Variable 'GLM_ACCESS_6'
{159}{}{Убери оружие, если не хочешь неприятностей.} #Used during Midnight Meeting. If Dude approaches within 4 hexes with weapon equipped. Interrupts Dude movement.
{160}{}{Что в словах «никакого оружия» тебе непонятно, дерьмо вместо мозгов?} #Used during Midnight Meeting. If Dude walks through door to Masons home with weapon drawn or equips weapon inside Mason's home. Initiate combat. Mason and his faction turns hostile.

#FLOATS: RANDOM TALK-TO FLOATS DURING QUEST REVOLUTION! IGNORES ACTIVATED VARIABLES
{170}{}{Долго мы ждали этого дня.}
{171}{}{Эти гады не желали «разговаривать». Ну и как им теперь, когда мы взялись за дело, а?}
{172}{}{В конце концов всё это насилие окупится. Поверь, Мейсон своё дело знает.}
{173}{}{Гляди в оба, ладно?}
{174}{}{Чёрт... Мейсон!} #Mason died

#FLOATS: RANDOM TALK-TO FLOATS AFTER DUDE HAS COMPLETED QUEST REVOLUTION! IGNORE ACTIVATED VARIABLES
{180}{}{*Уф* На складе было лучше...}
{181}{}{Среди тех, кого мы положили, были и неплохие ребята. Но что толку об этом думать... верно?}
{182}{}{Запах в этой конторе какой-то «не такой». Не хватает мне соли, грязи и пота.}
{183}{}{Уже зудит всё, торчу тут целыми днями без дела.}
{184}{}{Баск со своими громилами всё ещё сидит в осаде. Упрямые гады, чтоб их.} #Not used if quest Storm the Gates! is complete.
{185}{}{Поговори с боссом, и давай уже с этим кончать, а?} #Not used if quest Storm the Gates! is complete.
{1001}{}{Рад снова тебя видеть, детка.} #Only used if Female Dudette has sex with NPC after quest Revolution!
{1002}{}{Что, за добавкой пришла? Хе, так и знал, что тебе меня мало.} #Only used if Female Dudette has sex with NPC after quest Revolution!
{1003}{}{Не до игр сейчас, девочка.} #Only used if Female Dudette has sex with NPC after quest Revolution!

#FLOATS: RANDOM TALK-TO FLOATS IF DUDE HAS REPUTATION TITLE: PROLETARIAN VANGUARD. IGNOREA ACTIVATED VARIABLES
{190}{}{[Уважительно кивает]}
{191}{}{Я прикрою, товарищ.}
{192}{}{Хорошо, конечно, что Джеймса и его уродов больше нет. Плохо, что без этих подонков скучновато стало.}
{193}{}{Мейсон сказал, что скоро отпустит меня обратно на солончаки. Вот уж не думал, что буду по ним скучать, хе-хе.}
{194}{}{Чёрт, торчать тут и плевать в потолок это не по мне.}
{195}{}{Ты здорово нам помог. Надеюсь, и у тебя всё сложится.}
{196}{}{Без тебя и Мейсона мы бы не справились, ты ведь это знаешь?}
{197}{}{Хе, до сих пор не верится.}
{1005}{}{Рад снова тебя видеть, детка.} #Only used if Female Dudette has sex with NPC after quest Revolution!
{1006}{}{Что, за добавкой пришла? Хе, так и знал, что тебе меня мало.} #Only used if Female Dudette has sex with NPC after quest Revolution!
{1007}{}{Не до игр сейчас, девочка.} #Only used if Female Dudette has sex with NPC after quest Revolution!

# Replaced node016+ with a float, so that only Kate handles the access
{200}{}{Поговори с Кейт.}
{201}{}{Слушай, нечего мне тебе сказать.}

#---------------------------------------

#node001: Greeting node. Activate Local Variable 'GLM_BUSY_COMMON'
{300}{}{Меня звать Трей... Чего надо?}
{301}{}{Привет. Меня зовут } #dude_name + 302
{302}{}{ , я в городе недавно. Найдётся минутка рассказать, что тут и как?} #node002  
{303}{}{А тебе-то что?} #node013  
{304}{}{Э-э, ничего?} #node013  
{1010}{}{Смотря что предложишь.} #node014  
{305}{}{Ничего. Складывай дальше свои ящики или что там у тебя. [Уйти]} #end

#node002
{310}{}{Похоже, что у меня есть время стоять и отвечать на вопросы? Приставай вон к старому козлу Стефану Каравелли, это он у нас гостей «встречает». А теперь вали, тут *люди работают*, а ты, новичок, не рабочий.}
{311}{}{Да ладно тебе, все знают, что самые свежие новости у рабочих. Это займёт пару секунд.} #node005  CHA=>6. 
{312}{}{Да ладно тебе, все знают, что самые свежие новости у рабочих. Это займёт пару секунд.} #node004  CHA=<5. 
{313}{}{А где найти этого «Стефана Каравелли»?} #node003  
{314}{}{Ладно, извини, что отрываю от столь важной расстановки ящиков. [Уйти]} #end

#node003
{320}{}{Старая караванная приёмная, в восточной части. А теперь топай, а?}
{321}{}{Спасибо. [Уйти]} #end
{322}{}{Да иду, иду, не кипятись. [Уйти]} #end

#node004
{330}{}{Вот как? Ну, значит, я исключение. Иди доставай кого-нибудь другого, бездельник.}
{331}{}{Спасибо и на том. [Уйти]} #end

#node005
{340}{}{*Фыркает* Ладно, ладно. Только быстро, у меня не весь день впереди.}
{341}{}{Не знаешь, есть тут работа?} #node010  
{342}{}{Что слышно в городе?} #node007  
{343}{}{Что это за место?} #node008  

#node006
{350}{}{Давай быстрее.}
{1011}{}{Только покороче, женщина.}
{351}{}{Не знаешь, есть тут работа?} #node010  
{352}{}{Что слышно в городе?} #node007  
{353}{}{Что это за место?} #node008  
{354}{}{Это всё, что мне нужно. Спасибо. [Уйти]} #end

#node007
{360}{}{Да ничего особенного. Рабочие грызутся с торговцами, как обычно. Но это не твоя забота. Хочешь «подробностей», иди к старому хрычу Стефану Каравелли, это не моя работа.}
{361}{}{Э-э, очень полезно, спасибо. Я напоследок хочу спросить ещё кое о чём.} #node006  
{362}{}{А где найти этого «Стефана Каравелли»?} #node003  
{363}{}{Ну, спасибо, наверное. [Уйти]} #end

#node008
{370}{}{Склад это, мать его! Что, ящики и погрузчики не навели на мысль? [Глубоко вздыхает и утирает пот со лба]... Извини, друг, тут жарко, как в чёртовой бане. Вот я и злюсь. Ну, спросишь что-нибудь *важное*, или я могу вернуться к работе, чёрт побери?}
{1012}{}{Склад это, мать его! Что, ящики и погрузчики не навели на мысль? [Глубоко вздыхает и утирает пот со лба]... Извини, девочка, тут жарко, как в чёртовой бане. Вот я и злюсь. Ну, спросишь что-нибудь важное, или я могу вернуться к работе, чёрт побери?}
{371}{}{Да, у меня важный вопрос.} #node006  
{372}{}{Да, это склад. Но склад *чего*?} #node009  
{373}{}{Возвращайся к работе, спрошу у кого-нибудь другого. [Уйти]} #end

#node009
{380}{}{Всякого барахла, с которым мы работаем на солончаках. Инструменты, машины, одежда, что угодно. А теперь топай, а? Я тебе не доска объявлений.}
{381}{}{Спасибо. [Уйти]} #end
{382}{}{Да иду, иду, не кипятись. [Уйти]} #end

#node010
{390}{}{Работа? Ну, ты явно не рабочий, значит, ищешь чего-нибудь наёмничьего. Слыхал, охотник, Пикетт, стал чаще ходить на промысел, может, ему помощь нужна. Да и у Мюррея в универмаге, поди, найдётся какая-нибудь дрянь для новичка.}
{391}{}{И это всё?} #node012  CHA=>6 OR STR=>6. 
{392}{}{И это всё?} #node011  CHA=<5 and STR=<5. 
{393}{}{Может, и загляну. Найдётся время ещё на один вопрос?} #node006  
{394}{}{Спасибо, что просветил, Трей. Пока. [Уйти]} #end

#node011
{400}{}{Да, «это всё». Что там мутят Джеймс Кристинос и его громилы в западной части, мне неинтересно, сам у них спрашивай. А лучше вообще держись от них подальше, чёрт возьми.}
{401}{}{Найдётся время ещё на один вопрос?} #node006  
{402}{}{Спасибо, что просветил, Трей. Пока. [Уйти]} #end

#node012: Give screen message '103'. Activate Global Variable ''GLM_ACCESS' and set to '1'
{410}{}{[Окидывает вас взглядом] Ну ладно, может, кое в чём ты и пригодишься. У моего начальника есть одно дельце насчёт Профсоюза рабочих, и лучше бы за него взяться человеку со стороны. Если интересно, приходи в полночь на собрание. Это в хибаре рядом со складом. Я буду стоять у дверей, так что не ошибёшься. Только держи язык за зубами, понял?}
{411}{}{Звучит интересно, может, и загляну. Спасибо, Трей. [Уйти]} #end

#node013
{420}{}{Слышь, козёл, некогда мне с тобой дурью маяться. Вали отсюда. Тут люди работают, это тебе не бар, чёрт возьми. Иди к пьянчугам в «Барракуду» приставай.}
{1013}{}{Слышь, стерва, не нравится мне твой тон. Хочешь языком молоть, тащи свою задницу в бар «Барракуда».}
{421}{}{Бар, значит? Да там всяко поинтереснее, чем здесь. [Уйти]} #end

#node014
{1020}{}{Хе, а ты боевая девчонка, этого не отнять. Ну а если серьёзно, чего тебе?}
{1021}{}{Я в городе недавно, ищу работу. Не знаешь, есть что-нибудь?} #node012  
{1022}{}{Просто интересно, что это за место.} #node015  

#node015
{1030}{}{Э-э, склад. Ну, знаешь, где барахло хранят? Ещё что-нибудь, или я могу работать?}
{1031}{}{Да, я ищу работу. Не слышно ничего стоящего?} #node010  
{1032}{}{Нет, это всё. Спасибо, что уделил время. [Уйти]} #end

#------MIDNIGHT MEETING GUARD NODES------

#node016: Greeting node used if Dude talks to NPC outside of Mason's Home during midnight meeting before entering. Global Variable 'GLM_ACCESS' is active but not set to '1' or '2'.
{430}{}{На собрание?}
{431}{}{Да.} #node018  
{432}{}{Собрание?} #node017  
{433}{}{Нет, не туда свернул... [Уйти]} #end

#node017
{440}{}{Ага, по-моему, тебе не сюда. Иди глазей в другом месте, а?}
{441}{}{[Уйти]} #end

#node018
{450}{}{А кто тебя пригласил?}
{451}{}{Лестер Дермотт.} #node019  Global Variable 'GLM_ACCESS_5' is active. 
{452}{}{Шеймус Ходжкин.} #node019  Global Variable 'GLM_ACCESS_4' is active. 
{453}{}{Джен Калхун.} #node020  #Global Variable 'GLM_ACCESS_3' is active. 
{454}{}{Капитан Баск.} #node021  
{455}{}{Мистер Кристинос.} #node021  
{456}{}{Твоя мамаша.} #node021  
{457}{}{Э-э, я не расслышал его имени.} #node021  

#node019: Set Global Variable 'GLM_ACCESS' to '6'. Unlock door to Masons home.
{460}{}{Ага, он говорил, что заглянет новичок. [Отпирает дверь] Проходи.}
{461}{}{Спасибо. [Конец]} #end

#node020: Set Global Variable 'GLM_ACCESS' to '6'. Unlock door to Masons home.
{470}{}{Ага, она говорила, что заглянет новичок. [Отпирает дверь] Проходи.}
{471}{}{Спасибо. [Конец]} #end

#node021
{480}{}{Очень смешно, а теперь отвали.}
{481}{}{Спокойно, ухожу. [Уйти]} #end

#node022: Forced Greeting node used if Dude comes within 8 hexes from NPC at midnight meeting and Global Variable 'GLM_ACCESS_1' is active. Set said variable to '6' and unlock door to Masons Home.
{490}{}{[Трей машет вам, подзывая ближе] Хорошо, что ты пришёл. Заходи, вся банда уже ждёт.}
{491}{}{[Трей машет вам, подзывая ближе] Хорошо, что ты пришёл. Заходи, только оружие убери, ладно?} #Used instead of line 490 if Dude has weapon equipped.
{492}{}{Спасибо. [Конец]} #end

#------REVOLUTION! SEX NODES------
#Female Dude Only

#node023: Forced greeting node when Dudette enters Mason's Home after quest Revolution! if all perquisites has been met for Tray being the NPC placed there.
{1040}{}{[Трей, от которого разит спиртным, кивает вам] Привет. Просто хотел сказать, что ты сегодня была молодцом. Никогда не видел, чтобы кто-то так дрался. Вот и подумал, не хочешь ли отпраздновать победу. Ну, в горизонтальном положении.}
{1041}{}{Э-э, нет, не думаю... Ты что, пьян?} #node024  
{1042}{}{Смотря насколько ты хорош.} #node025  

#node024
{1050}{}{Да так, пропустил пару стаканчиков... Хе, мало какая цыпочка отказывает здоровяку. Хотя ты-то не какая-нибудь, верно? Ну, тебе же хуже, детка. Увидимся утром. Мейсон будет ждать в кабинете шерифа.}
{1051}{}{Обязательно. [Конец]} #end. Tray Romero leaves, walking off the screen via the east side
{1052}{}{Ага. А теперь иди проспись. [Конец]} #end. Tray Romero leaves, walking off the screen via the east side

#node025
{1060}{}{Девочка, да я ночной экспресс, чтоб меня. Давай, займёмся делом.}
{1061}{}{Посмотрим, только ли языком ты горазд. [Продолжить]} #node027  Fade-out-fade-in event and fast forward four hours. NPC is standing next to bed. Dude is lying down on bed with armor unequipped. NPC will now use sex sensitive floats in the future as well as regular floats. 
{1062}{}{Нет, это *чересчур* пошло. Уходи, мне надо поспать.} #node026  

#node026
{1070}{}{*Фыркает* Ты даже не представляешь, что теряешь, девочка. Ну, дело твоё... Только не забудь завтра зайти к Мейсону в кабинет шерифа. Дел ещё хватает.}
{1071}{}{Обязательно. [Конец]} #end. Tray Romero leaves, walking off the screen via the east side
{1072}{}{Ага. А теперь иди проспись. [Конец]} #end. Tray Romero leaves, walking off the screen via the east side

#node027
{1080}{}{[Четыре часа спустя Трей, сидя к вам спиной, лениво натягивает одежду]}
{1081}{}{[Перевернуться на другой бок и дать ему уйти]} #end. Tray Romero leaves, walking off the screen via the east side
{1082}{}{Слушай, Трей, а что ты вообще думаешь о Мейсоне?} #node028  

#node028
{1090}{}{[Отвечает, продолжая одеваться] А? О боссе? Да нормальный он, наверное.}
{1091}{}{И всё? «Нормальный»?} #node029

#node029
{1100}{}{Ну, иногда его заносит, но я за этого психа пулю словлю, в любой день и за любое дело. Как и любой из «Авангарда». До Мейсона у нас ни хрена не было... А теперь всё иначе. [Застёгивает броню и бросает на вас взгляд] Ты крутая цыпочка, но не вздумай крутить с боссом. Кроме слёз, ничего из этого не выйдет, девочка. Увидимся потом в кабинете шерифа, ладно?}
{1101}{}{Обязательно. [Конец]} #end. Tray Romero leaves, walking off the screen via the east side