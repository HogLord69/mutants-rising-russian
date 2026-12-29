"""Make the public copy (work/public) and the release zip (work/release). Leaves out the mod's English text; neutral wording goes into work/out."""
import os,shutil,json,re,glob,zipfile
P=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))+'/'; D=P+'work/public/'; V='1.0'
for x in os.listdir(D) if os.path.exists(D) else []:
    if x!='.git': (shutil.rmtree if os.path.isdir(D+x) else os.remove)(D+x)
os.makedirs(D+'work/out',exist_ok=True)
for x in('README.md','STYLE.md','core_glossary.txt','.gitattributes','edits.json','neutral.json','overrides.json','scripts_ru.json'): shutil.copy(P+x,D+x)
for x in('tools','extras','files'): shutil.copytree(P+x,D+x,ignore=shutil.ignore_patterns('__pycache__'))
open(D+'.gitignore','w').write('build/\n__pycache__/\nsource/\nwork/*\n!work/out/\n')
N=json.load(open(P+'neutral.json',encoding='utf8')); c=0
for f in glob.glob(P+'work/out/b[0-9][0-9][0-9].txt'):
    n=None; o=[]
    for l in open(f,encoding='utf-8-sig'):
        if l.startswith('### '): n=l[4:].split('|')[0].strip().lower()
        m=re.match(r'(\d+) ',l)
        if m and m[1] in N.get(n,{}): l=m[1]+' '+N[n][m[1]]+'\n'; c+=1
        o.append(l)
    open(D+'work/out/'+os.path.basename(f),'w',encoding='utf8',newline='\n').writelines(o)
print('neutral lines written',c,'of',sum(map(len,N.values())))
left=[(os.path.basename(f),l[:90].strip()) for f in glob.glob(D+'work/out/*') for l in open(f,encoding='utf8') if re.match(r'\d+ ',l) and not re.search('[А-Яа-яЁё]',l) and len(re.findall('[A-Za-z]{2,}',l))>3]
print('other non-Russian lines',len(left)); [print('  ',*x) for x in left]
shutil.copytree(P+'build/mr_russian',D+'release/mods/mr_russian'); open(D+'release/mods/mods_order.txt','w',newline='\r\n').write('mr\nmr_russian\n')
os.makedirs(P+'work/release',exist_ok=True); z=P+f'work/release/MutantsRising-1.0.1-Russian-v{V}.zip'
with zipfile.ZipFile(z,'w',zipfile.ZIP_DEFLATED,compresslevel=9) as Z:
    for r,_,F in os.walk(D+'release'):
        for f in F: a=os.path.join(r,f); Z.write(a,os.path.relpath(a,D+'release'))
print(os.path.basename(z),os.path.getsize(z),'files',len(zipfile.ZipFile(z).namelist()))
