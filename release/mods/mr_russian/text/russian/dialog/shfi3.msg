#SHUFFLESTOP GENERATOR
#..................... By Jinx.
#NOTE: Dude can use Repair on the generator directly rather than interacting with it. Skill:Repair:>=50 needed. Disable dialogue interaction with generator. Activate lights in Shufflestop. Set 'SantiagoSafe' to use greeting node 'N002' if not unlocked yet. Give Dude screen message '101'.

#DESCRIPTION
{100}{}{Вы видите генератор Шаффлстопа.}

#SCREEN MESSAGES
{101}{}{Вы вернули мёртвому городу дар света.} #Given if Dude re-activates the generator with Repair. +25xp.
{102}{}{Вы какое-то время возитесь с генератором, но получаете только досаду и несколько жгучих ударов током.}
{103}{}{Он уже работает на полную мощность.}
{104}{}{Инструменты тут мало помогут. Вам нужно применить сам навык ремонта.}

#---NORMAL DUDE NODES---

#NODE_001
{200}{}{[Генератор негромко гудит. Он явно выдаёт не ту мощность, на которую рассчитан.]}
{201}{}{[Попытаться полностью запустить генератор и снова подать ток во весь город.]} #Skill:Repair:<=49. Fade-out-fade-in screen. Forward time 10 minutes. N002
{202}{}{[Попытаться полностью запустить генератор и снова подать ток во весь город.]} #Skill:Repair:>=50. Fade-out-fade-in screen. Forward time 10 minutes. N003
{203}{}{[Не трогать генератор.]} #end

#NODE_002
{210}{}{[Вы какое-то время возитесь с генератором, но получаете только досаду и несколько жгучих ударов током.]}
{211}{}{[Не трогать генератор.]} #end

#NODE_003
{220}{}{[Вам удаётся перенаправить энергию в генераторе и вернуть его на полную мощность. Он издаёт тёплый громкий гул, а в проводах, которыми давно не пользовались, раздаётся несколько хлопков: по ним снова побежал ток.]}
{221}{}{[Закончить]} #Disable dialogue interaction with generator. Activate lights in Shufflestop. Set 'SantiagoSafe' to use greeting node 'N002' if not unlocked yet. Give Dude screen message '101'. end.

#---DUMBDUDE NODES---

#NODE_004
{230}{}{[Большая железная штуковина что-то бормочет вам. Она не рычит, как большие железные штуковины дома. Может, она болеет?]}
{231}{}{[Покопаться внутри и посмотреть, всё ли «выглядит как надо».]} #Skill:Repair:<=49. Fade-out-fade-in screen. Forward time 10 minutes. N006
{232}{}{[Покопаться внутри и посмотреть, всё ли «выглядит как надо».]} #Skill:Repair:>=50. Fade-out-fade-in screen. Forward time 30 minutes. N007
{233}{}{[Стукнуть её, как дядя Майк стучал по тем, что дома.]} #Disable option after one use. N005
{234}{}{[Не трогать.]} #end

#NODE_005
{240}{}{[Вы только разбиваете костяшки и оставляете на штуковине небольшую вмятину.]}
{241}{}{[Покопаться внутри и посмотреть, всё ли «выглядит как надо».]} #Skill:Repair:<=49. Fade-out-fade-in screen. Forward time 10 minutes. N006
{242}{}{[Покопаться внутри и посмотреть, всё ли «выглядит как надо».]} #Skill:Repair:>=50. Fade-out-fade-in screen. Forward time 30 minutes. N007
{243}{}{[Не трогать.]} #end

#NODE_006
{250}{}{[Вы какое-то время копаетесь внутри штуковины, но получаете только досаду и несколько жгучих ударов током.]}
{251}{}{*Уррх*! Глупая железная штуковина! [Уйти.]} #end

#NODE_007
{260}{}{[Вы долго перекладываете кабели и провода внутри большой железной штуковины, пока она не становится совсем как те, что дома, и у вас получается. Она какое-то время чихает, потом начинает выть и рычать, раздаётся несколько хлопков, и её «болезнь» проходит.]}
{261}{}{[Закончить]} #Disable dialogue interaction with generator. Activate lights in Shufflestop. Set 'SantiagoSafe' to use greeting node 'N006' if not unlocked yet. Give DumbDude screen message '101'. end.
