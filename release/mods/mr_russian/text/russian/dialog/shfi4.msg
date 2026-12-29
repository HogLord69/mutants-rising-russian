#SANTIAGO SAFE
#..................... By Jinx.
#NOTE: The safe can be unlocked with Electronic Lockpicks and Skill:Lockpick:=>80. Awards +50xp.

#DESCRIPTION
{100}{}{Вы видите прочный стенной сейф.}
{101}{}{На стенном сейфе есть панель доступа для ключ-карты.}

#SCREEN MESSAGES
{103}{}{Сейф открыт, а мастерски уложенная взрывчатка, похоже, ничего внутри не повредила.} #Given if Dude uses explosives to crack the safe open. All loot inside is available. Give Dude +25xp.
{104}{}{Сейф открыт, но, похоже, что-то взрывоопасное внутри добавило грохота, когда сработала взрывчатка...} #Given if Dude uses explosives to crack the safe open but fails the skill check. The x4 Flare Shells are not obtainable. Dude gets no xp.

{105}{}{Сейф уже открыт.}
{106}{}{У сейфа электронный замок. Обычными отмычками тут ничего не добиться.}
{107}{}{Без электронных отмычек вам не вскрыть замок этого сейфа.}
{108}{}{Открыть сейф не удалось.}
{109}{}{Вы успешно открыли сейф.}
{110}{}{Вы отпираете сейф ключ-картой.}
{111}{}{Во время боя этого сделать нельзя.}

#---NORMAL DUDE NODES---

#NODE_001: Used when Dude interacts with the safe before restoring power at the generator.
{200}{}{[У прочного стенного сейфа есть электрическая щель для ключ-карты. Похоже, открыть его невозможно: на него не подаётся питание.]}
{201}{}{[Прикрепить к сейфу связку динамита и поставить на 30 секунд.]} #Dude has item 'Dynamite' and Skill:Traps:=>40. N005
{202}{}{[Прикрепить к сейфу кусок пластиковой взрывчатки и поставить на 30 секунд.]} #Dude has item 'Plastic Explosives' and Skill:Traps:=>40. N005
{203}{}{[Прикрепить к сейфу связку динамита и поставить на 30 секунд.]} #Dude has item 'Dynamite' and Skill:Traps:=<39. N004
{204}{}{[Прикрепить к сейфу кусок пластиковой взрывчатки и поставить на 30 секунд.]} #Dude has item 'Plastic Explosives' and Skill:Traps:=<39. N004
{205}{}{[Не трогать сейф]} #end

#NODE_002: Used when Dude interacts with the safe after restoring power at the generator.
{210}{}{[У прочного стенного сейфа есть электрическая щель для ключ-карты. Питание восстановлено, и сбоку от панели доступа мигает маленький жёлтый огонёк.]}
{211}{}{[Использовать ключ-карту от сейфа]} #Dude has item 'Santiago_Safe_Keycard'. N003
{212}{}{[Прикрепить к сейфу связку динамита и поставить на 30 секунд.]} #Dude has item 'Dynamite' and Skill:Traps:=>40. N005
{213}{}{[Прикрепить к сейфу кусок пластиковой взрывчатки и поставить на 30 секунд.]} #Dude has item 'Plastic Explosives' and Skill:Traps:=>40. N005
{214}{}{[Прикрепить к сейфу связку динамита и поставить на 30 секунд.]} #Dude has item 'Dynamite' and Skill:Traps:=<39. N004
{215}{}{[Прикрепить к сейфу кусок пластиковой взрывчатки и поставить на 30 секунд.]} #Dude has item 'Plastic Explosives' and Skill:Traps:=<39. N004
{216}{}{[Не трогать сейф]} #end

#NODE_003
{220}{}{[Вы проводите ключ-картой по щели, и маленький жёлтый огонёк рядом с ней начинает мигать красным. Чуть погодя он загорается зелёным, и раздаётся пронзительный *бип*.]}
{221}{}{[Закончить]} #Safe is now unlocked and can be looted for x4 Flare Shells and 122$. Disable dialogue interaction with safe. end.

