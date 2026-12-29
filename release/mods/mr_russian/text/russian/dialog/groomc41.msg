#KATE FIGGERTY: GROOMC41
#..................... By Jinx.
#NODES 001 - 011: NORMAL NODES
#NODES 012 - 018: MIDNIGHT MEETING GUARD
#NODES 019 - 025: SEX NODES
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
{100}{}{Вы видите молодую, но явно закалённую жизнью женщину, по краю лица у неё тянется шрам.}
{101}{}{Вы видите Кейт Фиггерти.}
{102}{}{У этой молодой черноволосой женщины загорелые мускулы работницы, а по краю в остальном привлекательного лица тянется шрам, какой бывает у бойцов.}

#SCREEN MESSAGES
{103}{}{Вас пригласили на «полуночное собрание»...} #Given if Dude is invited to Masons Midnight Meeting.
{104}{}{Вы чувствуете себя... *Грязно*} #Given via N025.

#SPECIFIC TALK-TO FLOATS
{150}{}{*Не обращает на вас внимания*} #Global Variable 'GLM_DENY_FAIL' is active.
{151}{}{*Сплёвывает и злобно смотрит на вас*} #Global Variable 'GLM_DENY_FAIL' is active.
{152}{}{Иди отсоси у Баска, что ли.} #Global Variable 'GLM_BASK_QUEST' is active.
{153}{}{Разговор окончен, у меня есть дела поважнее.} #Local Variable: 'GLM_BUSY_COMMON' is active.
{154}{}{Не сейчас, мир вокруг тебя не вертится, знаешь ли.} #Local Variable: 'GLM_BUSY_COMMON' is active.
{155}{}{«Скрытность» не твой конёк, да? Топай отсюда, пока какая-нибудь из шавок Баска не пронюхала.} #Global Variable 'GLM_BUSY_ALLY' is active.
{156}{}{Некогда тебе тут стоять и языком чесать. Шевели задницей.} #At Mason's Home during meeting. Quest No Water For the Poor Man accepted, not completed. Ignore activated variables.
{157}{}{Слыхала, ты неплохо справился.} #At Mason's Home during meeting. Quest No Water For the Poor Man completed. Ignore activated variables.
{158}{}{Заходи, но оружие не доставай, ладно?} #Global Variable 'GLM_ACCESS_6' is active.
{159}{}{Отойди от двери. Её не просто так заперли.} #Used during Midnight meet. Interrupts Dude interacting with door to Mason's Home if it is still locked and Dude has not activated Global Variable 'GLM_ACCESS_6'
{160}{}{Лучше убери эту хрень.} #Used during Midnight Meeting. If Dude approaches within 4 hexes with weapon equipped. Interrupts Dude movement.
{161}{}{Тупой, упрямый, буйный болван...} #Used during Midnight Meeting. If Dude walks through door to Masons home with weapon drawn or equips weapon inside Mason's home. Initiate combat. Mason and his faction turns hostile.

# dude float
{170}{}{Чтоб я сдохла...}

#FLOATS: RANDOM TALK-TO FLOATS DURING QUEST REVOLUTION! IGNORE ACTIVATED VARIABLES
{200}{}{Командует тут Мейсон.}
{201}{}{Тебе что, заняться нечем?}
{202}{}{По мне, так просто ворваться и отметелить их до потери пульса.}
{203}{}{Я прикрываю спину Мейсону, а не тебе.}

#FLOATS: RANDOM TALK-TO FLOATS AFTER DUDE HAS COMPLETED QUEST REVOLUTION! IGNORE ACTIVATED VARIABLES
{210}{}{Больше никаких подачек дерьма от «сильных мира сего».}
{211}{}{Не передать, до чего сладко было уложить в землю этого урода Джеймса Кристиноса.}
{212}{}{Хе, ну и настреляла же я сегодня. А ты как?}
{213}{}{Может, хоть теперь эти чёртовы караваны снова пойдут.}
{214}{}{Мейсону ещё нужны твои «таланты». Даже не думай нас бросить.} #Not used if quest Storm the Gates! is complete.
{215}{}{Чёртов Баск. Упрямство старого гада до добра не доведёт *сплёвывает*} #Not used if quest Storm the Gates! is complete.
{216}{}{[Плотоядно вам ухмыляется]} #Only used if Dude/Dudette has sex with NPC after quest Revolution!
{217}{}{Скальпель оставь себе, моя прелесть, ты более чем заслужил *подмигивает*} #Only used if Dude/Dudette has sex with NPC after quest Revolution!
{218}{}{Давай как-нибудь снова свяжемся.} #Only used if Dude/Dudette has sex with NPC after quest Revolution!

