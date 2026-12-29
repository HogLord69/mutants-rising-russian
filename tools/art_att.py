"""Russian attack names and companion buttons from Fallout Resurrection (two from Olympus 2207)."""
import struct,os
from dat2 import Dat2
P=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))+'/files/art/intrface/'
en=Dat2('F:/MutantsRising/master.dat'); R=Dat2('F:/Fallout Resurrection (FE)/master.dat'); O=Dat2('F:/Olympus 2207 (FE)/master.dat'); w=0;c=0
for n in 'aggdn aggoff aggup berdn beroff berup cowdn cowoff cowup cusdn cusoff cusup defdn defoff defup distdn distup chemdn chemup attackdn attackup burst burstdn burstup single reload swing throw thrust punch kick useon uset unarmed weapdn weapup chopuch cm_hookk cm_hymkr cm_jab cm_plmst cm_prckk cm_pstrk cm_pwkck dblossk dragpuch forcpuch hampnch hipk jumpk lignpuch roundk skick snapkick spunch rundn runup'.split():
    k=f'art/intrface/{n}.frm'; b=(O if n in('swing','unarmed') else R).read(k); e=en.read(k); W,H=struct.unpack('>HH',b[62:66]); assert b[:4]==e[:4] and b[8:10]==e[8:10]
    if n[-2:] in('dn','up') or n.endswith('off'): assert b[62:66]==e[62:66],n
    w=max(w,W); open(P+n.upper()+'.FRM','wb').write(b); c+=1
print(c,'pictures, widest',w)
