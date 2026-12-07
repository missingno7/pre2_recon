"""Deterministic extractor of the per-level content of the ORIGINAL data files.

Reads assets/LEVEL?.SQZ (and the BACK?.SQZ backdrops), decodes them with an independent
Python port of the original SQZ loader (LZSS and LZW codecs; the Huffman codec is not used
by any level or backdrop file and is not implemented), splits each level file the way
LoadLevel does and prints a structured inventory: map size, tile classes, entity records,
cave / proximity triggers, secret-tile (cell-change) patches, effect sources (pickups,
checkpoints, warps), terrain entities, boss data and the per-level DATA tables of PRE2.EXE.

The layout and field meanings are specified in docs/specification/level-format.md.
Nothing here copies asset bytes into the repository: output goes to build/content/ (ignored)
or stdout, and only counts and parsed record values are written.

    python tools/content.py                    # summary JSON to stdout
    python tools/content.py --out build/content   # + per-level inventory files and raw blocks
    python tools/content.py --level 4 --full      # one level, every record, as JSON
    python tools/content.py --check               # self-test of the layout invariants
    python tools/content.py --manifest docs/specification/content-manifest.json
        # the committed content inventory: per-level content joined with the semantic contracts
        # (docs/specification/entity-kinds.json, progression.json, items-and-scoring.md); fails
        # when shipped content has a kind or item type without a documented contract
"""
from common import *
import argparse, struct, sys

ASSETS = ROOT / 'assets'

# ---- SQZ decoders (oracle: LoadSqzFile in src/MODULE1.ASM, c/sqz.c) ------------------------

def _lzss(data, pos=0x11):
    """Header-less LZSS stream (bit words LSB first, new word fetched right after the 16th bit)."""
    out = bytearray()
    st = {'pos': pos, 'bp': 0, 'n': 0}
    def word():
        st['bp'] = data[st['pos']] | data[st['pos'] + 1] << 8
        st['pos'] += 2
        st['n'] = 16
    def bit():
        b = st['bp'] & 1
        st['bp'] >>= 1
        st['n'] -= 1
        if st['n'] == 0: word()
        return b
    def byte():
        v = data[st['pos']]; st['pos'] += 1; return v
    word()
    while True:
        if bit():
            out.append(byte()); continue
        long_form = bit()
        bl, bh = byte(), 0xFF
        if not long_form:
            if not bit():
                if bl == 0xFF: return bytes(out)           # end code
                count = 2
            else:
                for _ in range(3): bh = (bh << 1 | bit()) & 0xFF
                bh = (bh - 1) & 0xFF
                count = 2
        else:
            bh = (bh << 1 | bit()) & 0xFF
            if not bit():
                dh = 2
                for _ in range(3):
                    if bit(): break
                    bh = (bh << 1 | bit()) & 0xFF
                    dh += dh
                bh = (bh - dh) & 0xFF
            dh, done = 2, False
            for _ in range(4):
                dh += 1
                if bit(): done = True; break
            if done: count = dh
            elif bit(): count = dh + 1 + bit()
            elif bit(): count = byte() + 0x11
            else:
                v = 0
                for _ in range(3): v = v << 1 | bit()
                count = v + 9
        dist = (bh << 8 | bl) - 0x10000
        for _ in range(count): out.append(out[dist])

def _lzw(data, pos=4):
    """9..12 bit MSB-first LZW; 100h = clear, 101h = end, entries from 102h."""
    out = bytearray()
    acc = nacc = 0
    def code(width):
        nonlocal acc, nacc, pos
        while nacc < width:
            acc = acc << 8 | (data[pos] if pos < len(data) else 0); pos += 1; nacc += 8
        nacc -= width
        v = acc >> nacc & (1 << width) - 1
        acc &= (1 << nacc) - 1
        return v
    while True:
        prefix, suffix, nxt, width, limit = {}, {}, 0x102, 9, 0x200
        def expand(c):
            s = bytearray()
            while c >= 0x100: s.append(suffix[c]); c = prefix[c]
            s.append(c); s.reverse(); return s
        if nxt == limit and width != 12: width += 1; limit <<= 1
        c = code(width)
        if c == 0x101: return bytes(out)
        prev = c; first = c; out.append(c)
        while True:
            if nxt == limit and width != 12: width += 1; limit <<= 1
            c = code(width)
            if c == 0x100: break
            if c == 0x101: return bytes(out)
            s = expand(c) if c < nxt else expand(prev) + bytes([first])
            first = s[0]
            out += s
            if nxt < 0x1000: prefix[nxt] = prev; suffix[nxt] = first; nxt += 1
            prev = c

