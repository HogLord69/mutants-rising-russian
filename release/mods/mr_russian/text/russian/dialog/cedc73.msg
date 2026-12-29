#########################################################################################
# This is the dialogue file for Brotherhood Outfitter, the Cedar City Merchant (CEDC73)	#
# This file is written for Fallout 2 total conversion mod, Mutants Rising by skye sken	#
#########################################################################################

# SPECIFIC SCRIPTING

# This critter should be located in the welcoming building on the entrance level to Cedar City, in the warehouse connected to Weathers' office
# Appearance is male in combat armor (no weapon out, but can an advanced weapon in pocket for engagements, unpickpocketable?)
# Sells high tier energy weapons, big guns, unarmed, melee, tech, ammo and other gear for outrageous prices (highest prices in game)
# Will only buy back high technology items, so you can barter with him only with such items
# If possible, he will have a large amount of caps which should regenerate every month, but he doesn't take them back in trade?
# Doesn't do trade with Dude who is under level 6, responds with floats instead


# NPC DESCRIPTIONS & QUEST MESSAGES

{100}{}{Вы видите торговца Братства Стали.}
{101}{}{Вид у него бывалый: похоже, он немало повидал и теперь доволен непыльной торговой работёнкой.}


# FLOATS

# pickpicket failure
{150}{}{Охрана!}

# not selling (if dude was cast out of Brotherhood)
{160}{}{Покиньте помещение.}
{161}{}{Мы больше не будем вести с вами дел.}
{162}{}{Уходите.}

# float responses if player is under level 6
{170}{}{Не похоже, что мы сможем иметь дело.}
{171}{}{Возвращайся, когда найдёшь что-нибудь ценное, детка.}
{172}{}{Только серьёзные клиенты.}
{173}{}{Ничего не трогать.}
{174}{}{Наберитесь опыта и возвращайтесь.}


# DIALOGUE

#node001
{200}{}{Добро пожаловать в хранилище Братства, чужеземец. Мы покупаем технику, если она у вас при себе.} #if Dude is not part of the BoS
{201}{}{Рад вас видеть, послушник. Есть ли у вас техника, которую вы хотели бы сдать на наши склады?} #if Dude is an initiate
{202}{}{Добрый день, рыцарь. Можем принять у вас технику, если пожелаете.} #if Dude is a knight
{203}{}{Добрый день, сэр. Желаете сдать какую-нибудь технику в наше хранилище?} #if Dude is a paladin
{204}{}{Давайте посмотрим. [Торговать]} #start trade, then go to node002
{205}{}{Неважно.} #end
{206}{}{Лана [Торговать]} #dumb: start trade, then go to node002
{207}{}{Ага.} #dumb: end

#node002
{210}{}{Приносите нам любую технику, какую раздобудете, и мы дадим за неё лучшую цену.} #if Dude is not part of the BoS
{211}{}{Братство непобедимо.} #if Dude is part of the BoS
{212}{}{Давайте ещё поторгуем.} #start trade again, then return to this node after
{213}{}{Моя торговать, пажалста.} #dumb: start trade again, then return to this node after
{214}{}{[Уйти]} #end