"""Lines the translators left in English (sexual content with minors / unclear age / coercion) get neutral Russian wording -> neutral.json"""
import glob,re,os,json,collections,check
P=check.P; O={}; st=collections.Counter(); left=[]
KEEP={'elkoc23','lvc123','lvc6','lvc90','khansc35','groomc15','ncrc4'}  # deliberate French, Spanish, Chinese, Latin
for f in sorted(glob.glob(P+'out/b[0-9][0-9][0-9].txt')):
    b=os.path.basename(f)
    if int(b[1:4])==0 or int(b[1:4])>=139: continue
    raw={}; n=None
    for l in open(P+'in/'+b,encoding='utf8'):
        if l.startswith('### '): n=l[4:].split('|')[0].strip(); continue
        m=re.match(r'(\d+) \[([^\]]*)\] (.*)',l)
        if m: raw.setdefault((n,int(m[1])),(m[2],m[3]))
    for (n,i),t in check.rd(f,0)[0].items():
        tag,en=raw.get((n,i),('','')) 
        if n in KEEP or re.search('[А-Яа-яЁё]',t) or t.strip()!=en.strip() or not re.search('[a-z]{3}',en): continue
        e=en.lower(); opt='P' in tag
        if opt:
            if re.search(r'\[?(leave|walk away)|\bbye\b|goodbye|gotta go|get going|\bleave\b',e): r='[Уйти.]'
            elif re.search(r'attack|\bkill\b|\bdie\b|\bpunch',e): r='[Угрожать.]'
            elif re.search(r'\$|how much|\bpay\b|\bmoney|\bcaps',e): r='[Заговорить о деньгах.]'
            elif re.search(r"^\W*(no\b|nah|never|not |i don't|stop|sorry|forget)",e): r='[Отказаться.]'
            elif re.search(r"^\W*(yes|yeah|sure|ok|alright|fine|deal|of course)",e): r='[Согласиться.]'
            elif e.rstrip(' ]').endswith('?'): r='[Задать вопрос.]'
            else: r='[Продолжить.]'
        elif 'F' in tag: r='...'
        elif 'D' in tag: r='Вы ничего не добились.' if False else 'Сцена опущена.'
        else: r='[Сцена опущена.]'
        O.setdefault(n,{})[i]=(r,tag); st[r]+=1; left.append((n,i,tag))
src={os.path.basename(x)[:-8].lower():x for x in glob.glob(P+'ssl/*.ssl')}; lst=[l.split('.')[0].strip().lower() for l in open(P+'int/scripts.lst',encoding='cp1252')]
for n,d in O.items():   # choices of one node must differ
    if n not in src: continue
    for body in re.split(r'\nprocedure ',open(src[n],encoding='cp1252').read()):
        seen={}
        for m in re.finditer(r'giq_option\(-?\d+, %d, (\d+)'%(lst.index(n)+1),body):
            i=int(m[1])
            if i not in d or i in seen: continue
            r=d[i][0]; base=re.sub(r' \(\d\)\.\]$','.]',r); c=sum(v==base for v in seen.values()); seen[i]=base
            if c: d[i]=(base[:-2]+f' ({c+1}).]',d[i][1])
json.dump({n:{str(i):r for i,(r,_) in d.items()} for n,d in O.items()},open(P+'../neutral.json','w',encoding='utf8'),ensure_ascii=False,indent=1)
if __name__=='__main__':
    print(sum(st.values()),st); print({n:len(d) for n,d in O.items()}); print([x for x in left if x[2] in('?','')][:40])
