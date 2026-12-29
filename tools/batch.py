"""Cut the English text into work/in batches. python batch.py names | rest"""
import glob,re,collections,os,json,sys,struct,pickle
import fymsg
P=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))+'/'; MR='F:/MutantsRising/MutantsRising/mods/mr/'
tm=pickle.load(open(P+'work/tm.pkl','rb'))[0]
one=lambda t:re.sub(r'\s*\r?\n\s*',r'\\n',t.strip()); key=lambda t:' '.join(t.split())
os.makedirs(P+'work/in',exist_ok=True); os.makedirs(P+'work/out',exist_ok=True)
def ui(n,skip=()):
    seen=set();L=[]
    for i,_,t,_,_ in fymsg.read(P+'source/english/game/'+n+'.msg')[1]:
        k=key(t)
        if not re.search('[A-Za-z]',k) or k in tm or k in seen or k in skip: continue
        seen.add(k); L.append(f'{i} [U] {one(t)}')
    return L
def names():
    s=ui('scrname'); done={l.split('] ',1)[1] for l in s}
    files=[('scrname','',s),('pro_crit','',[l for l in ui('pro_crit') if l.split('] ',1)[1] not in done])]
    open(P+'work/in/b000.txt','w',encoding='utf8',newline='\n').write(''.join(f'### {n}\n'+'\n'.join(L)+'\n' for n,_,L in files))
    print([len(L) for _,_,L in files],os.path.getsize(P+'work/in/b000.txt'))
if sys.argv[1]=='names': names(); sys.exit()
import check
nm=check.rd(P+'work/out/b000.txt',0)[0]
lst=[l.split('.')[0].strip().lower() for l in open(P+'work/int/scripts.lst',encoding='cp1252')]
tag=collections.defaultdict(lambda:collections.defaultdict(set))
CALL=re.compile(r'(giq_option|gsay_reply|gsay_option|gsay_message|float_msg|display_msg)\((.*)'); PAIR=re.compile(r'(?<![\w.])(\d{1,5}), (?:(\d{2,5})\b|random\((\d+), (\d+)\))')
for f in glob.glob(P+'work/ssl/*.ssl'):
    for ln in open(f,encoding='cp1252',errors='replace'):
        m=CALL.search(ln)
        if not m: continue
        fn,a=m[1],m[2]; iq=0
        if fn=='giq_option':
            q=re.match(r'(-?\d+), ',a); iq=int(q[1]) if q else 0; a=a[q.end():] if q else a
        for p in PAIR.finditer(a):
            k=int(p[1])-1
            if not 0<=k<len(lst): continue
            ids=[int(p[2])] if p[2] else range(int(p[3]),min(int(p[4]),int(p[3])+200)+1)
            t={'giq_option':'Pd' if iq<0 else 'P','gsay_option':'P','gsay_reply':'N','gsay_message':'N','float_msg':'F','display_msg':'D'}[fn]
            for i in ids:
                tag[lst[k]][i].add(t)
                if ' + ' in a and 'message_str' in a: tag[lst[k]][i].add('+')
sex=collections.defaultdict(collections.Counter)
for k in glob.glob(MR+'proto/critters/*.pro'):
    b=open(k,'rb').read()
    if len(b)<184: continue
    sid=struct.unpack('>i',b[28:32])[0]; g=struct.unpack('>i',b[180:184])[0]
    if sid>0 and g in(0,1): sex[(sid&0xffffff)][g]+=1
sn={i:key(t) for i,_,t,_,_ in fymsg.read(P+'source/english/game/scrname.msg')[1]}
def ru(i):
    t=sn.get(i,'')
    for (f,j),v in nm.items():
        if f=='scrname' and sn.get(j)==t: return v
    return tm[t].most_common(1)[0][0] if t in tm else ''
idx={n:i for i,n in reversed(list(enumerate(lst)))}; files=[]
for f in sorted(glob.glob(P+'source/english/dialog/*.msg')):
    n=os.path.basename(f)[:-4].lower(); seen=set(); L=[]
    for i,_,t,_,_ in fymsg.read(f)[1]:
        s=one(t)
        if not re.search('[A-Za-z]',s) or s in seen: continue
        seen.add(s); L.append(f"{i} [{'/'.join(sorted(tag[n].get(i,()))) or '?'}] {s}")
    if not L: continue
    i=idx.get(n); h=''
    if i is not None:
        g=sex.get(i) or {}; w='м' if g.get(0,0)>g.get(1,0) else 'ж' if g.get(1,0)>0 else '?'
        h=f" | {sn.get(i+101,'')} = {ru(i+101)} | пол по прототипу: {w}"
    files.append((n,h,L))
seen=set()
for n in ('map','worldmap','quests','editor','trait','perk','skill','stat','misc','proto','item','intrface','options','lsgame','custom','pro_misc','pro_tile','pro_wall','combat','pipboy','pro_item','pro_scen','combatai','cmbatai2'):
    L=[l for l in ui(n) if l.split('] ',1)[1] not in seen]; seen|={l.split('] ',1)[1] for l in L}
    if L: files.append((n,' | интерфейс',L))
cuts=[]
for f in sorted(glob.glob(P+'source/english/cuts/*')):
    b=os.path.basename(f); L=[]
    for m in re.finditer(r'^(\d+):[ \t]*(.*\S)',open(f,encoding='cp1252').read(),re.M):
        if re.search('[A-Za-z]',m[2]): L.append(f'{m[1]} [N] {m[2]}')
    if L: cuts.append((b,' | субтитры и финальные слайды, голос рассказчика',L))
files+=cuts
B=[];cur=[];sz=0;MAX=38000
def flush():
    global cur,sz
    if cur: B.append(cur); cur=[]; sz=0
for n,h,L in files:
    tot=sum(map(len,L))
    if sz and sz+tot>MAX*1.15: flush()
    part=[]
    for l in L:
        if sz>MAX and tot>MAX*1.15: cur.append((n,h,part)); part=[]; flush()
        part.append(l); sz+=len(l)
    cur.append((n,h,part))
    if sz>MAX*.9: flush()
flush()
EN={}
for (f,i),v in nm.items():
    src=sn if f=='scrname' else None
    if src: EN[src.get(i,'')]=v
core=open(P+'core_glossary.txt',encoding='utf8').read().lower(); tc=collections.Counter()
for k,b in enumerate(B,1):
    body='\n'.join(f'### {n}{h}\n'+'\n'.join(L) for n,h,L in b)
    g=sorted(f'{e}={r}' for e,r in EN.items() if len(e)>2 and e[0].isupper() and re.search(r'\b'+re.escape(e)+r'\b',body) and e.lower()+' = ' not in core)
    open(P+f'work/in/b{k:03}.txt','w',encoding='utf8',newline='\n').write('#### ИМЕНА ИЗ ИНТЕРФЕЙСА (подсказка): '+'; '.join(g)+'\n'+body+'\n')
    for _,_,L in b:
        for l in L: tc[re.search(r'\[(.*?)\]',l)[1]]+=1
s=[os.path.getsize(P+f'work/in/b{k:03}.txt') for k in range(1,len(B)+1)]
print('batches',len(B),'sizes',min(s),max(s),'lines',sum(tc.values()),tc.most_common(14)); json.dump([[n for n,_,_ in b] for b in B],open(P+'work/batches.json','w'))