#NODE_004
{230}{}{[Вы успешно установили взрывчатку. Теперь, пожалуй, лучше отойти...]}
{231}{}{[Закончить]} #Remove item used and set the wall safe to blow in 1 minute. After explosion at wall safe the dialogue interaction is disabled and Dude can open it and loot the x4 Flare Shells and 122$. Give Screen message '103' upon explosion. end.

#NODE_005
{240}{}{[Вы установили взрывчатку, но вас терзает неприятное чувство, что что-то вы напутали. Менять уже поздно: пожалуй, лучше укрыться...]}
{241}{}{[Закончить]} #Remove item used and set the wall safe to blow in 20 seconds. After explosion at wall safe the dialogue interaction is disabled and Dude can open it and loot the 122$. Give Screen message '104' upon explosion. end.

#---DUMBDUDE NODES---

#NODE_006: Used when DumbDude interacts with the safe before restoring power at the generator.
{300}{}{[Прочный стенной сейф, похоже, застрял намертво, но рядом есть такая щель для карточки.]}
{301}{}{[Прикрепить к сейфу связку динамита и поставить на 30 секунд.]} #DumbDude has item 'Dynamite' and Skill:Traps:=>40. N009
{302}{}{[Прикрепить к сейфу кусок пластиковой взрывчатки и поставить на 30 секунд.]} #DumbDude has item 'Plastic Explosives' and Skill:Traps:=>40. N009
{303}{}{[Прикрепить к сейфу связку динамита и поставить на 30 секунд.]} #DumbDude has item 'Dynamite' and Skill:Traps:=<39. N010
{304}{}{[Прикрепить к сейфу кусок пластиковой взрывчатки и поставить на 30 секунд.]} #DumbDude has item 'Plastic Explosives' and Skill:Traps:=<39. N010
{305}{}{[Не трогать сейф]} #end

#NODE_007: Used when DumbDude interacts with the safe after restoring power at the generator.
{310}{}{[Прочный стенной сейф, похоже, застрял намертво, но рядом есть такая щель для карточки. Ещё рядом со щелью мигает маленький жёлтый огонёк.]}
{311}{}{Ага! У моя есть карточка! [Использовать ключ-карту от сейфа]} #DumbDude has item 'Santiago_Safe_Keycard'. N008
{312}{}{[Прикрепить к сейфу связку динамита и поставить на 30 секунд.]} #DumbDude has item 'Dynamite' and Skill:Traps:=>40. N009
{313}{}{[Прикрепить к сейфу кусок пластиковой взрывчатки и поставить на 30 секунд.]} #DumbDude has item 'Plastic Explosives' and Skill:Traps:=>40. N009
{314}{}{[Прикрепить к сейфу связку динамита и поставить на 30 секунд.]} #DumbDude has item 'Dynamite' and Skill:Traps:=<39. N010
{315}{}{[Прикрепить к сейфу кусок пластиковой взрывчатки и поставить на 30 секунд.]} #DumbDude has item 'Plastic Explosives' and Skill:Traps:=<39. N010
{316}{}{[Не трогать сейф]} #end

#NODE_008
{320}{}{[Вы проводите карточкой по щели, и маленький жёлтый огонёк рядом с ней начинает мигать красным. Чуть погодя он загорается зелёным, и раздаётся пронзительный *бип*.]}
{321}{}{Спасиб, мистер Карточка! [Закончить]} #Safe is now unlocked and can be looted for x4 Flare Shells and 122$. Disable dialogue interaction with safe. end.

#NODE_009
{330}{}{[Вы успешно установили взрывчатку. Теперь, пожалуй, лучше отойти...]}
{331}{}{Большой бум! [Закончить]} #Remove item used and set the wall safe to blow in 1 minute. After explosion at wall safe the dialogue interaction is disabled and DumbDude can open it and loot the x4 Flare Shells and 122$. Give Screen message '103' upon explosion. end.

#NODE_010
{340}{}{[Вы установили взрывчатку, но где-то в затылке вас гложет чувство, что вы что-то сделали не так. Менять уже поздно...]}
{341}{}{Большой бум? [Закончить]} #Remove item used and set the wall safe to blow in 20 seconds. After explosion at wall safe the dialogue interaction is disabled and DumbDude can open it and loot the 122$. Give Screen message '104' upon explosion. end.