def sqz_decode(data):
    """Decode the content of an SQZ file (LZSS or LZW container)."""
    if data[0] == 0xB4 and data[1] == 0x4C:        # 17-byte header, size = (b[0Eh] >> 2) << 16 | word[0Fh]
        out, size = _lzss(data), (data[0x0E] >> 2) << 16 | data[0x0F] | data[0x10] << 8
    elif data[1] == 0x10:                          # 4-byte header: byte 0 = size bits 16..23, bytes 2..3 = low word
        out, size = _lzw(data), data[0] << 16 | data[2] | data[3] << 8
    else: out = None
    if out is not None:
        if len(out) != size: raise ValueError('SQZ size %d != header %d' % (len(out), size))
        return out
    raise ValueError('unsupported SQZ codec (Huffman) for header %s' % data[:8].hex())

# ---- level file layout (LoadLevel, LoadLevelTileSet in src/MODULE2.ASM) -----------------------

LEVEL_COUNT = 16                    # CurrentLevel 0..0Fh: LEVEL1..9, LEVELA..LEVELG
MAP_COLS = 256                      # map cell = row*256 + column, one byte per cell
BLOCK_SIZE = 0x13A5                 # the block LoadLevel copies to DS:7E5Eh
BLOCK_DS = 0x7E5E

# (name, ds address, element size, count): the block in load order (copy order of LoadLevel)
SECTIONS = [
    ('side_class',      0x7E5E, 1, 256),   # SideTileClassTable
    ('ground_type',     0x7F5E, 1, 256),   # GroundTypeTable
    ('tile_flags',      0x805E, 1, 256),   # TileFlagsTable
    ('camera_row_ref',  0x815E, 2, 1),     # CameraBandTopRow
    ('start_x',         0x8160, 2, 1),     # LevelStartX
    ('start_y',         0x8162, 2, 1),     # LevelStartY
    ('camera_left',     0x8164, 2, 1),     # CameraRightLimitCol
    ('level_flags',     0x8166, 1, 1),     # LevelFlags
    ('fg_graphic',      0x8167, 2, 256),   # TileForegroundGraphic: FRONT.SQZ graphic per tile
    ('cave_triggers',   0x8367, 7, 20),
    ('proximity',       0x83F3, 10, 15),
    ('entities',        0x8489, 1, 2048),  # variable stride records
    ('sprite_banks',    0x8C89, 2, 2),     # SpriteBankA, SpriteBankB
    ('cell_changes',    0x8C8D, 5, 80),
    ('solid_props',     0x8E1D, 1, 256),   # TileSolidProps
    ('effect_sources',  0x8F1D, 7, 70),
    ('terrain',         0x9107, 15, 16),
    ('boss',            0x91F7, 1, 12),    # 91F7 w, 91F9 w, 91FB b, energy w, state b, X w, Y w
]
SEC = {n: (a - BLOCK_DS, sz, cnt) for n, a, sz, cnt in SECTIONS}
assert sum(sz * cnt for _, _, sz, cnt in SECTIONS) == BLOCK_SIZE

