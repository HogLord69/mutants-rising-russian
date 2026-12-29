#########################################################################################
# This is the dialogue file for a Brotherhood guard in the sewers of Cedar (ID???).	#
# This .txt is written for Fallout 2 total conversion mod, Mutants Rising by skye sken	#
#########################################################################################

# SPECIFIC SCRIPTING

# This file is used for all of the guards in the sewers, though only one of them should initiate proper dialogue.
# If Dude is not part of the brotherhood, the sentries will become hostile upon sight and shout warning floats.
# These guys should be clad in regular issue brotherhood combat armor. No one wants to take a powered armor down there.
# When the random wastelander wretch is approaching the guard hub, the sub-sergeant should wait until he's very close to the hub before he will initiate combat and shoot the guy to death, then initiate conversation calling Dude a coward.
# The sub-sergeant has no dialogue for dumb dude. He should use the same bored floats if Dude is an initiate, but has a special set of floats if Dude is a Knight or a Paladin.


# NPC DESCRIPTIONS & QUEST MESSAGES

{100}{}{Вы видите охранника Братства.}
{101}{}{Вид у него скучающий.}

{102}{}{Вы видите охранника Братства.}
{103}{}{Вид у неё скучающий.}

{104}{}{Вы видите охранника Братства.}
{105}{}{Он явно нервничает.}

{106}{}{Вы видите младшего сержанта Братства.}
{107}{}{Он того и гляди помрёт со скуки.}


# FLOATS

## when cleaning up bodies ##
{130}{}{Ох, не хочу я убирать этот бардак.}
{131}{}{Фу. Кажется, меня сейчас стошнит.}
{132}{}{И как мы их по лестнице поднимем?}
{133}{}{Интересно, нельзя просто свалить их за углом?}
{134}{}{Что-то не помню, чтобы я на такое подписывался.}

## Sub-sergeant talk to floats if Dude is a Knight or a Paladin ##
{140}{}{Поверить не могу, что таких, как вы, повышают... Да что там, вообще берут.}
{141}{}{Здесь не место для умственно отсталых.}
{142}{}{«Сэр».}
{143}{}{Глянешь на вас, на сам факт вашего существования, и вера в Братство так и тает.}
{144}{}{Хватит всё время ковырять в носу, ладно?}
{145}{}{Не понимайте мои слова буквально. Буквы-то вы знаете?}
{146}{}{Я бы доложил, да вряд ли вам это поможет.}
{147}{}{Значит, завели мутант и коготь смерти ребёночка, и... А, неважно.}
{148}{}{Вы вообще не понимаете, что делаете, да?}
{149}{}{Гляди, Мик! Этому идиоту и правда выдали силовую броню!} #if Dumb Dude has a powered armor on

## Alert floats for all guard types if Dude is not permitted inside the city but sneaks in and is seen ##
{150}{}{Тревога, посторонние! Тревога, посторонние!}
{151}{}{У нас тут крыса!}
{152}{}{Парни, внимание!}
{153}{}{Огонь!}
{154}{}{Стоять! Брось оружие, и всё кончится быстрее!}
{155}{}{Ещё один!}
{156}{}{Внимание! Чужаки!}
{157}{}{Очистить коридоры!}
{158}{}{Уходите! Этот туннель принадлежит Братству!}
{159}{}{Тут пора смывать!}

## Talk-to: Nervous bored guard: Dude is an initiate ##
{160}{}{Что это было?}
{161}{}{Что за жуткие звуки я всё время слышу?}
{162}{}{Скорей бы смена кончилась.}
{163}{}{У меня от этого места мурашки.}
{164}{}{В такой темноте толком не прицелишься...}
{165}{}{Надеюсь, опять ничего не засорится.}
{166}{}{Добрый день, коллега-послушник. Или сейчас ночь?}
{167}{}{Поговорите с младшим сержантом. Я здесь новенький.}
{168}{}{Ох и старая же эта канализация.}
{169}{}{Не принесёте мне из столовой пачку лапши?}

## Talk-to: Nervous bored guard: Dude is a knight / paladin ##
{170}{}{Э-э, д-д-да, сэр?}
{171}{}{Докладывать не о чем, сэр.}
{172}{}{Я... Эм... Тут всё очень тихо, сэр.}
{173}{}{Как у вас дела, сэр? То есть ничего, сэр. Простите. Сэр.}
{174}{}{Я тут никто, сэр. Младший сержант вон там, сэр.}
{200}{}{Я ничего не видел. Прошу, только не как Лэндона.} #if Landon killed by Joseph because dude ratted on him

## Talk-to: Bored guard: Dude is an initiate ##
{175}{}{Вот бы тут было повеселее.}
{176}{}{Моя смена ещё не кончилась, приятель.}
{177}{}{Из новеньких?}
{178}{}{Да ты ещё совсем зелень.}
{179}{}{*Зевает* Ну и скукотища тут.}
{180}{}{Когда уже можно будет ещё пострелять в этих доходяг?}
{181}{}{Младший сержант — мужик что надо. Он вон там, у баррикад.}
{182}{}{Кончится смена, завалюсь спать.}
{183}{}{Эх, поставили бы рыцари сюда автоматические турели, и нам бы не мучиться.}
{184}{}{Огонька не найдётся, друг?}

## Talk-to: Bored guard: Dude is a knight / paladin ##
{185}{}{В чём дело, сэр?}
{186}{}{Смир-НА!}
{187}{}{Докладывать не о чем, сэр.}
{188}{}{Стою на посту, сэр.}
{189}{}{Бодр и бдителен, сэр.}

## Pickpocket failed for all guards ##
{190}{}{Какого...} #hostile
{191}{}{Козёл поганый.} #hostile
{192}{}{Кто пустил к нам такое отродье?} #hostile

## Sub-sergeant says this when a desperate wastelander is sneaking closer to the barricade and Dude is supposed to shoot him
{193}{}{Вон один. Взять его, тигр.}

## Floats for the random dude that walks towards the hub after Dude agrees to shoot the next guy ##
## moved to CEDC61
{194}{}{Прошу вас, помогите нам...}
{195}{}{Мы так страдаем за стенами вашего города.}
{196}{}{Мне бы только немного еды.}
{197}{}{Не стреляйте! Я хочу договориться!}
{198}{}{Что мне сделать, чтобы меня впустили???}
{199}{}{У вас так много всего. Прошу вас.}


