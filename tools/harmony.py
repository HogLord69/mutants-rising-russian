"""One spelling per name in dialogue, interface and subtitles. fix(kind, file, id, english, russian) -> russian"""
import re
R=[ # (english must match, russian pattern, replacement)
('Hastings','Хастингс','Гастингс'),('Tandi','Тэнди','Танди'),('Monzol','Монцол','Монзол'),('Milo','Майло','Мило'),('Zetterstrom','Зеттерстром','Зеттерстрём'),('Estrade','Эстрейд','Эстраде'),
('Latoja','Латоха','Латойя'),('Broken Hills','Брокен-Хиллз','Броукен-Хиллс'),('PoseidoNet','Посейдон-Нет','ПосейдоНет'),('GAX','ГАКС(а|у|ом|е)?','GAX'),
('Bolter|Balls Out','Яйца наголо','Яйца Наружу'),('Ghoul','«Золото гулей»','«Золото гуля»'),("Earls","Графья","Графы"),('Pounder','Долбило','Долбила'),
('Rook',r'\bЛадья\b','Рук'),('Floater','Поплавок','Летун'),('Floater','поплавок','летун'),('Squatter','Скваттер','Сквоттер'),('Cravitz','Тони Кравиц','Трой Кравиц'),
('Pus','доктора Пуса','доктора Гноя'),('Pus','доктор Пус','доктор Гной'),('Greeter','зазывалы','встречающие'),('Greeter','зазывала','встречающий'),
('Tusk',r'\bКлыку\b','Бивню'),('Tusk',r'\bКлык\b','Бивень'),("Jesus Mordino",r"Лил' Иисусу",'Малышу Хесусу'),('Little Jesus','Маленький Иисус','Малыш Хесус'),
('Frenzywater','Варево «Бешеная вода»','Варево «Фрэнзи-вода»'),('Frenzywater','одно «Бешеное варево»','одну «Фрэнзи-воду»'),('Frenzywater','Бешеное варево','Фрэнзи-вода'),
('HemoStop','ГемоСтоп','Гемостоп'),('Trauma Pack','Противошоковый пакет','Травмапакет'),('Trauma [Pp]ack|trauma pack','перевязочный пакет','травмапакет'),
('Outdoorsman','«Натуралист»|«Скиталец»','«Выживание»'),('Outdoorsman','в скитальце','в выживании'),('Outdoorsman',r'\bПриродой\b','Выживанием'),('Outdoorsman',r'\b(Природа|Природу)\b','Выживание'),('Outdoorsman',r'\bПрироде\b','Выживанию'),('Outdoorsman',r'\bПрироды\b','Выживания'),
('Grease',r'Смажь и езжай|Смазка на ходу','Смазал и поехал'),('Grease',r'«Смазку на ходу»','«Смазал и поехал»'),('Grease','«Смазка» (?:на|«на) ходу»?','«Смазал и поехал»'),
('Wattz',r'Ваттц|Ваттс|Уоттс','Wattz'),('Wattz','Wattz Электроникс','Wattz Electronics'),
('hidden girl',r'\b([Пп]о)?([Тт])айны(х|е|м|ми) (?:девоч|девуш)(ек|ках|ками|кам|ки)\b',lambda m:('Т' if (m[1] or m[2])[0].isupper() else 'т')+'айны'+m[3]+' девуш'+m[4]),
('Charisma',r'\bОбаяние\b','Харизма'),('Charisma',r'\bОбаяния\b','Харизмы'),('Charisma',r'\bОбаянию\b','Харизме'),('Charisma',r'\bОбаянием\b','Харизмой'),('Charisma',r'\bОбаянии\b','Харизме'),
('Den\\b','в Дыре\\b','в Дене'),
]
R=[(re.compile(a,re.I if a.islower() else 0),re.compile(b),c) for a,b,c in R]
X={} # exact edits: (file, id): [(old, new)]
try:
    import json,os
    for k,v in json.load(open(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))+'/edits.json',encoding='utf8')).items(): f,i=k.rsplit(':',1); X[(f,int(i))]=v
except FileNotFoundError: pass
def fix(k,f,i,e,r):
    for a,b,c in R:
        if a.search(e): r=b.sub(c,r)
    for o,n in X.get((f.lower(),i),[]):
        if o not in r: print('EDIT NOT FOUND',f,i,o,'|',r[:150])
        r=r.replace(o,n)
    return r
