"""Tall panels (*_E.FRM): repeat the Russian change wherever the tall panel has the same picture block as the normal one."""
import struct,glob,os
P=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))+'/'; G='F:/MutantsRising/MutantsRising/mods/mr/art/intrface/'
mr={os.path.basename(f).lower():f for f in glob.glob(G+'*')}; B=8
for n in 'invbox barter loot trade use'.split():
    a=open(mr[n+'.frm'],'rb').read(); e=open(mr[n+'_e.frm'],'rb').read(); r=open(P+f'files/art/intrface/{n.upper()}.FRM','rb').read()
    w,h=struct.unpack('>HH',a[62:66]); W,H=struct.unpack('>HH',e[62:66]); assert w==W
    A,E,R=a[74:],e[74:],r[74:]; out=bytearray(e); tot=ok=0
    shifts=sorted(set([0,H-h]+list(range(H-h-4,H-h+5))+[48]))
    for y in range(0,h-B+1,B):
        for x in range(0,w,B):
            X=min(B,w-x)
            if all(A[(y+j)*w+x:(y+j)*w+x+X]==R[(y+j)*w+x:(y+j)*w+x+X] for j in range(B)): continue
            tot+=1; best=max(shifts,key=lambda s:sum(p==q for j in range(B) if y+j+s<H for p,q in zip(A[(y+j)*w+x:(y+j)*w+x+X],E[(y+j+s)*w+x:(y+j+s)*w+x+X])))
            m=sum(p==q for j in range(B) if y+j+best<H for p,q in zip(A[(y+j)*w+x:(y+j)*w+x+X],E[(y+j+best)*w+x:(y+j+best)*w+x+X]))
            if m>=B*X*.8:
                ok+=1
                for j in range(B):
                    k=74+(y+j+best)*w+x; out[k:k+X]=R[(y+j)*w+x:(y+j)*w+x+X]
    print(n,W,H,'blocks changed',ok,'of',tot); open(P+f'files/art/intrface/{n.upper()}_E.FRM','wb').write(out)
