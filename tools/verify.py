"""Built files against English: same ids, audio, tokens, edges; cp1251; no leftover English; string sizes."""
import glob,os,re,collections,fymsg
P=os.path.dirname(os.path.dirname(os.path.abspath(__file__))).replace('\\','/')+'/'; T=P+'build/mr_russian/text/russian/'; bad=collections.defaultdict(list); n=0
TK=re.compile(r'%[a-z]')
for f in sorted(glob.glob(P+'source/english/dialog/*.msg')+glob.glob(P+'source/english/game/*.msg')+glob.glob(P+'source/fallout2/*.msg')):
    b=os.path.basename(f).lower(); s='game' if '/game' in f.replace(os.sep,'/') else 'dialog'; g=T+s+'/'+b
    if b in('gvar.msg','mvar.msg'): continue
    if not os.path.exists(g): bad['missing file'].append(b); continue
    te,E=fymsg.read(f); tr,R=fymsg.read(g,'cp1251'); n+=len(R)
    if [x[:2] for x in E]!=[x[:2] for x in R]: bad['ids'].append(b); continue
    if te.count('{')!=tr.count('{') or te.count('}')!=tr.count('}'): bad['braces'].append(b)
    for x,y in zip(E,R):
        a,c=x[2],y[2]
        if sorted(TK.findall(a))!=sorted(TK.findall(c)): bad['tokens'].append((b,x[0],TK.findall(a),TK.findall(c)))
        if bool(a.strip())!=bool(c.strip()): bad['blank'].append((b,x[0],a[:30],c[:30]))
        if a[:1].isspace()!=c[:1].isspace() or a[-1:].isspace()!=c[-1:].isspace(): bad['edge space'].append((b,x[0]))
        if '\ufffd' in c or '?' in c and '?' not in a and re.search(r'\w\?\w',c): bad['odd character'].append((b,x[0],c[:60]))
        if re.search('[a-z]{3}',a) and not re.search('[А-Яа-яЁё]',c): bad['no Cyrillic'].append((b,x[0],c[:50]))
        elif len(re.findall(r'\b[a-z]{3,}\b',c))>=3: bad['English words'].append((b,x[0],c[:90]))
        w=re.findall(r'[А-Яа-яЁё]+[A-Za-z]+|[A-Za-z]+[А-Яа-яЁё]+',c)
        if w: bad['mixed alphabets'].append((b,x[0],w[:2]))
        if re.search(r'\[(?:N|P|Pd|F|D|U|\?)(?:/[^\]]*)?\]',c): bad['tag left'].append((b,x[0],c[:40]))
        if len(c)>1000: bad['very long'].append((b,x[0],len(c),len(a)))
print('lines',n)
for k,v in bad.items(): print(k,len(v),v[:40])
for f in glob.glob(P+'source/english/cuts/*'):
    a=open(f,encoding='cp1252').read(); c=open(T+'cuts/'+os.path.basename(f),encoding='cp1251').read(); r=re.compile(r'^\d+(?=:)',re.M)
    if r.findall(a)!=r.findall(c): print('subtitle frames',f)
    if re.search(r'[a-z]{4,} [a-z]{3,}',c): print('subtitle English',os.path.basename(f),re.search(r'.{0,20}[a-z]{4,} [a-z]{3,}.{0,30}',c)[0])