#FLOATS: RANDOM TALK-TO FLOATS IF DUDE HAS REPUTATION TITLE: PROLETARIAN VANGUARD. IGNORE ACTIVATED VARIABLES
{220}{}{Жаль, папаша не дожил. Он бы гордился, что я во всём этом участвую...}
{221}{}{Прикрою тебя сзади. Как не прикрыть такую славную задницу.}
{222}{}{Тут всяко лучше, чем в том чёртовом пекле, где я раньше работала.}
{223}{}{Может, хватит мне плевать на пол. Мейсон уже косится.}
{224}{}{Интересно, правду болтают про этих мутантов? Может, ещё повоюем, а?}
{225}{}{Торгашеские жёнушки теперь меня *боятся*, а раньше над шрамом хихикали. Охренительно.}
{226}{}{Ты ведь не затем пришёл, чтобы просто потратить моё время? Я этого не люблю, помнишь?}
{227}{}{Вот уж по чему не скучаю, так это по соли в глазах.}
{228}{}{[Плотоядно вам ухмыляется]} #Only used if Dude/Dudette has sex with NPC after quest Revolution!
{229}{}{Скальпель оставь себе, моя прелесть, ты более чем заслужил *подмигивает*} #Only used if Dude/Dudette has sex with NPC after quest Revolution!
{230}{}{Давай как-нибудь снова свяжемся.} #Only used if Dude/Dudette has sex with NPC after quest Revolution!

#---------------------------------------

#node001 Greeting node. Activate Local Variable 'GLM_BUSY_COMMON'
{300}{}{Надеюсь, у тебя чертовски веская причина отрывать меня от работы.}
{1000}{}{Ну?}
{301}{}{Меня зовут } #dude_name + 302
{302}{}{ , мне нужны кое-какие сведения.} #node002  
{303}{}{Ого, откуда столько злости, мисс Колючка?} #node003  Male Dude Only. 
{304}{}{Ошибся человеком. Не буду мешать. [Уйти]} #end

#node002
{310}{}{*Сплёвывает* Ничего такого у меня для тебя нет, новичок. А теперь вали и дай мне работать, и без всяких чёртовых туристов под ногами тяжко.}
{1010}{}{[Женщина со шрамом на лице окидывает вас взглядом] Звать меня Кейт. Давай быстрее, а то у меня тут дел по горло.}
{1011}{}{Спасибо. Я ненадолго.} #node004  Female Dudette Only. 
{311}{}{Ух, какая горячая! Да ладно тебе, один вопрос, и я уйду.} #node003  Male Dude Only. 
{312}{}{Спокойно, ухожу. [Уйти]} #Male Dude Only. end

#node003
{320}{}{Знаешь что? Тут слишком жарко и слишком тесно, чёрт возьми. Вали отсюда сейчас же, или я тебя вышвырну.}
{321}{}{Такая малышка? Что-то я сомневаюсь.} #fade-out-fade-in event, placing Dude outside of warehouse. Dude uses a float saying 'Well I'll be damned...'. end
{322}{}{Ладно! Чёрт, женщина, не кипятись. [Уйти]} #end

#node004
{1020}{}{Ну, в чём дело?}
{1021}{}{Что тут творится, в этом Грум-Лейке?} #node005  
{1022}{}{Работа здесь есть?} #node009  
{1023}{}{Что это за место?} #node011  
{1024}{}{Насчёт того, что ты говорила, про «мои интересы». Расскажи подробнее.} #node008. Dude has activated N007 OR N010 earlier.
{1025}{}{Ни в чём. Спасибо, что уделила время. [Уйти]} #end

#node005
{1030}{}{Что творится? Да ничего не «творится» в этой дыре. Просто кучка жадных торгашей трясётся над своим добром, а мы, рабочие, на них батрачим, как рабы.}
{1031}{}{Так вы рабы?!} #node006  
{1032}{}{Что именно ты имеешь в виду?} #node006  

#node006
{1040}{}{Ну, «рабы» это, может, и сильно сказано, но недалеко от правды. Большинство рабочих в Грум-Лейке привычны к полю и к шахте, многие ведь из мест вроде Реддинга и Модока. Но эта дрянь доконает даже самых крепких. Снаряжения толкового не хватает, в самое пекло работы слишком много... Курам на смех, тем более что соль добывать незачем, караваны-то не ходят. Но скоро всё изменится, куколка, уж будь уверена.}
{1041}{}{Как это?} #node007  

