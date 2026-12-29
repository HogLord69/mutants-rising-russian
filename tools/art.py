"""Mutants Rising panels with the Russian lettering of Fallout Sonora -> files/art/intrface. Only label areas are copied."""
import struct,glob,os,sys,re
from PIL import Image,ImageChops,ImageFilter,ImageDraw
from dat2 import Dat2
P=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))+'/'; G='F:/MutantsRising/'
van=Dat2(G+'master.dat'); son=Dat2('F:/Fallout Sonora (Extended Release)/master.dat')
mr={os.path.basename(f).lower():f for f in glob.glob(G+'MutantsRising/mods/mr/art/intrface/*')}
N='pickchar about custom called use movemult automap barter control edtrcrte edtredt loot trade review invbox skldxbox chadn chaup months autodwn autoup di_done1 di_done2 di_talk di_talkp endcmbtd endcmbtu endturnd endturnu invbutdn invbutup invmadn invmaup mapdn mapup pipdn pipup'.split()
O=P+'files/art/intrface/'; os.makedirs(O,exist_ok=True); show=[]
pal=bytes(min(255,x*4) for x in van.read('color.pal')[:768])
def rgb(b):
    w,h=struct.unpack('>HH',b[62:66]); i=Image.frombytes('P',(w,h),b[74:74+w*h]); i.putpalette(pal); return i.convert('RGB')
for n in N:
    k=f'art/intrface/{n}.frm'
    v=van.read(k); s=son.read(k); m=open(mr[n+'.frm'],'rb').read() if n+'.frm' in mr else v
    if len({len(v),len(s),len(m)})>1: print(n,'different size',len(v),len(s),len(m)); continue
    if m==v and n not in('di_talk','di_talkp'): open(O+n.upper()+'.FRM','wb').write(s); show.append((n,m,s)); continue
    w,h=struct.unpack('>HH',v[62:66]); A=rgb(m);B=rgb(s)
    a=A.tobytes();b=B.tobytes()
    k=bytes(255 if a[q+1]>a[q]+3 and a[q+1]>a[q+2]+3 and abs(b[q]-b[q+1])<9 and abs(b[q+1]-b[q+2])<9 else 0 for q in range(0,w*h*3,3))
    M=Image.frombytes('L',(w,h),k).filter(ImageFilter.MaxFilter(3)).filter(ImageFilter.MinFilter(13)).filter(ImageFilter.MaxFilter(15))
    if n in('barter','trade'): ImageDraw.Draw(M).rectangle((205,0,w-206,h),fill=255)
    if n=='pickchar': ImageDraw.Draw(M).rectangle((0,0,w,290),fill=255); ImageDraw.Draw(M).rectangle((0,291,w,h),fill=0)
    M=M.tobytes(); out=bytearray(s)
    for q in range(w*h):
        if M[q]: out[74+q]=m[74+q]
    print(n,w,h,round(sum(x>0 for x in M)/w/h,2)); open(O+n.upper()+'.FRM','wb').write(out); show.append((n,m,bytes(out)))
big=[x for x in show if struct.unpack('>H',x[1][62:64])[0]>100]
W=Image.new('RGB',(1300,200*((len(big)+1)//2)*1)); d=ImageDraw.Draw(W); y=0
for i,(n,a,b) in enumerate(big):
    z=rgb(b); z.thumbnail((640,186)); W.paste(z,(i%2*650,i//2*200+12)); d.text((i%2*650,i//2*200),n,fill='white')
W.save(P+'work/art/result.png')
