# SC-HW ledger: historical machine artifacts and generic asset formats

Outputs: build/proposals/SC-HW.txt (dry-run valid), docs/specification/hardware-artifacts.md,
docs/specification/assets.md. Decoder evidence was produced by decoding all 53 shipped files with
native/sqz.c (scratch only, no asset content committed).

## Resolved

| Question | Answer | Evidence |
|---|---|---|
| The three SQZ formats and dispatch | LZSS (B4 4C CD 21 stub + 9D 89 64 6C, 17-byte header, size in b14>>2/b15/b16), LZW (4-byte header, byte1 = 10h, 9..12-bit MSB-first), Huffman+RLE (6-byte header, tree length word at 4, output size+1) | c/sqz.c, native/sqz.c; all 53 files decode to header size (PRE2.SQZ excepted: native bug) |
| Which file uses which codec | LZW: KEYB, CASTLE, TITUS, PRESENT, PRE2, LEVEL8; Huffman: SAMPLE, THEEND; rest LZSS incl. 12 TRK | header bytes of assets/ |
| Number of shipped files | 53 data files, not 61 (3 helper files in assets/) | directory listing |
| Frame table location and count | 460 frames in EXE data FrameWidths ds:7190 (pairs w,h), HotX ds:752A, HotY ds:752B; terminator width 0 | build/program.bin at 9FF0h+ds; sum(4*ceil(w/8)*h) = 156984 = SPRITES decoded size exactly |
| Sprite plane order and expansion | 4 planes per frame, plane-major, MSB left; load builds mask (OR of planes) + 4 planes, 5 blocks; expanded size 196230 | c/sprites.c ExpandSpriteFrames, BuildFrameOffsets |
| Tile graphic format | 128 B = 4 planes x 16 rows x 2 B; level tiles at MapRows*256+512+i*128; shared tiles in UNION.SQZ (544 x 128 B) for index >= 100h | c/render.c LoadLevelTileSet, UploadSpriteTiles; level size = MapRows*256+512+N*128+13A5h for all 16 levels (D and G have N = 0) |
| SpriteSheetSegment meaning | It holds the UNION tile sheet (slot 7), not SPRITES.SQZ | MODULE2 PageInResource(7) -> SpriteSheetSegment -> UploadSpriteTiles |
| Picture formats | planar 4 x 8000 (+48-B palette in MENU2); mode 13h = 768-B palette + 64000 px + zero pad to 66304; LEVELH/I = 2 planes x 33200 each (640x415 planar, 16 greys) | ShowPlanarPicture, ShowMode13PictureFadeIn, ShowIntroBody; decoded sizes |
| Palette and fade rules | 6-bit DAC; +2 per pass with `cur <= 3Dh` guard, no clamp; morph +-2 with snap; fade-out -4; StepPaletteFade step counter | c/screens.c, c/player.c |
| ALLFONTS layout | 48-B glyphs (4 planes x 12 rows); index c-30h, minus 2 above '9'; `:` `;` print 8 and 9 | c/system.c DrawFontChar; glyph dump |
| Font runtime corruption | `mov ds:[3Dh],ax` with DS = font segment overwrites ALLFONTS bytes 3Dh..3Eh (glyph 1 plane 1) | MODULE1 ProgramEntry; MODULE1 comment at word_003D |
| 18-slot table | names, sizes, flags, init order, size = ceil(compressed KB) | MODULE1 tables at ResourceSlotList/SizeKb/Flags; verified against file sizes |
| Self-modifying code and wipes | complete list, lives>99 IRET patch, CheckVga/ESC/protection wipes | hardware-artifacts.md section 5 (scan of all cs: stores) |
| Machine-dependent values | password hash (BiosSeed, CpuClass), ClockYear credits/ending, joystick | hardware-artifacts.md section 4 |
| Fixed-size arrays | all pools listed with size and observability | hardware-artifacts.md section 6 |

## Open

| ID | Question | Known | Why open / consequence | Severity |
|---|---|---|---|---|
| O1 | Password code fidelity: published codes vs the hash | `rol16(((i xor 55A3h)*BiosSeed)&FFFFh, CpuClass)`; native fixes BiosSeed=0020h, CpuClass=3 | Original codes differ per machine; whether the shipped manual lists codes valid on the author's machine needs an external source. A port may use any fixed pair as long as display and validation share it | MINOR |
| O2 | MAP.SQZ internal layout (64000 B) | read with an 80-byte stride and a `not al; and` mask pass in ShowWorldMapScrollIn (MODULE4:80) | Not decoded to pixels here; map screen is presentation only, but an implementer needs the image: extract it by the same routine (MAP owner/FRONT) | BLOCKER for the world-map screen only |
| O3 | Unreferenced ALLFONTS tail 1FE0h..2920h and the 384-byte over-read of RunCallbackMapScreen (reads 560h words from 1FE0h, to 2A80h) | tail not referenced by DrawFontChar; HUD pieces use glyph indices >= 41 | Over-read content is whatever follows in memory; read zeros | MINOR |
| O4 | LZSS header bytes 8..13 | unread by the decoder | no gameplay effect | MINOR |
| O5 | PRESENT 64 trailing bytes after the logo strip; THEEND/SAMPLE "+1" extra byte value | not consumed | none | MINOR |
| O6 | First LEVELI load in ShowIntroBody is discarded | by design (loaded then overwritten) | none | MINOR |
| O7 | Behaviour keyed to word_27F0 at start | not zeroed at program start (DATA image zero) | idle animation selector start value; documented | MINOR |
| O8 | Glyphs >= 41 of ALLFONTS (HUD pieces) | glyph 41 = solid block, 42 empty | HUD owner must map them | MINOR |

