"""Rename a symbol everywhere in src/ and include/, then refresh module interfaces.

    python tools/rename.py [--all] OLD NEW [OLD2 NEW2 ...]

Matches whole identifiers outside comments and string literals, case-insensitively
(TASM symbols are case-insensitive). Refuses a NEW name that already exists.
An address-carrying placeholder (sub_/loc_/unused_/cvar_/tbl_/dtbl_/byte_/word_/dword_XXXX)
names one thing only, so it is also replaced in ASM comments and in every consumer of the
labels: c/, native/, host/, tests/, tools/ and docs/ (as NAME, DS_NAME, CS_NAME, c_NAME).
--all treats every pair that way (for distinctive non-placeholder names whose C functions,
DS_/CS_ constants and documentation mentions must follow).
Run tools/verify.py and tools/cbuild.py afterwards.
"""
from common import *
from build import main_sources
import re, sys, symtab

def split_code(line):
    """(code part, comment part) honouring quotes."""
    q = None
    for i, c in enumerate(line):
        if q:
            if c == q: q = None
        elif c in "'\"": q = c
        elif c == ';': return line[:i], line[i:]
    return line, ''

PLACEHOLDER = re.compile(r'^(sub|loc|unused|cvar|tbl|dtbl|byte|word|dword)_[0-9A-F]{4}$', re.I)
CONSUMERS = ('c', 'native', 'host', 'tests', 'tools', 'docs')

def rename_all(pairs, everywhere=False):
    paths = main_sources() + sorted((ROOT/'include').glob('*.INC'))
    texts = {p: p.read_text(encoding='latin-1') for p in paths}
    every = set()
    for t in texts.values():      # identifiers in code only (comments may mention future names)
        for line in t.splitlines(): every |= {x.upper() for x in symtab.IDENT.findall(symtab.code_text(line))}
    for old, new in pairs:
        if not re.fullmatch(r'[A-Za-z_@?][\w@?$]*', new): raise SystemExit(f'bad name {new}')
        if new.upper() in every and new.upper() != old.upper(): raise SystemExit(f'{new} already exists')
        if old.upper() not in every: raise SystemExit(f'{old} not found')
    table = {old.upper(): new for old, new in pairs}
    pat = re.compile(r'(?<![\w@?$])([A-Za-z_@?][\w@?$]*)')
    for p, t in texts.items():
        out = []
        for line in t.split('\n'):
            code, comment = split_code(line)
            parts = re.split(r"('[^']*')", code)      # keep string literals
            code = ''.join(s if s.startswith("'") else pat.sub(lambda m: table.get(m.group(1).upper(), m.group(1)), s) for s in parts)
            out.append(code + comment)
        new = '\n'.join(out)
        if new != t: p.write_text(new, encoding='latin-1')
    placeholders = {o.upper(): n for o, n in pairs if everywhere or PLACEHOLDER.match(o)}
    if placeholders:
        alt = '|'.join(re.escape(o) for o in placeholders)
        pat2 = re.compile(r'(?<![\w@?$])(DS_|CS_|c_)?(' + alt + r')(?![\w@?$])', re.I)
        sub = lambda m: (m.group(1) or '') + placeholders[m.group(2).upper()]
        for p in paths:          # comments of the ASM source
            t = p.read_bytes().decode('latin-1')
            new = '\n'.join(code + pat2.sub(sub, comment) for code, comment in map(split_code, t.split('\n')))
            if new != t: p.write_bytes(new.encode('latin-1'))
        for d in CONSUMERS:
            for p in sorted((ROOT/d).rglob('*')):
                if p.suffix.lower() not in ('.c', '.h', '.py', '.md', '.json', '.txt') or p.name in ('pre2_sym.h', 'rename.py'): continue
                t = p.read_bytes().decode('latin-1')      # bytes in, bytes out: line ends kept
                new = pat2.sub(sub, t)
                if new != t: p.write_bytes(new.encode('latin-1'))
    for p, lines in symtab.interface(main_sources()).items():
        p.write_text('\n'.join(lines) + '\n', encoding='latin-1')

if __name__ == '__main__':
    a = sys.argv[1:]
    everywhere = '--all' in a
    a = [x for x in a if x != '--all']
    if not a or len(a) % 2: raise SystemExit(__doc__)
    rename_all(list(zip(a[::2], a[1::2])), everywhere)
    print('renamed', len(a)//2)
