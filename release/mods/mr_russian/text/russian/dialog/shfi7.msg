#BRICK IN THE WALL
#..................... By Jinx.
#NOTE: The '1000's are for female specific interaction.

#DESCRIPTION: ONLY ENABLED AFTER DUDE FLOAT HAS APPEARED.
{100}{}{Ловушек вы не нашли.}
{101}{}{Кладка здесь выглядит куда более ветхой, чем в других местах. Примените навык ловушек, чтобы узнать больше.}

#SCREEN MESSAGES
{102}{}{Приглушённые крики ужаса, эхом доносящиеся из канализации, говорят о том, что Луиджи ждало очень неприятное пробуждение.} #Given if Dude is topside '22:00' when the rats break through the wall. +50xp, -4 Karma.
{103}{}{Ну и больной же вы человек.} #Given if Dude stays and watches Luigi being killed by the rats. +50xp, -8 Karma.
{105}{}{Луиджи Сантьяго мёртв.}

#FLOATS: APPEARS OVER DUDE IF PER:>=7 OR PERK: AWARENESS. WALL PIECE CAN NOW BE INTERACTED WITH.
{110}{}{[Кирпичи в стене над самодельной кроватью выглядят куда более ветхими, чем остальные...]}
{111}{}{Вам нужно применить навык ловушек к ветхой стене, чтобы узнать больше.}
{112}{}{Не трогай это!}
{113}{}{Отойди оттуда!}
{114}{}{Убери руки от этой чёртовой стены!}

#FLOATS: USED BY GIANT RATS AND PIG RATS AFTER KILLING LUIGI SANTIAGO.
{120}{}{*хрусть* *хрусть* *хрусть*}
{121}{}{*хлюп* *чав-чав-чав*}

#---NORMAL DUDE NODES---

#NODE_001: Used upon interaction with wall. Enabled after Dude has noticed the wall with PER:>=7 OR Perk: Awareness.
{200}{}{[Раствор между кирпичами в этой части стены выглядит куда более ветхим, чем в остальных. Если соскрести его, крысы с той стороны, скорее всего, проберутся сюда, приложив немного грызуньего усердия...]}
{201}{}{[Удалить раствор]} #Fade-out-fade-in screen. N002
{202}{}{[Не трогать стену]} #end

#NODE_002
{210}{}{[Раствор соскоблен, и кирпичи едва держатся на месте. Когда у грызунов начнётся их «ночная вечеринка», они, скорее всего, нанесут неприятный визит всякому, кто спит в самодельной кровати... Хотите подождать до ночи и посмотреть на вечеринку?]}
{211}{}{[Спрятаться и ждать]} #Fade-out-fade-in screen, placing Dude in the north-western corner of the dead end corridor. Forward game-time to '22:00'. N004.
{212}{}{[Уйти]} #end. Set greeting node to N003

#NODE_003
{220}{}{[Хотите спрятаться и дождаться нападения грызунов?]}
{221}{}{[Да. Спрятаться и ждать]} #Fade-out-fade-in screen, placing Dude in the north-western corner of the dead end corridor. Forward game-time to '22:00'. N004.
{222}{}{[Нет. Уйти]} #end

#NODE_004: Note that if Dude waits in the sewers outside of dialogue after sabotaging the wall, he/she will be placed in the north-western corner of the dead end corridor when the clock strikes '22:00' and this node is force-initiated.
{230}{}{[Вскоре после того, как Луиджи укладывается и начинает храпеть, кирпичи в стене тихонько выдвигаются, и крысы начинают бесшумно пробираться внутрь. Внезапно сквозь дыру прорывается вонючий свинокрыс и вцепляется Луиджи в лицо. Мужчина в панике кричит, пытаясь оторвать грызуна, а в дыру протискиваются ещё три крысы и бросаются ему на живот, грызя и царапая как одержимые. Жуткая сцена не длится и минуты: свинокрыс с хрустом перегрызает Луиджи яремную вену. Он отчаянно пытается уползти, отбиваясь от крыс, впившихся в его раны. Из темноты вы встречаетесь с ним взглядом, когда он сдаётся на милость ненасытных тварей.]}
{231}{}{[Закончить]} #Give Dude screen message '103'. Kill NPC Luigi Santiago. Place three Giant Rats and one Pig Rat at his corpse. The rats stay at the corpse and won't go hostile unless Dude actually attacks them first.

#---DUMBDUDE NODES---

#NODE_005: Used upon interaction with wall. Enabled after Dude has noticed the wall with PER:>=7 OR Perk: Awareness.
{300}{}{[Стена здесь кажется особенно «слабой». Может, помочь маленьким пушистикам пролезть, чтобы Луи-Джи не заметил?]}
{301}{}{[Осторожно соскрести серую штуку вокруг кирпичей]} #Fade-out-fade-in screen. N002
{302}{}{[Не трогать стену]} #end

#NODE_006
{310}{}{[Раствор соскоблен, и кирпичи едва держатся на месте. Когда Луи-Джи уснёт, а пушистики займутся своими ночными делами, они наверняка оценят ход, который вы для них открыли. Хотите подождать до ночи и посмотреть?]}
{311}{}{[Спрятаться и ждать]} #Fade-out-fade-in screen, placing DumbDude in the north-western corner of the dead end corridor. Forward game-time to '22:00'. N004.
{312}{}{[Уйти]} #end. Set greeting node to N003

#NODE_007
{320}{}{[Хотите спрятаться и дождаться, когда нападут пушистики?]}
{321}{}{[Да. Спрятаться и ждать]} #Fade-out-fade-in screen, placing DumbDude in the north-western corner of the dead end corridor. Forward game-time to '22:00'. N004.
{322}{}{[Нет. Уйти]} #end

#NODE_008: Note that if DumbDude waits in the sewers outside of dialogue after sabotaging the wall, he/she will be placed in the north-western corner of the dead end corridor when the clock strikes '22:00' and this node is force-initiated.
{330}{}{[Вскоре после того, как Луи-Джи укладывается и начинает храпеть, кирпичи в стене тихонько выдвигаются, и пушистики начинают бесшумно пробираться внутрь. Внезапно сквозь дыру прорывается толстый розовый бесшёрстик и вцепляется Луи-Джи в лицо. Мужчина в панике кричит, пытаясь оторвать бесшёрстика, а в дыру протискиваются ещё три пушистика поменьше и бросаются ему на живот, грызя и царапая, будто ищут конфеты. Всё заканчивается довольно быстро: бесшёрстик с хрустом перегрызает Луи-Джи яремную вену. Он отчаянно пытается уползти, отбиваясь от пушистиков, вцепившихся в его кровавые внутренние проводочки. Когда всё кончено, внутри у вас что-то странно щекочет.]}
{331}{}{[Закончить]} #Give DumbDude screen message '103'. Kill NPC Luigi Santiago. Place three Giant Rats and one Pig Rat at his corpse. The rats stay at the corpse and won't go hostile unless DumbDude actually attacks them first.