ROWS_TABLE_DS = 0x2D30
TABLES = {                       # name: (ds address, element size, count)
    'WarpLevelTable': (0x2CF6, 1, 10),
    'LevelPaletteTable': (0x2D00, 2, 16),
    'ResourceSlotPerLevel': (0x2D20, 1, 16),    # LevelMusicSlot: music/resource slot started per level
    'LevelMapRowsTable': (0x2D30, 1, 16),
    'LevelScriptTable': (0x2D40, 2, 16),
    'BackFileChar': (0x2D96, 1, 16),            # BackFileCharTable (the 4 bytes after it are "BACK")
    'MapNodeTable': (0xB148, 4, 10),            # MapNodeTable: (x, y) of the stage on the world map
}
RESOURCE_NAMES = ['PRES.TRK', 'CODE.TRK', 'CARTE.TRK', 'PRESENTA.TRK', 'GLACE.TRK', 'MAP.SQZ',
                  'MOTIF.SQZ', 'UNION.SQZ', 'MENU.SQZ', 'MINES.TRK', 'MYSTERY.TRK', 'GAMEOVER.SQZ',
                  'MENU2.SQZ', 'MONSTER.TRK', 'FINAL.TRK', 'BRAVO.TRK', 'KOOL.TRK', 'BOULA.TRK']

def level_char(level):
    c = level + 0x31
    return chr(c + 7 if c > 0x39 else c)

def exe_tables():
    """Per-level tables read from the original program image (assets/PRE2.EXE)."""
    import image
    _, img, _ = image.original()
    base = image.DATA_FRAME * 16
    t = {}
    for name, (ds, sz, cnt) in TABLES.items():
        raw = img[base + ds: base + ds + sz * cnt]
        if sz == 1: t[name] = list(raw)
        elif sz == 2: t[name] = list(struct.unpack('<%dH' % cnt, raw))
        else: t[name] = [list(struct.unpack('<2H', raw[4 * k:4 * k + 4])) for k in range(cnt)]
    # the 16-colour DAC block (6-bit R,G,B) each LevelPaletteTable entry points at
    t['LevelPalettes'] = [[list(img[base + a + 3 * c: base + a + 3 * c + 3]) for c in range(16)]
                          for a in t['LevelPaletteTable']]
    return t

def u16(b, o): return b[o] | b[o + 1] << 8

def split_level(data, rows):
    """Split a decoded LEVEL file: map, tile index table, file tile graphics, state block."""
    n_map = rows * MAP_COLS
    index = list(struct.unpack_from('<256H', data, n_map))
    n_gfx = sum(1 for v in index if v < 0x100)
    gfx0 = n_map + 512
    blk0 = gfx0 + 128 * n_gfx
    if blk0 + BLOCK_SIZE != len(data):
        raise ValueError('level layout mismatch: %d + %d != %d' % (blk0, BLOCK_SIZE, len(data)))
    return dict(map=data[:n_map], index=index, n_gfx=n_gfx, gfx=data[gfx0:blk0], block=data[blk0:])

def graphic_zero_mask(g):
    """128-byte tile graphic (4 planes x 32 bytes: 16 rows x 2 bytes) -> 32-byte mask of
    colour-0 pixels, as the GC colour compare used by ClassifyTileCache reads them."""
    return bytes(~(g[i] | g[32 + i] | g[64 + i] | g[96 + i]) & 0xFF for i in range(32))

def classify(mask):
    if not any(mask): return 0                    # opaque
    if all(m == 0xFF for m in mask): return 1     # fully transparent
    return 2                                      # masked (mixed)

def rebase_sprite_ref(ref, bank_a, bank_b):
    """RebaseEntitySpriteRefs for one entity word +2 (ScrollEffectSources applies only the A part,
    and to the effect-source / terrain frame words instead)."""
    if bank_a == 0xFFFF or ref == 0xFFFF: return ref
    if ref >= bank_b: return (ref - bank_b + 0x138) & 0xFFFF
    if ref >= bank_a: return (ref - bank_a + 0x35) & 0xFFFF
    return ref

