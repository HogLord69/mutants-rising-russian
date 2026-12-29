"""Copy build/mr_russian into a Mutants Rising folder and switch it to Russian. python install.py "F:/MutantsRising/MutantsRising" """
import sys,os,shutil,re,filecmp
P=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))+'/build/mr_russian'; G=sys.argv[1]; D=G+'/mods/mr_russian'
if not os.path.exists(G+'/mods/mr'): sys.exit('not a Mutants Rising folder')
if os.path.exists(D): shutil.rmtree(D)
shutil.copytree(P,D)
o=open(G+'/mods/mods_order.txt').read().split(); open(G+'/mods/mods_order.txt','w',newline='\r\n').write('\n'.join([x for x in o if x!='mr_russian']+['mr_russian'])+'\n')
c=open(G+'/fallout2.cfg',encoding='cp1252',newline='').read(); open(G+'/fallout2.cfg','w',encoding='cp1252',newline='').write(re.sub(r'(?m)^language=\w+','language=russian',c))
n=0
for r,_,F in os.walk(P):
    for f in F: a=os.path.join(r,f); assert filecmp.cmp(a,D+a[len(P):],False); n+=1
print('installed',n,'files')