#node007
{1050}{}{[Оглядывается, прежде чем продолжить] Есть люди, которые всё это изменят. Готовились почти десять лет. А то браминье дерьмо, в котором мы сидим сейчас, стало последней каплей, у остальных рабочих тоже глаза открылись... Хочешь с нами? В твоих же интересах быть на стороне победителей, когда это место накроется, а?}
{1051}{}{Хочу. Рассказывай.} #node008  
{1052}{}{Честно говоря, не думаю, что мне стоит в это лезть. Но у меня есть и другие вопросы.} #node004  
{1053}{}{Я, пожалуй, останусь в стороне. [Уйти]} #end

#node008: Give screen message '103'. Activate Global Variable ''GLM_ACCESS' and set to '2'
{1060}{}{Ладно, раз интересно, приходи в полночь домой к управляющему Мейсону, у нас там собрание, будем решать, что делать. Я буду сторожить дверь, так что просто подходи, я тебя впущу. Только без дурных намерений, куколка, а то поссоримся. А теперь мне правда пора за работу, уж не обижайся.}
{1061}{}{Тогда до полуночи. [Уйти]} #end

#node009
{1070}{}{Работа, значит? Ну, спину надрывать желающие уже нашлись *хихикает*, но всякого дерьма в городе хватает. Местный охотник, Дэмиен Пикетт, стал чаще ходить на промысел, так что, может, взвалил на себя лишнего. Обычно он натаскивает собак у своего дома, возле въезда в город. А ещё есть Профсоюз рабочих...}
{1071}{}{Профсоюз рабочих?} #node010  
{1072}{}{Охотник. Живёт у въезда в город. Понятно. Раз уж мы разговорились, у меня есть ещё вопросы.} #node004  
{1073}{}{Спасибо, может, и загляну к этому охотнику. [Уйти]} #end

#node010
{1080}{}{Профсоюз рабочих вроде как должен защищать наши права. Только толку от него мало. Уже который месяц ни одного каравана ни туда ни сюда, а мы всё добываем соль, пока ленивые торгаши просиживают жирные задницы и глядят, как растёт куча... Но есть люди, которые хотят, чтобы кое-что изменилось, и поскорее. В городе тебя ещё не знают, так что ты можешь нам «пригодиться»... Интересно, куколка?}
{1081}{}{Хочу. Рассказывай.} #node008  
{1082}{}{Честно говоря, не думаю, что мне стоит в это лезть. Но у меня есть и другие вопросы.} #node004  
{1083}{}{Я, пожалуй, останусь в стороне. [Уйти]} #end

#node011
{1090}{}{Это-то? Ты туго соображаешь, что ли, куколка? Это *склад*. Мы тут храним всякое барахло для добычи соли. Какой-то умник решил, что стальные стены и жестяная крыша это отличная мысль, так что к полудню тут чёртова печка *сплёвывает*. Ещё что-нибудь?}
{1091}{}{Да, у меня ещё один вопрос.} #node004  
{1092}{}{Так вот почему здесь такая жара. Нет, это всё, спасибо. [Уйти]} #end

#------MIDNIGHT MEETING GUARD NODES------

#node012: Greeting node used if Dude talks to NPC outside of Mason's Home during midnight meeting before entering. Global Variable 'GLM_ACCESS' is active but not set to '1' or '2'.
{330}{}{На собрание?}
{331}{}{Да.} #node014  
{332}{}{Собрание?} #node013  
{333}{}{Нет, не туда свернул... [Уйти]} #end

#node013
{340}{}{Некогда мне возиться с такими бестолочами. Проваливай.}
{341}{}{[Уйти]} #end

#node014
{350}{}{А кто тебя пригласил?}
{351}{}{Лестер Дермотт.} #node015  Global Variable 'GLM_ACCESS_5' is active. 
{352}{}{Шеймус Ходжкин.} #node015  Global Variable 'GLM_ACCESS_4' is active. 
{353}{}{Джен Калхун.} #node016  #Global Variable 'GLM_ACCESS_3' is active. 
{354}{}{Капитан Баск.} #node013  
{355}{}{Мистер Кристинос.} #node013  
{356}{}{Твоя мамаша.} #node017  
{357}{}{Мистер Крышкин. [Показать ей несколько крышек]} #node013  

#node015: Set Global Variable 'GLM_ACCESS' to '6'. Unlock door to Masons home.
{360}{}{Ага, он говорил, что заглянет новичок. [Отпирает дверь] Проходи.}
{361}{}{Спасибо. [Конец]} #end

#node016: Set Global Variable 'GLM_ACCESS' to '6'. Unlock door to Masons home.
{370}{}{Ага, она говорила, что заглянет новичок. [Отпирает дверь] Проходи.}
{371}{}{Спасибо. [Конец]} #end

