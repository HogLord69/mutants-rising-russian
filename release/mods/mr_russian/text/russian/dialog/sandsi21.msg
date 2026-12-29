#########################################################################################
# This is the dialogue file for the Red Sands forcefield-disabling computer (SANDSI17).	#
# This .txt is written for Fallout 2 total conversion mod, Mutants Rising by skye sken	#
#########################################################################################

# Using explosives on this terminal and destroying it: shuts down all the force fields in the base


{100}{}{Вы видите компьютерный терминал, на вид рабочий.}
{101}{}{К нему подведено множество силовых кабелей.}

{102}{}{Терминал вспомогательных операций взрывается, отключая ближайшие силовые поля.} #ticker message if terminal broken with explosives - disables all force fields in the base
{103}{}{После устроенного вами взрыва терминал больше не работает.}

### DIALOGUE ###

#node001
{200}{}{Терминал вспомогательных операций ожидает команды.}
{201}{}{Снизить мощность силовых полей.} #node002
{204}{}{Подать питание на силовые поля.} #if force fields are set to red: node003
{206}{}{Выход.} #end

#node002 --> Set all force fieds in the base from yellow to red (so they can be walked through)
{210}{}{Снижение подачи энергии на силовые поля... ОШИБКА! Невозможно снизить мощность ниже 25%. Состояние силовых полей: минимальное.}
{211}{}{[Готово]} #end

#node003 --> Set all force fields in the base from red to yellow
{220}{}{Увеличение подачи энергии на силовые поля... УСПЕШНО! Состояние силовых полей: оптимальное.}
{221}{}{[Готово]} #end