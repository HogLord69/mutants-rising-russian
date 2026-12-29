"""Replace English string constants in compiled scripts. Table size stays the same, so no code moves; 0x9001 references are re-pointed."""
import struct,json,os,sys
P=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))+'/'
def tables(b):
    n=struct.unpack('>I',b[42:46])[0]; p=46+24*n
    size=struct.unpack('>I',b[p:p+4])[0]; ident=p; p+=4+size+4
    return ident,p
def patch(b,tr):
    _,st=tables(b); size=struct.unpack('>I',b[st:st+4])[0]
    if size==0xffffffff: raise ValueError('no strings')
    p=st+4; end=p+size; E=[]
    while p<end:
        L=struct.unpack('>H',b[p:p+2])[0]; E.append((p+2-st,b[p+2:p+2+L])); p+=2+L
    code=end+4; assert p==end and b[end:code]==b'\xff'*4
    out=b'';mp={};used=set()
    for o,s in E:
        t=s.rstrip(b'\0').decode('cp1252')
        if t in tr: used.add(t); s=tr[t].encode('cp1251')+b'\0'; s+=b'\0'*(len(s)%2)
        mp[o]=len(out)+6; out+=struct.pack('>H',len(s))+s
    slack=size-len(out)
    if slack<0: raise ValueError(f'too long by {-slack}')
    if slack:  # grow the last entry with zeros
        q=mp[E[-1][0]]-4-2; L=struct.unpack('>H',out[q:q+2])[0]; out=out[:q]+struct.pack('>H',L+slack)+out[q+2:]+b'\0'*slack
    r=bytearray(b); r[st+4:end]=out; p=code; moved=0
    while p<len(b)-1:
        op=struct.unpack('>H',b[p:p+2])[0]
        if op in(0x9001,0xC001,0xA001):
            if op==0x9001:
                nx=struct.unpack('>H',b[p+6:p+8])[0] if p+8<=len(b) else 0; o=struct.unpack('>I',b[p+2:p+6])[0]
                if not 0x8013<=nx<=0x8016:
                    if o not in mp: raise ValueError(f'bad ref {o} at {p:x}')
                    r[p+2:p+6]=struct.pack('>I',mp[o]); moved+=1
            p+=6
        elif op&0x8000: p+=2
        else: raise ValueError(f'opcode {op:x} at {p:x}')
    return bytes(r),set(tr)-used,slack
