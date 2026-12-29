"""work/out + translation memory + extras + files + scripts -> build/mr_russian (the add-on folder, cp1251)."""
import glob,os,re,sys,shutil,pickle,json,collections,subprocess,fymsg,check
sys.stdout.reconfigure(encoding='utf8')
P=check.P[:-5]; B=P+'build/mr_russian/'; T=B+'text/russian/'; MR='F:/MutantsRising/MutantsRising/mods/mr/'
one=lambda t:re.sub(r'\s*\r?\n\s*',r'\\n',t.strip()); key=lambda t:' '.join(t.split())
try: import harmony; fix=harmony.fix
except ImportError: fix=lambda k,f,i,e,r:r
SUB={'×':'x','\u2011':'-','\u2212':'-','\u2009':' ','\u202f':' ','\u2015':'—','é':'e','è':'e','ê':'e','ë':'e','á':'a','à':'a','â':'a','ä':'a','ñ':'n','ó':'o','ö':'o','ô':'o','í':'i','ï':'i','ú':'u','ü':'u','ç':'c','¿':'','¡':'','•':'•','\u0301':''}
bad=collections.Counter()
def enc(t):
    for a,b in SUB.items(): t=t.replace(a,b)
    for c in t:
        try: c.encode('cp1251')
        except UnicodeEncodeError: bad[c]+=1
    return t.encode('cp1251','replace')
def put(p,t): p=T+p; os.makedirs(os.path.dirname(p),exist_ok=True); open(p,'wb').write(enc(t))
tr=collections.defaultdict(dict)
for f in sorted(glob.glob(P+'work/out/b[0-9][0-9][0-9].txt')):
    for (n,i),t in check.rd(f,0)[0].items(): tr[n.lower()][i]=t.strip()
seq=collections.defaultdict(list)   # subtitles: a frame number may repeat, so keep the order
for f in sorted(glob.glob(P+'work/out/b1[45]?.txt')):
    n=None
    for l in open(f,encoding='utf-8-sig'):
        if l.startswith('### '): n=l[4:].split('|')[0].strip().lower()
        elif n and re.match(r'\d+ ',l): i,t=l.rstrip('\n').split(' ',1); seq[n].append((int(i),t.strip()))
tm=pickle.load(open(P+'work/tm.pkl','rb'))[0]
miss=collections.defaultdict(list); G={}; src={os.path.basename(f)[:-4].lower():f for f in glob.glob(P+'source/english/game/*.msg')}
for n,f in src.items():                       # interface lines translated anywhere are shared by all interface files
    for i,_,t,_,_ in fymsg.read(f)[1]:
        if i in tr[n]: G.setdefault(key(t),tr[n][i])
over=json.load(open(P+'overrides.json',encoding='utf8')) if os.path.exists(P+'overrides.json') else {}
neu=json.load(open(P+'neutral.json',encoding='utf8'))
for n,d in neu.items(): over[n]={**d,**over.get(n,{})}
shutil.rmtree(P+'build/mr_russian',ignore_errors=True)
def lines(n,f,kind,out):
    t,E=fymsg.read(f); o=[];pos=0;by={}
    for i,_,s,a,b in E:
        c=one(s)
        if not re.search('[A-Za-z]',c): continue
        r=over.get(n,{}).get(str(i))
        if r is None: r=tr[n].get(i) or by.get(c)
        if r is None and kind=='U':
            k=key(s); r=G.get(k) or (max(tm[k].items(),key=lambda x:x[1])[0] if k in tm else None)
        if r is None: miss[n].append((i,c)); continue
        by.setdefault(c,r); lead=s[:len(s)-len(s.lstrip())]; tail=s[len(s.rstrip()):]
        r=fix(kind,n,i,c,r)
        o+=[t[pos:a],lead+r.strip().replace('\\n','\r\n' if '\r\n' in s else '\n')+tail]; pos=b
    put(out,''.join(o)+t[pos:]); return len(E)
N=0
for f in sorted(glob.glob(P+'source/english/dialog/*.msg')+glob.glob(P+'source/fallout2/*.msg')): n=os.path.basename(f)[:-4].lower(); N+=lines(n,f,'D',f'dialog/{n}.msg')
for n,f in src.items():
    if n in('gvar','mvar'): put(f'game/{n}.msg',fymsg.read(f)[0]); continue
    N+=lines(n,f,'U',f'game/{n}.msg')
own={f.lower() for f in os.listdir(P+'extras/cuts')}
for f in glob.glob(P+'source/english/cuts/*'):
    b=os.path.basename(f); n=b
    if b.lower() in own: put('cuts/'+b,open(P+'extras/cuts/'+b.lower(),encoding='utf8').read()); continue
    o=[]; S=list(seq[n.lower()])
    for l in open(f,encoding='cp1252',newline='').read().split('\n'):
        m=re.match(r'^(\d+)(:[ \t]*)(.*\S)(\s*)$',l)
        if m and re.search('[A-Za-z]',m[3]):
            r=S.pop(0)[1] if S and S[0][0]==int(m[1]) else None
            if r is None: miss[n].append((int(m[1]),m[3]))
            else: l=m[1]+m[2]+fix('C',n,int(m[1]),m[3],r)+m[4]
        o.append(l)
    put('cuts/'+b,'\n'.join(o))
M=dict(l.rstrip('\n').split('=',1) for l in open(P+'extras/credits_map.txt',encoding='utf8') if '=' in l); q=lambda s:s.replace('\r','')
put('credits.txt','\r\n'.join(M.get(l.strip(),l.rstrip()) for l in q(open(P+'source/english/CREDITS.TXT',encoding='cp1252').read()).split('\n')))
Q=q(open(P+'source/english/QUOTES.txt',encoding='cp1252').read()); put('quotes.txt',(Q[:Q.index('@Quotes')]+open(P+'extras/quotes_body.txt',encoding='utf8').read()).replace('\n','\r\n'))
os.makedirs(B+'premade',exist_ok=True)
for f in os.listdir(P+'extras/premade'): open(B+'premade/'+f,'wb').write(enc(open(P+'extras/premade/'+f,encoding='utf8').read().replace('\n','\r\n')))
for f,e,r in(('combat','Cole','Коул'),('stealth','Marcea','Марсия'),('diplomat','Reid','Рид')):
    b=open([x for x in glob.glob(MR+'premade/*') if os.path.basename(x).lower()==f+'.gcd'][0],'rb').read(); c=b.upper().count(e.upper().encode()+b'\0')
    if c!=1: print('premade name',f,c); continue
    k=b.upper().index(e.upper().encode()+b'\0'); L=max(len(e),len(r)); assert not any(b[k+len(e):k+L+1]); open(B+f'premade/{f}.gcd','wb').write(b[:k]+r.encode('cp1251').ljust(L,b'\0')+b[k+L:])
for f in glob.glob(P+'files/font*'): shutil.copy(f,B)
shutil.copytree(P+'files/art',B+'art'); subprocess.run([sys.executable,P+'tools/scripts.py'],check=True,cwd=P+'tools',stdout=subprocess.DEVNULL); shutil.copytree(P+'build/scripts',B+'scripts')
print('lines',N,'files',sum(len(x[2]) for x in os.walk(B)),'missing',sum(map(len,miss.values())),'bad characters',dict(bad))
json.dump({k:v for k,v in miss.items()},open(P+'work/missing.json','w',encoding='utf8'),ensure_ascii=False,indent=0)
ui=[(n,i,t) for n,L in miss.items() if n in src for i,t in L]; print('interface missing',len(ui),[x for x in ui if x[0] in('scrname','map','editor','misc')][:15])