#node017
{380}{}{Отрезать бы тебе язык, сразу бы шутить перестал. А теперь вали.}
{381}{}{Спокойно, ухожу. [Уйти]} #end

#node018: Forced Greeting node used if Dudette comes within 8 hexes from NPC at midnight meeting and Global Variable 'GLM_ACCESS_2' is active. Set said variable to '6' and unlock door to Masons Home.
{1100}{}{[Кейт кивает вам] Хе, а я-то думала, струсишь. *Сплёвывает* Проходи.}
{1101}{}{[Кейт кивает вам] Хе, а я-то думала, струсишь. Убери оружие и проходи, сладкая.} #Used instead of line 1100 if Dudette has weapon equipped.
{1102}{}{Спасибо. [Конец]} #end

#------REVOLUTION! SEX NODES------

#node019: Forced greeting node when Dude/Dudette enters Mason's Home after quest Revolution! if all perquisites has been met for Kate being the NPC placed there.
{390}{}{[Кейт ухмыляется] Долго же ты сюда добирался. Ну, и как будешь заглаживать вину?}
{391}{}{Э-э, не понимаю. Ты о чём?} #node020  

#node020
{400}{}{[Подходит ближе, раздеваясь на ходу] Да ладно, не прикидывайся дурачком. Я видела твои глаза в бою. Этот страстный огонь, эту жажду *азарта*. Я хочу тебя. *Сейчас же*}
{401}{}{Нет, спасибо, я лучше посплю.} #node021  
{1110}{}{Извини, я не по этой части. Может, уйдёшь? Я что-то устала.} #node021  
{402}{}{А ты чокнутая стерва, ты в курсе?} #node022  
{403}{}{[Ответить на ухаживания] Ну, давай.} #node025  Fade-out-fade-in event and fast forward four hours. NPC is standing next to bed. Dude is lying down on bed with armor unequipped. NPC will now use sex sensitive floats in the future as well as regular floats. 

#node021
{410}{}{[Толкает вас к кровати. Она *гораздо* сильнее, чем можно было ожидать] А я не спрашиваю, сучонок. Не бойся, больно не будет... почти.}
{1120}{}{[Толкает вас к кровати. Она *гораздо* сильнее, чем можно было ожидать] А я не спрашиваю, куколка. Не дёргайся, а то будет больно *подмигивает*.}
{411}{}{[Сдаться]} #node025  Fade-out-fade-in event and fast forward four hours. NPC is standing next to bed. Dude is lying down on bed with armor unequipped. NPC will now use sex sensitive floats in the future as well as regular floats. 
{412}{}{[Оттолкнуть её]} #node023  STR=>8. 
{413}{}{[Оттолкнуть её]} #node024  STR=<7. 

#node022
{420}{}{О, ты даже *не представляешь* насколько. А теперь попробуй расслабиться, может, тебе и самому понравится.}
{421}{}{[Ответить на ухаживания] Ну, давай.} #node025  Fade-out-fade-in event and fast forward four hours. NPC is standing next to bed. Dude is lying down on bed with armor unequipped. NPC will now use sex sensitive floats in the future as well as regular floats. 
{422}{}{[Оттолкнуть её]} #node023  STR=>8. 
{423}{}{[Оттолкнуть её]} #node024  STR=<7. 

#node023
{430}{}{[После недолгой борьбы она наконец отступает] *вздох* Скучный ты... Ну ладно, как хочешь. Я своё ещё возьму... [Понимающе ухмыляется и уходит]}
{431}{}{[Перевести дух и успокоиться]} #end. Kate Figgerty leaves, walking off the screen via the east side

#node024
{440}{}{[Вы тщетно пытаетесь вырваться, но годы изнурительного труда наделили вашу противницу невероятной для её хрупкого сложения силой. Вскоре вы побеждены...]}
{441}{}{[Продолжить]} #node025  Fade-out-fade-in event and fast forward four hours. NPC is standing next to bed. Dude is lying down on bed with armor unequipped. NPC will now use sex sensitive floats in the future as well as regular floats. 

#node025: Give screen message '104'. Add 'rope' and 'scalpel' to inventory.
{450}{}{[После четырёх часов этически сомнительных событий, в которых участвовали скальпель и несколько мотков верёвки, Кейт решает, что с вас хватит] А-ах, что может быть лучше хорошего перепихона, а? До встречи, моя прелесть *подмигивает*}
{451}{}{Э-э, ты забыла верёвку... и скальпель *содрогается*} #end. Kate Figgerty leaves, walking off the screen via the east side
{452}{}{[Промолчать и надеяться, что она не передумает]} #end. Kate Figgerty leaves, walking off the screen via the east side
