"""Fallout .msg reader for UTF-8 files: brace groups of three, {id}{audio}{text}."""
import re
E=re.compile(r'\{\s*(\d+)\s*\}([^{}]*)\{([^{}]*)\}([^{}]*)\{([^{}]*)\}')
def decode(b,cp='cp1252'):
    try: return b.decode('utf-8-sig')
    except UnicodeDecodeError: return b.decode(cp,'replace')
def read(p,cp='cp1252'):
    """-> (text, [(id, audio, text, start, end of the text field)])"""
    t=decode(open(p,'rb').read(),cp)
    return t,[(int(m[1]),m[3],m[5],m.start(5),m.end(5)) for m in E.finditer(t)]
