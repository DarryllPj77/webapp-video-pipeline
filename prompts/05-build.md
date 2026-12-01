# 05 — Build the video (Remotion)

**Output:** a Remotion composition in `src/`

```
Use the Remotion best-practices skills (remotion-markup for animation and effects,
remotion-captions for captions).

Build a Remotion composition called "[AppDemo]" at 1920x1080, 30 fps:
- One <Sequence> per scene from storyboard.json, in order.
- Each scene's duration = its audio length from public/audio/durations.json (+ ~10 frames padding).
- Play public/audio/scene-XX.mp3 in each scene; show public/screens/scene-XX clip/image.
- Smooth zoom (ease-in-out) to the box in public/screens/targets.json for that scene.
- Callouts / on-screen text from the storyboard.
- Captions with remotion-captions, styled per brand.md.
- Intro and outro per brand.md, with the logo from public/brand/.
- Transitions between scenes per brand.md.
- Colors and fonts only from brand.md.

Register the composition in src/Root.tsx. Don't render yet.
```

**Check:** `npx tsc --noEmit` passes; composition shows up in Studio.