def parse_block(b):
    """Decode the 13A5h state block into plain structures (all numbers are file values)."""
    def arr(name): o, sz, cnt = SEC[name]; return b[o:o + sz * cnt]
    r = {}
    for k in ('side_class', 'ground_type', 'tile_flags', 'fg_graphic', 'solid_props'):
        r[k] = list(arr(k)) if k != 'fg_graphic' else list(struct.unpack('<256H', arr(k)))
    r['camera_row_ref'] = u16(b, SEC['camera_row_ref'][0])
    r['start_x'] = u16(b, SEC['start_x'][0])
    r['start_y'] = u16(b, SEC['start_y'][0])
    r['camera_left'] = u16(b, SEC['camera_left'][0])
    r['level_flags'] = b[SEC['level_flags'][0]]
    o = SEC['cave_triggers'][0]
    r['cave_triggers'] = []
    for k in range(20):
        w = b[o + 7 * k:o + 7 * k + 7]
        if u16(w, 0) == 0xFFFF: continue
        r['cave_triggers'].append(dict(slot=k, tile=[w[0], w[1]], camera=[w[2], w[3]],
                                       dest=[w[4], w[5]], follow_gate=w[6]))
    o = SEC['proximity'][0]
    r['proximity'] = []
    for k in range(15):
        w = b[o + 10 * k:o + 10 * k + 10]
        if u16(w, 0) == 0xFFFF: continue
        r['proximity'].append(dict(slot=k, origin=[w[0], w[1]], cols=w[2], rows=w[3], trigger=u16(w, 4),
                                   bank_offset=u16(w, 6), steps=w[8], b9=w[9]))
    o = SEC['entities'][0]
    ents, p = [], 0
    while p < 2048 and 0 < b[o + p] <= 0x32:
        n = b[o + p]
        ents.append(dict(offset=p, stride=n, kind=b[o + p + 1] & 0x7F, expert_only=bool(b[o + p + 1] & 0x80),
                         sprite=u16(b, o + p + 2), flags=b[o + p + 4], b5=b[o + p + 5], period=b[o + p + 6],
                         timer=b[o + p + 7], b8=b[o + p + 8], raw=bytes(b[o + p:o + p + n]).hex()))
        p += n
    r['entity_end'] = dict(offset=p, stride_byte=b[o + p] if p < 2048 else None, bytes_used=p)
    r['entities'] = ents
    o = SEC['sprite_banks'][0]
    r['sprite_banks'] = [u16(b, o), u16(b, o + 2)]
    for e in r['entities']:
        e['sprite_final'] = rebase_sprite_ref(e['sprite'], *r['sprite_banks'])
    o = SEC['cell_changes'][0]
    r['cell_changes'] = []
    for k in range(80):
        w = b[o + 5 * k:o + 5 * k + 5]
        if u16(w, 3) == 0xFFFF: continue
        r['cell_changes'].append(dict(slot=k, new_tile=w[0], saved=w[1], flags=w[2], cell=[w[3], w[4]]))
    o = SEC['effect_sources'][0]
    r['effect_sources'] = []
    for k in range(70):
        w = b[o + 7 * k:o + 7 * k + 7]
        fr = u16(w, 4)
        if fr == 0xFFFF: continue
        r['effect_sources'].append(dict(slot=k, x=u16(w, 0), y=u16(w, 2), frame=fr, code=(fr & 0x1FFF) - 0x35,
                                        sway=w[6]))
    o = SEC['terrain'][0]
    r['terrain'] = []
    for k in range(16):
        w = b[o + 15 * k:o + 15 * k + 15]
        if u16(w, 4) == 0xFFFF: continue
        r['terrain'].append(dict(slot=k, x=u16(w, 0), y=u16(w, 2), frame=u16(w, 4), flags=w[6], kind=w[6] & 15,
                                 raw=bytes(w).hex()))
    o = SEC['boss'][0]
    r['boss'] = dict(w91F7=u16(b, o), w91F9=u16(b, o + 2), b91FB=b[o + 4], energy=u16(b, o + 5),
                     state=b[o + 7], x=u16(b, o + 8), y=u16(b, o + 10))
    return r

