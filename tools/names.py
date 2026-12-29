"""For every English proper name: which Russian capitalised stems go with it. Lists names whose main stem misses many lines."""
import glob,re,os,collections,fymsg,sys
sys.stdout.reconfigure(encoding='utf8')
P=os.path.dirname(os.path.dirname(os.path.abspath(__file__))).replace('\\','/')+'/'
def load():
    for sub in('dialog','game'):
        for f in sorted(glob.glob(P+f'source/english/{sub}/*.msg')):
            n=os.path.basename(f)[:-4].lower()
            if n in('gvar','mvar'): continue
            g=P+f'build/mr_russian/text/russian/{sub}/{n}.msg'; r={i:t for i,_,t,_,_ in fymsg.read(g,'cp1251')[1]}
            for i,_,t,_,_ in fymsg.read(f)[1]: yield sub[0],n,i,' '.join(t.split()),' '.join(r.get(i,'').split())
if __name__=='__main__':
    L=list(load()); low=collections.Counter(w for x in L for w in re.findall(r"\b[a-z][a-z']+",x[3]))
    occ=collections.defaultdict(list); base=collections.Counter(); W=[]
    for k,x in enumerate(L):
        st={w[:4].lower() if len(w)>4 else w[:3].lower() for w in re.findall(r'[А-ЯЁ][а-яё]{2,}',x[4])}; W.append(st)
        for s in st: base[s]+=1
        for w in set(re.findall(r"\b[A-Z][a-z]{2,}\b",x[3])): occ[w].append(k)
    N=len(L); out=[]
    for w,K in occ.items():
        if len(K)<5 or low[w.lower()]>len(K)*.35: continue
        c=collections.Counter(s for k in K for s in W[k]); T=[(s,n) for s,n in c.most_common(12) if n/len(K)>6*base[s]/N and n>1]
        if not T: out.append((w,len(K),'-')); continue
        T=T[:5]; m=T[0][0]; rest=[k for k in K if m not in W[k]]
        if len(rest)>=max(2,len(K)*.04):
            c2=collections.Counter(s for k in rest for s in W[k]); alt=[(s,n) for s,n in c2.most_common(8) if n>1 and n/len(rest)>5*base[s]/N]
            if alt: out.append((w,len(K),T[0],alt[:4]))
    out.sort(key=lambda x:-x[1]); print(len(out))
    for o in out[:400]: print(o[0],o[1],o[2][0]+':'+str(o[2][1]) if o[2]!='-' else '-',' '.join(f'{a}:{b}' for a,b in (o[3] if len(o)>3 else [])),end=' | ')
