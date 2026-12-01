# 06 — Preview and fix

**Output:** a video you're happy with in Remotion Studio

Start the studio yourself (in `app-videos/`):

```powershell
npx remotion studio
```

It opens at http://localhost:3000 (if your web app uses 3000, Studio picks another port).
Scrub through every scene, note problems, then tell Claude specifically:

```
Fixes for [AppDemo]:
1. Scene 03: zoom starts too early — start it at 0.5 s.
2. Scene 05: caption "dash board" → "dashboard".
3. Outro: hold 1 s longer.
4. Audio in scene 02 starts before the screen changes — delay audio 8 frames.
```

Repeat until it looks right.
