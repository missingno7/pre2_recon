# Asset and container formats (PRE2.EXE data files)

Scope: every generic file format the original reads (SQZ containers, raw files, sprite sheet, tile
graphics, pictures, palettes, fonts, the resource table). Level file *content* is in level-format.md,
audio modules in audio.md. Reference decoders verified against the original: `c/sqz.c`
(routine-by-routine translation of LoadSqzFile and its codecs) and `native/sqz.c` (compact, behaviour
identical on all shipped files except PRE2.SQZ, see section 12). Names are the reconstruction labels.
Machine-dependent historical plumbing (segments, EMS/XMS, VGA) is in hardware-artifacts.md; this file
is machine-independent: every offset below is a byte offset inside the decoded file.

All values little-endian. "6-bit" means a VGA DAC component 0..63 (multiply by 255/63 for 8 bit).

## 1. Overview

53 data files ship with the game (assets/*.SQZ, *.TRK, PRE2.EXE); the three other files in assets/ are
tooling notes. 40 are `.SQZ`, 12 are `.TRK` (tracker modules, also LZSS-compressed), 1 is the EXE.
Every file except PRE2.EXE is compressed. LoadSqzFile (the only reader) picks the codec from the first
header bytes; all decoded blocks are plain byte images that the program then interprets (rest of this
document). No file has a checksum; no file is encrypted. The game never writes any file.

Frame tables (sprite widths/heights/hot spots), the 18-slot resource table, level -> file maps,
palettes and the glyph-index mapping are in the **EXE data**, not in the files (sections 4, 6, 9).

## 2. SQZ container and the three codecs

Dispatch (LoadSqzFile, then LoadLzwStream, then LoadLzssStream; `native/sqz.c: sqz_decode`):

| Test | Codec |
|---|---|
| word at 0 = 4CB4h (bytes B4 4C) | LZSS |
| else byte 1 = 10h (high nibble 1) | LZW |
| else | Huffman + run length |

(The original re-reads the header per codec attempt; the visible result is the table above. KEYB, CASTLE, TITUS, PRESENT, PRE2, LEVEL8 are LZW; SAMPLE and THEEND are
Huffman; everything else, including all 12 TRK, is LZSS.)

### 2.1 LZSS (34 of 40 SQZ files, all TRK)

Header, 17 bytes: `B4 4C CD 21` (DOS "exit" stub, so the file is also a harmless .COM), bytes 4..7 =
`9D 89 64 6C` (signature, checked by native/sqz.c), byte 8 = 7Ah (constant), bytes 9..13 not read by
the decoder (vary per file: probably the packer's own state; unread, open item MINOR). Bytes 14..16
hold the decoded size: `size = (b14 >> 2) << 16 | b16 << 8 | b15` (the low 2 bits of b14 are not
used; checked on all shipped files: BACK0 32000, SPRITES 156984, UNION 69632). The original uses the
size only to allocate; decoding ends at the end code, not at the size (the two agree on every file).
Stream at offset 17: 16-bit words read little-endian, bits consumed LSB first. The next word is read
when the 16th bit of the current word has been consumed (one-word look-ahead).

```
bit(): v = bits & 1; bits >>= 1; if (--left == 0) { bits = next_word(); left = 16 }; return v
loop:
  if bit() == 1:  out = next_byte()                                  // literal
  else:
    form = bit(); lo = next_byte(); hi = 0xFF
    if form == 0:
      if bit() == 0: if lo == 0xFF: END;  count = 2                 // short copy, dist 1..255
      else: hi = ((hi<<1|bit()) three times) - 1; count = 2         // 3 more bits, hi = (1110b|bits)-1 & FF
    else:
      hi = hi<<1 | bit()
      if bit() == 0:
        d = 2; repeat 3 times: if bit() == 1 break; hi = hi<<1 | bit(); d *= 2
        hi = hi - d
      d = 2; for up to 4 times: d++; if bit() == 1 -> count = d, done  // unary part: counts 3..6
      if not done:
        if bit() == 1: count = 7 + bit()                              // 7 or 8
        else if bit() == 1: count = next_byte() + 17                  // 17..272
        else: count = (3 bits MSB first) + 9                          // 9..16
    dist = 65536 - (hi << 8 | lo)                                     // copy from out[pos - dist]
    copy `count` bytes forward byte by byte (overlap allowed)
```
Exact bit order: `c/sqz.c` lz_decode and `native/sqz.c` lz() (4-line equivalents). All arithmetic on
`hi` is 8-bit (wraps). A distance beyond the bytes already produced is a corrupt file (the original
copies from whatever precedes the buffer; no shipped file does this).
Original input handling (ART): 0F000h-byte window refilled when the read pointer passes a threshold,
or read from EMS/XMS copies for resident music; output may cross 64 KiB segment boundaries (handled
by moving ES). Nothing of this is observable.

### 2.2 LZW (KEYB, CASTLE, TITUS, PRESENT, PRE2, LEVEL8)

Header, 4 bytes: `size = b0 << 16 | b3 << 8 | b2` (decoded size, allocation hint only); byte 1 =
10h (type; low nibble ignored by the test, 0 in all files). Code stream starts at offset 4 and is read
MSB-first, variable width 9..12 bits. Codes: 100h clear, 101h end, 102h.. dictionary.

```
loop (restart after every clear):
  width = 9; next = 0x102; threshold = 0x200
  prev = code(); if prev == 0x101: END; out(prev); first = prev     // first code is a literal
  loop:
    if next == threshold && width != 12: width++, threshold *= 2    // widening happens BEFORE reading
    cur = code(); if cur == 0x101: END; if cur == 0x100: break (restart)
    v = cur; stack = []
    if cur >= next: push(first); v = prev                           // KwKwK case
    while v >= 0x100: push(suffix[v]); v = prefix[v]
    push(v); first = v; emit stack reversed
    if next < 0x1000: suffix[next] = first; prefix[next] = prev; next++
    prev = cur
```
Dictionary is `prefix[4096]` (words) and `suffix[4096]` (bytes), reset only by code 100h. After the
table is full (next = 1000h) no entries are added and width stays 12. The last-code quirk: the very
first code after a restart is stored as a literal even if > 0FFh (not produced by the packer).
`c/sqz.c: decode_lzw`, `native/sqz.c: lzw`. The size field equals the real decoded size on every
file (including PRE2.SQZ = 87452 = size of PRE2.EXE).

### 2.3 Huffman + run length (SAMPLE, THEEND)

Header 6 bytes: bytes 0..1 = high word, bytes 2..3 = low word of the size (LE words; decoded output is
**size + 1** bytes on both shipped files: THEEND header 10300h, output 66305; SAMPLE header ED60h,
output 60769), bytes 4..5 = length in bytes of the tree. The tree follows (offset 6), then the bit
stream (MSB first) to the end of the file.

Tree: 16-bit LE words, root at tree offset 0. Node at offset N has the 0-child at N+0 and the 1-child
at N+2. A child word with bit 15 set is a leaf with symbol (word & 7FFFh); otherwise it is the byte
offset of the next node. Symbols: 0..255 literal byte; 256..511: run of the **previous output byte**,
`count = symbol & FF`; count 0 -> count = the next symbol; count 1 -> count = (next symbol & FF) << 8 |
(the one after & FF); count >= 2 -> as is. Decoding ends when the input is exhausted (no end symbol).

Quirk (reproduced by native/sqz.c, unobserved by anything else): the original refills its input in
2800h-byte blocks and decodes whole 16-bit words; when the stream length is odd the last refill leaves
one stale byte, so decoding runs to a word boundary and can emit one extra byte; that is the "+1".
A clean reimplementation should simply emit the bytes up to the header size and ignore the extra byte
(both files then match the original's useful output; the extra byte is outside the data they use).
Open (MINOR): the value of that extra byte is not specified here; no consumer reads it.

## 3. Raw files and start-up files

`LoadRawFile` (used only when OptionBits 20h is set, never in practice, via LoadResourceFile) reads a
file uncompressed into the heap. `PRE2.EXE` is the only raw file and is never read by the game itself.

Start-up files, in the order ProgramEntry loads them (hardware-artifacts.md section 8):

| File | Decoded | Use |
|---|---|---|
| KEYB.SQZ | 2048 | Input-log seed: the first 800h bytes are copied to the input log (ds:003Fh); (value,count) byte pairs as read by PollInputState. Tail: `AA 55 AA 55 AA 55 01 00`-style end marker and expert-flag/level bytes (INPUT owner; see input spec) |
| ALLFONTS.SQZ | 10528 | font, section 8 (decoded at the same segment as KEYB; its segment is FontSheetSegment) |
| FRONT.SQZ | 20864 | front-end graphics (skipped with /A; DrawForegroundTile then reads segment 0) |
| SAMPLE.SQZ | 60769 | sound effect bank (Huffman) loaded by InitSoundDevices into SfxBankSegment (audio.md) |
| TITUS.SQZ, PRESENT.SQZ | 66304 / 96128 | mode-13h pictures (section 5.2) |
| SPRITES.SQZ | 156984 | sprite sheet, section 4 |

## 4. Sprite sheet (SPRITES.SQZ + EXE frame tables)

**Frame table (EXE data)**, 460 frames, indices 0..459, terminated by a width byte of 0:

| Table | Address | Layout |
|---|---|---|
| FrameWidths / FrameHeights | ds:7190h / ds:7191h | pairs (width in pixels, height in rows), stride 2 |
| FrameHotX / FrameHotY | ds:752Ah / ds:752Bh | pairs, stride 2. HotY is rewritten at load (up to the first zero height): `hotY' = height - hotY` (8-bit) |
| FrameDataOffsets / FrameDataSegments | ds:5F48h / ds:62E8h | built at load (below): offset and segment of the frame's expanded data |

Max width 104, max height 70. A frame word in an object is 13 bits, so an index >= 461 reads past the
terminator (unpredictable; none occurs).

**SPRITES.SQZ** (156984 bytes) holds, for each frame in index order with no padding or header,
four bit-planes: `bytes_per_row = ceil(width / 8)`, plane k = `bytes_per_row * height` bytes,
row-major, top row first, most significant bit leftmost, plane order 0..3 = colour bits 1, 2, 4, 8.
The size is exactly `sum(4 * bytes_per_row * height)` over the 460 frames (verified:
156984). Pixel colour = `p0 | p1<<1 | p2<<2 | p3<<3`, 0..15; transparency is the colour-0 mask
(next paragraph) and the 16 colours index the level palette (section 6).

**Load expansion (ExpandSpriteFrames)**: each frame becomes five blocks, `n = bytes_per_row * height`
bytes each: block 0 = mask (OR of the four planes: bit set = pixel not colour 0), blocks 1..4 = the
planes. Expanded size 196230 bytes. For a clean implementation: derive the mask per frame as above,
nothing else is needed. The original does the expansion in place from the low end after moving the raw
data up (MoveSpriteDataUp) and then BuildFrameOffsets computes the per-frame start (offset advances
by `5 * n`; segment advances 100h paragraphs when the offset reaches 1000h, subtracted once per frame,
so frame data is paragraph-addressed). Machine plumbing only.

Hot spot: the draw position of a frame is the object position minus (HotX, adjusted HotY) (render spec).
The load order is observable only in so far that the sprite sheet is loaded before level state
(hardware-artifacts.md section 8).

## 5. Pictures

All pictures are decoded blocks used once and then discarded (the heap is reset), except the resident
slots of section 9.

### 5.1 Planar pictures (BACK0..BACK5, MOTIF, GAMEOVER, MENU2, FRONT body)

320 x 200, 16 colours, four bit-planes stored one after the other, each 8000 bytes = 40 bytes x 200
rows (row-major, MSB left). Total 32000 bytes. MENU2.SQZ (32048 bytes) appends a 48-byte palette
(16 x RGB 6-bit) at offset 32000 (`ShowPlanarPicture`: palette at picture + 7D0h paragraphs; the
routine then zeroes 2D0h bytes after offset 7D30h of the picture block). BACK files carry no palette:
they use the level palette (section 6). GAMEOVER is drawn to the off-screen page and its palette is the
EXE table at ds:AFE8h (48 bytes). MOTIF fills the screen (map mask 1, 2, 4, 8).

BACK files: one per backdrop id 0..5, chosen by `BackFileCharTable[level]` (back-file character per level,
20 bytes, 16 used): levels 0..15 -> `0 0 0 1 1 1 2 3 3 0 4 4 4 5 0 2`. The file is
decoded and copied to the backdrop area; observable meaning: the parallax backdrop image.
Level file names are `LEVEL` + one of `1..9, A..G` (+ `.SQZ`), level id 0..0Fh = file `1..9,A..G`.

### 5.2 Mode 13h pictures (TITUS, PRESENT, CASTLE, THEEND, MENU)

Decoded block of 66304 bytes (10300h; THEEND 66305): bytes 0..767 = palette, 256 entries x RGB
(6-bit); bytes 768..64767 = pixels, 320 x 200 chunky, one byte per pixel, row-major; bytes
64768..66303 = zero padding (verified on all four 66304-byte files). `ShowMode13PictureFadeIn`:
mode 13h set, DAC cleared to black, pixel block copied to A000:0, then the fade of section 6.3 over
`count` palette entries (TITUS 16, THEEND 16 (`ShowEndingPicture`: CL = 10h), MENU A0h = 160, PRESENT and
CASTLE FFh = 255).
PRESENT (96128 bytes): the picture block above (66304 bytes) followed by a 320 x 93 strip
(29760 bytes = 3A20h words, copied to the start of the screen) and 64 trailing bytes (open, MINOR): the strip is the logo drawn over the picture while the palette
morphs (6.4).

### 5.3 MAP.SQZ (world map, 64000 bytes)

Resolved: 640 x 200, 16 colours, EGA planar (4 planes x 16000 bytes, 80-byte rows, MSB left), palette
ds:B0E8h. The full specification, including the scroll window and the marker stamp, is the section
"World map (MAP.SQZ)" at the end of this file.

### 5.4 Mode 12h pictures (LEVELH / LEVELI, intro picture)

640 x 415 pixels, 16 grey levels. Each file holds **two planes** of 33200 bytes (80 bytes x 415 rows,
MSB left): LEVELH = planes 0 and 1 (map masks 1, 2), LEVELI = planes 2 and 3 (masks 4, 8); each
plane is copied to A000:0000 (66400 bytes per file; verified). The DAC is loaded with 16 equal
RGB entries `v = 0, 4, 8, ..., 60` (so pixel value n = grey 4n of 63). Shown by ShowIntroBody (when
ClockYear >= 1994 or the keyed intro gate passes), then the game returns to mode 0Dh. The first LEVELI
load in ShowIntroBody is overwritten by the LEVELH load and discarded (quirk; no effect).

## 6. Palettes

### 6.1 Tables in the EXE

| Item | Address | Format |
|---|---|---|
| Startup 16-entry DAC table | ds:287Eh (right after DemoRepeatCount, unlabelled) | 16 x (R,G,B) 6-bit: entries 0, 1 black; 2..4 green 003C00; 5..15 a yellow-to-brown ramp 3C3C1C, 3C3C0C, 3C3800, 383000, 342C00, 342400, 2C2400, 241C00, 201800, 181400, 141000; in effect only before the first level palette |
| Attribute palette table | ds:28B0h | 17 bytes `00..0F` + overscan 00 (identity, INT 10h AX=1002h) |
| LevelPaletteTable | ds:2D00h | 16 words, one per level id: ds offset of that level's 48-byte palette |
| Level palettes | ds:2AACh, 2ADCh, 2B0Ch, 2B3Ch, 2B6Ch, 2B9Ch, 2BCCh, 2BFCh, 2C5Ch, 2C8Ch, 2CBCh | 11 distinct palettes of 16 x RGB (6-bit); entries 0..11 are common (`00 00 00 / 38 28 20 / 28 18 10 / 20 10 08 ...` = black, skin and brown ramps) and entries 12..15 vary per world |
| Fade target | ds:ACB7h | 48 bytes, the DAC block the pause/level fade moves to |
| Menu/other | ds:AFE8h (GAMEOVER), B0E8h, B118h, 2A63h, ACE7h (PRESENT morph target, 768 bytes) | same format |

Level id -> palette offset: 0:2BFC 1:2C5C 2:2BCC 3:2B9C 4:2B0C 5:2B6C 6:2AAC 7:2B3C 8:2ADC 9:2ADC
A:2C8C B:2C8C C:2C8C D:2CBC E:2ADC F:2AAC (measured from the image; levels 8, 9, E share a palette,
A..C share another). SetLevelPalette: AX=1012h (set DAC block 0..15) from the table. SetStartupPalette
and SetDacBlock0To15IfFlag only act when OptionVByte = 5 (set by CheckVgaAdapter on a good adapter,
default). Component values are 6-bit; 8-bit conversion `c * 255 / 63` (or `c << 2 | c >> 4`).

### 6.2 Where each file gets its palette

BACK*, level screens: LevelPaletteTable. MENU2: 48 bytes at 32000. mode-13h pictures: first 768 bytes.
GAMEOVER: ds:AFE8h. LEVELH/I: generated greys. MOTIF: the level/menu palette current at the time.

### 6.3 Fade-in (ShowMode13PictureFadeIn and ShowPlanarPicture: fade_in_passes)

Presentation requirement (PRES). Target palette = the picture's palette (6-bit). Start: all DAC entries
0. One pass: for entries `0..count-1` in order, wait for vertical retrace every 32 entries (when index
mod 32 = 0), read the DAC entry, and for each of R, G, B: if `target > current` and `current <= 3Dh`
then `current += 2`. A pass that changed no component ends the fade. Behaviours to keep:
(a) step is +2, never clamped: a component can overshoot its target by 1 (target odd, current =
target - 1 -> target + 1), and a target of 3Fh is reached only from an odd current (3Eh is
never raised: `current <= 3Dh` is required) so a target 3Fh can stop at 3Eh;
(b) fade-in only raises; it never lowers (pictures start black, so this is the whole story);
(c) `count` = number of entries faded (TITUS 16, THEEND 16, MENU 160, PRESENT/CASTLE FFh = 255, so entry 255
stays black; with count 16 every entry from 16 up stays black); (d) with fades disabled (OptionBits bit 0 clear, the /F switch) the first pass writes
480 bytes (160 entries) instantly and ends. Native default: fades enabled.
A pass takes `ceil(count / 32)` retraces, so each pass is ~count/32 frames at 70 Hz; the whole fade
takes up to 32 passes (63 / 2) -> roughly 0.5 s for count 160-255, 0.1 s for 16.

### 6.4 PRESENT palette morph (ShowPresentTitle)

After the logo strip is drawn: the live DAC (768 bytes) is read into a buffer; each pass moves every
component toward the target at ds:ACE7h by 2 (down or up) and snaps to the target when |delta| < 2;
the BL counter writes a retrace every 82 (52h) components, continuing across passes; passes repeat
while any component snapped. Output for a component is `out = target` if |target - cur| < 2 else
`cur +/- 2`. (c/screens.c: ShowPresentTitle.)

### 6.5 Fade-out (FadeOutPaletteToBlack) and the level palette fade (StepPaletteFade)

FadeOut: only when OptionBits bit 0 is set and OptionVByte = 5; per pass, for every entry of the
first `FadeEntryCount` (default 16) subtract 4 from each component (floor at 0); a retrace every 32
entries; repeat until nothing was above 4. A component of 4 reaches 0 only on the next pass.
StepPaletteFade (level start/death fade of the 16-colour palette, FadeOutActive / FadeInActive flags):
`PaletteFadeStep` counts up each call; for each of the 48 components `d = |src - tgt|`; if `d > step`
the output moves `step` toward the target, else it snaps to the target. When no component moved, both
flags clear. Fade-out goes level palette -> ds:ACB7h, fade-in the reverse. Called once per game step,
so the speed is the step count (24.28 steps/s).

## 7. Tile graphics

A tile is 16 x 16 pixels, 4 bit-planes. Stored as **128 bytes: plane 0, 1, 2, 3 each 32 bytes**, each
plane = 16 rows x 2 bytes (row-major, leftmost pixel = MSB of the first byte of a row). The plane order
is colour bit 0 first (same as the sprite sheet).

Two sources, both addressed by the level's TileIndexTable (256 words = first 512 bytes of the level
file's post-map block; level-format.md for the surrounding layout):

* index `i < 100h`: tile graphic `i` of the level file, at `tile_data_base + i * 128`, where
  tile_data_base = (end of map = `MapRows * 256`) + 512. LoadLevelTileSet. In every shipped level
  the used low indices form exactly `0 .. N-1` and the tile data length is `N * 128`; the level file
  size is `MapRows*256 + 512 + N*128 + 13A5h` (verified for all 16 level files; levels D and G have
  N = 0: all their tiles are shared).
* index `i >= 100h`: shared tile `i - 100h` from **UNION.SQZ** (69632 bytes = 544 tiles x 128).
  UploadSpriteTiles reads it from the resident slot 7 (TileSheetSegment is a misleading historical
  name for the UNION tile sheet segment: the SPRITES.SQZ segment is SpriteDataSegment).

Cache: the 256 table entries are uploaded into 256 cache slots in table order (cache slot = table
index, so tile graphic identity is the TileIndexTable entry, max 256 distinct graphics on screen/level).
Then ClassifyTileCache classifies each slot: all pixels colour 0 -> class 0... see level-format/render
spec for the class (opaque / transparent / mixed mask copies; a mixed tile stores its 32-byte colour-0
mask). Rendering consumers need only: 256 tile pictures of 16x16 indexed colour + a class per tile.
Table entry value FFFFh occurs (unused entries; indexes >= 100h beyond 544 would read past UNION).

## 8. ALLFONTS.SQZ (font and HUD glyph image)

Decoded 10528 bytes (LZSS). Glyph record = **48 bytes = 4 planes x 12 rows x 1 byte** (8 x 12 pixels,
plane-major: plane 0 rows 0..11, plane 1 rows 0..11, ...; MSB left; colour = plane bits; palette is
the current level palette). DrawFontChar(c):
`g = c - 30h; if g > 9: g -= 2; glyph = g * 48` (8-bit arithmetic); `c = 20h` clears the cell. The
cell is 8 px wide: TextByteColumn advances by 1 per character (40 columns per row, 12-row cells).

Glyph index map: 0..9 = '0'..'9'; the digit range is followed by 10 = '!', 11 = '?', 12 = ',', 13 = '&'
shape, 14 = '.' (from the image; character codes `<`, `=`, `>`, `?`, `@` select glyphs 10..14), 15..40
= 'A'..'Z'. Characters `:` (3Ah) and `;` (3Bh) map to glyph 8 and 9 (they draw the digits 8 and 9:
quirk, so no string uses them as punctuation). Characters below `0` other than space (21h..2Fh) and
above `Z` index past the glyph area (8-bit g wraps: reads whatever follows ALLFONTS in memory); none
is printed. Lower case is not supported (the program prints upper-case text only).
Glyph indices >= 41 are HUD pieces (blocks, icons) drawn by other routines directly from the
font segment (FontSheetSegment): e.g. glyph 41 is a solid colour-15 block (row of `f` over `#`), glyph 42 is
empty, 43.. are the HUD digits/icons (HUD owner).

8.1 Runtime corruption (QUIRK): ProgramEntry writes the font segment value into ds:003Dh while DS =
the font segment itself (`mov ds:[3Dh], ax` after the segment switch), overwriting ALLFONTS bytes
3Dh..3Eh = glyph 1, plane 1 rows 1..2 (the digit '1'). The '1' therefore renders with those two bytes
replaced by the low/high byte of the segment word. A pixel-exact reimplementation must patch the two
bytes with the original segment value (machine-dependent: the value depends on the load address; the
shipped DOS image is deterministic: the segment of the ALLFONTS block). The glyph file itself is clean.
8.2 Print helpers: PrintAsciiz = DrawFontChar over a zero-terminated string; PrintDecimalWord prints a
16-bit value in 5 positions (divisors 10000..1), replacing leading zeros with spaces (20h) except the
last digit; there is no sign, no padding to the left of the first digit beyond the spaces, no hex
variant in use (PrintHexWord exists but is dead).
8.3 Over-read: RunCallbackMapScreen's shift-table builder reads `560h` words from font offset 1FE0h
(to 2A80h) although the data ends at 2920h (10528): 384 bytes beyond the block, i.e. whatever the
decoder left after ALLFONTS in memory (deterministic in DOS; a clean port should read zeros). The
bytes 1FE0h..2920h are otherwise unreferenced by any routine found (open, MINOR).

## 9. The 18-slot resource table

Resource slots are the files kept (cached) or loaded on demand by PageInResource / ActivateResourceSlot.
Tables in the EXE, indexed by slot id (0..17; names via ResourceNameAt, ds:09E0h):

| Slot | File | Size KB | Initial flags | Kind / consumer |
|---|---|---|---|---|
| 0 | PRES.TRK | 1Eh | 00 | music (audio.md) |
| 1 | CODE.TRK | 04 | 02 | music, activated by the MOTIF (code) screen |
| 2 | CARTE.TRK | 05 | 02 | music, activated by ShowWorldMapScrollIn |
| 3 | PRESENTA.TRK | 2Dh | 00 | music of the PRESENT title (started at start-up) |
| 4 | GLACE.TRK | 1Ch | 00 | music |
| 5 | MAP.SQZ | 24h | 08 | world map picture (5.3), pinned |
| 6 | MOTIF.SQZ | 0Ah | 0A | planar picture (5.1), pinned, location code 02 |
| 7 | UNION.SQZ | 2Dh | 08 | shared tiles (section 7), pinned |
| 8 | MENU.SQZ | 15h | 08 | mode-13h picture shown by RunFrontEnd, pinned |
| 9 | MINES.TRK | 16h | 00 | music |
| 10 | MYSTERY.TRK | 1Eh | 00 | music |
| 11 | GAMEOVER.SQZ | 0Bh | 08 | game over picture, pinned |
| 12 | MENU2.SQZ | 13h | 08 | planar picture shown before RunLevelIntroScene, pinned |
| 13 | MONSTER.TRK | 19h | 00 | music |
| 14 | FINAL.TRK | 1Bh | 00 | music |
| 15 | BRAVO.TRK | 17h | 00 | music |
| 16 | KOOL.TRK | 1Ah | 00 | music |
| 17 | BOULA.TRK | 13h | 00 | music |

Which track plays when is in audio.md (slot id passed to ActivateResourceSlot, e.g. 0Fh at the level
start, 11h at game over, 0Dh in MODULE3).

Size KB = `ceil(compressed file size / 1024)` (UNION 45272 B -> 45 = 2Dh, MAP 36121 -> 36 = 24h, PRES
30103 -> 30 = 1Eh; holds for all 18). It is the capacity reserved in EMS/XMS or conventional memory
for the compressed copy, not the decoded size. The initial
flags are the post-InitResourceMemory defaults (pre-init bytes in the image); bits: 01 = the active music slot,
02/04 = location code (02 conventional copy, 04 EMS, 06 XMS), 08 = pinned (kept at the heap top), 10 = not
for XMS.
ResourceSlotList (init order) = D,5,6,1,2,7,11h,0B,0C,0,0F,3,8,9,0A,4,10h,0E. InitResourceMemory
copies the **compressed** files into EMS/XMS or conventional memory so later PageIn is a decompress from
memory, not a disk read. Natively unreachable and unobservable: the content of a slot is identical
however it was cached. Observable: pinned slots stay resident, others are reloaded at the start of each
level (short load). Level music slots map per world (LEVEL music table in audio.md).

## 10. Every shipped file: format and consumer

| File | Bytes | Codec | Decoded | Consumer |
|---|---|---|---|---|
| ALLFONTS.SQZ | 4097 | LZSS | 10528 | font (section 8) |
| BACK0..BACK5.SQZ | 6449 / 16423 / 15400 / 19233 / 13257 / 13636 | LZSS | 32000 each | planar backdrops (5.1) |
| BOULA, BRAVO, CARTE, CODE, FINAL, GLACE, KOOL, MINES, MONSTER, MYSTERY, PRES, PRESENTA .TRK | 18762, 23057, 4237, 3491, 27545, 28396, 26532, 21577, 24751, 29937, 30103, 45927 | LZSS | 33706, 33548, 6664, 8012, 55516, 43228, 43580, 38764, 38404, 47414, 48580, 66528 | music modules (audio.md), slots 17, 15, 2, 1, 14, 4, 16, 9, 13, 10, 0, 3 |
| CASTLE.SQZ | 23233 | LZW | 66304 | mode-13h picture, levels 8/9 intro (if ExpertMode = 0) |
| FRONT.SQZ | 14539 | LZSS | 20864 | front-end/world graphics (ForegroundTileSegment) |
| GAMEOVER.SQZ | 10553 | LZSS | 32000 | slot 11 |
| KEYB.SQZ | 521 | LZW | 2048 | input log seed |
| LEVEL1..9, A..G .SQZ | 7328, 14157, 15756, 22432, 31405, 17922, 12100, 32432, 26252, 20060, 1739, 1547, 1798, 17621, 5276, 6079 | LZSS (LEVEL8 LZW) | 21797, 43429, 31909, 41637, 61733, 60453, 42661, 58789, 56101, 33829, 12453, 18981, 18597, 37797, 54565, 27045 | level files (level-format.md); size = MapRows*256 + 512 + N*128 + 13A5h |
| LEVELH.SQZ, LEVELI.SQZ | 39424 / 24312 | LZSS | 66400 each | mode-12h intro picture (5.4) |
| MAP.SQZ | 36121 | LZSS | 64000 | slot 5 world map (5.3) |
| MENU.SQZ | 21201 | LZSS | 66304 | slot 8 mode-13h menu picture |
| MENU2.SQZ | 18930 | LZSS | 32048 | slot 12 planar + 48-byte palette |
| MOTIF.SQZ | 9396 | LZSS | 32000 | slot 6 planar picture |
| PRE2.EXE | 87452 | none | 87452 | the program (never read by the game) |
| PRE2.SQZ | 47508 | LZW | 87452 (= PRE2.EXE) | wrapper copy of the EXE; never loaded by the game (native sqz_decode mis-decodes it, section 12) |
| PRESENT.SQZ | 36739 | LZW | 96128 | mode-13h picture + logo strip (5.2) |
| SAMPLE.SQZ | 55917 | Huffman | 60769 | sound effect samples (audio.md) |
| SPRITES.SQZ | 93621 | LZSS | 156984 | sprite sheet (section 4) |
| THEEND.SQZ | 13549 | Huffman | 66305 | mode-13h ending picture |
| TITUS.SQZ | 5676 | LZW | 66304 | mode-13h title picture |
| UNION.SQZ | 45272 | LZSS | 69632 | shared tile sheet, 544 tiles (section 7), slot 7 |

(The coordinator's "61 files" counted the three helper files and some stale listings; there are 53
data files.)

## 11. Deterministic extraction (no ASM needed)

1. Read the file; choose the codec by section 2 (B4 4C: LZSS; byte1 = 10h: LZW; else Huffman).
2. Decode with `c/sqz.c` or `native/sqz.c: sqz_decode` (the same algorithm in 118 lines); output length
   equals the header size field (+1 for Huffman).
3. Interpret by file class:
   - level: `MapRows*256` map bytes, 256-word tile index, `N*128` tile bytes, 13A5h state block
     (MapRows from the EXE level table); tiles: section 7.
   - UNION: 544 tiles x 128 bytes (planes 0..3 of 32 B each).
   - SPRITES: build frame offsets by summing `4 * ceil(w/8) * h` with the EXE frame table
     (FrameWidths at image offset `9FF0h + 7190h`, pairs (w,h), 460 frames), then planes as section 4.
   - planar picture: 4 planes x 8000 B (BACK, MOTIF, GAMEOVER, MENU2 + palette at 32000).
   - mode 13h picture: 768-byte palette then 64000 pixel bytes; PRESENT adds the strip.
   - LEVELH/I: 2 planes x 33200 B (80 x 415), planes 0,1 from H and 2,3 from I.
   - ALLFONTS: 48-byte glyphs (section 8).
   - TRK / SAMPLE / KEYB: audio.md / input spec.
4. Convert planar to indexed: `pixel = sum(plane_k_bit << k)`.
No step needs the original machine; the only non-file inputs are the EXE tables (frame table, palettes,
level file map, resource table) which are in `build/program.bin` at image offset `9FF0h + ds offset`.

## 12. Cross-checks against the other projects

Detailed in evidence/SC-HW.md (Discrepancies). Summary: the three decoders agree with blues p2
`unpack.c` and pre2_port codecs on all shipped files except: (1) native sqz_decode produces 3056 bytes
for PRE2.SQZ instead of 87452; (2) the Huffman "+1" extra byte and the LZSS header-size/unused-byte
descriptions differ in pre2_port; (3) blues treats the frame count as 461 where the original has 460
frames plus the terminator.

## World map (MAP.SQZ)

Resolved by evidence/W2-MAP.md (decoded, rendered and cross-checked against a simulation of the scroll loop;
the extra stamping pass and the 80-byte stride in ShowWorldMapScrollIn are explained below). Supersedes the
"not resolved" wording of 5.3.

**Layout.** 64000 bytes = a 640 x 200 picture, 16 colours, EGA planar, 4 planes of 16000 bytes each, plane
order 0, 1, 2, 3 at offsets 0, 3E80h, 7D00h, BB80h. Inside a plane: 200 rows of 80 bytes (row r at
`r * 80`), bit 7 of a byte = leftmost pixel. Pixel (x, y) value:
`v = sum over p of ((buf[p*16000 + y*80 + x/8] >> (7 - x%8)) & 1) << p`  (plane p = bit p of the colour index,
the VGA map-mask order 1, 2, 4, 8 used when the plane is copied to VRAM). No header, no interleave.

**Palette.** 16 DAC entries, 6-bit RGB, from `ds:B0E8h` (48 bytes, loaded with INT 10h AX=1012h, BX=0, CX=16
in ShowWorldMapScrollIn; the attribute palette is the identity table from the preceding SetLevelVideoMode, ds:2A63h,
so index = DAC entry). Not read from any file. 8-bit value = `v * 255 / 63`.
```
 0 (00,00,00)  1 (38,28,20)  2 (28,18,10)  3 (20,10,08)  4 (10,28,38)  5 (28,00,08)  6 (00,00,00)  7 (38,30,08)
 8 (00,14,00)  9 (00,20,00) 10 (08,30,08) 11 (34,20,14) 12 (14,18,1C) 13 (1C,20,24) 14 (28,28,2C) 15 (38,38,38)
```
(hex 6-bit components). 0 and 6 are both black. (The other 48-byte block right after it, with the first byte 08h, is
the palette of RunCallbackMapScreen, a different screen.)

**What the picture is.** A side-on landscape strip drawn with black sky: at the left a grey boulder cave with
grassy ledges, then a dense green forest, a huge gnarled tree trunk with branches in the middle, a snow-capped
mountain over a snow/earth bank, and at the right a stone castle wall with a carved face, with striped stone
foundations underneath. The ten `MapNodeTable` positions (section 5.1 of frontend.md) all fall on
visible ground features: nodes 0..3 on the rocky-cave ledges, 4 and 5 in the forest/on the stone base at the
tree's foot, 6 on the tree trunk, 7 on the snow bank, 8 and 9 on the castle wall; the marker is
stamped with its top-left at `(x & ~7, y - 32)`, i.e. its feet near `(x + 16, y + 2)`. The right end of the picture (x ~ 630..639) is
black margin that is never shown.

**AND-mask pass = marker stamp.** The `not al; and es:[di]` ... `or es:[di]` pass (ShowWorldMapScrollIn, label
loc_9585 loop) is not a mask over the map itself: it composites sprite frame 457 (40 x 34 px: block 0 = mask,
blocks 1..4 = colour planes 0..3, each 5 bytes x 34 rows) into the decoded buffer at byte offset
`((y - 32) & 255) * 80 + (x >> 3)` of every plane (plane offsets 0, 3E80h, 7D00h, -4480h = BB80h mod 64K):
`plane = (plane & ~mask) | colour`. The row stride 50h = 80 is the map's row pitch. It runs once per map screen, before the scroll;
the buffer is not otherwise modified. (`(y-32) & 255` wraps for y < 32 but every table y >= 80.) No "path" is drawn;
the picture contains no path or number text, and no font is used on this screen.

**Visible window.** The screen is 39 byte columns = 312 px wide (CRTC 01h = 26h), 200 rows, pitch 40 bytes. Each frame
`MapScrollX = X` (X = 8..639, +1 per ~70 Hz retrace; the last displayed frame is X = 639, then a 70-frame hold on it):
display start = X / 8, pel pan = X & 7. Every 8th frame, after the pan is set, map byte column X/8 - 1 (200 rows, 4 planes) is copied to
VRAM address `col + 40 * row`. Because the VRAM row pitch (40) is half the map pitch (80), map columns >= 40 wrap into the next
row, and the window reads them back shifted. Net effect (simulated exactly and compared pixel for pixel
at X = 200, 400, 639, 0 mismatches):

- Window pixel (p, r), p = 0..311, r = 0..198 shows map pixel `(X - 320 + p, r + 1)`: **the displayed 312 x 200
  window shows map columns X-320 .. X-9, one scanline up** (map row 0 is never shown; window row 199 is
  never written by the copy and stays black).
- Pixels with `X - 320 + p < 0` or beyond the last copied column are black (the VRAM starts black), so the
  map enters from the right edge (right-aligned: map columns 0..X-9 visible at window x = x + 320 - X) until X = 320 where its left edge reaches the window's
  left edge, then slides out left at 1 px/frame. The final frame X = 639 shows map columns 319 .. 630.
  The whole map 0..630 passes through the window; columns 631..639 are never shown.
- A clean game may just scroll a 640 x 200 image: window left edge = `X - 320` (clamp: black outside 0..630), starting
  with X = 8 (the first frame is almost all black) and ending after X = 639; row offset +1 (draw the
  image one pixel higher) to match the original.

Compare 5.3: its "X = 640" and "320..631" are one frame late (the loop ends when X reaches 640 without
displaying it): the last shown window is 319..630.

**Extraction recipe** (decoded 64000 bytes `d`; sqz codec in 5.x / tools/content.py `sqz_decode`):
1. `img[y][x] = sum(((d[p*16000 + y*80 + x//8] >> (7 - x%8)) & 1) << p for p in 0..3)`, 640 x 200, indices 0..15.
2. Palette = the 16 entries above (6-bit to 8-bit by `v * 255 // 63`).
3. Optional: stamp the marker of the current stage (frame 457, node position) before step 1 as described above.
4. Display = window of the scrolled image as described above. A script producing the PNGs checked here lives only in
   the supervisor's scratch (not in the repository; the result contains asset pixels).
Cross-checks: pre2_port carte.py agrees on plane offsets (0 / 3E80 / 7D00 / BB80) and the stamp; blues p2 only
loads MAP.SQZ (resource.c) and does not describe the layout.
