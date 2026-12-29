"""Bottom bar: Russian HP / AC / Skilldex marks from Sonora and AP mark from Resurrection."""
import struct,os,glob
from dat2 import Dat2
P=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))+'/files/art/intrface/'; G='F:/MutantsRising/MutantsRising/'
S=Dat2('F:/Fallout Sonora (Extended Release)/master.dat').read('art/intrface/iface.frm')[74:]
mr={os.path.basename(f).lower():f for f in glob.glob(G+'mods/mr/art/intrface/*')}
base=open(mr['iface.frm'],'rb').read()[74:]
for n in('iface.frm','hr_iface_800.frm'):
    b=bytearray(open(mr[n],'rb').read() if n in mr else Dat2(G+'sfall.dat').read('art/intrface/'+n)); w,h=struct.unpack('>HH',b[62:66]); assert h==99
    for x0,y0,x1,y1 in((478,26,502,38),(478,62,502,74),(549,5,634,28)):
        # find where this piece of the normal bar sits in the wide bar
        def score(d): return sum(b[74+y*w+x+d]==base[y*640+x] for y in range(y0,y1) for x in range(x0,x1))
        d=max(range(0,w-640+1),key=score); print(n,w,'shift',d,'match %.2f'%(score(d)/((x1-x0)*(y1-y0))))
        for y in range(y0,y1): b[74+y*w+x0+d:74+y*w+x1+d]=S[y*640+x0:y*640+x1]
    open(P+n.upper(),'wb').write(b)
open(P+'MVEPNT.FRM','wb').write(Dat2('F:/Fallout Resurrection (FE)/master.dat').read('art/intrface/mvepnt.frm'))
