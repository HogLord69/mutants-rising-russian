"""scripts_ru.json -> build/scripts/*.int; decompiles the result and requires that only the strings changed."""
import json,os,glob,subprocess,re,sys
from intpatch import patch,P
D='F:/FOCMod/build/int2ssl/int2ssl.exe'; T=json.load(open(P+'scripts_ru.json',encoding='utf8')); O=P+'build/scripts/'; os.makedirs(O,exist_ok=True); os.makedirs(P+'work/tmp',exist_ok=True)
src={os.path.basename(f)[:-4].lower():f for f in glob.glob(P+'work/int/*.int')}; ok=0
for n,tr in T.items():
    f=src[n.lower()]
    try: r,un,slack=patch(open(f,'rb').read(),tr)
    except Exception as e: print('FAIL',n,e); continue
    q=O+os.path.basename(f); open(q,'wb').write(r); z=P+f'work/tmp/{n}.ssl'; subprocess.run([D,q,z],capture_output=True)
    a=open(P+'work/ssl/'+os.path.basename(f)+'.ssl','rb').read().decode('cp1252',errors='replace'); b=open(z,'rb').read().decode('cp1251',errors='replace')
    S=re.compile(r'"(?:[^"\\\n]|\\.)*"'); same=S.sub('""',a)==S.sub('""',b)
    good=all(x==y or tr.get(json.loads(x.replace('\\\'',"'")))==json.loads(y) for x,y in zip(S.findall(a),S.findall(b)))
    print(n,'ok' if same and good else 'DIFFERENT',same,good,'unused',un or '-'); ok+=same and good
print(ok,'of',len(T))
