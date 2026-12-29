"""python tools/check.py 012 013 : compare work/out batches with work/in."""
import re,sys,os
sys.stdout.reconfigure(encoding='utf8')
P=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))+'/work/'
def rd(p,tagged):
    o={};f=None;ds=[]
    for l in open(p,encoding='utf-8-sig').read().split('\n'):
        l=l.rstrip('\r')
        if l.startswith('####') or not l.strip(): continue
        if l.startswith('### '): f=l[4:].split('|')[0].strip().replace('.msg',''); continue
        m=re.match(r'(\d+) \[([^\]]*)\] (.*)' if tagged else r'(\d+) (.*)',l)
        if not m: ds.append('не разобрана строка: '+l[:80]); continue
        k=(f,int(m[1]))
        if k in o: ds.append(f'повтор {k}')
        o[k]=m[m.lastindex]
    return o,ds
TOK=re.compile(r'%[ds]|<[^<>]+>')
def check(b):
    a,_=rd(P+f'in/b{b}.txt',1); q=P+f'out/b{b}.txt'
    if not os.path.exists(q): return ['нет файла out']
    r,e=rd(q,0)
    e+=[f'пропущено {k}: {a[k][:60]}' for k in a if k not in r]+[f'лишнее {k}' for k in r if k not in a]
    for k in a:
        if k not in r: continue
        s,t=a[k],r[k]
        if sorted(TOK.findall(s))!=sorted(TOK.findall(t)): e.append(f'{k} метки: {t[:80]}')
        z=t.encode('cp1251','ignore').decode('cp1251')
        if z!=t: e.append(f'{k} вне Windows-1251: '+' '.join(sorted(set(t)-set(z))))
        if '{' in t or '}' in t: e.append(f'{k} фигурные скобки')
        if re.match(r'\[(N|P|Pd|F|D|\?|\+/\w+)\] ',t): e.append(f'{k} осталась служебная метка')
        w=re.findall(r'[a-z]{3,}',re.sub(r'<[A-Z]+>','',t))
        if len(w)>=3 or (not re.search('[А-Яа-яЁё]',t) and re.search('[a-z]{3,}',s)): e.append(f'{k} английский текст? {t[:80]}')
        if s.count('\\n')!=t.count('\\n'): e.append(f'{k} число \\n')
        if len(s)>60 and not 0.45<len(t)/len(s)<2.2: e.append(f'{k} подозрительная длина: {s[:50]} -> {t[:50]}')
    return e
if __name__=='__main__':
    for b in sys.argv[1:]:
        e=check(b); print(b,'OK' if not e else f'{len(e)} замечаний'); [print('  ',x) for x in e[:60]]