No BLOCKER remains for the core game (levels, sprites, tiles, fonts, pictures, palettes).

## Terms

| Term | Canonical label(s) | Meaning |
|---|---|---|
| SQZ file | LoadSqzFile | any compressed asset (3 codecs) |
| Resource slot | ResourceSlotList, ResourceSizeKb, ResourceFlags, PageInResource | one of 18 cached files |
| Tile index table | TileIndexTable | first 512 bytes of the level's post-map block, 256 words |
| Shared tile sheet | UNION.SQZ, SpriteSheetSegment (misnamed) | 544 x 128-byte tiles |
| Sprite sheet | SPRITES.SQZ, SpriteDataSegment | 460 planar frames |
| Frame table | FrameWidths, FrameHeights, FrameHotX, FrameHotY | EXE data, stride 2 |
| Fade entry count | FadeEntryCount (cs) | palette entries faded (16/160/255) |
| Glyph | ALLFONTS record | 48 bytes: 4 planes x 12 rows |

## Discrepancies

| Project | Claim | Original truth | Evidence |
|---|---|---|---|
| native/sqz.c | sqz_decode(PRE2.SQZ) succeeds | produces 3056 bytes; header says 87452 (= PRE2.EXE size); no consumer loads PRE2.SQZ so it is dormant | decoding run; PRE2.SQZ header 01 10 9C 55 |
| content.md (audit) | 61 asset files | 53 data files (56 entries incl. 3 helper files) | directory listing |
| blues p2 unpack.c | handles run-length at stream start without previous byte; Huffman truncated at header size | Huffman RLE repeats the **previous output byte** (a run as the first symbol is a corrupt file); output is size+1 (extra byte from a stale refill byte) | native/sqz.c huff(); THEEND 66305, SAMPLE 60769 |
| blues p2 resource.c / staticres.c | frame count 461 | 460 frames + a width-0 terminator (461 table entries) | sum check, FrameWidths scan |
| blues p2 | EAT-size style allocation / assertions | the original allocates ceil(size/16)+1 paragraphs from a bump pointer and has no assertions; fatal paths print and halt | c/sqz.c allocate() |
| pre2_port codecs | LZSS header described with reserved size words | size is (b14>>2)<<16 | b16<<8 | b15; the 4CB4 stub and 9D89646C signature are checked; bytes 8..13 unused | native/sqz.c |
| pre2_port codecs | Huffman loop bound = header size | decoding runs to a 2-byte boundary of the input; +1 byte | native/sqz.c huff() comment |
| pre2_port | bump advance `ceil(len/16)` | the original advances `(size >> 4) + 1` paragraphs (one more than ceil when size is a multiple of 16) | c/sqz.c paragraphs() |
| pre2_port | no stale extra byte | present in the original (Huffman) | as above |
| c/system.c comment | SetDacBlock0To15IfFlag: "never 5 in the shipped paths" | OptionVByte = 5 after a successful CheckVgaAdapter (MODULE2:4177), the default path: the DAC blocks and fades are active | MODULE2:4177, MODULE1:444 comment |

## For other owners

| Label | Proposed meaning | Evidence |
|---|---|---|
| word_003D | segment of the ALLFONTS block (loaded over KEYB's segment) | MODULE1 5131..5137 |
| ProgramEntry glyph '1' corruption | the store into ds:003Dh while DS = the font segment damages glyph 1 | assets.md 8.1 |
| SpriteSheetSegment | holds UNION tiles; rename suggestion: TileSheetSegment (not applied: owned by another worker) | MODULE2 PageInResource(7) |
| FrameHotX/FrameHotY | addresses 752Ah/752Bh (stride 2); HotY is height-hot after load | c/sprites.c |
| WaitFrameSyncFlag | the P-key pause (byte_280D = KeyDownTable[19h]) | c/player.c comment |
| ES stale fill | stale-ES behaviour documented in hardware-artifacts.md section 3 | tools/esflow.py, build/es_census.txt |
| ComputePasswordCode | machine dependent (BiosSeed from BIOS ROM, CpuClass) | hardware-artifacts.md section 4 |
| Idle animation | depends on word_27F0 (18.2 Hz counter) | hardware-artifacts.md section 9 |
| Pool sizes | listed in hardware-artifacts.md section 6 (render slots 116 x 18 B, debris 20 x 6, projectiles 5 x 11, effect sources 70 x 7, secret patches 80 x 5, cave triggers 20 x 7, proximity 15 x 10, terrain 16 x 15, entity arena 2048 B) | include/RECORDS.INC, c/pools.c |
| LEVELH/LEVELI | two files of two planes each; load order discards the first LEVELI | MODULE2 ShowIntroBody |

## Source edits proposed outside the proposal format

None. (All edits are in build/proposals/SC-HW.txt: renames of owned placeholders, comments, class
directives.)