# effect-source categories: the compare chain of ProcessPlayerContacts (code = frame & 1FFFh, - 35h)
def effect_category(code):
    fixed = {0x91: 'clear_fireflies', 0xE2: 'exit', 0x102: 'warp', 0xE4: 'checkpoint', 0xAE: 'extra_life',
             0x0D: 'weapon0', 0xB6: 'weapon1', 0x2C: 'weapon2', 0xE0: 'weapon3', 0xAD: 'energy',
             0xA7: 'hazard', 0xA8: 'hazard', 0xA9: 'destroy_all', 0xAA: 'debris_all', 0xB5: 'fade_out',
             0xB4: 'fade_in', 0x1CA - 0x35: 'fatal', 0x1CB - 0x35: 'fatal'}
    if code in fixed: return fixed[code]
    if code <= 0x14: return 'energy_bit'
    if code <= 0x26: return 'no_effect_item'
    if code <= 0x2B: return 'bonus_letter'
    if code <= 0x32: return 'key_item'
    if code <= 0x40: return 'bounce_item'
    if code <= 0x4A: return 'alt_mode'
    if code <= 0xA6: return 'item'
    if code == 0xE1: return 'exit_dormant'
    if code == 0xE3: return 'checkpoint_used'
    if code - 0xE6 in range(16): return 'password_digit'
    return 'inert'

# items-and-scoring.md section 3 row for each category (the semantic contract)
EFFECT_CONTRACT = {
    'fatal': 'hazard: raw 1CAh/1CBh', 'clear_fireflies': '91h', 'exit': 'E2h (117h)',
    'warp': '102h (137h)', 'checkpoint': 'E4h (119h)', 'extra_life': 'AEh',
    'weapon0': '0Dh, B6h, 2Ch, E0h', 'weapon1': '0Dh, B6h, 2Ch, E0h', 'weapon2': '0Dh, B6h, 2Ch, E0h',
    'weapon3': '0Dh, B6h, 2Ch, E0h', 'energy_bit': '00h..14h', 'no_effect_item': '15h..26h',
    'bonus_letter': '27h..2Bh', 'key_item': '2Dh..32h', 'bounce_item': '33h..40h', 'alt_mode': '41h..4Ah',
    'item': '4Bh..A6h', 'hazard': 'A7h, A8h', 'destroy_all': 'A9h', 'debris_all': 'AAh', 'energy': 'ADh',
    'fade_in': 'B4h', 'fade_out': 'B5h', 'exit_dormant': 'other (nothing)', 'checkpoint_used': 'other (nothing)',
    'password_digit': 'other (nothing); digits: passwords.md', 'inert': 'other (nothing)'}

