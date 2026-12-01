# 07 — Render

**Output:** `out/*.mp4`

```
Use the remotion-render skill.

Render [AppDemo] to out/[app-demo]-v1.mp4 (H.264, 1920x1080, 30 fps, good quality for web).

[Optional] Also make a vertical 9:16 version (1080x1920) as a separate composition
"[AppDemo]Vertical": keep captions readable, re-frame each scene around its zoom target
instead of just cropping, and render it to out/[app-demo]-vertical-v1.mp4.

Tell me the file sizes and durations when done.
```

Test a short range first if renders are slow:

```powershell
npx remotion render AppDemo out/test.mp4 --frames=0-150
```

Then optionally run `scripts/post-process.ps1` (compress, thumbnail).
