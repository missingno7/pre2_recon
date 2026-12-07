# W2-MAP: MAP.SQZ layout and world-map display

## Resolved
- Layout: 640x200, 4 planes x 16000 B (offsets 0, 3E80h, 7D00h, BB80h), 80 B per row, MSB left, plane p = colour bit p.
  Evidence: scroll copy loop loc_967E (map mask 1,2,4,8; si += 50h per row, plane stride 16000 via si running on) and the
  marker stamp (offsets +3E80/+7D00/-4480). Decoded with tools/content.py sqz_decode (64000 B) and rendered: coherent
  landscape (cave, forest, tree, snow mountain, castle), PNGs rendered locally, not kept (they contain asset pixels).
- Palette: ds:B0E8h, 16 x 6-bit RGB, INT 10h 1012h in ShowWorldMapScrollIn; attribute palette identity (SetLevelVideoMode,
  ds:2A63h bytes 00..0F). Table printed in docs/specification/assets.md.
- "AND-mask pass" = stamping of the marker sprite (frame 457, mask + 4 colour planes) into the buffer, not a mask of the map.
- Window: X in 8..639; window pixel (p, r) = map pixel (X-320+p, r+1); simulated the ring (40-byte pitch, column X/8-1 copy
  every 8th frame, start X/8, pan X&7) and compared with the formula: 0 mismatches at X=200,400,639.
  Last shown frame is X=639 (map columns 319..630); row 199 of the window black; map row 0 never shown.
- Nodes (MapNodeTable) lie on ground features (see assets.md section). No font or path drawn on this screen.
- RunCallbackMapScreen does NOT use MAP.SQZ: it uses MOTIF.SQZ (slot 6, pattern) and ALLFONTS; AdvanceMapFrame is its scroll
  updater (also used by MODE screen). Only ShowWorldMapScrollIn uses MAP.SQZ.

## Open
- Initial VRAM content of the ring (black assumed; pre2_port: captured black at X=8). I did not run the original. Only
  affects the left/black part of the early frames.
- Exact horizontal placement/overscan of the 312-px window on the 320-wide output (CRTC horizontal blanking/centering not
  analysed); a clean game can centre it.
- Whether the unwritten window row 199 is really black or stale VRAM (bytes 8000..8191 of each plane, never written by this screen
  before; depends on previous screen's VRAM contents).

## Discrepancies
- docs/specification/assets.md 5.3 said layout unresolved (now resolved in the appended section).
- frontend.md section 5.3 "final frame (X = 640) shows map pixels 320..631": last displayed frame is X = 639, columns 319..630.
  Everything else there (312 px window, X-320.., one scanline up) confirmed.
- frontend.md marker/algorithm text mentions "all four map planes &= ~mask" correct.

## Source comment text for ShowWorldMapScrollIn (supervisor)
Current header is correct; optionally append after "...312-pixel window.":
"MAP.SQZ = 640x200 EGA picture, 4 planes x 16000 B (80 B rows, MSB left); window pixel (p, r) shows map pixel
(MapScrollX - 320 + p, r + 1); last frame X = 639. The `not al / and / or` loop stamps the marker into the buffer."