def level_inventory(level, tables, union):
    ch = level_char(level)
    name = 'LEVEL%s.SQZ' % ch
    data = sqz_decode((ASSETS / name).read_bytes())
    rows = tables['LevelMapRowsTable'][level]
    sp = split_level(data, rows)
    blk = parse_block(sp['block'])
    back = 'BACK%c.SQZ' % chr(tables['BackFileChar'][level])
    cells = sp['map']
    used = sorted(set(cells))
    idx = sp['index']
    tiles = {}
    mixed = 0
    for t in range(256):
        i = idx[t]
        if i < 0x100: g = sp['gfx'][128 * i:128 * i + 128]; src = 'file'
        elif i != 0xFFFF and union is not None and 128 * (i - 0x100) + 128 <= len(union):
            g = union[128 * (i - 0x100):128 * (i - 0x100) + 128]; src = 'sprites'
        else: g = None; src = 'none'
        c = classify(graphic_zero_mask(g)) if g else None
        if c == 2: mixed += 1
        tiles[t] = dict(src=src, index=i, cls=c)
    ds_used = {t: tiles[t] for t in used}
    counts = lambda xs: {str(k): xs.count(k) for k in sorted(set(xs))}
    ent_kinds = counts([e['kind'] for e in blk['entities']])
    anim = [t for t in range(256) if blk['tile_flags'][t] & 0x80]
    collectibles = [e for e in blk['effect_sources'] if e['frame'] in range(0x6E, 0x76) or e['frame'] in range(0x80, 0xDC)]
    decor_digits = [e for e in blk['effect_sources'] if (e['frame'] & 0x1FFF) - 0x11B in range(16)]
    main_added = len(blk['cell_changes'])
    warp = tables['WarpLevelTable'][level] if level < 10 else 0xFF
    dbl = level < 10 and warp != 0xFF
    inv = dict(
        level=level, file=name, back_file=back, decoded_bytes=len(data), map_rows=rows, map_cols=MAP_COLS,
        resource_slot=tables['ResourceSlotPerLevel'][level],
        resource=RESOURCE_NAMES[tables['ResourceSlotPerLevel'][level]],
        palette_ds=tables['LevelPaletteTable'][level], palette=tables['LevelPalettes'][level], script_ds=tables['LevelScriptTable'][level],
        warp_target=warp if level < 10 else None,
        file_tile_graphics=sp['n_gfx'], sprite_tile_refs=sum(1 for v in idx if 0x100 <= v != 0xFFFF),
        unused_tile_slots=sum(1 for v in idx if v == 0xFFFF), distinct_tiles_in_map=len(used),
        used_tiles_without_graphic=[t for t in used if tiles[t]['src'] == 'none'],
        tile_class_counts_used=counts([tiles[t]['cls'] for t in used]),
        mixed_tiles_all=mixed,
        side_classes_used=counts([blk['side_class'][t] for t in used]),
        ground_types_used=counts([blk['ground_type'][t] for t in used]),
        tile_flags_used=counts([blk['tile_flags'][t] for t in used]),
        solid_props_used=counts([blk['solid_props'][t] for t in used]),
        animated_tile_starts=anim, foreground_tiles=[t for t in used if blk['tile_flags'][t] & 0x40],
        header=dict(camera_row_ref=blk['camera_row_ref'], start=[blk['start_x'], blk['start_y']],
                    camera_left=blk['camera_left'], level_flags=blk['level_flags'],
                    sprite_banks=blk['sprite_banks']),
        entity_sprites_rebased=sum(1 for e in blk['entities'] if e['sprite_final'] != e['sprite']),
        effect_frames_at_or_above_bankB=sum(1 for e in blk['effect_sources'] if (e['frame'] & 0x1FFF) >= blk['sprite_banks'][1]),
        entity_count=len(blk['entities']), entity_bytes=blk['entity_end']['bytes_used'],
        entity_kinds=ent_kinds, entity_strides=counts([e['stride'] for e in blk['entities']]),
        expert_only_entities=sum(1 for e in blk['entities'] if e['expert_only']),
        cave_trigger_count=len(blk['cave_triggers']), proximity_trigger_count=len(blk['proximity']),
        cell_change_count=len(blk['cell_changes']),
        effect_source_count=len(blk['effect_sources']),
        effect_categories=counts([effect_category(e['code']) for e in blk['effect_sources']]),
        warp_objects=sum(1 for e in blk['effect_sources'] if e['code'] == 0x102),
        exit_objects=sum(1 for e in blk['effect_sources'] if e['code'] == 0xE2),
        checkpoints=sum(1 for e in blk['effect_sources'] if e['code'] == 0xE4),
        collectible_count=len(collectibles), password_digit_sources=len(decor_digits),
        collect_total_main_added=main_added,
        collect_total_decor_added=len(collectibles),
        collect_totals_doubled=dbl,
        terrain_entity_count=len(blk['terrain']), terrain_kinds=counts([t['kind'] for t in blk['terrain']]),
        boss=blk['boss'])
    full = dict(inv, tile_table={str(t): tiles[t] for t in range(256)}, block=blk, tile_index=idx)
    return inv, full, data, sp

