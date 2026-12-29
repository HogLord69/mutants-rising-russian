#HAM RADIO
#..................... By Jinx.

#DESCRIPTION
{100}{}{Вы видите старую любительскую радиостанцию. Похоже, она ведёт передачу.} #Examine desc. if bullhorn is still active and ham radio has not been inactivated.
{101}{}{Вы видите старую любительскую радиостанцию. Она не работает.} #Examine desc. if bullhorn has been disabled or ham radio has been inactivated.

#SCREEN MESSAGES
{110}{}{Слава небесам, безумные проповеди смолкли!} #Given if ham radio is turned off and inactivated.

#FLOATS: IF DUDE TRIES TO INTERACT AFTER INACTIVATING HAM RADIO OR DISABLING BULLHORN
{120}{}{Радиостанция уже отключена.}

#---DUDE NODES---

#NODE_001: Ham radio is 'active' and can be interacted with.
{200}{}{[Радиостанция тихо гудит. Похоже, она передаёт записанное сообщение через рупор на городской площади.]}
{201}{}{[Выключить её]} #Dude receives screen message '110' and +15xp. Set ham radio to inactive. end.
{202}{}{[Не трогать]} #end.

#---DUMBDUDE NODES---

#NODE_002: Ham radio is 'active' and can be interacted with.
{300}{}{[Радиостанция тихо гудит. Похоже, она передаёт записанное сообщение через рупор на городской площади.]}
{301}{}{[Щёлкнуть переключателем «заткнись»]} #Repair:>=25/Science:=>25. DumbDude receives screen message '110' and +15xp. Set ham radio to inactive. end.
{302}{}{[Лупить по ней, пока не заткнётся]} #DumbDude receives screen message '110'. Set ham radio to inactive. end.
{303}{}{[Не трогать]} #end.
