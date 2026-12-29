"""Two-column inventory/loot panels of fallout2-ce (PNG in ce.dat): put the Russian label plates of the normal panels on them."""
import io,os,struct
from PIL import Image
from dat2 import Dat2
P=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))+'/files/art/intrface/'
c=Dat2('F:/MutantsRising/MutantsRising/ce.dat'); pal=[min(255,x*4) for x in Dat2('F:/MutantsRising/master.dat').read('color.pal')[:768]]
for n,src,dx,rects in(('invbox2','INVBOX',64,((137,153,262,176),(149,257,345,279),(354,323,436,349))),('loot2','LOOT',136,((394,325,506,349),))):
    raw=open(f'F:/MutantsRising/MutantsRising/mods/mr/art/intrface/{n}.png','rb').read(); m=Image.open(io.BytesIO(raw)); tr=m.info.get('transparency'); pp=m.getpalette()
    b=open(P+src+'.FRM','rb').read(); w,h=struct.unpack('>HH',b[62:66]); s=b[74:]; q=m.load(); near={}
    def idx(i):
        if i not in near:
            r=pal[i*3:i*3+3]; near[i]=min((k for k in range(1,len(pp)//3)),key=lambda k:sum((pp[k*3+j]-r[j])**2 for j in range(3)))
        return near[i]
    for x0,y0,x1,y1 in rects:
        for y in range(y0,y1):
            for x in range(x0,x1): q[x+dx,y]=idx(s[y*w+x])
    m.save(P+n+'.png',transparency=tr); print(n,m.size,'worst colour error',max(sum((pp[k*3+j]-pal[i*3+j])**2 for j in range(3)) for i,k in near.items()))