def build(level_ids=None, full_levels=False, out=None):
    tables = exe_tables()
    union = sqz_decode((ASSETS / 'UNION.SQZ').read_bytes())
    inv = []
    for lv in (range(LEVEL_COUNT) if level_ids is None else level_ids):
        i, f, data, sp = level_inventory(lv, tables, union)
        inv.append(f if full_levels else i)
        if out:
            out.mkdir(parents=True, exist_ok=True)
            write_json(out / ('level%02X.json' % lv), f)
            (out / ('level%02X.decoded.bin' % lv)).write_bytes(data)
            (out / ('level%02X.block.bin' % lv)).write_bytes(sp['block'])
            (out / ('level%02X.map.bin' % lv)).write_bytes(sp['map'])
    backs = {}
    for c in sorted(set(tables['BackFileChar'])):
        d = sqz_decode((ASSETS / ('BACK%c.SQZ' % chr(c))).read_bytes())
        backs['BACK%c.SQZ' % chr(c)] = dict(decoded_bytes=len(d), planes=4, plane_bytes=len(d) // 4)
    return dict(tables=tables, backdrops=backs, levels=inv)

def check(summary):
    """Layout invariants of the specification; raises AssertionError on a violation."""
    for lv in summary['levels']:
        n = lv['level']
        a, bb = lv['header']['sprite_banks']
        assert a == 0x35 and bb in (0x138, 0x137, 0x135), (n, 'unexpected sprite banks')
        assert not lv['used_tiles_without_graphic'], (n, 'map uses a tile without a graphic')
        assert lv['mixed_tiles_all'] + lv['unused_tile_slots'] <= 264, (n, 'mask buffer capacity')
        assert lv['entity_bytes'] <= 2048
    assert summary['backdrops'] and all(b['decoded_bytes'] == 32000 for b in summary['backdrops'].values())
    return True

def manifest(summary):
    """The committed content inventory: derived structure only (counts, kinds, positions of exits
    and the like), no asset bytes. Joins every shipped content type with its contract."""
    spec = ROOT / 'docs' / 'specification'
    kinds = {k['kind']: k for k in json.loads((spec / 'entity-kinds.json').read_text())['kinds']}
    prog = json.loads((spec / 'progression.json').read_text())
    nodes = {n['id']: n for n in prog['nodes']}
    missing = []
    union = sqz_decode((ASSETS / 'UNION.SQZ').read_bytes())
    levels = []
    for lv in summary['levels']:
        n = lv['level']
        full = level_inventory(n, summary['tables'], union)[1]
        ents = {}
        for e in full['block']['entities']:
            k = ents.setdefault(str(e['kind']), dict(count=0, expert_only=0))
            k['count'] += 1; k['expert_only'] += 1 if e['expert_only'] else 0
        for k, v in ents.items():
            d = kinds.get(int(k))
            if d is None: missing.append('level %Xh: entity kind %s has no entry in entity-kinds.json' % (n, k)); continue
            v.update(spawner=d['spawner'], child_handler=d['child_handler'], respawns_after_kill=d['respawns_after_kill'])
        items = {}
        for c, cnt in lv['effect_categories'].items():
            if c not in EFFECT_CONTRACT: missing.append('level %Xh: effect category %s has no contract' % (n, c)); continue
            items[c] = dict(count=cnt, contract='items-and-scoring.md section 3: ' + EFFECT_CONTRACT[c])
        special = []
        if lv['boss']['state'] != 0xFF: special.append('boss fight (UpdateBossFight; bosses.md)')
        if n == 5: special.append('tree sequence (UpdateLevel5Sequence; bosses.md), armed by a cave trigger')
        if n == 9: special.append('level 9 script and finale (RunLevel9Script, EmitLevel9Sparkles; bosses.md)')
        if lv['proximity_trigger_count']: special.append('proximity traps / earthquake reveal (UpdateProximityTriggers; triggers.md, proximity-trap-residue.md)')
        if lv['script_ds'] != 0x2D60: special.append('scripted wind (LevelScriptTable -> ds:%04X; level-format.md 1.2)' % lv['script_ds'])
        node = nodes.get(n, {})
        levels.append(dict(
            level=n, file=lv['file'], role=node.get('role'), stage=node.get('stage'),
            world_map=node.get('world_map'), backdrop=lv['back_file'], music=lv['resource'],
            map=dict(cols=lv['map_cols'], rows=lv['map_rows']), start=lv['header']['start'],
            palette_ds='%04X' % lv['palette_ds'], camera_right_limit_col=lv['header']['camera_left'],
            tiles=dict(distinct_in_map=lv['distinct_tiles_in_map'], file_graphics=lv['file_tile_graphics'],
                       shared_graphics=lv['sprite_tile_refs'], animated_starts=len(lv['animated_tile_starts']),
                       foreground=len(lv['foreground_tiles']), ground_types=lv['ground_types_used'],
                       side_classes=lv['side_classes_used']),
            entities=ents, expert_only_entities=lv['expert_only_entities'],
            terrain_entities=dict(count=lv['terrain_entity_count'], kinds=lv['terrain_kinds']),
            triggers=dict(cave=lv['cave_trigger_count'], proximity=lv['proximity_trigger_count'],
                          secret_cells=lv['cell_change_count']),
            items=items, checkpoints=lv['checkpoints'], exits_open=lv['exit_objects'],
            warps=lv['warp_objects'], warp_target=lv['warp_target'],
            percent_totals=dict(secret_cells=lv['collect_total_main_added'], items=lv['collect_total_decor_added'],
                                doubled=lv['collect_totals_doubled']),
            password_digits=lv['password_digit_sources'], special=special))
    edges = [dict(e) for e in prog['edges']]
    for e in edges:
        for k in ('from', 'to'):
            if isinstance(e.get(k), int) and e[k] not in nodes: missing.append('progression edge to unknown level %r' % e[k])
    return dict(
        _doc='Machine-readable inventory of the shipped game content, generated by '
             '`python tools/content.py --manifest docs/specification/content-manifest.json` from the original '
             'level files and PRE2.EXE tables (derived structure only; no asset bytes). Every content type is '
             'joined with its semantic contract; "coverage" lists any type without one. Level = CurrentLevel '
             '(0-based); stage = number shown to the player.',
        levels=levels, progression_edges=edges, terminal_nodes=prog.get('terminal_nodes'),
        frontend=[
            dict(scene='late-year credits', contract='frontend.md 2.2', gate='clock year >= 1996'),
            dict(scene='TITUS', contract='frontend.md 2.3'), dict(scene='PRESENT', contract='frontend.md 2.4'),
            dict(scene='front end menu', contract='frontend.md 3'),
            dict(scene='attract: intro scene + demo playback', contract='frontend.md 3.4-3.5, input.md (demo log)'),
            dict(scene='MODE (beginner/expert)', contract='frontend.md 4'),
            dict(scene='ENTER CODE', contract='frontend.md 4, passwords.md'),
            dict(scene='world map scroll-in', contract='frontend.md 5, assets.md (MAP.SQZ)'),
            dict(scene='level exit: iris, walk-off, item tally', contract='level-progression.md'),
            dict(scene='death bounce, checkpoint respawn, life lost', contract='level-progression.md'),
            dict(scene='game over', contract='frontend.md 7'),
            dict(scene='CASTLE (beginner end after stage 8)', contract='frontend.md 6'),
            dict(scene='THEEND ending and intro picture by year', contract='frontend.md 8'),
            dict(scene='in-game credits (Ctrl+Alt+W), intro picture (Ctrl+Alt+E)', contract='frontend.md, input.md'),
            dict(scene='pause (P), give up (F2), lose life (F1), sound toggle (F3)', contract='input.md')],
        coverage=dict(missing_contracts=missing, ok=not missing))

def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--out', help='directory for per-level inventories and raw decoded blocks (use build/content)')
    ap.add_argument('--level', type=int, action='append', help='restrict to a level (0..15), repeatable')
    ap.add_argument('--full', action='store_true', help='print every record instead of counts')
    ap.add_argument('--check', action='store_true', help='verify the layout invariants')
    ap.add_argument('--manifest', help='write the content manifest JSON (docs/specification/content-manifest.json)')
    a = ap.parse_args()
    s = build(a.level, a.full, Path(a.out) if a.out else None)
    if a.manifest:
        m = manifest(build(None, False, None))
        Path(a.manifest).write_text(json.dumps(m, indent=1, sort_keys=True) + '\n', encoding='utf-8')
        print('manifest: %d levels, coverage %s' % (len(m['levels']), 'ok' if m['coverage']['ok'] else m['coverage']['missing_contracts']))
        if not m['coverage']['ok']: raise SystemExit(1)
        return
    if a.check:
        full_scope = build(None, False, None)
        check(full_scope); print('content check ok: %d levels' % len(full_scope['levels'])); return
    print(json.dumps(s, indent=1, sort_keys=True))

if __name__ == '__main__':
    main()
